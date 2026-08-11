import SwiftUI

/// Главный экран: сводка по портфелю, доходу и быстрые действия.
struct DashboardView: View {
    @EnvironmentObject private var appState: AppState
    @State private var showNewPolicy = false

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    greeting
                    balanceCard
                    quickActions
                    statsGrid

                    if !appState.expiringPolicies.isEmpty {
                        expiringSection
                    }

                    recentActivity
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .brandBackground()
            .navigationTitle("Главная")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Image(systemName: "bell.badge")
                        .foregroundStyle(Brand.text)
                }
            }
            .sheet(isPresented: $showNewPolicy) {
                NewPolicySheet()
            }
        }
    }

    private var greeting: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Здравствуйте,")
                    .font(.subheadline)
                    .foregroundStyle(Brand.textMuted)
                Text(appState.profile.fullName)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(Brand.text)
            }
            Spacer()
            PillBadge(text: appState.profile.level)
        }
        .padding(.top, 4)
    }

    private var balanceCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Доступно к выводу")
                    .font(.subheadline)
                    .foregroundStyle(Color(hex: 0x2A1408))
                Spacer()
                Image(systemName: "wallet.bifold.fill")
                    .foregroundStyle(Color(hex: 0x2A1408))
            }
            Text(Formatters.money(appState.balance))
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(Color(hex: 0x1A0E08))
            HStack(spacing: 20) {
                miniStat(title: "Начислено за месяц", value: Formatters.money(appState.earnedThisMonth))
                Divider().frame(height: 32).overlay(Color(hex: 0x1A0E08).opacity(0.2))
                miniStat(title: "Активных полисов", value: "\(appState.activePoliciesCount)")
            }
        }
        .padding(20)
        .background(Brand.accentGradient)
        .clipShape(RoundedRectangle(cornerRadius: Brand.radiusLg, style: .continuous))
    }

    private func miniStat(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.headline.weight(.bold))
                .foregroundStyle(Color(hex: 0x1A0E08))
            Text(title)
                .font(.caption2)
                .foregroundStyle(Color(hex: 0x2A1408).opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var quickActions: some View {
        HStack(spacing: 12) {
            QuickAction(icon: "plus.circle.fill", title: "Новый полис") { showNewPolicy = true }
            NavigationLink { ClaimsView() } label: {
                QuickActionLabel(icon: "doc.badge.gearshape", title: "Урегулировать")
            }
            NavigationLink { ClientsView() } label: {
                QuickActionLabel(icon: "person.2.fill", title: "Клиенты")
            }
        }
    }

    private var statsGrid: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            StatCard(value: "\(appState.policies.count)", label: "Полисов в портфеле",
                     icon: "doc.text.fill", tint: Brand.accent)
            StatCard(value: "\(appState.clients.count)", label: "Активных клиентов",
                     icon: "person.2.fill", tint: Brand.info)
            StatCard(value: "\(appState.openClaimsCount)", label: "Убытков в работе",
                     icon: "exclamationmark.bubble.fill", tint: Brand.warning)
            StatCard(value: String(format: "%.1f", appState.profile.rating), label: "Рейтинг агента",
                     icon: "star.fill", tint: Brand.success)
        }
    }

    private var expiringSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Скоро истекают")
            ForEach(appState.expiringPolicies) { policy in
                NavigationLink { PolicyDetailView(policy: policy) } label: {
                    PolicyRow(policy: policy)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var recentActivity: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Последние начисления")
            VStack(spacing: 0) {
                ForEach(Array(appState.transactions.prefix(4).enumerated()), id: \.element.id) { index, tx in
                    TransactionRow(transaction: tx)
                    if index < 3 {
                        Divider().overlay(Brand.border)
                    }
                }
            }
            .brandCard(padding: 4)
        }
    }
}

private struct QuickAction: View {
    let icon: String
    let title: String
    let action: () -> Void
    var body: some View {
        Button(action: action) { QuickActionLabel(icon: icon, title: title) }
            .buttonStyle(.plain)
    }
}

private struct QuickActionLabel: View {
    let icon: String
    let title: String
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(Brand.accent)
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundStyle(Brand.text)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .brandCard(padding: 0)
    }
}

#Preview {
    DashboardView().environmentObject(AppState())
}
