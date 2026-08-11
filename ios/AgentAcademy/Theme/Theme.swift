import SwiftUI

/// Фирменная палитра и стили Agent Academy.
/// Основано на дизайне лендинга: тёмно-синий фон + оранжевый акцент.
enum Brand {
    // Фоновые цвета
    static let bg = Color(hex: 0x050816)
    static let bgAlt = Color(hex: 0x070B1F)
    static let bgSoft = Color(hex: 0x0B1026)
    static let card = Color(hex: 0x0B1026)

    // Акцент
    static let accent = Color(hex: 0xFF6B3D)
    static let accentStrong = Color(hex: 0xFF835E)
    static let accentSoft = Color(hex: 0xFF6B3D).opacity(0.12)

    // Текст
    static let text = Color(hex: 0xF8FAFC)
    static let textMuted = Color(hex: 0x9CA3AF)
    static let textSoft = Color(hex: 0x6B7280)

    // Границы / линии
    static let border = Color.white.opacity(0.08)
    static let borderStrong = Color.white.opacity(0.14)

    // Семантика
    static let success = Color(hex: 0x34D399)
    static let warning = Color(hex: 0xFBBF24)
    static let danger = Color(hex: 0xF87171)
    static let info = Color(hex: 0x60A5FA)

    // Скругления
    static let radiusLg: CGFloat = 24
    static let radiusMd: CGFloat = 18
    static let radiusSm: CGFloat = 12

    /// Основной фоновый градиент экрана.
    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: 0x111827), bg, bg],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    /// Акцентный градиент для кнопок и выделений.
    static var accentGradient: LinearGradient {
        LinearGradient(
            colors: [accent, accentStrong],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

extension Color {
    /// Создаёт цвет из HEX-значения вида 0xRRGGBB.
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

// MARK: - Переиспользуемые модификаторы

/// Стиль карточки-панели в фирменном виде.
struct CardStyle: ViewModifier {
    var padding: CGFloat = 16
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(Brand.card)
            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusMd, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Brand.radiusMd, style: .continuous)
                    .stroke(Brand.border, lineWidth: 1)
            )
    }
}

extension View {
    func brandCard(padding: CGFloat = 16) -> some View {
        modifier(CardStyle(padding: padding))
    }
}

/// Основная кнопка приложения.
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(Color(hex: 0x1A0E08))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(Brand.accentGradient)
            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

/// Второстепенная (призрачная) кнопка.
struct GhostButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(Brand.text)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous)
                    .stroke(Brand.borderStrong, lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.85 : 1)
    }
}
