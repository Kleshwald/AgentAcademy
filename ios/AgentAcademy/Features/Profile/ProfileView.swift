import SwiftUI

/// Профиль агента: данные, куратор, настройки и выход.
struct ProfileView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    header
                    statsRow
                    curatorCard
                    settingsList
                    logoutButton
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .brandBackground()
            .navigationTitle("Профиль")
        }
    }

    private var profile: AgentProfile { appState.profile }

    private var header: some View {
        VStack(spacing: 12) {
            Text(initials)
                .font(.title.weight(.bold))
                .foregroundStyle(Color(hex: 0x1A0E08))
                .frame(width: 84, height: 84)
                .background(Brand.accentGradient)
                .clipShape(Circle())
            VStack(spacing: 4) {
                Text(profile.fullName)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(Brand.text)
                Text(profile.region)
                    .font(.subheadline)
                    .foregroundStyle(Brand.textMuted)
            }
            PillBadge(text: profile.level)
        }
        .padding(.top, 8)
    }

    private var statsRow: some View {
        HStack(spacing: 12) {
            StatCard(value: String(format: "%.1f", profile.rating),
                     label: "Рейтинг", icon: "star.fill", tint: Brand.success)
            StatCard(value: "\(profile.yearsOnPlatform) г.",
                     label: "На платформе", icon: "calendar", tint: Brand.info)
            StatCard(value: "\(appState.policies.count)",
                     label: "Полисов", icon: "doc.text.fill", tint: Brand.accent)
        }
    }

    private var curatorCard: some View {
        HStack(spacing: 14) {
            IconTile(systemName: "person.fill.checkmark", tint: Brand.info)
            VStack(alignment: .leading, spacing: 2) {
                Text("Ваш куратор")
                    .font(.caption)
                    .foregroundStyle(Brand.textMuted)
                Text(profile.curator)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Brand.text)
            }
            Spacer()
            Image(systemName: "message.fill")
                .foregroundStyle(Brand.accent)
        }
        .brandCard()
    }

    private var settingsList: some View {
        VStack(spacing: 0) {
            SettingsRow(icon: "person.text.rectangle", title: "Личные данные", detail: profile.email)
            Divider().overlay(Brand.border)
            SettingsRow(icon: "phone.fill", title: "Телефон", detail: profile.phone)
            Divider().overlay(Brand.border)
            SettingsRow(icon: "bell.fill", title: "Уведомления", detail: "Включены")
            Divider().overlay(Brand.border)
            SettingsRow(icon: "doc.text.fill", title: "Документы и договоры", detail: nil)
            Divider().overlay(Brand.border)
            SettingsRow(icon: "questionmark.circle.fill", title: "Поддержка 24/7", detail: nil)
        }
        .brandCard(padding: 4)
    }

    private var logoutButton: some View {
        Button {
            appState.logout()
        } label: {
            HStack {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                Text("Выйти из аккаунта")
            }
            .font(.headline)
            .foregroundStyle(Brand.danger)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(Brand.danger.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous))
        }
    }

    private var initials: String {
        let parts = profile.fullName.split(separator: " ")
        return String(parts.prefix(2).compactMap { $0.first }).uppercased()
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let detail: String?

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(Brand.accent)
                .frame(width: 26)
            Text(title)
                .font(.subheadline)
                .foregroundStyle(Brand.text)
            Spacer()
            if let detail {
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(Brand.textMuted)
            }
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(Brand.textSoft)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
    }
}

#Preview {
    ProfileView().environmentObject(AppState())
}
