import SwiftUI
import Charts

// MARK: - Home

struct HomeView: View {
    @EnvironmentObject var store: Store
    @Binding var tab: Int
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var query = ""
    @State private var kindFilter = "الكل"
    @State private var bankFilter = "كل البنوك"
    @State private var addingKind: String? = nil
    @State private var editingTxn: Expense?
    @State private var salarySheet = false

    private let kinds = ["الكل", "صرف", "مشتريات", "مشتريات أونلاين", "سحب نقدي",
                         "اشتراك", "قسط", "دخل"]

    var alerts: [Subscription] { store.items.filter { $0.status == .onHold } }

    /// كل العمليات منه وإليه: راتب + دخل + كل أنواع الصرف، الأحدث أولاً.
    var ledger: [Expense] {
        var rows = store.expenses
        if kindFilter == "الكل" || kindFilter == "دخل" {
            rows += store.salaries.map {
                Expense(id: "salary-row-\($0.id)", title: "الراتب", merchant: "إيداع راتب",
                        amount: $0.amount, currency: "SAR", date: $0.date,
                        category: "راتب", paymentMethod: "", source: "يدوي",
                        note: $0.note, userAdded: true, kind: "راتب", bank: "SAB")
            }
        }
        if kindFilter != "الكل" {
            rows = rows.filter {
                kindFilter == "دخل" ? $0.isIncome : $0.txnKind == kindFilter
            }
        }
        if bankFilter != "كل البنوك" {
            rows = rows.filter { $0.bankLabel == bankFilter }
        }
        if !query.isEmpty {
            rows = rows.filter {
                $0.bankLabel.localizedCaseInsensitiveContains(query) ||
                $0.title.localizedCaseInsensitiveContains(query) ||
                $0.merchant.localizedCaseInsensitiveContains(query) ||
                $0.txnKind.localizedCaseInsensitiveContains(query) ||
                $0.category.localizedCaseInsensitiveContains(query)
            }
        }
        return rows.sorted(by: Expense.newestFirst)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    salaryHero
                    quickActions
                    breakdownSection
                    if !alerts.isEmpty { alertsSection }
                    upcomingObligations
                    ledgerSection
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
            }
            .background(AmbientBackground())
            .navigationTitle("مصاريفي")
            .searchable(text: $query, prompt: "ابحث في كل عملياتك")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { Task { await store.syncIfNeeded(force: true) } } label: {
                        Image(systemName: "arrow.triangle.2.circlepath")
                    }
                    .accessibilityLabel("حدّث الآن")
                }
            }
            .refreshable { await store.syncIfNeeded(force: true) }
            .sheet(isPresented: $salarySheet) { SalaryEditView() }
            .sheet(item: Binding(get: { addingKind.map { KindBox(kind: $0) } },
                                 set: { addingKind = $0?.kind })) { box in
                ExpenseEditView(expense: nil, presetKind: box.kind)
            }
            .sheet(item: $editingTxn) { e in ExpenseEditView(expense: e) }
        }
    }

    // MARK: Salary hero — كم اتصرف من الراتب وكم باقي

    private var salaryHero: some View {
        FullBleedHero(colors: [Color(red: 0.00, green: 0.62, blue: 0.56),
                               Color(red: 0.05, green: 0.68, blue: 0.82),
                               Theme.violet]) {
            VStack(alignment: .leading, spacing: DS.s2) {
                if let salary = store.currentSalary {
                    let spent = store.spentInCycle
                    let remaining = store.remainingInCycle
                    let fraction = salary.amount > 0
                        ? min(1, spent / (salary.amount + store.otherIncomeInCycle)) : 0
                    HStack(alignment: .top, spacing: DS.s2) {
                        VStack(alignment: .leading, spacing: DS.s1) {
                            Label("الباقي من راتبك", systemImage: "banknote.fill")
                                .font(DS.caption.weight(.semibold))
                                .foregroundStyle(.white.opacity(0.85))
                                .symbolRenderingMode(.hierarchical)
                            // The one key number: first and biggest on screen.
                            Text(money(remaining))
                                .font(DS.hero)
                                .monospacedDigit().contentTransition(.numericText())
                                .lineLimit(1).minimumScaleFactor(0.7)
                                .foregroundStyle(remaining < 0
                                                 ? Color(red: 1.0, green: 0.78, blue: 0.72)
                                                 : .white)
                            Text("من راتب \(money(salary.amount)) · \(dayText(salary.date))")
                                .font(DS.caption).foregroundStyle(.white.opacity(0.85))
                                .monospacedDigit()
                        }
                        Spacer()
                        ZStack {
                            Circle().stroke(Color.white.opacity(0.25), lineWidth: 8)
                            Circle()
                                .trim(from: 0, to: max(0.02, fraction))
                                .stroke(fraction > 0.85 ? Theme.coral : Color.white,
                                        style: StrokeStyle(lineWidth: 8, lineCap: .round))
                                .rotationEffect(.degrees(-90))
                            VStack(spacing: DS.half) {
                                Text("\(Int((fraction * 100).rounded()))٪")
                                    .font(DS.body.weight(.bold)).monospacedDigit()
                                Text("انصرف").font(DS.caption)
                                    .foregroundStyle(.white.opacity(0.85))
                            }
                        }
                        .frame(width: 80, height: 80)
                        .accessibilityLabel("انصرف \(Int((fraction * 100).rounded())) بالمئة من الراتب")
                    }
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(Color.white.opacity(0.25))
                            Capsule().fill(Color.white)
                                .frame(width: geo.size.width * fraction)
                        }
                    }
                    .frame(height: 8)
                    // Layered glass details floating on the hero.
                    HStack(spacing: DS.s1) {
                        HeroGlassStat(title: "انصرف", value: money(spent))
                        HeroGlassStat(title: "دخل إضافي", value: money(store.otherIncomeInCycle))
                        HeroGlassStat(title: "باقي", value: money(remaining))
                    }
                    Button { salarySheet = true } label: {
                        Label("راتب جديد", systemImage: "plus.circle.fill")
                            .font(DS.caption.weight(.bold))
                            .padding(.horizontal, DS.s2)
                            .frame(minHeight: 44)
                            .background(Color.white.opacity(0.18), in: Capsule())
                            .overlay(Capsule().strokeBorder(.white.opacity(0.30),
                                                            lineWidth: 0.8))
                    }
                    .buttonStyle(.plain)
                } else {
                    Label("أدخل راتبك عشان تشوف كم انصرف وكم باقي",
                          systemImage: "banknote.fill")
                        .font(DS.title).symbolRenderingMode(.hierarchical)
                    Text("من يوم 24 يجيك تذكير كل شهر. انصرف من \(dayText(dayString(store.cycleStart))) حتى الآن \(money(store.spentInCycle)) في كل العمليات تحت.")
                        .font(DS.body).foregroundStyle(.white.opacity(0.9))
                    Button { salarySheet = true } label: {
                        Label("أدخل مبلغ الراتب", systemImage: "banknote.fill")
                    }
                    .buttonStyle(GlassPrimaryButtonStyle())
                }
                Divider().overlay(Color.white.opacity(0.25))
                HStack(spacing: DS.s1) {
                    Image(systemName: store.lastSync == nil ? "icloud.slash" : "checkmark.icloud.fill")
                        .foregroundStyle(store.lastSync == nil ? Color.orange : Color.green)
                    Text(store.syncState)
                        .font(DS.caption).foregroundStyle(.white.opacity(0.85)).lineLimit(2)
                }
            }
        }
        .animation(reduceMotion ? nil : .spring(response: 0.5, dampingFraction: 0.85),
                   value: store.spentInCycle)
    }

    // MARK: Quick add

    private var quickActions: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                quickButton("مصروف", "minus.circle.fill", Theme.coral) { addingKind = "صرف" }
                quickButton("دخل", "plus.circle.fill", .green) { addingKind = "دخل" }
                quickButton("سحب نقدي", "banknote.fill", .orange) { addingKind = "سحب نقدي" }
                quickButton("أونلاين", "cart.fill", Theme.violet) { addingKind = "مشتريات أونلاين" }
                quickButton("الراتب", "wallet.pass.fill", Theme.gold) { salarySheet = true }
            }
            .padding(.horizontal, 4)
        }
    }

    private func quickButton(_ title: String, _ icon: String, _ color: Color,
                             action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title3.weight(.semibold)).foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(LinearGradient(colors: [color.opacity(0.95), color.opacity(0.65)],
                                               startPoint: .topLeading, endPoint: .bottomTrailing),
                                in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .strokeBorder(.white.opacity(0.35), lineWidth: 0.7))
                Text(title).font(.caption.weight(.semibold)).foregroundStyle(.primary)
            }
            .frame(minWidth: 68, minHeight: 44)
        }
        .buttonStyle(.plain)
    }

    // MARK: Breakdown of this cycle

    private var breakdownSection: some View {
        let rows: [(String, String, Color, Double)] = [
            ("مشتريات", "bag.fill", Theme.coral, store.spentInCycle(kind: "مشتريات")),
            ("مشتريات أونلاين", "cart.fill", Theme.violet, store.spentInCycle(kind: "مشتريات أونلاين")),
            ("سحب نقدي", "banknote.fill", .orange, store.spentInCycle(kind: "سحب نقدي")),
            ("اشتراكات", "rectangle.stack.fill", Theme.gold, store.spentInCycle(kind: "اشتراك")),
            ("أقساط", "calendar.badge.clock", .indigo, store.spentInCycle(kind: "قسط")),
            ("صرف آخر", "tag.fill", .gray, store.spentInCycle(kind: "صرف")),
        ].filter { $0.3 > 0 }
        return VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "وين راح الراتب؟", icon: "chart.pie.fill")
            GlassCard {
                if rows.isEmpty {
                    Label("لا صرف مسجل في هذه الدورة بعد", systemImage: "chart.pie")
                        .font(.body).foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, minHeight: 44)
                } else {
                    VStack(spacing: 16) {
                        ForEach(rows, id: \.0) { row in
                            HStack(spacing: 8) {
                                Image(systemName: row.1)
                                    .font(.caption.weight(.bold)).foregroundStyle(.white)
                                    .frame(width: 34, height: 34)
                                    .background(row.2, in: RoundedRectangle(cornerRadius: 11, style: .continuous))
                                VStack(alignment: .leading, spacing: 4) {
                                    HStack {
                                        Text(row.0).font(.body.weight(.semibold))
                                        Spacer()
                                        Text(money(row.3))
                                            .font(.body.weight(.bold)).monospacedDigit()
                                        Text(store.spentInCycle > 0
                                             ? "\(Int((row.3 / store.spentInCycle * 100).rounded()))٪" : "")
                                            .font(.caption).foregroundStyle(.secondary)
                                            .frame(minWidth: 38, alignment: .leading)
                                    }
                                    GeometryReader { geo in
                                        ZStack(alignment: .leading) {
                                            Capsule().fill(Theme.ink.opacity(0.08))
                                            Capsule().fill(row.2)
                                                .frame(width: geo.size.width *
                                                       (store.spentInCycle > 0
                                                        ? row.3 / store.spentInCycle : 0))
                                        }
                                    }
                                    .frame(height: 7)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private var alertsSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "تنبيهات تحتاج انتباهك", icon: "bell.badge.fill")
            ForEach(alerts) { s in
                NavigationLink { DetailView(s: s) } label: {
                    GlassCard(tint: .red) {
                        HStack(spacing: 16) {
                            IconTile(s: s, size: 44)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(s.name).font(.body.weight(.semibold))
                                Text(s.note).font(.caption).foregroundStyle(.secondary)
                                    .lineLimit(3)
                            }
                            Spacer()
                            Image(systemName: "chevron.left")
                                .font(.caption.weight(.bold)).foregroundStyle(.tertiary)
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var upcomingObligations: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "جاي عليك", icon: "calendar.badge.clock")
            HStack(spacing: 16) {
                Button { withAnimation { tab = 1 } } label: {
                    GlassCard(padding: 16, tint: Theme.gold) {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("اشتراكات/شهر", systemImage: "rectangle.stack.fill")
                                .font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                            Text(money(store.monthlyTotal))
                                .font(.title3.weight(.bold)).monospacedDigit()
                            if let next = store.upcoming.first {
                                Text("\(next.name) · \(daysText(next) ?? "")")
                                    .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                            }
                        }
                    }
                }.buttonStyle(.plain)
                Button { withAnimation { tab = 3 } } label: {
                    GlassCard(padding: 16, tint: Theme.violet) {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("أقساط/شهر", systemImage: "calendar.badge.clock")
                                .font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                            Text(money(store.installmentsMonthlyTotal))
                                .font(.title3.weight(.bold)).monospacedDigit()
                            if let due = store.nextInstallment {
                                Text("\(due.platform) · \(due.nextDueText)")
                                    .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                            }
                        }
                    }
                }.buttonStyle(.plain)
            }
        }
    }

    // MARK: All transactions

    private var ledgerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                SectionHeader(title: "كل العمليات", icon: "list.bullet.rectangle.fill")
                Spacer()
                Text("\(ledger.count) عملية")
                    .font(.caption).foregroundStyle(.secondary)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(kinds, id: \.self) { k in
                        FilterChip(title: k, selected: kindFilter == k) {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                kindFilter = k
                            }
                        }
                    }
                }
                .padding(.horizontal, 4)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(title: "كل البنوك", icon: "building.columns.fill",
                               selected: bankFilter == "كل البنوك") { bankFilter = "كل البنوك" }
                    ForEach(Expense.banks, id: \.self) { b in
                        FilterChip(title: b, icon: "building.columns.fill",
                                   color: BankBadge.color(b),
                                   selected: bankFilter == b) { bankFilter = b }
                    }
                }
                .padding(.horizontal, 4)
            }
            if ledger.isEmpty {
                GlassCard {
                    ContentUnavailableView {
                        Label("لا عمليات هنا بعد", systemImage: "wallet.pass")
                    } description: {
                        Text("أضف أول عملية من الأزرار فوق، أو انتظر المزامنة اليومية من رسائل الشراء.")
                    }
                }
            } else {
                GlassCard(padding: 8) {
                    VStack(spacing: 0) {
                        ForEach(Array(ledger.enumerated()), id: \.element.id) { idx, e in
                            txnRow(e)
                            if idx < ledger.count - 1 {
                                Divider().overlay(Theme.ink.opacity(0.08))
                                    .padding(.leading, 64)
                            }
                        }
                    }
                }
            }
        }
    }

    private func txnRow(_ e: Expense) -> some View {
        let isSalary = e.txnKind == "راتب"
        return Button {
            if !isSalary { editingTxn = e }
        } label: {
            HStack(spacing: 16) {
                BrandTile(name: e.title + " " + e.merchant, size: 46,
                          fallbackSymbol: txnIcon(e.txnKind))
                VStack(alignment: .leading, spacing: 4) {
                    Text(e.title.isEmpty ? e.merchant : e.title)
                        .font(.body.weight(.semibold)).lineLimit(1)
                    Text([e.txnKind, e.merchant, dayText(e.date), e.paymentMethod]
                        .filter { !$0.isEmpty }.joined(separator: " · "))
                        .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                    HStack(spacing: 8) {
                        BankBadge(bank: e.bankLabel)
                        Label(isSalary ? "راتب مستلم"
                          : e.userAdded ? "أضفته بنفسك" : "من رسالة شراء",
                          systemImage: isSalary ? "banknote.fill"
                          : e.userAdded ? "pencil.circle.fill" : "envelope.fill")
                        .font(.caption)
                        .foregroundStyle(e.isIncome ? Color.green
                                         : e.userAdded ? Theme.violet : Theme.gold)
                    }
                }
                Spacer(minLength: 8)
                Text("\(e.isIncome ? "+" : "−")\(money(e.amount))")
                    .font(.body.weight(.bold)).monospacedDigit()
                    .foregroundStyle(e.isIncome ? Color.green : Theme.coral)
            }
            .padding(.horizontal, 8).padding(.vertical, 8)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .contextMenu {
            if !isSalary {
                Button { editingTxn = e } label: { Label("تعديل", systemImage: "pencil") }
                Button(role: .destructive) {
                    withAnimation { store.deleteExpense(e) }
                } label: { Label("حذف", systemImage: "trash") }
            }
        }
        .accessibilityElement(children: .combine)
    }

    private func txnIcon(_ kind: String) -> String {
        switch kind {
        case "راتب", "دخل": return "banknote.fill"
        case "سحب نقدي": return "banknote"
        case "مشتريات أونلاين": return "cart.fill"
        case "مشتريات": return "bag.fill"
        case "اشتراك": return "rectangle.stack.fill"
        case "قسط": return "calendar.badge.clock"
        default: return "tag.fill"
        }
    }
}

private struct KindBox: Identifiable {
    let kind: String
    var id: String { kind }
}

/// إدخال الراتب المستلم (يُطلب كل يوم 24).
struct SalaryEditView: View {
    @EnvironmentObject var store: Store
    @Environment(\.dismiss) private var dismiss
    @State private var amount = ""
    @State private var date = Date()
    @State private var note = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("الراتب المستلم") {
                    TextField("مبلغ الراتب بالريال", text: $amount)
                        .keyboardType(.decimalPad)
                        .font(.title3.weight(.bold))
                    DatePicker("تاريخ الاستلام", selection: $date,
                               displayedComponents: .date)
                    TextField("ملاحظة (اختياري)", text: $note)
                }
                Section {
                    Text("يُخصم من هذا المبلغ كل صرفك من تاريخ الاستلام: مشتريات وأونلاين وسحب نقدي واشتراكات وأقساط، ويظهر الباقي في الشاشة الرئيسية. التذكير يجيك كل يوم 24.")
                        .font(.caption).foregroundStyle(.secondary)
                }
                if !store.salaries.isEmpty {
                    Section("رواتب سابقة") {
                        ForEach(store.salaries) { s in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(money(s.amount))
                                        .font(.body.weight(.semibold)).monospacedDigit()
                                    Text(dayText(s.date))
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Button(role: .destructive) {
                                    store.deleteSalary(s)
                                } label: {
                                    Image(systemName: "trash")
                                }
                                .accessibilityLabel("حذف راتب \(dayText(s.date))")
                            }
                        }
                    }
                }
            }
            .navigationTitle("الراتب")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إلغاء") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("حفظ") {
                        let value = Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0
                        store.addSalary(amount: value, date: date, note: note)
                        dismiss()
                    }
                    .disabled((Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0) <= 0)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}


// MARK: - Subscriptions list

enum SortMode: String, CaseIterable, Identifiable {
    case renewal = "التجديد", price = "السعر", name = "الاسم"
    var id: String { rawValue }
    var icon: String {
        switch self {
        case .renewal: return "calendar"
        case .price: return "banknote"
        case .name: return "textformat.abc"
        }
    }
}

struct ListView: View {
    @EnvironmentObject var store: Store
    @State private var query = ""
    @State private var statusFilter: SubStatus?
    @State private var channelFilter: String?
    @State private var sort: SortMode = .renewal
    @State private var tableMode = false
    @State private var editing: Subscription?
    @State private var adding = false
    @State private var pendingDelete: Subscription?

    var channels: [String] {
        Array(Set(store.items.map(\.channel))).sorted()
    }

    var filtered: [Subscription] {
        var r = store.items
        if let f = statusFilter { r = r.filter { $0.status == f } }
        if let c = channelFilter { r = r.filter { $0.channel == c } }
        if !query.isEmpty {
            r = r.filter {
                $0.name.localizedCaseInsensitiveContains(query)
                    || $0.account.localizedCaseInsensitiveContains(query)
                    || $0.category.contains(query)
                    || $0.plan.localizedCaseInsensitiveContains(query)
            }
        }
        switch sort {
        case .price: return r.sorted { ($0.monthlyPrice ?? $0.price ?? 0) > ($1.monthlyPrice ?? $1.price ?? 0) }
        case .name: return r.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        case .renewal: return r.sorted { ($0.renewal ?? .distantFuture) < ($1.renewal ?? .distantFuture) }
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if filtered.isEmpty {
                    ContentUnavailableView {
                        Label(query.isEmpty ? "لا اشتراكات هنا" : "لا نتائج",
                              systemImage: query.isEmpty ? "rectangle.stack.badge.minus" : "magnifyingglass")
                    } description: {
                        Text(query.isEmpty
                             ? "جرّب فلتراً آخر، أو أضف اشتراكاً جديداً."
                             : "لا شيء يطابق «\(query)». جرّب كلمة أخرى.")
                    } actions: {
                        if query.isEmpty {
                            Button("إضافة اشتراك") { adding = true }
                                .buttonStyle(GlassButtonStyle())
                        } else {
                            Button("مسح البحث والفلاتر") {
                                query = ""; statusFilter = nil; channelFilter = nil
                            }
                            .buttonStyle(GlassButtonStyle())
                        }
                    }
                } else if tableMode {
                    tableList
                } else {
                    cardList
                }
            }
            .background(AmbientBackground())
            .navigationTitle("الاشتراكات")
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "ابحث بالاسم أو الحساب أو الفئة")
            .safeAreaInset(edge: .top) { filterBar }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        Picker("الترتيب", selection: $sort) {
                            ForEach(SortMode.allCases) {
                                Label($0.rawValue, systemImage: $0.icon).tag($0)
                            }
                        }
                        Divider()
                        Toggle(isOn: $tableMode) {
                            Label("عرض جدولي", systemImage: "tablecells")
                        }
                        Divider()
                        Menu {
                            Button("كل القنوات") { channelFilter = nil }
                            ForEach(channels, id: \.self) { c in
                                Button {
                                    channelFilter = c
                                } label: {
                                    if channelFilter == c { Label(c, systemImage: "checkmark") }
                                    else { Text(c) }
                                }
                            }
                        } label: { Label("قناة الفوترة", systemImage: "creditcard") }
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle.fill")
                    }
                    .accessibilityLabel("الترتيب وخيارات العرض")
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button { adding = true } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                    .accessibilityLabel("إضافة اشتراك")
                }
            }
            .sheet(isPresented: $adding) { EditView(s: nil) }
            .sheet(item: $editing) { s in EditView(s: s) }
            .confirmationDialog("حذف «\(pendingDelete?.name ?? "")»؟",
                                isPresented: Binding(get: { pendingDelete != nil },
                                                     set: { if !$0 { pendingDelete = nil } }),
                                titleVisibility: .visible) {
                Button("حذف", role: .destructive) {
                    if let s = pendingDelete { withAnimation { store.delete(s) } }
                    pendingDelete = nil
                }
                Button("إلغاء", role: .cancel) { pendingDelete = nil }
            } message: {
                Text("سيُحذف من جهازك فقط.")
            }
            .sensoryFeedback(.selection, trigger: statusFilter)
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "الكل", icon: "rectangle.stack.fill",
                           count: store.items.count, selected: statusFilter == nil) {
                    statusFilter = nil
                }
                ForEach(SubStatus.allCases) { st in
                    let n = store.items.filter { $0.status == st }.count
                    if n > 0 {
                        FilterChip(title: st.label, icon: st.icon, count: n,
                                   color: st.color, selected: statusFilter == st) {
                            statusFilter = statusFilter == st ? nil : st
                        }
                    }
                }
                if let c = channelFilter {
                    FilterChip(title: c, icon: "xmark", selected: true) { channelFilter = nil }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
        .background(.ultraThinMaterial)
        .overlay(alignment: .bottom) { Divider().overlay(Theme.ink.opacity(0.08)) }
    }

    private var cardList: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                resultCount
                ForEach(filtered) { s in
                    NavigationLink { DetailView(s: s) } label: {
                        GlassCard(padding: 16) { SubRow(s: s) }
                    }
                    .buttonStyle(.plain)
                    .contextMenu {
                        Button { editing = s } label: { Label("تعديل", systemImage: "pencil") }
                        Button(role: .destructive) { pendingDelete = s } label: {
                            Label("حذف", systemImage: "trash")
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 32)
        }
        .refreshable { await store.syncIfNeeded(force: true) }
    }

    private var tableList: some View {
        List {
            Section {
                ForEach(filtered) { s in
                    NavigationLink { DetailView(s: s) } label: { SubRow(s: s) }
                        .listRowBackground(Theme.glassFill.opacity(0.55))
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) { pendingDelete = s } label: {
                                Label("حذف", systemImage: "trash")
                            }
                            Button { editing = s } label: { Label("تعديل", systemImage: "pencil") }
                                .tint(.orange)
                        }
                }
            } header: {
                Text("\(filtered.count) عنصراً · ترتيب: \(sort.rawValue)")
            }
        }
        .scrollContentBackground(.hidden)
        .refreshable { await store.syncIfNeeded(force: true) }
    }

    private var resultCount: some View {
        HStack {
            Text("\(filtered.count) عنصراً")
                .font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            Spacer()
            Label(sort.rawValue, systemImage: sort.icon)
                .font(.caption).foregroundStyle(.secondary)
        }
        .padding(.top, 4)
    }
}

// MARK: - Detail

struct DetailView: View {
    let s: Subscription
    @EnvironmentObject var store: Store
    @Environment(\.dismiss) private var dismiss
    @State private var editing = false
    @State private var confirmDelete = false
    var current: Subscription { store.items.first { $0.id == s.id } ?? s }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                GlassCard(padding: 24, tint: current.status.color) {
                    VStack(spacing: 16) {
                        IconTile(s: current, size: 84)
                        Text(current.name).font(.title3.weight(.bold))
                            .multilineTextAlignment(.center)
                        Text(current.plan).font(.body).foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        StatusBadge(status: current.status)
                        if let p = current.price, p > 0 {
                            Text("\(money(p)) / \(current.cycle)")
                                .font(.title3.weight(.bold)).monospacedDigit()
                            if let m = current.monthlyPrice, current.cycle != "شهري" {
                                Text("يعادل \(money(m)) شهرياً")
                                    .font(.caption).foregroundStyle(.secondary).monospacedDigit()
                            }
                        }
                        if current.renewal != nil {
                            Label("\(dateText(current))\(daysText(current).map { " · \($0)" } ?? "")",
                                  systemImage: "calendar.badge.clock")
                                .font(.body.weight(.semibold))
                                .foregroundStyle(Theme.gold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                }

                GlassCard {
                    VStack(spacing: 0) {
                        infoRow("person.crop.circle.fill", "الحساب",
                                current.account.isEmpty ? "—" : current.account)
                        rowDivider
                        infoRow("creditcard.fill", "قناة الفوترة", current.channel)
                        rowDivider
                        infoRow("tag.fill", "الفئة", current.category)
                        rowDivider
                        infoRow("arrow.triangle.2.circlepath", "الدورة", current.cycle)
                        if !current.note.isEmpty {
                            rowDivider
                            infoRow("note.text", "ملاحظة", current.note)
                        }
                    }
                }

                Button { editing = true } label: {
                    Label("تعديل الاشتراك", systemImage: "pencil")
                }
                .buttonStyle(GlassPrimaryButtonStyle())

                Button(role: .destructive) { confirmDelete = true } label: {
                    Label("حذف الاشتراك", systemImage: "trash")
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .buttonStyle(GlassButtonStyle())
                .foregroundStyle(.red)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 32)
        }
        .background(AmbientBackground())
        .navigationTitle(current.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $editing) { EditView(s: current) }
        .confirmationDialog("حذف «\(current.name)»؟", isPresented: $confirmDelete,
                            titleVisibility: .visible) {
            Button("حذف", role: .destructive) { store.delete(current); dismiss() }
            Button("إلغاء", role: .cancel) {}
        } message: { Text("سيُحذف من جهازك فقط.") }
    }

    private var rowDivider: some View {
        Divider().overlay(Theme.ink.opacity(0.08)).padding(.leading, 48)
    }

    private func infoRow(_ icon: String, _ key: String, _ value: String) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.body).foregroundStyle(Theme.gold)
                .frame(width: 32, height: 32)
                .background(Theme.gold.opacity(0.14),
                            in: RoundedRectangle(cornerRadius: 9, style: .continuous))
                .accessibilityHidden(true)
            Text(key).foregroundStyle(.secondary)
            Spacer(minLength: 12)
            Text(value).multilineTextAlignment(.trailing)
                .textSelection(.enabled)
        }
        .padding(.vertical, 8)
        .frame(minHeight: 44)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Add / Edit

struct EditView: View {
    let s: Subscription?
    @EnvironmentObject var store: Store
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var account = ""
    @State private var plan = ""
    @State private var priceText = ""
    @State private var cycle = "شهري"
    @State private var status: SubStatus = .active
    @State private var renewal = Date()
    @State private var hasRenewal = false
    @State private var note = ""

    private let cycles = ["شهري", "سنوي", "أسبوعي", "مرة واحدة"]

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    field("الاسم", "rectangle.stack.fill", $name)
                    field("الحساب", "person.crop.circle.fill", $account)
                    field("الخطة", "list.bullet.rectangle.fill", $plan)
                } header: { Text("الخدمة") }

                Section {
                    HStack {
                        Label("السعر (ر.س)", systemImage: "banknote.fill")
                        Spacer()
                        TextField("0.00", text: $priceText)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: 120)
                    }
                    Picker(selection: $cycle) {
                        ForEach(cycles, id: \.self) { Text($0).tag($0) }
                    } label: { Label("الدورة", systemImage: "arrow.triangle.2.circlepath") }
                } header: { Text("السعر") }

                Section {
                    Picker(selection: $status) {
                        ForEach(SubStatus.allCases) {
                            Label($0.label, systemImage: $0.icon).tag($0)
                        }
                    } label: { Label("الحالة", systemImage: "checkmark.seal.fill") }
                    Toggle(isOn: $hasRenewal) {
                        Label("له تاريخ تجديد", systemImage: "calendar.badge.clock")
                    }
                    if hasRenewal {
                        DatePicker(selection: $renewal, displayedComponents: .date) {
                            Label("التجديد", systemImage: "calendar")
                        }
                    }
                } header: { Text("الحالة والتجديد") }

                Section {
                    TextField("ملاحظة", text: $note, axis: .vertical)
                        .lineLimit(2...5)
                } header: { Text("ملاحظة") }
            }
            .scrollContentBackground(.hidden)
            .background(AmbientBackground())
            .navigationTitle(s == nil ? "اشتراك جديد" : "تعديل الاشتراك")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إلغاء") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("حفظ") { save() }
                        .fontWeight(.bold)
                        .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .onAppear(perform: load)
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
    }

    private func field(_ title: String, _ icon: String, _ text: Binding<String>) -> some View {
        HStack {
            Label(title, systemImage: icon).foregroundStyle(.secondary)
            TextField(title, text: text).multilineTextAlignment(.leading)
        }
        .frame(minHeight: 44)
    }

    private func load() {
        guard let s else { return }
        name = s.name; account = s.account; plan = s.plan
        priceText = s.price.map { String($0) } ?? ""
        cycle = cycles.contains(s.cycle) ? s.cycle : "شهري"
        status = s.status; note = s.note
        if let r = s.renewal { renewal = r; hasRenewal = true }
    }

    private func save() {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"
        f.timeZone = TimeZone(identifier: "Asia/Riyadh")
        let item = Subscription(
            id: s?.id ?? UUID().uuidString,
            name: name.trimmingCharacters(in: .whitespaces),
            account: account, plan: plan,
            price: Double(priceText.replacingOccurrences(of: ",", with: ".")),
            currency: s?.currency ?? "SAR", cycle: cycle,
            status: status, renewalDate: hasRenewal ? f.string(from: renewal) : nil,
            channel: s?.channel ?? "يدوي", category: s?.category ?? "أخرى",
            note: note, userAdded: s?.userAdded ?? true)
        withAnimation { store.upsert(item) }
        dismiss()
    }
}

// MARK: - Calendar

struct CalendarView: View {
    @EnvironmentObject var store: Store
    @State private var month = Date()
    @State private var selectedDay: Date?

    private var cal: Calendar {
        var c = Calendar(identifier: .gregorian)
        c.locale = Locale(identifier: "ar_SA")
        c.firstWeekday = 7 // Saturday
        return c
    }

    private var days: [Date?] {
        guard let range = cal.range(of: .day, in: .month, for: month),
              let first = cal.date(from: cal.dateComponents([.year, .month], from: month))
        else { return [] }
        let lead = (cal.component(.weekday, from: first) - cal.firstWeekday + 7) % 7
        return Array(repeating: nil, count: lead)
            + range.compactMap { cal.date(byAdding: .day, value: $0 - 1, to: first) }
    }

    private func items(on day: Date) -> [Subscription] {
        store.items.filter { s in
            guard let r = s.renewal else { return false }
            return cal.isDate(r, inSameDayAs: day)
        }
    }

    private var monthItems: [Subscription] {
        store.items.filter { s in
            guard let r = s.renewal else { return false }
            return cal.isDate(r, equalTo: month, toGranularity: .month)
        }.sorted { ($0.renewal ?? .distantFuture) < ($1.renewal ?? .distantFuture) }
    }

    private var shownItems: [Subscription] {
        if let d = selectedDay { return items(on: d) }
        return monthItems
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    GlassCard {
                        VStack(spacing: 16) {
                            monthHeader
                            weekdayHeader
                            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 7),
                                      spacing: 8) {
                                ForEach(Array(days.enumerated()), id: \.offset) { _, day in
                                    if let day { dayCell(day) }
                                    else { Color.clear.frame(height: 48) }
                                }
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            SectionHeader(
                                title: selectedDay.map {
                                    "تجديدات " + $0.formatted(.dateTime.day().month(.wide))
                                } ?? "تجديدات هذا الشهر",
                                icon: "calendar.badge.clock")
                            Spacer()
                            if selectedDay != nil {
                                Button("الشهر كله") { selectedDay = nil }
                                    .font(.body.weight(.semibold))
                                    .frame(minHeight: 44)
                            }
                        }
                        if shownItems.isEmpty {
                            GlassCard {
                                Label(selectedDay == nil
                                      ? "لا تجديدات هذا الشهر"
                                      : "لا تجديدات في هذا اليوم",
                                      systemImage: "calendar.badge.checkmark")
                                    .font(.body).foregroundStyle(.secondary)
                                    .frame(maxWidth: .infinity, minHeight: 44)
                            }
                        } else {
                            ForEach(shownItems) { s in
                                NavigationLink { DetailView(s: s) } label: {
                                    GlassCard(padding: 16) { SubRow(s: s) }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
            }
            .background(AmbientBackground())
            .navigationTitle("تقويم التجديدات")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("اليوم") {
                        withAnimation { month = Date(); selectedDay = Date() }
                    }
                    .fontWeight(.semibold)
                }
            }
            .sensoryFeedback(.selection, trigger: selectedDay)
        }
    }

    private var monthHeader: some View {
        HStack {
            Button {
                withAnimation { month = cal.date(byAdding: .month, value: -1, to: month) ?? month }
            } label: {
                Image(systemName: "chevron.right.circle.fill").font(.title3)
            }
            .frame(width: 44, height: 44)
            .accessibilityLabel("الشهر السابق")
            Spacer()
            VStack(spacing: 4) {
                Text(month, format: .dateTime.month(.wide).year())
                    .font(DS.title)
                Text("\(monthItems.count) تجديداً · \(money(monthItems.compactMap(\.monthlyPrice).reduce(0, +)))")
                    .font(.caption).foregroundStyle(.secondary).monospacedDigit()
            }
            Spacer()
            Button {
                withAnimation { month = cal.date(byAdding: .month, value: 1, to: month) ?? month }
            } label: {
                Image(systemName: "chevron.left.circle.fill").font(.title3)
            }
            .frame(width: 44, height: 44)
            .accessibilityLabel("الشهر التالي")
        }
    }

    private var weekdayHeader: some View {
        let symbols = (0..<7).map { i -> String in
            let idx = (cal.firstWeekday - 1 + i) % 7
            return cal.veryShortWeekdaySymbols[idx]
        }
        return LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 7),
                         spacing: 8) {
            ForEach(Array(symbols.enumerated()), id: \.offset) { _, sym in
                Text(sym).font(.caption.weight(.bold)).foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
            }
        }
        .accessibilityHidden(true)
    }

    private func dayCell(_ day: Date) -> some View {
        let dayItems = items(on: day)
        let isToday = cal.isDateInToday(day)
        let isSelected = selectedDay.map { cal.isDate($0, inSameDayAs: day) } ?? false
        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                selectedDay = isSelected ? nil : day
            }
        } label: {
            VStack(spacing: 4) {
                Text("\(cal.component(.day, from: day))")
                    .font(.body.weight(isToday || isSelected ? .bold : .medium))
                    .monospacedDigit()
                    .foregroundStyle(isSelected ? .white : Theme.ink)
                HStack(spacing: 4) {
                    ForEach(Array(dayItems.prefix(3).enumerated()), id: \.offset) { _, s in
                        Circle().fill(isSelected ? Color.black.opacity(0.55) : s.status.color)
                            .frame(width: 5, height: 5)
                    }
                    if dayItems.isEmpty { Color.clear.frame(width: 5, height: 5) }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 48)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Theme.accentGradient)
                        .shadow(color: Theme.gold.opacity(0.45), radius: 10, y: 5)
                } else if isToday {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Theme.gold.opacity(0.16))
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(Theme.gold.opacity(0.65), lineWidth: 1.2))
                } else if !dayItems.isEmpty {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Theme.glassFill.opacity(0.55))
                }
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(day.formatted(.dateTime.day().month(.wide)) + (dayItems.isEmpty ? "" : "، \(dayItems.count) تجديد"))
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }
}

// MARK: - Stats

struct StatsView: View {
    @EnvironmentObject var store: Store

    private var statusCounts: [StatusStat] {
        SubStatus.allCases.compactMap { st in
            let n = store.items.filter { $0.status == st }.count
            return n > 0 ? StatusStat(status: st, count: n) : nil
        }
    }

    private var categoryCounts: [CategoryStat] {
        Dictionary(grouping: store.items, by: \.category)
            .map { CategoryStat(category: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
    }

    private var cancelledSavings: Double {
        store.items
            .filter { $0.status == .cancelled || $0.status == .expired }
            .compactMap(\.monthlyPrice).reduce(0, +)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    summaryCards
                    statusChart
                    topSpenders
                    categoryChart
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
            }
            .background(AmbientBackground())
            .navigationTitle("الإحصائيات")
        }
    }

    private var summaryCards: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                bigStat("الشهري المؤكد", money(store.monthlyTotal), "banknote.fill", Theme.gold)
                bigStat("السنوي", money(store.monthlyTotal * 12), "calendar", .blue)
            }
            HStack(spacing: 16) {
                bigStat("كل العناصر", "\(store.items.count)", "rectangle.stack.fill", .purple)
                bigStat("توفير الملغية شهرياً", money(cancelledSavings),
                        "leaf.fill", .green)
            }
        }
    }

    private func bigStat(_ title: String, _ value: String, _ icon: String, _ color: Color) -> some View {
        GlassCard(padding: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Label(title, systemImage: icon)
                    .font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                    .symbolRenderingMode(.hierarchical)
                Text(value)
                    .font(.title3.weight(.bold))
                    .monospacedDigit().lineLimit(1).minimumScaleFactor(0.75)
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var statusChart: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "التوزيع حسب الحالة", icon: "chart.pie.fill")
            GlassCard {
                HStack(spacing: 16) {
                    Chart(statusCounts) { stat in
                        SectorMark(angle: .value("العدد", stat.count),
                                   innerRadius: .ratio(0.62),
                                   angularInset: 2)
                            .cornerRadius(5)
                            .foregroundStyle(stat.status.color)
                    }
                    .frame(width: 132, height: 132)
                    .chartLegend(.hidden)
                    .accessibilityLabel("رسم دائري لتوزيع الاشتراكات حسب الحالة")
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(statusCounts) { stat in
                            HStack(spacing: 8) {
                                Circle().fill(stat.status.color).frame(width: 9, height: 9)
                                Text(stat.status.label).font(.caption)
                                Spacer()
                                Text("\(stat.count)").font(.caption.weight(.bold)).monospacedDigit()
                            }
                        }
                    }
                }
            }
        }
    }

    private var topSpenders: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "أغلى الاشتراكات النشطة", icon: "crown.fill")
            GlassCard {
                let top = store.activePaid.sorted {
                    ($0.monthlyPrice ?? 0) > ($1.monthlyPrice ?? 0)
                }
                if top.isEmpty {
                    Label("لا اشتراكات نشطة مدفوعة", systemImage: "crown")
                        .font(.body).foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, minHeight: 44)
                } else {
                    VStack(spacing: 16) {
                        ForEach(Array(top.enumerated()), id: \.element.id) { idx, s in
                            NavigationLink { DetailView(s: s) } label: {
                                VStack(spacing: 8) {
                                    HStack(spacing: 8) {
                                        Text("\(idx + 1)")
                                            .font(.caption.weight(.bold))
                                            .frame(width: 24, height: 24)
                                            .background(idx == 0 ? Theme.accentGradient
                                                        : LinearGradient(colors: [Theme.ink.opacity(0.14)],
                                                                         startPoint: .top, endPoint: .bottom),
                                                        in: Circle())
                                            .foregroundStyle(idx == 0
                                                             ? .white
                                                             : .primary)
                                        IconTile(s: s, size: 36)
                                        Text(s.name).font(.body.weight(.semibold))
                                            .lineLimit(1)
                                        Spacer()
                                        Text(money(s.monthlyPrice ?? 0))
                                            .font(.body.weight(.bold)).monospacedDigit()
                                    }
                                    ProgressView(value: s.monthlyPrice ?? 0,
                                                 total: max(top.first?.monthlyPrice ?? 1, 0.01))
                                        .tint(Theme.gold)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
    }

    private var categoryChart: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "حسب الفئة", icon: "tag.fill")
            GlassCard {
                Chart(categoryCounts) { stat in
                    BarMark(x: .value("العدد", stat.count), y: .value("الفئة", stat.category))
                        .cornerRadius(6)
                        .foregroundStyle(Theme.accentGradient)
                        .annotation(position: .trailing) {
                            Text("\(stat.count)").font(.caption.weight(.bold)).monospacedDigit()
                        }
                }
                .frame(height: CGFloat(max(categoryCounts.count, 1)) * 30 + 12)
                .chartXAxis(.hidden)
                .chartYAxis {
                    AxisMarks { _ in
                        AxisValueLabel().font(.caption)
                    }
                }
                .accessibilityLabel("رسم أعمدة لعدد الاشتراكات في كل فئة")
            }
        }
    }
}

// MARK: - Settings

struct SettingsView: View {
    @EnvironmentObject var store: Store
    @State private var showReset = false
    @State private var syncing = false
    @AppStorage(NotificationManager.enabledKey) private var notifEnabled = true
    @AppStorage(NotificationManager.renewalsKey) private var notifRenewals = true
    @AppStorage(NotificationManager.installmentsKey) private var notifInstallments = true
    @AppStorage(NotificationManager.salaryKey) private var notifSalary = true
    @AppStorage("appearanceMode") private var appearanceMode = "auto"
    @State private var salarySheet = false
    @State private var notifStatus = "…"


    var csv: String {
        var lines = ["الخدمة,الحساب,الخطة,السعر,العملة,الدورة,الحالة,التجديد,القناة,الفئة"]
        for s in store.items {
            lines.append([s.name, s.account, s.plan,
                          s.price.map { String($0) } ?? "", s.currency, s.cycle,
                          s.status.label, s.renewalDate ?? "", s.channel, s.category]
                .map { "\"\($0.replacingOccurrences(of: "\"", with: "\"\""))\"" }
                .joined(separator: ","))
        }
        return lines.joined(separator: "\n")
    }

    var summary: String {
        "مالي: اشتراكات \(money(store.monthlyTotal))/شهر، أقساط \(money(store.installmentsMonthlyTotal))/شهر (المتبقي \(money(store.installmentsRemainingTotal)))، مصاريف هذا الشهر \(money(store.expensesThisMonth))، اشتراكات نشطة \(store.items.filter { $0.status == .active }.count) من \(store.items.count)."
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    appearanceSection
                    syncSection
                    notificationsSection
                    exportSection
                    dataSection
                    aboutSection
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
            }
            .background(AmbientBackground())
            .navigationTitle("الإعدادات")
            .sheet(isPresented: $salarySheet) { SalaryEditView() }
            .confirmationDialog("استعادة البيانات الأصلية؟", isPresented: $showReset,
                                titleVisibility: .visible) {
                Button("استعادة", role: .destructive) {
                    withAnimation { store.resetToSeed() }
                }
                Button("إلغاء", role: .cancel) {}
            } message: {
                Text("ستعود بيانات 2026-12-28 وتضيع تعديلاتك اليدوية.")
            }
        }
    }

    private var appearanceSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "المظهر والراتب", icon: "circle.lefthalf.filled")
            GlassCard {
                VStack(alignment: .leading, spacing: 16) {
                    Picker("المظهر", selection: $appearanceMode) {
                        Label("تلقائي", systemImage: "circle.lefthalf.filled").tag("auto")
                        Label("نهاري", systemImage: "sun.max.fill").tag("light")
                        Label("ليلي", systemImage: "moon.fill").tag("dark")
                    }
                    .pickerStyle(.segmented)
                    Text("تلقائي يتبع وضع جوالك، أو اختر نهاري/ليلي ثابتاً.")
                        .font(.caption).foregroundStyle(.secondary)
                    Divider().overlay(Theme.ink.opacity(0.08))
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("الراتب").font(.body.weight(.semibold))
                            Text(store.currentSalary.map {
                                "\(money($0.amount)) · \(dayText($0.date)) · الباقي \(money(store.remainingInCycle))"
                            } ?? "لم تُدخل راتباً بعد — التذكير كل يوم 24")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Button { salarySheet = true } label: {
                            Label("إدخال", systemImage: "banknote.fill")
                        }
                        .buttonStyle(GlassButtonStyle())
                    }
                }
            }
        }
    }

    private var syncSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "المزامنة اليومية", icon: "arrow.triangle.2.circlepath.circle.fill")
            GlassCard {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 8) {
                        Image(systemName: store.lastSync == nil
                              ? "icloud.slash" : "checkmark.icloud.fill")
                            .font(.title3)
                            .foregroundStyle(store.lastSync == nil ? Color.orange : Color.green)
                            .symbolRenderingMode(.hierarchical)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(store.syncState).font(.body.weight(.semibold))
                            if let last = store.lastSync {
                                Text("آخر مزامنة: " + last.formatted(.dateTime.day().month().hour().minute()))
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                        }
                        Spacer()
                    }
                    Button {
                        syncing = true
                        Task {
                            await store.syncIfNeeded(force: true)
                            syncing = false
                        }
                    } label: {
                        if syncing {
                            HStack(spacing: 8) {
                                ProgressView().tint(.white)
                                Text("جارٍ التحديث…")
                            }
                        } else {
                            Label("حدّث الآن", systemImage: "arrow.triangle.2.circlepath")
                        }
                    }
                    .buttonStyle(GlassPrimaryButtonStyle())
                    .disabled(syncing)
                    Label("يتحدث التطبيق تلقائياً عند الفتح إذا مرّ يوم على آخر مزامنة. ملف المزامنة لا يحتوي إيميلاتك أو بيانات الدفع، وتعديلاتك اليدوية محفوظة على جهازك.",
                          systemImage: "lock.shield.fill")
                        .font(.caption).foregroundStyle(.secondary)
                }
            }
        }
    }

    private var notificationsSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "الإشعارات والودجت", icon: "bell.badge.fill")
            GlassCard {
                VStack(alignment: .leading, spacing: 16) {
                    Toggle("الإشعارات", isOn: $notifEnabled)
                        .font(.body.weight(.semibold))
                    Toggle("تذكير تجديد الاشتراكات", isOn: $notifRenewals)
                        .disabled(!notifEnabled)
                    Toggle("تذكير مواعيد الأقساط", isOn: $notifInstallments)
                        .disabled(!notifEnabled)
                    Toggle("تذكير الراتب يوم 24", isOn: $notifSalary)
                        .disabled(!notifEnabled)
                    Text("التذكير قبل الموعد بيوم وفي نفس اليوم 9 صباحاً، وتنبيه للدفع المتعثر. حالة الإذن: " + notifStatus)
                        .font(.caption).foregroundStyle(.secondary)
                    Button {
                        Task {
                            _ = await NotificationManager.requestPermission()
                            notifStatus = await NotificationManager.authorizationText()
                            NotificationManager.reschedule(items: store.items,
                                                           installments: store.installments,
                                                           salaries: store.salaries)
                        }
                    } label: {
                        Label("فعّل الإشعارات", systemImage: "bell.badge.fill")
                    }
                    .buttonStyle(GlassPrimaryButtonStyle())
                    Label("الودجت: اضغط مطولاً على الشاشة الرئيسية أو شاشة القفل ← تعديل ← إضافة ودجت ← «مالي». يعرض الإجمالي الشهري وأقرب تجديد وقسط.",
                          systemImage: "rectangle.on.rectangle.angled")
                        .font(.caption).foregroundStyle(.secondary)
                }
            }
        }
        .task { notifStatus = await NotificationManager.authorizationText() }
        .onChange(of: notifEnabled) { _, _ in
            NotificationManager.reschedule(items: store.items, installments: store.installments, salaries: store.salaries)
        }
        .onChange(of: notifRenewals) { _, _ in
            NotificationManager.reschedule(items: store.items, installments: store.installments, salaries: store.salaries)
        }
        .onChange(of: notifInstallments) { _, _ in
            NotificationManager.reschedule(items: store.items, installments: store.installments, salaries: store.salaries)
        }
        .onChange(of: notifSalary) { _, _ in
            NotificationManager.reschedule(items: store.items, installments: store.installments, salaries: store.salaries)
        }
    }

    private var exportSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "تصدير ومشاركة", icon: "square.and.arrow.up.circle.fill")
            GlassCard(padding: 8) {
                VStack(spacing: 0) {
                    ShareLink(item: csv) {
                        settingsRow("tablecells.fill", "مشاركة CSV",
                                    "جدول الاشتراكات (والمصاريف والأقساط في ملخص المشاركة)", .green)
                    }
                    Divider().overlay(Theme.ink.opacity(0.08)).padding(.leading, 64)
                    ShareLink(item: summary) {
                        settingsRow("text.bubble.fill", "مشاركة ملخص",
                                    "الإجمالي والعدادات", .blue)
                    }
                }
            }
        }
    }

    private var dataSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionHeader(title: "البيانات", icon: "externaldrive.fill")
            GlassCard(padding: 8) {
                VStack(spacing: 0) {
                    settingsRow("rectangle.stack.fill", "كل العناصر",
                                "\(store.items.count) اشتراكاً · \(store.expenses.count) مصروفاً · \(store.installments.count) خطة أقساط", .purple, chevron: false)
                    Divider().overlay(Theme.ink.opacity(0.08)).padding(.leading, 64)
                    Button(role: .destructive) { showReset = true } label: {
                        settingsRow("arrow.counterclockwise.circle.fill",
                                    "استعادة البيانات الأصلية",
                                    "بيانات 2026-12-28", .red)
                    }
                }
            }
        }
    }

    private var aboutSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 8) {
                Label("حول البرنامج", systemImage: "info.circle.fill")
                    .font(DS.title).symbolRenderingMode(.hierarchical)
                Text("برنامج مال مصعب — اشتراكات ومصاريف وأقساط في مكان واحد، Snapchat+ اشتراك واحد بدون تكرار. التعديلات اليدوية تُحفظ على جهازك، والمزامنة اليومية تجلب رسائل الشراء والأقساط الجديدة فقط.")
                    .font(.caption).foregroundStyle(.secondary)
                Label("Pearl Liquid Glass · Apple HIG · SF Symbols", systemImage: "sparkles")
                    .font(.caption).foregroundStyle(Theme.gold)
            }
        }
    }

    private func settingsRow(_ icon: String, _ title: String, _ subtitle: String,
                             _ color: Color, chevron: Bool = true) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.body.weight(.semibold)).foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(LinearGradient(colors: [color.opacity(0.95), color.opacity(0.65)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing),
                            in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .strokeBorder(.white.opacity(0.30), lineWidth: 0.7))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.body).foregroundStyle(.primary)
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            if chevron {
                Image(systemName: "chevron.left")
                    .font(.caption.weight(.bold)).foregroundStyle(.tertiary)
            }
        }
        .padding(.horizontal, 8)
        .frame(minHeight: 56)
        .contentShape(Rectangle())
    }
}


// MARK: - Stat value types

struct ChannelStat: Identifiable {
    var id: String { channel }
    let channel: String
    let list: [Subscription]
}

struct StatusStat: Identifiable {
    var id: String { status.rawValue }
    let status: SubStatus
    let count: Int
}

struct CategoryStat: Identifiable {
    var id: String { category }
    let category: String
    let count: Int
}
