import SwiftUI

/// Урегулирование убытков: список обращений и их статусы.
struct ClaimsView: View {
    @EnvironmentObject private var appState: AppState
    @State private var showNewClaim = false

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                intro
                ForEach(appState.claims) { claim in
                    ClaimCard(claim: claim)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .brandBackground()
        .navigationTitle("Урегулирование")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { showNewClaim = true } label: { Image(systemName: "plus") }
                    .tint(Brand.accent)
            }
        }
        .sheet(isPresented: $showNewClaim) { NewClaimSheet() }
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Урегулируйте убытки онлайн")
                .font(.headline)
                .foregroundStyle(Brand.text)
            Text("Загрузите документы и реквизиты клиента — в 90% случаев достаточно фото.")
                .font(.subheadline)
                .foregroundStyle(Brand.textMuted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 4)
    }
}

struct ClaimCard: View {
    let claim: Claim

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(claim.number)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Brand.text)
                    Text(claim.clientName)
                        .font(.caption)
                        .foregroundStyle(Brand.textMuted)
                }
                Spacer()
                Text(claim.status.rawValue)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(claim.status.color)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(claim.status.color.opacity(0.14))
                    .clipShape(Capsule())
            }

            ProgressView(value: claim.status.progress)
                .tint(claim.status.color)

            HStack {
                Label(Formatters.money(claim.amount), systemImage: "banknote.fill")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(Brand.text)
                Spacer()
                Text("Полис " + claim.policyNumber)
                    .font(.caption2)
                    .foregroundStyle(Brand.textSoft)
            }
        }
        .brandCard()
    }
}

/// Форма создания нового обращения по убытку.
struct NewClaimSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var appState: AppState
    @State private var policyNumber = ""
    @State private var description = ""
    @State private var submitted = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    BrandTextField(title: "Номер полиса", placeholder: "ААА 0000000000",
                                   text: $policyNumber)
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Описание случая")
                            .font(.caption.weight(.medium))
                            .foregroundStyle(Brand.textMuted)
                        TextEditor(text: $description)
                            .frame(height: 120)
                            .scrollContentBackground(.hidden)
                            .padding(10)
                            .foregroundStyle(Brand.text)
                            .background(Color.white.opacity(0.05))
                            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous))
                            .overlay(RoundedRectangle(cornerRadius: Brand.radiusSm, style: .continuous)
                                .stroke(Brand.border, lineWidth: 1))
                    }

                    Button {
                    } label: {
                        HStack {
                            Image(systemName: "photo.on.rectangle.angled")
                            Text("Прикрепить фото документов")
                        }
                    }
                    .buttonStyle(GhostButtonStyle())

                    Button("Отправить обращение") { submitted = true }
                        .buttonStyle(PrimaryButtonStyle())
                        .disabled(policyNumber.isEmpty)
                        .opacity(policyNumber.isEmpty ? 0.5 : 1)
                }
                .padding(20)
            }
            .brandBackground()
            .navigationTitle("Новый убыток")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                        .foregroundStyle(Brand.textMuted)
                }
            }
            .alert("Обращение отправлено", isPresented: $submitted) {
                Button("Готово") { dismiss() }
            } message: {
                Text("Куратор рассмотрит обращение и при необходимости запросит дополнительные документы.")
            }
        }
    }
}

#Preview {
    NavigationStack { ClaimsView().environmentObject(AppState()) }
}
