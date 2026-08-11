import SwiftUI

/// Список полисов в портфеле агента с фильтром по статусу.
struct PoliciesView: View {
    @EnvironmentObject private var appState: AppState
    @State private var filter: PolicyStatus? = nil
    @State private var search = ""
    @State private var showNewPolicy = false

    private var filtered: [Policy] {
        appState.policies.filter { policy in
            (filter == nil || policy.status == filter) &&
            (search.isEmpty ||
             policy.clientName.localizedCaseInsensitiveContains(search) ||
             policy.number.localizedCaseInsensitiveContains(search))
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    filterBar
                    if filtered.isEmpty {
                        EmptyStateView(icon: "doc.text.magnifyingglass",
                                       title: "Ничего не найдено",
                                       message: "Измените фильтр или поисковый запрос.")
                    } else {
                        ForEach(filtered) { policy in
                            NavigationLink { PolicyDetailView(policy: policy) } label: {
                                PolicyRow(policy: policy)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .brandBackground()
            .navigationTitle("Полисы")
            .searchable(text: $search, prompt: "Клиент или номер полиса")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showNewPolicy = true } label: {
                        Image(systemName: "plus")
                    }
                    .tint(Brand.accent)
                }
            }
            .sheet(isPresented: $showNewPolicy) { NewPolicySheet() }
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "Все", isActive: filter == nil) { filter = nil }
                ForEach(PolicyStatus.allCases, id: \.self) { status in
                    FilterChip(title: status.rawValue, isActive: filter == status,
                               color: status.color) { filter = status }
                }
            }
            .padding(.vertical, 4)
        }
    }
}

struct FilterChip: View {
    let title: String
    let isActive: Bool
    var color: Color = Brand.accent
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(isActive ? Color(hex: 0x1A0E08) : Brand.text)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(isActive ? color : Color.white.opacity(0.05))
                .clipShape(Capsule())
                .overlay(Capsule().stroke(isActive ? .clear : Brand.border, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

/// Ячейка полиса в списке.
struct PolicyRow: View {
    let policy: Policy

    var body: some View {
        HStack(spacing: 14) {
            IconTile(systemName: icon, tint: Brand.accent)
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(policy.productShortName)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Brand.text)
                    Spacer()
                    Text(policy.status.rawValue)
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(policy.status.color)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(policy.status.color.opacity(0.14))
                        .clipShape(Capsule())
                }
                Text(policy.clientName)
                    .font(.footnote)
                    .foregroundStyle(Brand.textMuted)
                HStack(spacing: 8) {
                    Text(policy.number)
                        .font(.caption2)
                        .foregroundStyle(Brand.textSoft)
                    Spacer()
                    Text("КВ " + Formatters.money(policy.commission))
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Brand.success)
                }
            }
        }
        .brandCard()
    }

    private var icon: String {
        switch policy.productShortName {
        case "ОСАГО": return "car.fill"
        case "МиниКАСКО": return "shield.lefthalf.filled"
        case "НС": return "cross.case.fill"
        case "Ипотека": return "house.fill"
        default: return "doc.text.fill"
        }
    }
}

/// Детальный экран полиса.
struct PolicyDetailView: View {
    let policy: Policy

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                header
                detailsCard
                actions
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .brandBackground()
        .navigationTitle(policy.productShortName)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(spacing: 10) {
            IconTile(systemName: "doc.text.fill", tint: Brand.accent, size: 60)
            Text(policy.number)
                .font(.headline)
                .foregroundStyle(Brand.text)
            Text(policy.status.rawValue)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(policy.status.color)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
    }

    private var detailsCard: some View {
        VStack(spacing: 0) {
            DetailRow(label: "Клиент", value: policy.clientName)
            Divider().overlay(Brand.border)
            DetailRow(label: "Страховая компания", value: policy.insurer)
            Divider().overlay(Brand.border)
            DetailRow(label: "Страховая премия", value: Formatters.money(policy.premium))
            Divider().overlay(Brand.border)
            DetailRow(label: "Ваша комиссия", value: Formatters.money(policy.commission),
                      valueColor: Brand.success)
            Divider().overlay(Brand.border)
            DetailRow(label: "Начало действия", value: Formatters.date(policy.startDate))
            Divider().overlay(Brand.border)
            DetailRow(label: "Окончание", value: Formatters.date(policy.endDate))
        }
        .brandCard(padding: 4)
    }

    private var actions: some View {
        VStack(spacing: 12) {
            Button("Продлить полис") {}
                .buttonStyle(PrimaryButtonStyle())
            HStack(spacing: 12) {
                Button("Изменения") {}
                    .buttonStyle(GhostButtonStyle())
                Button("Расторжение") {}
                    .buttonStyle(GhostButtonStyle())
            }
        }
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    var valueColor: Color = Brand.text

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(Brand.textMuted)
            Spacer()
            Text(value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(valueColor)
                .multilineTextAlignment(.trailing)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 13)
    }
}

#Preview {
    PoliciesView().environmentObject(AppState())
}
