import Foundation
import SwiftUI

enum SubStatus: String, Codable, CaseIterable, Identifiable {
    case active, onHold, free, trial, cancelled, expired, unknown
    var id: String { rawValue }
    var label: String {
        switch self {
        case .active: return "نشط"
        case .onHold: return "متعثر الدفع"
        case .free: return "مجاني"
        case .trial: return "تجريبي"
        case .cancelled: return "ملغي"
        case .expired: return "منتهي"
        case .unknown: return "غير مؤكد"
        }
    }
    var color: Color {
        switch self {
        case .active: return .green
        case .onHold: return .red
        case .free: return .teal
        case .trial: return .orange
        case .cancelled, .expired: return .gray
        case .unknown: return .yellow
        }
    }
}

struct Subscription: Identifiable, Codable, Hashable {
    var id: String
    var name: String
    var account: String
    var plan: String
    var price: Double?
    var currency: String
    var cycle: String
    var status: SubStatus
    var renewalDate: String?
    var channel: String
    var category: String
    var note: String
    var userAdded: Bool

    var monthlyPrice: Double? {
        guard let p = price, currency == "SAR" else { return nil }
        if cycle == "سنوي" { return p / 12 }
        if cycle == "أسبوعي" { return p * 52 / 12 }
        return p
    }
    var renewal: Date? {
        guard let s = renewalDate else { return nil }
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"; f.timeZone = TimeZone(identifier: "Asia/Riyadh")
        return f.date(from: s)
    }
    var daysLeft: Int? {
        guard let r = renewal else { return nil }
        return Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: Date()), to: Calendar.current.startOfDay(for: r)).day
    }
}

struct SyncPayload: Codable {
    var updatedAt: String
    var items: [SyncItem]
    var expenses: [SyncExpense]?
    var installments: [SyncInstallment]?
    var salaries: [SalaryEntry]?
}
struct SyncItem: Codable {
    var id: String
    var name: String
    var plan: String
    var price: Double?
    var currency: String
    var cycle: String
    var status: SubStatus
    var renewalDate: String?
    var channel: String
    var category: String
    var note: String
}


// MARK: - Expenses & installments

func parseDay(_ s: String?) -> Date? {
    guard let s else { return nil }
    let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"
    f.timeZone = TimeZone(identifier: "Asia/Riyadh")
    return f.date(from: s)
}
func dayString(_ d: Date) -> String {
    let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"
    f.timeZone = TimeZone(identifier: "Asia/Riyadh")
    return f.string(from: d)
}
func dayText(_ s: String?) -> String {
    guard let d = parseDay(s) else { return "—" }
    let f = DateFormatter(); f.locale = Locale(identifier: "ar_SA@calendar=gregorian"); f.dateStyle = .medium
    return f.string(from: d)
}

struct Expense: Identifiable, Codable, Hashable {
    var id: String
    var title: String
    var merchant: String
    var amount: Double
    var currency: String
    var date: String          // yyyy-MM-dd
    var category: String
    var paymentMethod: String // bank / card last-4 label, never a full number
    var source: String        // "بريد" / "يدوي"
    var note: String
    var userAdded: Bool
    var kind: String? = nil   // صرف/دخل/سحب نقدي/مشتريات أونلاين/مشتريات/اشتراك/قسط (اختياري لتوافق البيانات القديمة)
    var bank: String? = nil   // SAB / D360 / برق / تسهيل (بسيطة) / Apple / Google Play
    /// البنك/القناة التي خرجت منها العملية، مع استنتاج للبيانات المحلية القديمة.
    var bankLabel: String {
        if let bank, !bank.isEmpty { return bank }
        let hay = id + " " + paymentMethod + " " + source + " " + merchant
        if hay.contains("d360") || hay.contains("D360") { return "D360" }
        if hay.contains("sab") || hay.contains("SAB") || txnKind == "راتب" { return "SAB" }
        if hay.contains("برق") { return "برق" }
        if hay.contains("بسيطة") || hay.contains("تسهيل") { return "تسهيل (بسيطة)" }
        if hay.contains("Google Play") { return "Google Play" }
        if hay.contains("Apple") { return "Apple" }
        return "غير مؤكد"
    }
    static let banks = ["SAB", "D360", "برق", "تسهيل (بسيطة)", "Apple", "Google Play", "غير مؤكد"]
    var dateValue: Date? { parseDay(date) }
    var txnKind: String {
        if let kind, !kind.isEmpty { return kind }
        switch category {
        case "اشتراكات": return "اشتراك"
        case "أقساط": return "قسط"
        case "سحب نقدي": return "سحب نقدي"
        case "دخل", "راتب": return "دخل"
        case "تسوق": return "مشتريات"
        default: return "صرف"
        }
    }
    var isIncome: Bool { txnKind == "دخل" || txnKind == "راتب" }
    /// مفتاح الترتيب: التاريخ + وقت العملية إن وُجد في النوت (HH:mm)،
    /// عشان أحدث عملية شراء تكون أول وحدة دائماً.
    var sortTimestamp: TimeInterval {
        var t = (dateValue ?? .distantPast).timeIntervalSince1970
        if let r = note.range(of: #"\b\d{1,2}:\d{2}\b"#, options: .regularExpression) {
            let parts = note[r].split(separator: ":")
            if parts.count == 2, let h = Double(parts[0]), let m = Double(parts[1]) {
                t += h * 3600 + m * 60
            }
        }
        return t
    }
    /// الأحدث أولاً (تنازلي بالتاريخ والوقت).
    static func newestFirst(_ a: Expense, _ b: Expense) -> Bool {
        if a.sortTimestamp != b.sortTimestamp { return a.sortTimestamp > b.sortTimestamp }
        return a.id > b.id
    }
}

/// راتب مستلم يدخله مصعب (تذكير يوم 24 من كل شهر).
struct SalaryEntry: Identifiable, Codable, Hashable {
    var id: String
    var amount: Double
    var date: String          // yyyy-MM-dd
    var note: String
    var dateValue: Date? { parseDay(date) }
}

enum InstallmentStatus: String, Codable, CaseIterable, Identifiable {
    case active, overdue, finished, unknown
    var id: String { rawValue }
    var label: String {
        switch self {
        case .active: return "نشط"
        case .overdue: return "متعثر"
        case .finished: return "منتهي"
        case .unknown: return "غير مؤكد"
        }
    }
    var color: Color {
        switch self {
        case .active: return Color(red: 0.00, green: 0.62, blue: 0.56)
        case .overdue: return .red
        case .finished: return .gray
        case .unknown: return .orange
        }
    }
    var icon: String {
        switch self {
        case .active: return "checkmark.circle.fill"
        case .overdue: return "exclamationmark.triangle.fill"
        case .finished: return "flag.checkered"
        case .unknown: return "questionmark.circle.fill"
        }
    }
}

struct InstallmentPlan: Identifiable, Codable, Hashable {
    var id: String
    var platform: String      // Tabby / Tamara / تسهيل / غيرها
    var merchant: String
    var title: String
    var totalAmount: Double?
    var installmentAmount: Double
    var currency: String
    var totalPayments: Int?
    var paidPayments: Int?
    var nextDueDate: String?  // yyyy-MM-dd
    var paymentMethod: String // bank / card last-4 label
    var status: InstallmentStatus
    var note: String
    var userAdded: Bool

    var remainingPayments: Int {
        guard let t = totalPayments, let p = paidPayments else { return 0 }
        return max(0, t - p)
    }
    var remainingAmount: Double {
        if let t = totalAmount, let tp = totalPayments, let pp = paidPayments, tp > 0 {
            return max(0, t - installmentAmount * Double(pp))
        }
        return installmentAmount * Double(remainingPayments)
    }
    var progress: Double {
        guard let t = totalPayments, t > 0, let p = paidPayments else { return 0 }
        return min(1, Double(p) / Double(t))
    }
    var nextDue: Date? { parseDay(nextDueDate) }
    var nextDueText: String { dayText(nextDueDate) }
    var daysLeft: Int? {
        guard let d = nextDue else { return nil }
        return Calendar.current.dateComponents([.day],
            from: Calendar.current.startOfDay(for: Date()),
            to: Calendar.current.startOfDay(for: d)).day
    }
}

/// Remote (data.json) shapes: stripped — no account emails, no card digits at all.
/// Local paymentMethod labels (bank + last-4) are preserved on merge.
struct SyncExpense: Codable {
    var id: String; var title: String; var merchant: String
    var amount: Double; var currency: String; var date: String
    var category: String; var source: String; var note: String
    var kind: String?; var bank: String?
}
struct SyncInstallment: Codable {
    var id: String; var platform: String; var merchant: String; var title: String
    var totalAmount: Double?; var installmentAmount: Double; var currency: String
    var totalPayments: Int?; var paidPayments: Int?; var nextDueDate: String?
    var paymentLabel: String; var status: InstallmentStatus; var note: String
}

struct FinanceFile: Codable {
    var expenses: [Expense]
    var installments: [InstallmentPlan]
}

@MainActor
final class Store: ObservableObject {
    @Published var items: [Subscription] = []
    @Published var expenses: [Expense] = []
    @Published var installments: [InstallmentPlan] = []
    @Published var salaries: [SalaryEntry] = []
    @Published var lastSync: Date?
    @Published var syncState: String = "البيانات المحلية"
    static let syncURL = URL(string: "https://raw.githubusercontent.com/workadds11-source/subscriptions-ios/main/data.json")!

    private var fileURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("subscriptions.json")
    }
    private var salaryURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("salary.json")
    }
    private var financeURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("finance.json")
    }
    init() {
        if let data = try? Data(contentsOf: fileURL),
           let saved = try? JSONDecoder().decode([Subscription].self, from: data), !saved.isEmpty {
            items = saved
        } else {
            items = SeedData.items
            save()
        }
        if let data = try? Data(contentsOf: financeURL),
           let saved = try? JSONDecoder().decode(FinanceFile.self, from: data) {
            expenses = saved.expenses
            installments = saved.installments
        } else {
            expenses = FinanceSeed.expenses
            installments = FinanceSeed.installments
            saveFinance()
        }
        if let data = try? Data(contentsOf: salaryURL),
           let saved = try? JSONDecoder().decode([SalaryEntry].self, from: data) {
            salaries = saved
        }
        if let t = UserDefaults.standard.object(forKey: "lastSync") as? Date { lastSync = t }
        publishWidgetSnapshot()
        NotificationManager.reschedule(items: items, installments: installments, salaries: salaries)
        Task { await syncIfNeeded() }
    }
    func save() {
        if let data = try? JSONEncoder().encode(items) { try? data.write(to: fileURL) }
        publishWidgetSnapshot()
        NotificationManager.reschedule(items: items, installments: installments, salaries: salaries)
    }

    /// Push the current numbers to the home/lock-screen widget (App Group).
    func publishWidgetSnapshot() {
        let next = upcoming.first
        let plan = nextInstallment
        WidgetData.save(WidgetSnapshot(
            monthlyTotal: monthlyTotal,
            installmentsMonthly: installmentsMonthlyTotal,
            nextName: next?.name ?? "لا تجديد قريب",
            nextDate: next?.renewalDate ?? "",
            nextAmount: next?.monthlyPrice ?? 0,
            nextInstallmentName: plan.map { "\($0.platform) · \($0.merchant)" } ?? "",
            nextInstallmentDate: plan?.nextDueDate ?? "",
            nextInstallmentAmount: plan?.installmentAmount ?? 0,
            onHoldCount: items.filter { $0.status == .onHold }.count,
            updatedAt: dayString(Date()),
            salaryAmount: currentSalary?.amount,
            spentSinceSalary: currentSalary == nil ? nil : spentInCycle,
            remainingFromSalary: currentSalary == nil ? nil : remainingInCycle))
    }
    func upsert(_ s: Subscription) {
        if let i = items.firstIndex(where: { $0.id == s.id }) { items[i] = s } else { items.append(s) }
        save()
    }
    func delete(_ s: Subscription) { items.removeAll { $0.id == s.id }; save() }
    func resetToSeed() {
        items = SeedData.items; save()
        expenses = FinanceSeed.expenses
        installments = FinanceSeed.installments
        saveFinance()
    }
    func saveFinance() {
        let f = FinanceFile(expenses: expenses, installments: installments)
        if let data = try? JSONEncoder().encode(f) { try? data.write(to: financeURL) }
        publishWidgetSnapshot()
        NotificationManager.reschedule(items: items, installments: installments, salaries: salaries)
    }
    func upsertExpense(_ e: Expense) {
        if let i = expenses.firstIndex(where: { $0.id == e.id }) { expenses[i] = e }
        else { expenses.append(e) }
        expenses.sort(by: Expense.newestFirst)
        saveFinance()
    }
    func deleteExpense(_ e: Expense) { expenses.removeAll { $0.id == e.id }; saveFinance() }
    func saveSalaries() {
        if let data = try? JSONEncoder().encode(salaries) { try? data.write(to: salaryURL) }
        publishWidgetSnapshot()
        NotificationManager.reschedule(items: items, installments: installments, salaries: salaries)
    }
    func addSalary(amount: Double, date: Date, note: String = "") {
        salaries.append(SalaryEntry(id: "salary-\(UUID().uuidString)",
                                    amount: amount, date: dayString(date), note: note))
        salaries.sort { $0.date > $1.date }
        saveSalaries()
    }
    func deleteSalary(_ s: SalaryEntry) { salaries.removeAll { $0.id == s.id }; saveSalaries() }

    /// آخر راتب مستلم حتى اليوم — بداية دورة الصرف الحالية.
    var currentSalary: SalaryEntry? {
        salaries.filter { ($0.dateValue ?? .distantFuture) <= Date() }
            .sorted { $0.date > $1.date }.first
    }
    /// بداية الدورة: تاريخ آخر راتب، وإلا آخر يوم 24 مرّ.
    var cycleStart: Date {
        if let d = currentSalary?.dateValue { return Calendar.current.startOfDay(for: d) }
        let cal = Calendar.current
        var comps = cal.dateComponents([.year, .month], from: Date())
        comps.day = 24
        let this24 = cal.date(from: comps) ?? Date()
        if this24 <= Date() { return cal.startOfDay(for: this24) }
        return cal.startOfDay(for: cal.date(byAdding: .month, value: -1, to: this24) ?? this24)
    }
    /// تحويلات بين حسابات مصعب نفسه: ليست دخلاً ولا صرفاً، لا تدخل الدورة أبداً.
    static let internalTransferIDs: Set<String> = ["exp-d360-in-20261225", "exp-transfer-out-20261225"]
    /// عمليات الدورة منذ استلام الراتب فقط، بلا تكرار:
    /// - تُستبعد التحويلات الداخلية بين حساباته.
    /// - عملية «دفعت القسط» اليدوية (inst-pay-) تُستبعد إن وُجدت عملية قسط
    ///   مزامَنة بنفس المبلغ تقريباً خلال ٣ أيام (نفس الدفعة، لا تُحسب مرتين).
    /// - التكرار التام (نفس اليوم والمبلغ والعنوان والجهة) يُحسب مرة واحدة.
    var cycleExpenses: [Expense] {
        let inCycle = expenses.filter {
            $0.currency == "SAR" && ($0.dateValue ?? .distantPast) >= cycleStart
                && !Self.internalTransferIDs.contains($0.id)
        }
        let syncedInstallments = inCycle.filter { $0.txnKind == "قسط" && !$0.id.hasPrefix("inst-pay-") }
        var seenIDs = Set<String>()
        var seenKeys = Set<String>()
        return inCycle.filter { e in
            if e.id.hasPrefix("inst-pay-"),
               syncedInstallments.contains(where: {
                   abs($0.amount - e.amount) < 0.01
                       && abs(($0.dateValue ?? .distantPast).timeIntervalSince(e.dateValue ?? .distantPast)) <= 3 * 86400
               }) { return false }
            if !seenIDs.insert(e.id).inserted { return false }
            let key = "\(e.date)|\(e.amount)|\(e.title)|\(e.merchant)"
            return seenKeys.insert(key).inserted
        }
    }
    /// كل ما انصرف في الدورة: مشتريات/أونلاين/سحب/اشتراكات/أقساط/صرف.
    var spentInCycle: Double {
        cycleExpenses.filter { !$0.isIncome }.map(\.amount).reduce(0, +)
    }
    /// دخل إضافي غير الراتب داخل الدورة.
    var otherIncomeInCycle: Double {
        cycleExpenses.filter { $0.isIncome }.map(\.amount).reduce(0, +)
    }
    var remainingInCycle: Double {
        (currentSalary?.amount ?? 0) + otherIncomeInCycle - spentInCycle
    }
    func spentInCycle(kind: String) -> Double {
        cycleExpenses.filter { !$0.isIncome && $0.txnKind == kind }
            .map(\.amount).reduce(0, +)
    }
    func upsertInstallment(_ p: InstallmentPlan) {
        if let i = installments.firstIndex(where: { $0.id == p.id }) { installments[i] = p }
        else { installments.append(p) }
        saveFinance()
    }
    func deleteInstallment(_ p: InstallmentPlan) {
        installments.removeAll { $0.id == p.id }; saveFinance()
    }
    /// Mark one payment as paid: advances count and rolls the due date a month.
    func markInstallmentPaid(_ p: InstallmentPlan) {
        var p = p
        if let paid = p.paidPayments { p.paidPayments = paid + 1 }
        if let due = p.nextDue,
           let next = Calendar.current.date(byAdding: .month, value: 1, to: due) {
            p.nextDueDate = dayString(next)
        }
        if p.remainingPayments == 0, p.totalPayments != nil { p.status = .finished }
        upsertInstallment(p)
        // القسط المدفوع يظهر في سجل العمليات بالشاشة الرئيسية.
        upsertExpense(Expense(
            id: "inst-pay-\(p.id)-\(dayString(Date()))-\(p.paidPayments ?? 0)",
            title: "قسط \(p.platform) — \(p.title)", merchant: p.merchant,
            amount: p.installmentAmount, currency: p.currency,
            date: dayString(Date()), category: "أقساط",
            paymentMethod: p.paymentMethod, source: "يدوي",
            note: "دفعة قسط", userAdded: true, kind: "قسط"))
    }

    var expensesThisMonth: Double {
        expenses.filter {
            $0.currency == "SAR" && !$0.isIncome &&
            Calendar.current.isDate($0.dateValue ?? .distantPast,
                                    equalTo: Date(), toGranularity: .month)
        }.map(\.amount).reduce(0, +)
    }
    var activeInstallments: [InstallmentPlan] {
        installments.filter { $0.status == .active || $0.status == .overdue }
    }
    var installmentsMonthlyTotal: Double {
        activeInstallments.filter { $0.currency == "SAR" }
            .map(\.installmentAmount).reduce(0, +)
    }
    var installmentsRemainingTotal: Double {
        activeInstallments.filter { $0.currency == "SAR" }
            .map(\.remainingAmount).reduce(0, +)
    }
    var nextInstallment: InstallmentPlan? {
        activeInstallments.filter { $0.nextDue != nil }
            .sorted { ($0.nextDue ?? .distantFuture) < ($1.nextDue ?? .distantFuture) }
            .first
    }

    var activePaid: [Subscription] { items.filter { $0.status == .active && $0.monthlyPrice != nil } }
    var monthlyTotal: Double { activePaid.compactMap(\.monthlyPrice).reduce(0, +) }
    var upcoming: [Subscription] {
        items.filter { ($0.status == .active || $0.status == .onHold) && $0.renewal != nil }
            .sorted { ($0.renewal ?? .distantFuture) < ($1.renewal ?? .distantFuture) }
    }

    /// Daily sync: on launch, if last successful sync was >24h ago (or never), fetch data.json.
    /// The remote file intentionally contains NO account emails or payment details;
    /// local account fields and user-added items are preserved on merge.
    func syncIfNeeded(force: Bool = false) async {
        if !force, let last = lastSync, Date().timeIntervalSince(last) < 24 * 3600 {
            syncState = "محدّث اليوم"
            return
        }
        syncState = "جارٍ التحديث…"
        do {
            var req = URLRequest(url: Self.syncURL)
            req.cachePolicy = .reloadIgnoringLocalCacheData
            req.timeoutInterval = 20
            let (data, resp) = try await URLSession.shared.data(for: req)
            guard (resp as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
            let payload = try JSONDecoder().decode(SyncPayload.self, from: data)
            merge(payload)
            lastSync = Date()
            UserDefaults.standard.set(lastSync, forKey: "lastSync")
            UserDefaults.standard.set(payload.updatedAt, forKey: "remoteUpdatedAt")
            syncState = "محدّث — \(payload.updatedAt)"
        } catch {
            syncState = lastSync == nil ? "لا مزامنة بعد — يعرض البيانات المحلية" : "تعذّر التحديث — يعرض آخر بيانات"
        }
    }
    private func merge(_ payload: SyncPayload) {
        let localByID = Dictionary(uniqueKeysWithValues: items.map { ($0.id, $0) })
        var merged: [Subscription] = payload.items.map { r in
            Subscription(id: r.id, name: r.name, account: localByID[r.id]?.account ?? "",
                         plan: r.plan, price: r.price, currency: r.currency, cycle: r.cycle,
                         status: r.status, renewalDate: r.renewalDate, channel: r.channel,
                         category: r.category, note: r.note, userAdded: false)
        }
        merged.append(contentsOf: items.filter { $0.userAdded })
        items = merged
        save()
        mergeFinance(payload)
    }

    /// Expenses/installments merge: remote rows replace same-id rows,
    /// local payment labels and everything the user added by hand survive.
    private func mergeFinance(_ payload: SyncPayload) {
        if let remote = payload.expenses {
            let localByID = Dictionary(uniqueKeysWithValues: expenses.map { ($0.id, $0) })
            var merged: [Expense] = remote.map { r in
                Expense(id: r.id, title: r.title, merchant: r.merchant,
                        amount: r.amount, currency: r.currency, date: r.date,
                        category: r.category,
                        paymentMethod: localByID[r.id]?.paymentMethod ?? "",
                        source: r.source, note: r.note, userAdded: false, kind: r.kind, bank: r.bank)
            }
            merged.append(contentsOf: expenses.filter { $0.userAdded })
            expenses = merged.sorted(by: Expense.newestFirst)
        }
        if let remote = payload.installments {
            let localByID = Dictionary(uniqueKeysWithValues: installments.map { ($0.id, $0) })
            var merged: [InstallmentPlan] = remote.map { r in
                InstallmentPlan(id: r.id, platform: r.platform, merchant: r.merchant,
                                title: r.title, totalAmount: r.totalAmount,
                                installmentAmount: r.installmentAmount,
                                currency: r.currency, totalPayments: r.totalPayments,
                                paidPayments: r.paidPayments, nextDueDate: r.nextDueDate,
                                paymentMethod: localByID[r.id]?.paymentMethod ?? r.paymentLabel,
                                status: r.status, note: r.note, userAdded: false)
            }
            merged.append(contentsOf: installments.filter { $0.userAdded })
            installments = merged
        }
        if let remote = payload.salaries {
            // رواتب مؤكدة من الكشوف (sync-) تستبدل سابقتها، وإدخال مصعب اليدوي يبقى.
            salaries = salaries.filter { !$0.id.hasPrefix("sync-salary-") } + remote
            saveSalaries()
        }
        saveFinance()
    }
}
