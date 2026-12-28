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
        Task { completion(MoneyEntry(date: Date(), snap: await WidgetData.current())) }
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<MoneyEntry>) -> Void) {
        Task {
            let snap = await WidgetData.current()
            let now = Date()
            let next = Calendar.current.date(byAdding: .hour, value: 6, to: now) ?? now
            completion(Timeline(entries: [MoneyEntry(date: now, snap: snap),
                                          MoneyEntry(date: next, snap: snap)],
                                policy: .after(next)))
        }
    }
}

// Pearl Liquid widget design: deep teal-pearl glass, mint->cyan->violet
// gradient ring/bar, coral only for alerts. Adapts to light/dark.
private enum W {
    static let mint = Color(red: 0.10, green: 0.85, blue: 0.68)
    static let teal = Color(red: 0.00, green: 0.62, blue: 0.56)
    static let cyan = Color(red: 0.05, green: 0.68, blue: 0.82)
    static let violet = Color(red: 0.48, green: 0.36, blue: 0.95)
    static let coral = Color(red: 1.00, green: 0.42, blue: 0.36)
    static let gradient = LinearGradient(colors: [mint, cyan, violet],
                                         startPoint: .topLeading, endPoint: .bottomTrailing)
}

private func sar(_ v: Double) -> String { String(format: "%.0f ر.س", v) }
private func sar2(_ v: Double) -> String { String(format: "%.2f ر.س", v) }

private func daysText(_ days: Int?) -> String {
    guard let days else { return "" }
    if days < 0 { return "فات من \(-days) يوم" }
    if days == 0 { return "اليوم" }
    if days == 1 { return "بكرة" }
    if days == 2 { return "بعد يومين" }
    return "بعد \(days) يوم"
}

struct MoneyWidgetView: View {
    var entry: MoneyEntry
    @Environment(\.widgetFamily) private var family
    @Environment(\.colorScheme) private var colorScheme

    private var snap: WidgetSnapshot { entry.snap }
    private var hasSalary: Bool { (snap.salaryAmount ?? 0) > 0 }
    private var spentFraction: Double {
        guard let salary = snap.salaryAmount, salary > 0,
              let spent = snap.spentSinceSalary else { return 0 }
        return min(1, spent / salary)
    }
    private var headline: Double {
        hasSalary ? (snap.remainingFromSalary ?? 0)
                  : snap.monthlyTotal + snap.installmentsMonthly
    }

    var body: some View {
        Group {
            switch family {
            case .accessoryCircular: circular
            case .accessoryInline:
                Text(hasSalary
                     ? "باقي من الراتب \(sar(headline)) · انصرف \(Int((spentFraction * 100).rounded()))٪"
                     : "مالي \(sar(headline))/شهر · \(snap.nextName) \(daysText(snap.daysLeft(snap.nextDateValue)))")
            case .accessoryRectangular: rectangular
            case .systemMedium: medium
            default: small
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .environment(\.locale, Locale(identifier: "ar_SA"))
        .containerBackground(for: .widget) { background }
    }

    private var background: some View {
        ZStack {
            LinearGradient(
                colors: colorScheme == .dark
                    ? [Color(red: 0.03, green: 0.10, blue: 0.12),
                       Color(red: 0.08, green: 0.07, blue: 0.20)]
                    : [Color(red: 0.90, green: 0.98, blue: 0.96),
                       Color(red: 0.93, green: 0.91, blue: 1.00)],
                startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle().fill(W.mint.opacity(colorScheme == .dark ? 0.35 : 0.45))
                .frame(width: 150, height: 150).blur(radius: 42)
                .offset(x: -70, y: -60)
            Circle().fill(W.violet.opacity(colorScheme == .dark ? 0.40 : 0.32))
                .frame(width: 150, height: 150).blur(radius: 46)
                .offset(x: 80, y: 70)
            Circle().fill(W.coral.opacity(0.18))
                .frame(width: 90, height: 90).blur(radius: 38)
                .offset(x: 60, y: -55)
        }
    }

    private var header: some View {
        HStack(spacing: 6) {
            Image(systemName: "wallet.pass.fill")
                .font(.caption.weight(.bold)).foregroundStyle(.white)
                .frame(width: 24, height: 24)
                .background(W.gradient, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            Text("مالي").font(.caption.weight(.bold))
            Spacer()
            if snap.onHoldCount > 0 {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.caption.weight(.bold)).foregroundStyle(W.coral)
                    .accessibilityLabel("دفع متعثر")
            }
        }
    }

    private func progressBar(height: CGFloat = 8) -> some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.primary.opacity(0.10))
                Capsule()
                    .fill(spentFraction > 0.85
                          ? AnyShapeStyle(W.coral) : AnyShapeStyle(W.gradient))
                    .frame(width: max(6, geo.size.width * spentFraction))
            }
        }
        .frame(height: height)
    }

    private var ring: some View {
        ZStack {
            Circle().stroke(Color.primary.opacity(0.12), lineWidth: 7)
            Circle()
                .trim(from: 0, to: max(0.03, spentFraction))
                .stroke(spentFraction > 0.85
                        ? AnyShapeStyle(W.coral) : AnyShapeStyle(W.gradient),
                        style: StrokeStyle(lineWidth: 7, lineCap: .round))
                .rotationEffect(.degrees(-90))
            VStack(spacing: 0) {
                Text("\(Int((spentFraction * 100).rounded()))٪")
                    .font(.caption.weight(.bold)).monospacedDigit()
                Text("انصرف").font(.system(size: 8)).foregroundStyle(.secondary)
            }
        }
        .frame(width: 58, height: 58)
    }

    private var small: some View {
        VStack(alignment: .leading, spacing: 5) {
            header
            Text(hasSalary ? "الباقي من راتبك" : "اشتراكات وأقساط/شهر")
                .font(.caption2).foregroundStyle(.secondary)
            Text(sar(headline))
                .font(.system(.title2, design: .rounded).weight(.bold))
                .monospacedDigit().minimumScaleFactor(0.65).lineLimit(1)
                .foregroundStyle(headline < 0 ? W.coral : .primary)
            if hasSalary {
                progressBar()
                Text("انصرف \(sar(snap.spentSinceSalary ?? 0)) من \(sar(snap.salaryAmount ?? 0))")
                    .font(.caption2).foregroundStyle(.secondary).lineLimit(1)
            } else {
                Text("أدخل راتبك في التطبيق").font(.caption2).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            nextLine(icon: "arrow.triangle.2.circlepath",
                     text: "\(snap.nextName) · \(daysText(snap.daysLeft(snap.nextDateValue)))")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private var medium: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                header
                Text(hasSalary ? "الباقي من راتبك" : "التزامك الشهري")
                    .font(.caption2).foregroundStyle(.secondary)
                Text(sar2(headline))
                    .font(.system(.title, design: .rounded).weight(.bold))
                    .monospacedDigit().minimumScaleFactor(0.6).lineLimit(1)
                    .foregroundStyle(headline < 0 ? W.coral : .primary)
                if hasSalary {
                    Text("انصرف \(sar(snap.spentSinceSalary ?? 0)) من راتب \(sar(snap.salaryAmount ?? 0))")
                        .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                    progressBar()
                }
                nextLine(icon: "arrow.triangle.2.circlepath",
                         text: "تجديد \(snap.nextName) \(sar(snap.nextAmount)) · \(daysText(snap.daysLeft(snap.nextDateValue)))")
                if !snap.nextInstallmentName.isEmpty {
                    nextLine(icon: "calendar.badge.clock",
                             text: "قسط \(snap.nextInstallmentName) \(sar(snap.nextInstallmentAmount)) · \(daysText(snap.daysLeft(snap.nextInstallmentDateValue)))")
                }
            }
            Spacer(minLength: 0)
            VStack(spacing: 8) {
                if hasSalary { ring }
                VStack(spacing: 2) {
                    Text(sar(snap.monthlyTotal))
                        .font(.caption.weight(.bold)).monospacedDigit()
                    Text("اشتراكات/شهر").font(.system(size: 8)).foregroundStyle(.secondary)
                    Text(sar(snap.installmentsMonthly))
                        .font(.caption.weight(.bold)).monospacedDigit()
                    Text("أقساط/شهر").font(.system(size: 8)).foregroundStyle(.secondary)
                }
                .padding(8)
                .background(Color.primary.opacity(0.06),
                            in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func nextLine(icon: String, text: String) -> some View {
        Label(text, systemImage: icon)
            .font(.caption).lineLimit(1)
            .symbolRenderingMode(.hierarchical)
            .foregroundStyle(.secondary)
    }

    private var circular: some View {
        ZStack {
            AccessoryWidgetBackground()
            if hasSalary {
                Gauge(value: spentFraction) {
                    Image(systemName: "wallet.pass.fill")
                } currentValueLabel: {
                    Text(sar(headline)).minimumScaleFactor(0.5)
                }
                .gaugeStyle(.accessoryCircular)
            } else {
                VStack(spacing: 0) {
                    Image(systemName: "wallet.pass.fill").font(.caption2)
                    Text(String(format: "%.0f", headline))
                        .font(.headline).minimumScaleFactor(0.6)
                    Text("ر.س/شهر").font(.caption2)
                }
            }
        }
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 2) {
            Label(hasSalary ? "باقي \(sar(headline)) من الراتب"
                            : "مالي \(sar(headline))/شهر",
                  systemImage: "wallet.pass.fill")
                .font(.headline).minimumScaleFactor(0.7).lineLimit(1)
            if hasSalary {
                Text("انصرف \(sar(snap.spentSinceSalary ?? 0)) · \(Int((spentFraction * 100).rounded()))٪")
                    .font(.caption).lineLimit(1)
            }
            Text("تجديد: \(snap.nextName) \(daysText(snap.daysLeft(snap.nextDateValue)))")
                .font(.caption).lineLimit(1)
            if !snap.nextInstallmentName.isEmpty {
                Text("قسط: \(snap.nextInstallmentName) \(daysText(snap.daysLeft(snap.nextInstallmentDateValue)))")
                    .font(.caption).lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct SubscriptionsWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "MosabMoneyWidget", provider: MoneyProvider()) { entry in
            MoneyWidgetView(entry: entry)
        }
        .configurationDisplayName("مالي")
        .description("الباقي من راتبك وكم انصرف، وأقرب تجديد وقسط")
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
