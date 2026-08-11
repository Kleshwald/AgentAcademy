import SwiftUI

/// Мастер оформления нового полиса (демо-поток).
struct NewPolicySheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var appState: AppState

    @State private var selectedProduct: InsuranceProduct?
    @State private var clientName = ""
    @State private var vehicle = ""
    @State private var issued = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("1. Выберите продукт")
                        .font(.headline)
                        .foregroundStyle(Brand.text)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(appState.products) { product in
                                ProductChip(product: product,
                                            isSelected: selectedProduct?.id == product.id) {
                                    selectedProduct = product
                                }
                            }
                        }
                        .padding(.vertical, 2)
                    }

                    Text("2. Данные клиента")
                        .font(.headline)
                        .foregroundStyle(Brand.text)

                    BrandTextField(title: "ФИО клиента / организация",
                                   placeholder: "Иван Иванов", text: $clientName)
                    BrandTextField(title: "Транспортное средство / объект",
                                   placeholder: "Toyota Corolla, гос. номер", text: $vehicle)

                    if let product = selectedProduct {
                        summary(for: product)
                    }

                    Button("Оформить полис") { issued = true }
                        .buttonStyle(PrimaryButtonStyle())
                        .disabled(selectedProduct == nil || clientName.isEmpty)
                        .opacity((selectedProduct == nil || clientName.isEmpty) ? 0.5 : 1)
                }
                .padding(20)
            }
            .brandBackground()
            .navigationTitle("Новый полис")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                        .foregroundStyle(Brand.textMuted)
                }
            }
            .alert("Полис оформлен", isPresented: $issued) {
                Button("Готово") { dismiss() }
            } message: {
                Text("Комиссия появится в разделе «Финансы» сразу после подтверждения оплаты клиентом.")
            }
        }
    }

    private func summary(for product: InsuranceProduct) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Продукт")
                    .foregroundStyle(Brand.textMuted)
                Spacer()
                Text(product.name).foregroundStyle(Brand.text)
            }
            HStack {
                Text("Комиссия агенту")
                    .foregroundStyle(Brand.textMuted)
                Spacer()
                Text(product.commission)
                    .foregroundStyle(Brand.success)
                    .fontWeight(.semibold)
            }
        }
        .font(.subheadline)
        .brandCard()
    }
}

private struct ProductChip: View {
    let product: InsuranceProduct
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: product.icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(isSelected ? Color(hex: 0x1A0E08) : product.tint)
                Text(product.shortName)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(isSelected ? Color(hex: 0x1A0E08) : Brand.text)
            }
            .frame(width: 92, height: 84)
            .background(isSelected ? Brand.accentGradient : LinearGradient(colors: [Brand.card, Brand.card], startPoint: .top, endPoint: .bottom))
            .clipShape(RoundedRectangle(cornerRadius: Brand.radiusMd, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Brand.radiusMd, style: .continuous)
                    .stroke(isSelected ? .clear : Brand.border, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NewPolicySheet().environmentObject(AppState())
}
