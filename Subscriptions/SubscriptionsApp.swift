import SwiftUI
import UIKit

@main
struct SubscriptionsApp: App {
    @StateObject private var store = Store()
    @AppStorage("appearanceMode") private var appearanceMode = "auto" // auto/light/dark
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .environment(\.layoutDirection, .rightToLeft)
                .environment(\.locale, Locale(identifier: "ar_SA"))
                .preferredColorScheme(appearanceMode == "dark" ? .dark
                                      : appearanceMode == "light" ? .light : nil)
        }
    }
}

// MARK: - Design tokens (Apple HIG: clarity, deference, depth; Liquid Glass look)

enum Theme {
    // Pearl Liquid direction (2026-12-28 redesign from scratch):
    // bright aqua-pearl ground, deep teal ink, mint -> cyan -> violet accent,
    // coral for attention. Token names kept for call-site stability:
    // `gold` is now the primary mint-teal accent, `navy/indigo` are light grounds.
    static let gold = Color(red: 0.00, green: 0.62, blue: 0.56)
    static let goldDeep = Color(red: 0.00, green: 0.45, blue: 0.48)
    static let coral = Color(red: 1.00, green: 0.42, blue: 0.36)
    static let violet = Color(red: 0.48, green: 0.36, blue: 0.95)
    /// Dynamic (light/dark) Pearl Liquid tokens.
    static func dyn(_ light: (Double, Double, Double),
                    _ dark: (Double, Double, Double)) -> Color {
        Color(uiColor: UIColor { trait in
            let c = trait.userInterfaceStyle == .dark ? dark : light
            return UIColor(red: c.0, green: c.1, blue: c.2, alpha: 1)
        })
    }
    static let ink = dyn((0.05, 0.16, 0.18), (0.90, 0.96, 0.95))
    static let navy = dyn((0.93, 0.97, 0.96), (0.03, 0.08, 0.10))
    static let indigo = dyn((0.95, 0.93, 1.00), (0.07, 0.06, 0.16))
    static let glassFill = dyn((1.0, 1.0, 1.0), (0.10, 0.16, 0.18))
    static let accentGradient = LinearGradient(
        colors: [Color(red: 0.10, green: 0.85, blue: 0.68),
                 Color(red: 0.05, green: 0.68, blue: 0.82),
                 Color(red: 0.48, green: 0.36, blue: 0.95)],
        startPoint: .topLeading, endPoint: .bottomTrailing)
    static let corner: CGFloat = 28
    static let cornerSmall: CGFloat = 18
}


// MARK: - Design system (6 UI principles, 2026-12-29)
// 1) Visual hierarchy: one hero number, biggest on screen. 2) 8-point grid.
// 3) Type scale cut to 4 steps. 4) Full-bleed hero. 5) Layered glass details.
// 6) Ambient light (see AmbientBackground glow + hero light orbs).
enum DS {
    /// 8-point grid (4 = half-step for tight label stacks only).
    static let half: CGFloat = 4
    static let s1: CGFloat = 8
    static let s2: CGFloat = 16
    static let s3: CGFloat = 24
    static let s4: CGFloat = 32
    /// 4-step type scale: hero / title / body / caption. Nothing else.
    static let hero = Font.system(size: 44, weight: .bold, design: .rounded)
    static let title = Font.title3.weight(.semibold)
    static let body = Font.body
    static let caption = Font.caption
}

/// Full-bleed hero: gradient runs edge-to-edge past the page gutter,
/// rounded only at the bottom, with soft ambient light orbs inside.
/// Content sits on top; detail stats float as layered glass (HeroGlassStat).
struct FullBleedHero<Content: View>: View {
    var colors: [Color]
    @ViewBuilder var content: Content
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    var body: some View {
        let shape = UnevenRoundedRectangle(bottomLeadingRadius: DS.s4,
                                           bottomTrailingRadius: DS.s4,
                                           style: .continuous)
        content
            .padding(.horizontal, DS.s3)
            .padding(.vertical, DS.s3)
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(.white)
            .background {
                ZStack {
                    LinearGradient(colors: colors,
                                   startPoint: .topLeading, endPoint: .bottomTrailing)
                    if !reduceTransparency {
                        // Ambient light: one warm key light, one cool fill.
                        Circle().fill(Color.white.opacity(0.35))
                            .frame(width: 280, height: 280).blur(radius: 70)
                            .offset(x: -120, y: -140)
                        Circle().fill(Theme.violet.opacity(0.45))
                            .frame(width: 240, height: 240).blur(radius: 80)
                            .offset(x: 150, y: 120)
                    }
                }
            }
            .clipShape(shape)
            .overlay(shape.strokeBorder(
                LinearGradient(colors: [.white.opacity(0.45), .clear],
                               startPoint: .top, endPoint: .bottom),
                lineWidth: 0.8))
            .shadow(color: (colors.first ?? Theme.gold).opacity(0.38),
                    radius: DS.s3, y: DS.s2)
            .padding(.horizontal, -DS.s2) // bleed past the 16pt page gutter
    }
}

/// Layered glass detail floating on the hero gradient.
struct HeroGlassStat: View {
    let title: String
    let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: DS.half) {
            Text(title).font(DS.caption).foregroundStyle(.white.opacity(0.85))
            Text(value).font(DS.body.weight(.bold)).monospacedDigit()
                .lineLimit(1).minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, DS.s2)
        .padding(.vertical, DS.s1)
        .background(Color.white.opacity(0.16),
                    in: RoundedRectangle(cornerRadius: DS.s2, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: DS.s2, style: .continuous)
            .strokeBorder(.white.opacity(0.28), lineWidth: 0.8))
        .shadow(color: .black.opacity(0.12), radius: DS.s1, y: DS.half)
        .accessibilityElement(children: .combine)
    }
}

/// Ambient backdrop the glass floats over: deep navy, soft colour orbs, subtle vignette.
/// Honours Reduce Transparency by flattening to a solid, higher-contrast ground.
struct AmbientBackground: View {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    var body: some View {
        ZStack {
            LinearGradient(colors: [Theme.navy, Theme.indigo, Theme.navy],
                           startPoint: .top, endPoint: .bottom)
            if !reduceTransparency {
                // Ambient key light washing down from the top of the screen.
                Ellipse().fill(Color(red: 0.45, green: 0.98, blue: 0.85).opacity(0.38))
                    .frame(width: 520, height: 340).blur(radius: 90)
                    .offset(y: -340)
                Circle().fill(Color(red: 0.35, green: 0.95, blue: 0.78).opacity(0.45))
                    .frame(width: 340, height: 340).blur(radius: 90)
                    .offset(x: -140, y: -320)
                Circle().fill(Theme.coral.opacity(0.30))
                    .frame(width: 380, height: 380).blur(radius: 100)
                    .offset(x: 160, y: -120)
                Circle().fill(Theme.violet.opacity(0.28))
                    .frame(width: 320, height: 320).blur(radius: 100)
                    .offset(x: -120, y: 360)
                // Gentle vignette so cards read as floating above the ground.
                LinearGradient(colors: [.clear, Theme.ink.opacity(0.07)],
                               startPoint: .center, endPoint: .bottom)
            }
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

/// Liquid Glass surface: native `glassEffect` on iOS 26+, layered material
/// fallback (specular top highlight, hairline rim, soft shadow) before that.
struct GlassCard<Content: View>: View {
    var padding: CGFloat = 16
    var tint: Color? = nil
    @ViewBuilder var content: Content
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: Theme.corner, style: .continuous)
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .modifier(GlassSurface(shape: shape, tint: tint,
                                   reduceTransparency: reduceTransparency,
                                   increasedContrast: contrast == .increased))
    }
}

struct GlassSurface<S: InsettableShape>: ViewModifier {
    let shape: S
    var tint: Color? = nil
    var reduceTransparency = false
    var increasedContrast = false

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *), !reduceTransparency {
            content
                .background(Color.white.opacity(tint == nil ? 0.52 : 0.62), in: shape)
                .glassEffect(.regular.tint((tint ?? .white).opacity(tint == nil ? 0.25 : 0.22)), in: shape)
                .overlay(shape.strokeBorder(
                    LinearGradient(colors: [.white.opacity(0.55), Theme.ink.opacity(0.10), .white.opacity(0.35)],
                                   startPoint: .top, endPoint: .bottom),
                    lineWidth: increasedContrast ? 1.4 : 0.8))
                .shadow(color: Theme.goldDeep.opacity(0.22), radius: 24, y: 16)
                .shadow(color: Theme.goldDeep.opacity(0.10), radius: 48, y: 24)
        } else {
            content
                .background {
                    shape.fill(reduceTransparency
                               ? AnyShapeStyle(Theme.glassFill.opacity(0.94))
                               : AnyShapeStyle(.ultraThinMaterial))
                    if let tint { shape.fill(tint.opacity(0.10)) }
                    // Specular highlight sweeping from the top edge.
                    shape.fill(LinearGradient(
                        colors: [.white.opacity(reduceTransparency ? 0.03 : 0.14), .clear],
                        startPoint: .top, endPoint: .center))
                }
                .overlay(shape.strokeBorder(
                    LinearGradient(colors: [.white.opacity(0.55),
                                            Theme.ink.opacity(increasedContrast ? 0.28 : 0.10),
                                            .white.opacity(0.35)],
                                   startPoint: .top, endPoint: .bottom),
                    lineWidth: increasedContrast ? 1.4 : 0.8))
                .shadow(color: Theme.goldDeep.opacity(0.16), radius: 24, y: 16)
                .shadow(color: Theme.goldDeep.opacity(0.08), radius: 48, y: 24)
        }
    }
}

extension View {
    func glass<S: InsettableShape>(in shape: S, tint: Color? = nil) -> some View {
        modifier(GlassSurface(shape: shape, tint: tint))
    }
}

/// Primary call-to-action: gold glass capsule, 50pt tall, clear pressed state.
struct GlassPrimaryButtonStyle: ButtonStyle {
    var tint: Color = Theme.gold
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(DS.title)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(Theme.accentGradient, in: Capsule())
            .overlay(Capsule().strokeBorder(
                LinearGradient(colors: [.white.opacity(0.7), .white.opacity(0.15)],
                               startPoint: .top, endPoint: .bottom), lineWidth: 0.8))
            .shadow(color: tint.opacity(configuration.isPressed ? 0.15 : 0.40),
                    radius: configuration.isPressed ? 6 : 16, y: 8)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(response: 0.28, dampingFraction: 0.8), value: configuration.isPressed)
    }
}

/// Secondary glass capsule button (44pt minimum touch target).
struct GlassButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .foregroundStyle(.primary)
            .frame(minHeight: 44)
            .padding(.horizontal, 16)
            .glass(in: Capsule())
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(.spring(response: 0.28, dampingFraction: 0.8), value: configuration.isPressed)
    }
}

/// Selectable filter chip with count, spring selection, 44pt target.
struct FilterChip: View {
    let title: String
    var icon: String? = nil
    var count: Int? = nil
    var color: Color = Theme.gold
    let selected: Bool
    let action: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon { Image(systemName: icon).font(.caption.weight(.bold)) }
                Text(title).font(.body.weight(selected ? .bold : .medium))
                if let count {
                    Text("\(count)")
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 8).padding(.vertical, 4)
                        .background(selected ? Color.white.opacity(0.28) : Theme.ink.opacity(0.08),
                                    in: Capsule())
                }
            }
            .foregroundStyle(selected ? .white : Theme.ink)
            .frame(minHeight: 44)
            .padding(.horizontal, 16)
            .background {
                if selected {
                    Capsule().fill(Theme.accentGradient)
                        .overlay(Capsule().strokeBorder(.white.opacity(0.55), lineWidth: 0.8))
                        .shadow(color: color.opacity(0.45), radius: 12, y: 6)
                } else {
                    Capsule().fill(Theme.glassFill.opacity(0.62))
                        .overlay(Capsule().strokeBorder(Theme.ink.opacity(0.18), lineWidth: 0.8))
                }
            }
        }
        .buttonStyle(.plain)
        .animation(reduceMotion ? nil : .spring(response: 0.32, dampingFraction: 0.82), value: selected)
        .accessibilityAddTraits(selected ? [.isSelected] : [])
    }
}

// MARK: - Service identity (SF Symbols)

enum ServiceIcon {
    static func symbol(for s: Subscription) -> String {
        let n = s.name.lowercased()
        switch true {
        case n.contains("youtube"): return "play.rectangle.fill"
        case n.contains("netflix"): return "film.fill"
        case n.contains("snapchat"): return "camera.fill"
        case n.contains("icloud"): return "icloud.fill"
        case n.contains("gmail"), n.contains("google one"), n.contains("google ai"): return "envelope.fill"
        case n.contains("chatgpt"), n.contains("Muse"), n.contains("vid"): return "sparkles"
        case n.contains("canva"), n.contains("adobe"): return "paintpalette.fill"
        case n.contains("shopify"), n.contains("gumroad"), n.contains("amazon"): return "bag.fill"
        case n.contains("github"), n.contains("replit"), n.contains("codemagic"), n.contains("apple developer"), n.contains("python"): return "chevron.left.forwardslash.chevron.right"
        case n.contains("music"), n.contains("spotify"), n.contains("beatron"): return "music.note"
        case n.contains("linkedin"): return "briefcase.fill"
        case n.contains("whatsapp"), n.contains("2chat"), n.contains("openbubbles"): return "message.fill"
        case n.contains("instagram"): return "camera.aperture"
        case n.contains("authenticator"), n.contains("qustodio"), n.contains("flashget"), n.contains("find my kids"): return "lock.shield.fill"
        case n.contains("family"): return "person.2.fill"
        case n.contains("wheelz"), n.contains("alfursan"): return "airplane"
        case n.contains("framed"): return "photo.fill"
        case n.contains("food"), n.contains("ميزان"): return "fork.knife"
        case n.contains("fits"): return "tshirt.fill"
        case n.contains("package"): return "shippingbox.fill"
        case n.contains("widget"): return "square.grid.2x2.fill"
        case n.contains("meta"): return "megaphone.fill"
        case n.contains("sideshift"), n.contains("roll"): return "arrow.triangle.2.circlepath"
        default:
            switch s.category {
            case "تخزين": return "externaldrive.fill"
            case "ترفيه": return "play.tv.fill"
            case "موسيقى": return "music.note"
            case "تصميم": return "paintpalette.fill"
            case "برمجة": return "chevron.left.forwardslash.chevron.right"
            case "ذكاء اصطناعي": return "sparkles"
            case "تواصل": return "message.fill"
            case "تجارة": return "bag.fill"
            case "أمان": return "lock.shield.fill"
            case "عائلة": return "person.2.fill"
            case "صحة": return "heart.fill"
            case "سفر": return "airplane"
            case "سيارات": return "car.fill"
            case "تصوير": return "camera.fill"
            case "عمل": return "briefcase.fill"
            default: return "creditcard.fill"
            }
        }
    }

    static func gradient(for s: Subscription) -> LinearGradient {
        let palettes: [[Color]] = [
            [Color(red: 0.98, green: 0.35, blue: 0.30), Color(red: 0.75, green: 0.10, blue: 0.25)],
            [Color(red: 1.0, green: 0.80, blue: 0.25), Color(red: 0.95, green: 0.55, blue: 0.10)],
            [Color(red: 0.30, green: 0.75, blue: 1.0), Color(red: 0.10, green: 0.35, blue: 0.95)],
            [Color(red: 0.65, green: 0.45, blue: 1.0), Color(red: 0.40, green: 0.20, blue: 0.90)],
            [Color(red: 0.25, green: 0.90, blue: 0.65), Color(red: 0.05, green: 0.60, blue: 0.45)],
            [Color(red: 1.0, green: 0.50, blue: 0.75), Color(red: 0.85, green: 0.20, blue: 0.55)],
            [Color(red: 0.35, green: 0.85, blue: 0.95), Color(red: 0.10, green: 0.55, blue: 0.85)],
            [Theme.gold, Theme.goldDeep],
        ]
        let idx = abs(s.name.unicodeScalars.reduce(0) { $0 + Int($1.value) }) % palettes.count
        return LinearGradient(colors: palettes[idx], startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}

/// Company logo tile (real brand mark, drawn locally in BrandLogos.swift).
struct IconTile: View {
    let s: Subscription
    var size: CGFloat = 48
    var body: some View { BrandTile(name: s.name, size: size) }
}

struct StatusBadge: View {
    let status: SubStatus
    var body: some View {
        Label(status.label, systemImage: status.icon)
            .font(.caption.weight(.bold))
            .labelStyle(.titleAndIcon)
            .padding(.horizontal, 8).padding(.vertical, 4)
            .background(status.color.opacity(0.18), in: Capsule())
            .overlay(Capsule().strokeBorder(status.color.opacity(0.45), lineWidth: 0.7))
            .foregroundStyle(status.color)
            .accessibilityLabel("الحالة: \(status.label)")
    }
}

extension SubStatus {
    var icon: String {
        switch self {
        case .active: return "checkmark.circle.fill"
        case .onHold: return "exclamationmark.triangle.fill"
        case .free: return "gift.fill"
        case .trial: return "hourglass"
        case .cancelled: return "xmark.circle.fill"
        case .expired: return "clock.badge.xmark.fill"
        case .unknown: return "questionmark.circle.fill"
        }
    }
}

// MARK: - Formatting helpers

func money(_ v: Double) -> String { String(format: "%.2f ر.س", v) }

func dateText(_ s: Subscription) -> String {
    guard let d = s.renewal else { return "—" }
    let f = DateFormatter(); f.locale = Locale(identifier: "ar_SA"); f.dateStyle = .medium
    return f.string(from: d)
}

func daysText(_ s: Subscription) -> String? {
    guard let d = s.daysLeft else { return nil }
    switch d {
    case 0: return "اليوم"
    case 1: return "غداً"
    case 2: return "بعد يومين"
    case 3...10: return "بعد \(d) أيام"
    case let x where x > 10: return "بعد \(x) يوماً"
    case -1: return "أمس"
    case -2: return "قبل يومين"
    case let x where x >= -10: return "قبل \(-x) أيام"
    default: return "قبل \(-d) يوماً"
    }
}

/// Subscription row used in lists, home timeline and calendar.
struct SubRow: View {
    let s: Subscription
    var body: some View {
        HStack(spacing: 16) {
            IconTile(s: s)
            VStack(alignment: .leading, spacing: 4) {
                Text(s.name).font(.body.weight(.semibold)).lineLimit(1)
                Text(s.plan.isEmpty ? s.category : s.plan)
                    .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                if s.renewal != nil {
                    Label("\(dateText(s))\(daysText(s).map { " · \($0)" } ?? "")",
                          systemImage: "calendar")
                        .font(.caption)
                        .foregroundStyle((s.daysLeft ?? 99) <= 3 && s.status == .active
                                         ? Color.orange : .secondary)
                        .lineLimit(1)
                }
            }
            Spacer(minLength: 8)
            VStack(alignment: .trailing, spacing: 8) {
                if let p = s.price, p > 0 {
                    Text(money(p)).font(.body.weight(.bold))
                        .monospacedDigit()
                    Text("/ \(s.cycle)").font(.caption).foregroundStyle(.secondary)
                }
                StatusBadge(status: s.status)
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }
}

/// Section header with SF Symbol and optional trailing action.
struct SectionHeader: View {
    let title: String
    let icon: String
    var body: some View {
        Label(title, systemImage: icon)
            .font(DS.title)
            .foregroundStyle(.primary)
            .symbolRenderingMode(.hierarchical)
            .accessibilityAddTraits(.isHeader)
    }
}

// MARK: - Root

struct ContentView: View {
    @EnvironmentObject var store: Store
    @State private var tab = 0
    var body: some View {
        TabView(selection: $tab) {
            HomeView(tab: $tab)
                .tabItem { Label("الرئيسية", systemImage: "house.fill") }.tag(0)
            ListView()
                .tabItem { Label("الاشتراكات", systemImage: "rectangle.stack.fill") }.tag(1)
                .badge(store.items.filter { $0.status == .onHold }.count)
            ExpensesView()
                .tabItem { Label("المصاريف", systemImage: "wallet.pass.fill") }.tag(2)
            InstallmentsView()
                .tabItem { Label("الأقساط", systemImage: "calendar.badge.clock") }.tag(3)
                .badge(store.installments.filter { $0.status == .overdue }.count)
            MoreView()
                .tabItem { Label("المزيد", systemImage: "ellipsis.circle.fill") }.tag(4)
        }
        .tint(Theme.gold)
    }
}
