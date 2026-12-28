import SwiftUI
import WidgetKit

struct MoneyEntry: TimelineEntry {
    var date: Date
    var snap: WidgetSnapshot
}

struct MoneyProvider: TimelineProvider {
    func placeholder(in context: Context) -> MoneyEntry {
        MoneyEntry(date: Date(), snap: .fallback)
    }

    func getSnapshot(in context: Context, completion: @escaping (MoneyEntry) -> Void) {
        Task {
            let snap = await WidgetData.current()
            completion(MoneyEntry(date: Date(), snap: snap))
        }
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MoneyEntry>) -> Void) {
        Task {
            let snap = await WidgetData.current()
            let now = Date()
            let next = Calendar.current.date(byAdding: .hour, value: 6, to: now) ?? now
            let entries = [MoneyEntry(date: now, snap: snap),
                           MoneyEntry(date: next, snap: snap)]
            completion(Timeline(entries: entries, policy: .after(next)))
        }
    }
}

private func sar(_ v: Double) -> String { String(format: "%.2f ر.س", v) }

private func daysText(_ days: Int?) -> String {
    guard let days else { return "" }
    if days < 0 { return "فات من \(-days) يوم" }
    if days == 0 { return "اليوم" }
    if days == 1 { return "بكرة" }
    return "بعد \(days) يوم"
}

struct MoneyWidgetView: View {
    var entry: MoneyEntry
    @Environment(\.widgetFamily) private var family

    private var snap: WidgetSnapshot { entry.snap }
    private var accent: Color { Color(red: 0.00, green: 0.62, blue: 0.56) }

    var body: some View {
        Group {
            switch family {
            case .accessoryCircular:
                ZStack {
                    AccessoryWidgetBackground()
                    VStack(spacing: 0) {
                        Image(systemName: "wallet.pass.fill").font(.caption2)
                        Text(String(format: "%.0f", snap.monthlyTotal + snap.installmentsMonthly))
                            .font(.headline).minimumScaleFactor(0.6)
                        Text("ر.س/شهر").font(.caption2)
                    }
                }
            case .accessoryInline:
                Text("مالي: \(sar(snap.monthlyTotal + snap.installmentsMonthly))/شهر · \(snap.nextName) \(daysText(snap.daysLeft(snap.nextDateValue)))")
            case .accessoryRectangular:
                VStack(alignment: .leading, spacing: 2) {
                    Label("مالي \(sar(snap.monthlyTotal + snap.installmentsMonthly))/شهر",
                          systemImage: "wallet.pass.fill")
                        .font(.headline).minimumScaleFactor(0.7)
                    Text("تجديد: \(snap.nextName) \(daysText(snap.daysLeft(snap.nextDateValue)))")
                        .font(.caption).lineLimit(1)
                    if !snap.nextInstallmentName.isEmpty {
                        Text("قسط: \(snap.nextInstallmentName) \(daysText(snap.daysLeft(snap.nextInstallmentDateValue)))")
                            .font(.caption).lineLimit(1)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            case .systemMedium:
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Label("مالي هذا الشهر", systemImage: "wallet.pass.fill")
                            .font(.subheadline.weight(.bold)).foregroundStyle(accent)
                        Spacer()
                        if snap.onHoldCount > 0 {
                            Label("دفع متعثر", systemImage: "exclamationmark.triangle.fill")
                                .font(.caption.weight(.bold)).foregroundStyle(.red)
                        }
                    }
                    HStack(alignment: .firstTextBaseline, spacing: 14) {
                        VStack(alignment: .leading, spacing: 0) {
                            Text(sar(snap.monthlyTotal)).font(.title3.weight(.bold))
                            Text("اشتراكات/شهر").font(.caption2).foregroundStyle(.secondary)
                        }
                        VStack(alignment: .leading, spacing: 0) {
                            Text(sar(snap.installmentsMonthly)).font(.title3.weight(.bold))
                            Text("أقساط/شهر").font(.caption2).foregroundStyle(.secondary)
                        }
                    }
                    Text("أقرب تجديد: \(snap.nextName) — \(daysText(snap.daysLeft(snap.nextDateValue)))")
                        .font(.caption).lineLimit(1)
                    if !snap.nextInstallmentName.isEmpty {
                        Text("أقرب قسط: \(snap.nextInstallmentName) \(sar(snap.nextInstallmentAmount)) — \(daysText(snap.daysLeft(snap.nextInstallmentDateValue)))")
                            .font(.caption).lineLimit(1)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            default: // systemSmall
                VStack(alignment: .leading, spacing: 4) {
                    Label("مالي", systemImage: "wallet.pass.fill")
                        .font(.caption.weight(.bold)).foregroundStyle(accent)
                    Text(sar(snap.monthlyTotal + snap.installmentsMonthly))
                        .font(.title2.weight(.bold)).minimumScaleFactor(0.7)
                    Text("اشتراكات وأقساط/شهر").font(.caption2).foregroundStyle(.secondary)
                    Spacer(minLength: 2)
                    Text(snap.nextName).font(.caption.weight(.semibold)).lineLimit(1)
                    Text(daysText(snap.daysLeft(snap.nextDateValue)))
                        .font(.caption2).foregroundStyle(.secondary)
                    if snap.onHoldCount > 0 {
                        Label("دفع متعثر", systemImage: "exclamationmark.triangle.fill")
                            .font(.caption2.weight(.bold)).foregroundStyle(.red)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .environment(\.locale, Locale(identifier: "ar_SA"))
        .containerBackground(for: .widget) {
            LinearGradient(colors: [Color(red: 0.93, green: 0.97, blue: 0.96),
                                    Color(red: 0.95, green: 0.93, blue: 1.00)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }
}

struct SubscriptionsWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "MosabMoneyWidget", provider: MoneyProvider()) { entry in
            MoneyWidgetView(entry: entry)
        }
        .configurationDisplayName("مالي")
        .description("إجمالي الاشتراكات والأقساط شهرياً وأقرب تجديد وقسط")
        .supportedFamilies([.systemSmall, .systemMedium,
                            .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

@main
struct SubscriptionsWidgetBundle: WidgetBundle {
    var body: some Widget {
        SubscriptionsWidget()
    }
}
