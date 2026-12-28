import Foundation
@preconcurrency import UserNotifications

/// Local notifications: renewal & installment reminders (day before + day of,
/// 9:00 Asia/Riyadh device time) and an on-hold payment alert.
/// Rescheduling is idempotent: all our pending requests are replaced each time.
enum NotificationManager {
    static let enabledKey = "notifEnabled"
    static let renewalsKey = "notifRenewals"
    static let installmentsKey = "notifInstallments"
    static let salaryKey = "notifSalary"

    static var enabled: Bool {
        UserDefaults.standard.object(forKey: enabledKey) as? Bool ?? true
    }
    static var renewalsOn: Bool {
        UserDefaults.standard.object(forKey: renewalsKey) as? Bool ?? true
    }
    static var installmentsOn: Bool {
        UserDefaults.standard.object(forKey: installmentsKey) as? Bool ?? true
    }
    static var salaryOn: Bool {
        UserDefaults.standard.object(forKey: salaryKey) as? Bool ?? true
    }

    static func requestPermission() async -> Bool {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return true
        case .notDetermined:
            return (try? await center.requestAuthorization(options: [.alert, .badge, .sound])) ?? false
        default:
            return false
        }
    }

    static func authorizationText() async -> String {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral: return "مفعّلة"
        case .denied: return "مرفوضة — فعّلها من إعدادات iPhone ← الإشعارات"
        default: return "لم تُطلب بعد"
        }
    }

    @MainActor
    static func reschedule(items: [Subscription], installments: [InstallmentPlan], salaries: [SalaryEntry] = []) {
        let center = UNUserNotificationCenter.current()
        center.getPendingNotificationRequests { pending in
            let ours = pending.map(\.identifier).filter { $0.hasPrefix("mosab-money-") }
            UNUserNotificationCenter.current()
                .removePendingNotificationRequests(withIdentifiers: ours)
            guard enabled else { return }
            Task {
                guard await requestPermission() else { return }
                schedule(items: items, installments: installments, salaries: salaries)
            }
        }
    }

    private static func schedule(items: [Subscription], installments: [InstallmentPlan], salaries: [SalaryEntry]) {
        let center = UNUserNotificationCenter.current()
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())

        func add(id: String, title: String, body: String, on day: Date) {
            guard let fire = cal.date(bySettingHour: 9, minute: 0, second: 0, of: day),
                  fire > Date() else { return }
            let content = UNMutableNotificationContent()
            content.title = title
            content.body = body
            content.sound = .default
            let comps = cal.dateComponents([.year, .month, .day, .hour, .minute], from: fire)
            let trigger = UNCalendarNotificationTrigger(dateMatching: comps, repeats: false)
            center.add(UNNotificationRequest(identifier: id, content: content, trigger: trigger))
        }

        if renewalsOn {
            for s in items where (s.status == .active || s.status == .onHold) {
                guard let renewal = s.renewal, cal.startOfDay(for: renewal) >= today else { continue }
                let priceText = s.monthlyPrice.map { money($0) } ?? ""
                if let before = cal.date(byAdding: .day, value: -1, to: renewal) {
                    add(id: "mosab-money-sub-\(s.id)-before",
                        title: "تجديد بكرة: \(s.name)",
                        body: "\(priceText) — يتجدد \(dayText(s.renewalDate))",
                        on: before)
                }
                add(id: "mosab-money-sub-\(s.id)-day",
                    title: "اليوم تجديد: \(s.name)",
                    body: priceText.isEmpty ? "موعد التجديد اليوم" : "\(priceText) تُخصم اليوم",
                    on: renewal)
            }
            // On-hold payments: one alert tomorrow 9:00 until fixed.
            let held = items.filter { $0.status == .onHold }
            if !held.isEmpty, let tomorrow = cal.date(byAdding: .day, value: 1, to: today) {
                add(id: "mosab-money-onhold",
                    title: "دفع متعثر ⚠️",
                    body: held.map(\.name).joined(separator: "، ") + " — حدّث وسيلة الدفع",
                    on: tomorrow)
            }
        }

        if installmentsOn {
            for p in installments where (p.status == .active || p.status == .overdue) {
                guard let due = p.nextDue, cal.startOfDay(for: due) >= today else { continue }
                let amount = money(p.installmentAmount)
                if let before = cal.date(byAdding: .day, value: -1, to: due) {
                    add(id: "mosab-money-inst-\(p.id)-before",
                        title: "قسط بكرة: \(p.platform)",
                        body: "\(amount) — \(p.merchant)، باقي \(p.remainingPayments) دفعات",
                        on: before)
                }
                add(id: "mosab-money-inst-\(p.id)-day",
                    title: "اليوم قسط: \(p.platform)",
                    body: "\(amount) — \(p.merchant)",
                    on: due)
            }
        }
        // Salary: reminder every 24th at 9:00 to enter the received salary.
        // Skips a month whose salary is already entered; schedules 12 months ahead.
        if salaryOn {
            let entered = Set(salaries.compactMap { entry -> String? in
                guard let d = entry.dateValue else { return nil }
                let c = cal.dateComponents([.year, .month], from: d)
                return "\(c.year ?? 0)-\(c.month ?? 0)"
            })
            var comps = cal.dateComponents([.year, .month], from: today)
            comps.day = 24
            var cursor = cal.date(from: comps) ?? today
            if cal.startOfDay(for: cursor) < today {
                cursor = cal.date(byAdding: .month, value: 1, to: cursor) ?? cursor
            }
            for offset in 0..<12 {
                guard let day = cal.date(byAdding: .month, value: offset, to: cursor) else { continue }
                let c = cal.dateComponents([.year, .month], from: day)
                if entered.contains("\(c.year ?? 0)-\(c.month ?? 0)") { continue }
                add(id: "mosab-money-salary-\(c.year ?? 0)-\(c.month ?? 0)",
                    title: "يوم الراتب 💰",
                    body: "أدخل مبلغ الراتب اللي استلمته عشان يخصم منه الصرف ويظهر الباقي",
                    on: day)
            }
        }

    }
}
