import SwiftUI

/// Раздел финансов: баланс, вывод комиссии и история операций.
struct FinanceView: View {
    @EnvironmentObject private var appState: AppState
    @State private var showWithdraw = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    balanceCard
                    breakdown
                    history
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .brandBackground()
            .navigationTitle("Финансы")
            .sheet(isPresented: $showWithdraw) { WithdrawSheet() }
        }
    }

    private var balanceCard: some View {
        VStack(spacing: 16) {
            Text("Баланс комиссии")
                .font(.subheadline)
                .foregroundStyle(Brand.textMuted)
            Text(Formatters.money(appState.balance))
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundStyle(Brand.text)
            Button("Вывести средства") { showWithdraw = true }
                .buttonStyle(PrimaryButtonStyle())
            Text("Выводите комиссию сколько угодно раз в месяц — без задержек.")
                .font(.caption)
                .foregroundStyle(Brand.textSoft)
                .multilineTextAlignment(.center)
        }
        .brandCard(padding: 20)
    }

    private var breakdown: some View {
        HStack(spacing: 12) {
            StatCard(value: Formatters.money(appState.earnedThisMonth),
                     label: "Начислено за месяц", icon: "arrow.down.left", tint: Brand.success)
            StatCard(value: "\(appState.policies.count)",
                     label: "Полисов оформлено", icon: "doc.text.fill", tint: Brand.accent)
        }
    }

    private var history: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "История операций")
            VStack(spacing: 0) {
                ForEach(Array(appState.transactions.enumerated()), id: \.element.id) { index, tx in
                    TransactionRow(transaction: tx)
                    if index < appState.transactions.count - 1 {
                        Divider().overlay(Brand.border)
                    }
                }
            }
            .brandCard(padding: 4)
        }
    }
}

/// Ячейка операции.
struct TransactionRow: View {
    let transaction: Transaction

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: transaction.kind.icon)
                .font(.system(size: 26))
                .foregroundStyle(transaction.kind.tint)
            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.title)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Brand.text)
                Text(transaction.subtitle)
                    .font(.caption)
                    .foregroundStyle(Brand.textMuted)
                    .lineLimit(1)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text(Formatters.money(transaction.amount))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(transaction.amount < 0 ? Brand.text : Brand.success)
                Text(Formatters.date(transaction.date))
                    .font(.caption2)
                    .foregroundStyle(Brand.textSoft)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 12)
    }
}

/// Форма вывода средств.
struct WithdrawSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var appState: AppState
    @State private var amount = ""
    @State private var done = false

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Доступно к выводу")
                        .font(.subheadline)
                        .foregroundStyle(Brand.textMuted)
                    Text(Formatters.money(appState.balance))
                        .font(.title.weight(.bold))
                        .foregroundStyle(Brand.text)
                }

                BrandTextField(title: "Сумма вывода, ₽", placeholder: "10 000",
                               text: $amount, keyboard: .numberPad)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Способ вывода")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(Brand.textMuted)
                    HStack(spacing: 12) {
                        Image(systemName: "creditcard.fill")
                            .foregroundStyle(Brand.accent)
                        VStack(alignment: .leading) {
                            Text("Карта Т-Банк").foregroundStyle(Brand.text)
                            Text("•••• 4417").font(.caption).foregroundStyle(Brand.textMuted)
                        }
                        Spacer()
                        Image(systemName: "checkmark.circle.fill").foregroundStyle(Brand.success)
                    }
                    .brandCard()
                }

                Spacer()

                Button("Вывести") { done = true }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(amount.isEmpty)
                    .opacity(amount.isEmpty ? 0.5 : 1)
            }
            .padding(20)
            .brandBackground()
            .navigationTitle("Вывод средств")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                        .foregroundStyle(Brand.textMuted)
                }
            }
            .alert("Заявка на вывод создана", isPresented: $done) {
                Button("Готово") { dismiss() }
            } message: {
                Text("Средства поступят на карту в течение 1–3 рабочих дней.")
            }
        }
    }
}

#Preview {
    FinanceView().environmentObject(AppState())
}
