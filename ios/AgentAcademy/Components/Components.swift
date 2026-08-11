import SwiftUI
import UIKit

// MARK: - Заголовок раздела

struct SectionHeader: View {
    let title: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.title3.weight(.bold))
                .foregroundStyle(Brand.text)
            Spacer()
            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Brand.accent)
            }
        }
    }
}

// MARK: - Бейдж-«пилюля»

struct PillBadge: View {
    let text: String
    var color: Color = Brand.accent

    var body: some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(color.opacity(0.14))
            .clipShape(Capsule())
    }
}

// MARK: - Иконка в цветном контейнере

struct IconTile: View {
    let systemName: String
    var tint: Color = Brand.accent
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: size * 0.42, weight: .semibold))
            .foregroundStyle(tint)
            .frame(width: size, height: size)
            .background(tint.opacity(0.14))
            .clipShape(RoundedRectangle(cornerRadius: size * 0.28, style: .continuous))
    }
}

// MARK: - Компактная карточка-метрика

struct StatCard: View {
    let value: String
    let label: String
    var icon: String? = nil
    var tint: Color = Brand.accent

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let icon {
                IconTile(systemName: icon, tint: tint, size: 34)
            }
            Text(value)
                .font(.title2.weight(.bold))
                .foregroundStyle(Brand.text)
                .minimumScaleFactor(0.7)
                .lineLimit(1)
            Text(label)
                .font(.caption)
                .foregroundStyle(Brand.textMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .brandCard()
    }
}

// MARK: - Пустое состояние

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundStyle(Brand.textSoft)
            Text(title)
                .font(.headline)
                .foregroundStyle(Brand.text)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(Brand.textMuted)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

// MARK: - Строка ввода в фирменном стиле

struct BrandTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default
    var isSecure: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundStyle(Brand.textMuted)
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                }
            }
            .foregroundStyle(Brand.text)
            .keyboardType(keyboard)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .padding(.horizontal, 14)
            .padding(.vertical, 13)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous)
                    .stroke(Brand.border, lineWidth: 1)
            )
        }
    }
}

// MARK: - Фон экрана

struct BrandBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Brand.backgroundGradient.ignoresSafeArea())
    }
}

extension View {
    func brandBackground() -> some View { modifier(BrandBackground()) }
}
