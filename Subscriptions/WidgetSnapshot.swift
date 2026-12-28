import Foundation
import WidgetKit

/// Snapshot shared between the app and the widget extension.
/// Primary channel: App Group UserDefaults (group.com.mosab.subscriptions).
/// Fallback (e.g. signing strips the App Group entitlement): the widget
/// fetches the public, stripped data.json itself and computes the same numbers.
struct WidgetSnapshot: Codable {
    var monthlyTotal: Double
    var installmentsMonthly: Double
    var nextName: String
    var nextDate: String        // yyyy-MM-dd, "" if none
    var nextAmount: Double
    var nextInstallmentName: String
    var nextInstallmentDate: String
    var nextInstallmentAmount: Double
    var onHoldCount: Int
    var updatedAt: String
    // Salary cycle (local only; nil when salary not entered / remote fallback)
    var salaryAmount: Double? = nil
    var spentSinceSalary: Double? = nil
    var remainingFromSalary: Double? = nil

    static let fallback = WidgetSnapshot(
        monthlyTotal: 130.45, installmentsMonthly: 786.55,
        nextName: "افتح التطبيق للتحديث", nextDate: "", nextAmount: 0,
        nextInstallmentName: "", nextInstallmentDate: "", nextInstallmentAmount: 0,
        onHoldCount: 1, updatedAt: "2026-12-28")

    var nextDateValue: Date? { Self.parse(nextDate) }
    var nextInstallmentDateValue: Date? { Self.parse(nextInstallmentDate) }
    static func parse(_ s: String) -> Date? {
        guard !s.isEmpty else { return nil }
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"
        f.timeZone = TimeZone(identifier: "Asia/Riyadh")
        return f.date(from: s)
    }
    func daysLeft(_ d: Date?) -> Int? {
        guard let d else { return nil }
        return Calendar.current.dateComponents(
            [.day], from: Calendar.current.startOfDay(for: Date()),
            to: Calendar.current.startOfDay(for: d)).day
    }
}

enum WidgetData {
    static let appGroup = "group.com.mosab.subscriptions"
    static let key = "widgetSnapshot"

    static func save(_ snap: WidgetSnapshot) {
        if let data = try? JSONEncoder().encode(snap) {
            UserDefaults(suiteName: appGroup)?.set(data, forKey: key)
            UserDefaults.standard.set(data, forKey: key)
        }
        WidgetCenter.shared.reloadAllTimelines()
    }

    static func loadLocal() -> WidgetSnapshot? {
        for defaults in [UserDefaults(suiteName: appGroup), UserDefaults.standard] {
            if let data = defaults?.data(forKey: key),
               let snap = try? JSONDecoder().decode(WidgetSnapshot.self, from: data) {
                return snap
            }
        }
        return nil
    }

    // MARK: Remote fallback (public data.json, no emails / payment details)

    private struct RemotePayload: Codable {
        struct Item: Codable {
            var name: String; var price: Double?; var currency: String
            var cycle: String; var status: String; var renewalDate: String?
        }
        struct Installment: Codable {
            var platform: String; var merchant: String
            var installmentAmount: Double; var currency: String
            var nextDueDate: String?; var status: String
        }
        var updatedAt: String
        var items: [Item]
        var installments: [Installment]?
    }

    static func fetchRemote() async -> WidgetSnapshot? {
        guard let url = URL(string: "https://raw.githubusercontent.com/workadds11-source/subscriptions-ios/main/data.json") else { return nil }
        var req = URLRequest(url: url)
        req.cachePolicy = .reloadIgnoringLocalCacheData
        req.timeoutInterval = 15
        guard let (data, resp) = try? await URLSession.shared.data(for: req),
              (resp as? HTTPURLResponse)?.statusCode == 200,
              let payload = try? JSONDecoder().decode(RemotePayload.self, from: data)
        else { return nil }

        func monthly(_ i: RemotePayload.Item) -> Double? {
            guard let p = i.price, i.currency == "SAR", i.status == "active" else { return nil }
            if i.cycle == "سنوي" { return p / 12 }
            if i.cycle == "أسبوعي" { return p * 52 / 12 }
            return p
        }
        let total = payload.items.compactMap(monthly).reduce(0, +)
        let upcoming = payload.items
            .filter { ($0.status == "active" || $0.status == "onHold") && $0.renewalDate != nil }
            .sorted { ($0.renewalDate ?? "") < ($1.renewalDate ?? "") }
        let plans = (payload.installments ?? [])
            .filter { ($0.status == "active" || $0.status == "overdue") && $0.currency == "SAR" }
        let nextPlan = plans.filter { $0.nextDueDate != nil }
            .sorted { ($0.nextDueDate ?? "") < ($1.nextDueDate ?? "") }.first
        return WidgetSnapshot(
            monthlyTotal: total,
            installmentsMonthly: plans.map(\.installmentAmount).reduce(0, +),
            nextName: upcoming.first?.name ?? "لا تجديد قريب",
            nextDate: upcoming.first?.renewalDate ?? "",
            nextAmount: upcoming.first.flatMap(monthly) ?? 0,
            nextInstallmentName: nextPlan.map { "\($0.platform) · \($0.merchant)" } ?? "",
            nextInstallmentDate: nextPlan?.nextDueDate ?? "",
            nextInstallmentAmount: nextPlan?.installmentAmount ?? 0,
            onHoldCount: payload.items.filter { $0.status == "onHold" }.count,
            updatedAt: payload.updatedAt)
    }

    /// Best available snapshot: App Group (freshest, includes manual edits),
    /// then remote data.json, then the embedded fallback.
    static func current() async -> WidgetSnapshot {
        if let local = loadLocal() { return local }
        if let remote = await fetchRemote() { return remote }
        return .fallback
    }
}
