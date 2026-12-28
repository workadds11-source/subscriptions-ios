import SwiftUI

// MARK: - Brand logos (drawn locally, vector only, no runtime downloads)
//
// Every company/service gets its own recognisable logo tile, drawn with
// SwiftUI shapes in the brand's colours — nothing is fetched at runtime.
// Unknown names fall back to a clean monogram tile (or a category symbol
// when the caller supplies one), never to a generic emoji.

struct BrandTile: View {
    let name: String
    var size: CGFloat = 48
    var fallbackSymbol: String? = nil

    var body: some View {
        let spec = Brand.spec(for: name, fallbackSymbol: fallbackSymbol)
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.30, style: .continuous)
                .fill(LinearGradient(colors: spec.background,
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
            RoundedRectangle(cornerRadius: size * 0.30, style: .continuous)
                .fill(LinearGradient(colors: [.white.opacity(0.28), .clear],
                                     startPoint: .top, endPoint: .center))
            BrandGlyphView(glyph: spec.glyph, size: size)
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.30, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: size * 0.30, style: .continuous)
            .strokeBorder(Color.black.opacity(0.08), lineWidth: 0.8))
        .shadow(color: spec.background.last?.opacity(0.35) ?? .black.opacity(0.2),
                radius: 8, y: 5)
        .accessibilityHidden(true)
    }
}

enum BrandGlyph {
    case word(String, Color, CGFloat)          // wordmark text, colour, size factor
    case letter(String, Color, CGFloat)        // single monogram letter
    case symbol(String, Color)                 // SF Symbol that matches the brand mark
    case youtube, netflix, ghost, googleG, gmailM, instagram, whatsapp
    case spotify, amazon, meta, python, shopifyBag, chatGPTKnot, githubCat
    case claudeSpark, onlyFans, xbox, noonWord, tamaraWord, tabbyWord
}

struct BrandSpec {
    var background: [Color]
    var glyph: BrandGlyph
}

enum Brand {
    private static func c(_ r: Double, _ g: Double, _ b: Double) -> Color {
        Color(red: r, green: g, blue: b)
    }

    static func spec(for rawName: String, fallbackSymbol: String? = nil) -> BrandSpec {
        let n = rawName.lowercased()
        func has(_ keys: String...) -> Bool { keys.contains { n.contains($0) } }

        switch true {
        case has("youtube"):
            return .init(background: [.white, c(0.96, 0.96, 0.97)], glyph: .youtube)
        case has("netflix"):
            return .init(background: [c(0.08, 0.08, 0.09), .black], glyph: .netflix)
        case has("snapchat"):
            return .init(background: [c(1.0, 0.98, 0.0), c(1.0, 0.92, 0.0)], glyph: .ghost)
        case has("icloud"):
            return .init(background: [c(0.35, 0.78, 1.0), c(0.10, 0.45, 0.98)],
                         glyph: .symbol("icloud.fill", .white))
        case has("apple music"):
            return .init(background: [c(0.98, 0.36, 0.47), c(0.95, 0.18, 0.32)],
                         glyph: .symbol("music.note", .white))
        case has("apple"):
            return .init(background: [.white, c(0.93, 0.93, 0.95)],
                         glyph: .symbol("apple.logo", .black))
        case has("gmail"):
            return .init(background: [.white, c(0.97, 0.97, 0.98)], glyph: .gmailM)
        case has("google"):
            return .init(background: [.white, c(0.97, 0.97, 0.98)], glyph: .googleG)
        case has("chatgpt", "openai"):
            return .init(background: [c(0.06, 0.45, 0.38), c(0.04, 0.36, 0.31)], glyph: .chatGPTKnot)
        case has("claude", "anthropic"):
            return .init(background: [c(0.98, 0.96, 0.92), c(0.95, 0.92, 0.86)], glyph: .claudeSpark)
        case has("canva"):
            return .init(background: [c(0.48, 0.22, 0.95), c(0.0, 0.78, 0.85)],
                         glyph: .letter("C", .white, 0.62))
        case has("vidiq"):
            return .init(background: [c(0.92, 0.12, 0.20), c(0.75, 0.05, 0.14)],
                         glyph: .word("vidIQ", .white, 0.30))
        case has("shopify"):
            return .init(background: [c(0.58, 0.75, 0.28), c(0.38, 0.58, 0.16)], glyph: .shopifyBag)
        case has("github"):
            return .init(background: [c(0.14, 0.16, 0.20), .black], glyph: .githubCat)
        case has("instagram", "meta one"):
            return .init(background: [c(0.55, 0.20, 0.85), c(0.95, 0.25, 0.45), c(0.98, 0.65, 0.20)],
                         glyph: .instagram)
        case has("whatsapp"):
            return .init(background: [c(0.15, 0.85, 0.42), c(0.07, 0.65, 0.32)], glyph: .whatsapp)
        case has("spotify"):
            return .init(background: [c(0.10, 0.10, 0.10), .black], glyph: .spotify)
        case has("amazon"):
            return .init(background: [.white, c(0.96, 0.97, 0.98)], glyph: .amazon)
        case has("meta"):
            return .init(background: [.white, c(0.95, 0.97, 1.0)], glyph: .meta)
        case has("linkedin"):
            return .init(background: [c(0.04, 0.42, 0.72), c(0.02, 0.32, 0.60)],
                         glyph: .word("in", .white, 0.52))
        case has("adobe"):
            return .init(background: [c(0.16, 0.05, 0.05), .black],
                         glyph: .letter("A", c(0.98, 0.12, 0.10), 0.66))
        case has("python"):
            return .init(background: [.white, c(0.95, 0.97, 1.0)], glyph: .python)
        case has("replit"):
            return .init(background: [c(0.06, 0.08, 0.14), .black],
                         glyph: .letter("R", c(0.96, 0.38, 0.13), 0.60))
        case has("codemagic"):
            return .init(background: [c(0.05, 0.16, 0.38), c(0.03, 0.10, 0.28)],
                         glyph: .letter("C", c(0.20, 0.85, 0.95), 0.60))
        case has("gumroad"):
            return .init(background: [c(1.0, 0.55, 0.75), c(0.95, 0.38, 0.60)],
                         glyph: .letter("G", .black, 0.60))
        case has("onlyfans"):
            return .init(background: [c(0.0, 0.68, 0.94), c(0.0, 0.52, 0.82)], glyph: .onlyFans)
        case has("tamara", "تمارا"):
            return .init(background: [c(0.55, 0.25, 0.95), c(0.95, 0.35, 0.55), c(0.98, 0.62, 0.25)],
                         glyph: .tamaraWord)
        case has("tabby", "تابي"):
            return .init(background: [c(0.24, 1.0, 0.75), c(0.10, 0.92, 0.62)], glyph: .tabbyWord)
        case has("noon", "نون"):
            return .init(background: [c(0.99, 0.93, 0.05), c(0.96, 0.87, 0.0)], glyph: .noonWord)
        case has("تسهيل", "tasheel", "بسيطة", "basita"):
            return .init(background: [c(0.05, 0.35, 0.85), c(0.02, 0.22, 0.65)],
                         glyph: .word("بسيطة", .white, 0.34))
        case has("uber"):
            return .init(background: [.black, c(0.10, 0.10, 0.10)],
                         glyph: .word("Uber", .white, 0.34))
        case has("xbox", "gta", "grand theft"):
            return .init(background: [.white, c(0.95, 0.97, 0.95)], glyph: .xbox)
        case has("zyros"):
            return .init(background: [.black, c(0.12, 0.12, 0.12)],
                         glyph: .word("ZYROS", .white, 0.26))
        case has("rasees", "رسيس"):
            return .init(background: [c(0.24, 0.16, 0.10), c(0.14, 0.09, 0.05)],
                         glyph: .word("رسيس", c(0.85, 0.70, 0.42), 0.36))
        case has("ok shop", "أوكي"):
            return .init(background: [c(0.98, 0.45, 0.05), c(0.92, 0.32, 0.02)],
                         glyph: .word("OK", .white, 0.44))
        case has("بيجر", "pager"):
            return .init(background: [c(0.16, 0.13, 0.05), .black],
                         glyph: .symbol("crown.fill", c(0.95, 0.78, 0.25)))
        case has("thesify"):
            return .init(background: [c(0.35, 0.25, 0.90), c(0.22, 0.14, 0.70)],
                         glyph: .letter("t", .white, 0.62))
        case has("alfursan", "الفرسان", "saudia"):
            return .init(background: [c(0.0, 0.42, 0.30), c(0.0, 0.30, 0.22)],
                         glyph: .symbol("airplane", c(0.85, 0.70, 0.42)))
        case has("wheelz"):
            return .init(background: [c(0.05, 0.55, 0.95), c(0.02, 0.38, 0.80)],
                         glyph: .letter("W", .white, 0.54))
        case has("familywall"):
            return .init(background: [c(0.98, 0.55, 0.20), c(0.95, 0.40, 0.10)],
                         glyph: .symbol("house.fill", .white))
        case has("qustodio"):
            return .init(background: [c(0.10, 0.55, 0.90), c(0.05, 0.40, 0.78)],
                         glyph: .symbol("shield.fill", .white))
        case has("authenticator"):
            return .init(background: [c(0.10, 0.45, 0.95), c(0.05, 0.32, 0.85)],
                         glyph: .symbol("checkmark.shield.fill", .white))
        case has("2chat"):
            return .init(background: [c(0.10, 0.75, 0.45), c(0.05, 0.58, 0.35)],
                         glyph: .symbol("message.fill", .white))
        case has("openbubbles"):
            return .init(background: [c(0.20, 0.65, 1.0), c(0.10, 0.45, 0.92)],
                         glyph: .symbol("bubble.left.fill", .white))
        case has("find my kids", "flashget"):
            return .init(background: [c(0.98, 0.45, 0.65), c(0.92, 0.28, 0.50)],
                         glyph: .symbol("mappin.circle.fill", .white))
        case has("framed"):
            return .init(background: [c(0.14, 0.14, 0.16), .black],
                         glyph: .symbol("camera.fill", .white))
        case has("ميزان", "smart food"):
            return .init(background: [c(0.10, 0.65, 0.40), c(0.05, 0.50, 0.30)],
                         glyph: .word("ميزان", .white, 0.36))
        case has("fits"):
            return .init(background: [c(0.95, 0.45, 0.70), c(0.88, 0.30, 0.58)],
                         glyph: .symbol("tshirt.fill", .white))
        case has("package", "delivery"):
            return .init(background: [c(0.98, 0.62, 0.15), c(0.92, 0.48, 0.05)],
                         glyph: .symbol("shippingbox.fill", .white))
        case has("beatron"):
            return .init(background: [c(0.45, 0.20, 0.90), c(0.30, 0.10, 0.72)],
                         glyph: .symbol("music.note", .white))
        case has("widget"):
            return .init(background: [.black, c(0.14, 0.14, 0.16)],
                         glyph: .word("00", .white, 0.42))
        case has("roll", "amplify"):
            return .init(background: [c(0.10, 0.10, 0.12), .black],
                         glyph: .letter("R", .white, 0.58))
        case has("sideshift"):
            return .init(background: [c(0.10, 0.70, 0.85), c(0.05, 0.52, 0.72)],
                         glyph: .letter("S", .white, 0.58))
        case has("كفالة", "جمعية"):
            return .init(background: [c(0.15, 0.70, 0.45), c(0.08, 0.55, 0.35)],
                         glyph: .symbol("heart.fill", .white))
        case has("salla", "سلة"):
            return .init(background: [c(0.0, 0.72, 0.65), c(0.0, 0.55, 0.50)],
                         glyph: .symbol("bag.fill", .white))
        case has("stripe", "link"):
            return .init(background: [c(0.40, 0.35, 0.95), c(0.28, 0.22, 0.85)],
                         glyph: .letter("S", .white, 0.58))
        default:
            if let fallbackSymbol {
                return .init(background: [Theme.gold, Theme.goldDeep],
                             glyph: .symbol(fallbackSymbol, .white))
            }
            let initial = String(rawName.trimmingCharacters(in: .whitespaces).prefix(1)).uppercased()
            let palettes: [[Color]] = [
                [c(0.98, 0.45, 0.40), c(0.85, 0.25, 0.35)],
                [c(0.25, 0.70, 1.0), c(0.10, 0.42, 0.92)],
                [c(0.55, 0.40, 0.98), c(0.38, 0.22, 0.88)],
                [c(0.15, 0.82, 0.60), c(0.05, 0.60, 0.45)],
                [c(0.98, 0.62, 0.20), c(0.92, 0.45, 0.05)],
            ]
            let idx = abs(rawName.unicodeScalars.reduce(0) { $0 + Int($1.value) }) % palettes.count
            return .init(background: palettes[idx],
                         glyph: .letter(initial.isEmpty ? "؟" : initial, .white, 0.52))
        }
    }
}

// MARK: - Glyph drawing

struct BrandGlyphView: View {
    let glyph: BrandGlyph
    let size: CGFloat

    var body: some View {
        switch glyph {
        case .word(let text, let color, let factor):
            Text(text)
                .font(.system(size: size * factor, weight: .heavy, design: .rounded))
                .foregroundStyle(color)
                .lineLimit(1).minimumScaleFactor(0.6)
                .padding(.horizontal, size * 0.06)
        case .letter(let text, let color, let factor):
            Text(text)
                .font(.system(size: size * factor, weight: .heavy, design: .rounded))
                .foregroundStyle(color)
        case .symbol(let name, let color):
            Image(systemName: name)
                .font(.system(size: size * 0.46, weight: .semibold))
                .foregroundStyle(color)
        case .youtube: youtube
        case .netflix: netflix
        case .ghost: ghost
        case .googleG: googleG
        case .gmailM: gmailM
        case .instagram: instagram
        case .whatsapp: whatsapp
        case .spotify: spotify
        case .amazon: amazon
        case .meta: meta
        case .python: python
        case .shopifyBag: shopifyBag
        case .chatGPTKnot: chatGPTKnot
        case .githubCat: githubCat
        case .claudeSpark: claudeSpark
        case .onlyFans: onlyFans
        case .xbox: xbox
        case .noonWord:
            Text("noon").font(.system(size: size * 0.34, weight: .heavy, design: .rounded))
                .foregroundStyle(.black).lineLimit(1).minimumScaleFactor(0.6)
        case .tamaraWord:
            Text("tamara").font(.system(size: size * 0.30, weight: .heavy, design: .rounded))
                .foregroundStyle(.white).lineLimit(1).minimumScaleFactor(0.6)
                .padding(.horizontal, size * 0.05)
        case .tabbyWord:
            Text("tabby").font(.system(size: size * 0.34, weight: .heavy, design: .rounded))
                .foregroundStyle(.black).lineLimit(1).minimumScaleFactor(0.6)
        }
    }

    private var youtube: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                .fill(Color(red: 1.0, green: 0.0, blue: 0.05))
                .frame(width: size * 0.72, height: size * 0.52)
            Path { p in
                p.move(to: CGPoint(x: -size * 0.09, y: -size * 0.13))
                p.addLine(to: CGPoint(x: size * 0.15, y: 0))
                p.addLine(to: CGPoint(x: -size * 0.09, y: size * 0.13))
                p.closeSubpath()
            }
            .fill(.white)
            .offset(x: size * 0.02)
        }
    }

    private var netflix: some View {
        Text("N")
            .font(.system(size: size * 0.72, weight: .heavy, design: .default))
            .foregroundStyle(Color(red: 0.90, green: 0.04, blue: 0.10))
            .scaleEffect(x: 0.78, y: 1.05)
    }

    private var ghost: some View {
        GhostShape()
            .fill(.white)
            .overlay(GhostShape().stroke(Color.black, lineWidth: size * 0.035))
            .frame(width: size * 0.58, height: size * 0.66)
    }

    private var googleG: some View {
        let lw = size * 0.14
        let d = size * 0.62
        return ZStack {
            Circle().trim(from: 0.55, to: 0.92)
                .stroke(Color(red: 0.92, green: 0.26, blue: 0.21),
                        style: StrokeStyle(lineWidth: lw, lineCap: .butt))
            Circle().trim(from: 0.30, to: 0.55)
                .stroke(Color(red: 0.98, green: 0.74, blue: 0.02),
                        style: StrokeStyle(lineWidth: lw, lineCap: .butt))
            Circle().trim(from: 0.08, to: 0.30)
                .stroke(Color(red: 0.20, green: 0.66, blue: 0.33),
                        style: StrokeStyle(lineWidth: lw, lineCap: .butt))
            Circle().trim(from: 0.92, to: 1.0)
                .stroke(Color(red: 0.26, green: 0.52, blue: 0.96),
                        style: StrokeStyle(lineWidth: lw, lineCap: .butt))
            Rectangle()
                .fill(Color(red: 0.26, green: 0.52, blue: 0.96))
                .frame(width: d * 0.52, height: lw)
                .offset(x: d * 0.24)
        }
        .frame(width: d, height: d)
    }

    private var gmailM: some View {
        let w = size * 0.66, h = size * 0.50, lw = size * 0.13
        return ZStack {
            // Left stem (blue), right stem (green), roof halves (red / yellow).
            Path { p in
                p.move(to: CGPoint(x: -w / 2, y: h / 2))
                p.addLine(to: CGPoint(x: -w / 2, y: -h / 2))
            }.stroke(Color(red: 0.26, green: 0.52, blue: 0.96),
                     style: StrokeStyle(lineWidth: lw, lineCap: .round))
            Path { p in
                p.move(to: CGPoint(x: w / 2, y: h / 2))
                p.addLine(to: CGPoint(x: w / 2, y: -h / 2))
            }.stroke(Color(red: 0.20, green: 0.66, blue: 0.33),
                     style: StrokeStyle(lineWidth: lw, lineCap: .round))
            Path { p in
                p.move(to: CGPoint(x: -w / 2, y: -h / 2))
                p.addLine(to: CGPoint(x: 0, y: h * 0.08))
            }.stroke(Color(red: 0.92, green: 0.26, blue: 0.21),
                     style: StrokeStyle(lineWidth: lw, lineCap: .round))
            Path { p in
                p.move(to: CGPoint(x: w / 2, y: -h / 2))
                p.addLine(to: CGPoint(x: 0, y: h * 0.08))
            }.stroke(Color(red: 0.98, green: 0.74, blue: 0.02),
                     style: StrokeStyle(lineWidth: lw, lineCap: .round))
        }
    }

    private var instagram: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.20, style: .continuous)
                .stroke(.white, lineWidth: size * 0.055)
                .frame(width: size * 0.62, height: size * 0.62)
            Circle().stroke(.white, lineWidth: size * 0.055)
                .frame(width: size * 0.30, height: size * 0.30)
            Circle().fill(.white)
                .frame(width: size * 0.07, height: size * 0.07)
                .offset(x: size * 0.20, y: -size * 0.20)
        }
    }

    private var whatsapp: some View {
        ZStack {
            Image(systemName: "bubble.left.fill")
                .font(.system(size: size * 0.68, weight: .semibold))
                .foregroundStyle(.white)
            Image(systemName: "phone.fill")
                .font(.system(size: size * 0.30, weight: .bold))
                .foregroundStyle(Color(red: 0.10, green: 0.72, blue: 0.38))
                .offset(x: -size * 0.02, y: -size * 0.03)
        }
    }

    private var spotify: some View {
        ZStack {
            Circle().fill(Color(red: 0.12, green: 0.84, blue: 0.38))
                .frame(width: size * 0.68, height: size * 0.68)
            ForEach(0..<3, id: \.self) { i in
                Circle().trim(from: 0.62, to: 0.88)
                    .stroke(Color.black, style: StrokeStyle(lineWidth: size * 0.045, lineCap: .round))
                    .frame(width: size * (0.52 - CGFloat(i) * 0.13),
                           height: size * (0.52 - CGFloat(i) * 0.13))
                    .rotationEffect(.degrees(90))
                    .offset(y: -size * 0.02 + CGFloat(i) * size * 0.015)
            }
        }
    }

    private var amazon: some View {
        ZStack {
            Text("a")
                .font(.system(size: size * 0.62, weight: .bold, design: .rounded))
                .foregroundStyle(.black)
                .offset(y: -size * 0.06)
            Path { p in
                p.move(to: CGPoint(x: -size * 0.26, y: size * 0.20))
                p.addQuadCurve(to: CGPoint(x: size * 0.24, y: size * 0.20),
                               control: CGPoint(x: 0, y: size * 0.38))
            }
            .stroke(Color(red: 0.98, green: 0.60, blue: 0.05),
                    style: StrokeStyle(lineWidth: size * 0.055, lineCap: .round))
            Path { p in
                p.move(to: CGPoint(x: size * 0.24, y: size * 0.20))
                p.addLine(to: CGPoint(x: size * 0.15, y: size * 0.13))
                p.addLine(to: CGPoint(x: size * 0.17, y: size * 0.28))
                p.closeSubpath()
            }
            .fill(Color(red: 0.98, green: 0.60, blue: 0.05))
        }
    }

    private var meta: some View {
        Text("∞")
            .font(.system(size: size * 0.78, weight: .bold, design: .rounded))
            .foregroundStyle(LinearGradient(
                colors: [Color(red: 0.0, green: 0.55, blue: 1.0),
                         Color(red: 0.35, green: 0.30, blue: 0.95)],
                startPoint: .leading, endPoint: .trailing))
    }

    private var python: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.14, style: .continuous)
                .fill(Color(red: 0.22, green: 0.45, blue: 0.65))
                .frame(width: size * 0.40, height: size * 0.48)
                .offset(x: -size * 0.10, y: -size * 0.08)
            RoundedRectangle(cornerRadius: size * 0.14, style: .continuous)
                .fill(Color(red: 0.98, green: 0.82, blue: 0.25))
                .frame(width: size * 0.40, height: size * 0.48)
                .offset(x: size * 0.10, y: size * 0.08)
            Circle().fill(.white).frame(width: size * 0.07, height: size * 0.07)
                .offset(x: -size * 0.16, y: -size * 0.20)
            Circle().fill(.white).frame(width: size * 0.07, height: size * 0.07)
                .offset(x: size * 0.16, y: size * 0.20)
        }
    }

    private var shopifyBag: some View {
        ZStack {
            Path { p in
                let w = size * 0.56, h = size * 0.64
                p.move(to: CGPoint(x: -w * 0.34, y: -h / 2))
                p.addLine(to: CGPoint(x: w * 0.34, y: -h / 2))
                p.addLine(to: CGPoint(x: w / 2, y: h / 2))
                p.addLine(to: CGPoint(x: -w / 2, y: h / 2))
                p.closeSubpath()
            }
            .fill(.white.opacity(0.95))
            Text("S")
                .font(.system(size: size * 0.42, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.38, green: 0.58, blue: 0.16))
                .offset(y: size * 0.05)
        }
    }

    private var chatGPTKnot: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                RoundedRectangle(cornerRadius: size * 0.10, style: .continuous)
                    .stroke(.white, lineWidth: size * 0.055)
                    .frame(width: size * 0.30, height: size * 0.52)
                    .offset(y: -size * 0.10)
                    .rotationEffect(.degrees(Double(i) * 60))
            }
        }
    }

    private var githubCat: some View {
        ZStack {
            // Ears
            Path { p in
                p.move(to: CGPoint(x: -size * 0.28, y: -size * 0.12))
                p.addLine(to: CGPoint(x: -size * 0.30, y: -size * 0.34))
                p.addLine(to: CGPoint(x: -size * 0.08, y: -size * 0.24))
                p.closeSubpath()
            }.fill(.white)
            Path { p in
                p.move(to: CGPoint(x: size * 0.28, y: -size * 0.12))
                p.addLine(to: CGPoint(x: size * 0.30, y: -size * 0.34))
                p.addLine(to: CGPoint(x: size * 0.08, y: -size * 0.24))
                p.closeSubpath()
            }.fill(.white)
            // Head + body silhouette
            Circle().fill(.white)
                .frame(width: size * 0.58, height: size * 0.58)
                .offset(y: -size * 0.04)
            Ellipse().fill(.white)
                .frame(width: size * 0.66, height: size * 0.34)
                .offset(y: size * 0.30)
        }
        .clipShape(RoundedRectangle(cornerRadius: size * 0.30, style: .continuous))
    }

    private var claudeSpark: some View {
        ZStack {
            ForEach(0..<8, id: \.self) { i in
                Capsule()
                    .fill(Color(red: 0.85, green: 0.42, blue: 0.28))
                    .frame(width: size * 0.09, height: size * 0.34)
                    .offset(y: -size * 0.20)
                    .rotationEffect(.degrees(Double(i) * 45))
            }
        }
    }

    private var onlyFans: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Capsule()
                    .fill(.white.opacity(0.95))
                    .frame(width: size * 0.08, height: size * 0.40)
                    .offset(y: -size * 0.14)
                    .rotationEffect(.degrees(Double(i - 2) * 28), anchor: .bottom)
            }
        }
        .offset(y: size * 0.10)
    }

    private var xbox: some View {
        ZStack {
            Circle().fill(Color(red: 0.06, green: 0.48, blue: 0.06))
                .frame(width: size * 0.68, height: size * 0.68)
            Path { p in
                p.move(to: CGPoint(x: -size * 0.20, y: -size * 0.24))
                p.addQuadCurve(to: CGPoint(x: size * 0.20, y: size * 0.24),
                               control: CGPoint(x: 0, y: 0))
                p.move(to: CGPoint(x: size * 0.20, y: -size * 0.24))
                p.addQuadCurve(to: CGPoint(x: -size * 0.20, y: size * 0.24),
                               control: CGPoint(x: 0, y: 0))
            }
            .stroke(.white, style: StrokeStyle(lineWidth: size * 0.085, lineCap: .round))
        }
    }
}

/// Snapchat ghost silhouette.
struct GhostShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: rect.minX + w * 0.50, y: rect.minY))
        p.addCurve(to: CGPoint(x: rect.minX + w * 0.86, y: rect.minY + h * 0.34),
                   control1: CGPoint(x: rect.minX + w * 0.74, y: rect.minY),
                   control2: CGPoint(x: rect.minX + w * 0.86, y: rect.minY + h * 0.14))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.98, y: rect.minY + h * 0.52))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.82, y: rect.minY + h * 0.58))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.88, y: rect.minY + h * 0.92))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.68, y: rect.minY + h * 0.84))
        p.addQuadCurve(to: CGPoint(x: rect.minX + w * 0.32, y: rect.minY + h * 0.84),
                       control: CGPoint(x: rect.minX + w * 0.50, y: rect.minY + h * 0.96))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.12, y: rect.minY + h * 0.92))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.18, y: rect.minY + h * 0.58))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.02, y: rect.minY + h * 0.52))
        p.addLine(to: CGPoint(x: rect.minX + w * 0.14, y: rect.minY + h * 0.34))
        p.addCurve(to: CGPoint(x: rect.minX + w * 0.50, y: rect.minY),
                   control1: CGPoint(x: rect.minX + w * 0.14, y: rect.minY + h * 0.14),
                   control2: CGPoint(x: rect.minX + w * 0.26, y: rect.minY))
        p.closeSubpath()
        return p
    }
}
