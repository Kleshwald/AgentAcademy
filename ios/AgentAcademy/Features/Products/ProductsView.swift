import SwiftUI

/// Каталог страховых продуктов, доступных агенту.
struct ProductsView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    intro
                    ForEach(appState.products) { product in
                        NavigationLink { ProductDetailView(product: product) } label: {
                            ProductCard(product: product)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .brandBackground()
            .navigationTitle("Продукты")
        }
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Все ключевые продукты в одной платформе")
                .font(.headline)
                .foregroundStyle(Brand.text)
            Text("От ОСАГО до ипотеки и страхования от клеща — оформление занимает минуты.")
                .font(.subheadline)
                .foregroundStyle(Brand.textMuted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 4)
    }
}

struct ProductCard: View {
    let product: InsuranceProduct

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                IconTile(systemName: product.icon, tint: product.tint, size: 48)
                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 8) {
                        Text(product.name)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Brand.text)
                        if product.popular {
                            PillBadge(text: "Хит", color: Brand.accent)
                        }
                    }
                    Text("Комиссия " + product.commission)
                        .font(.caption.weight(.medium))
                        .foregroundStyle(Brand.success)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(Brand.textSoft)
            }
            Text(product.description)
                .font(.footnote)
                .foregroundStyle(Brand.textMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .brandCard()
    }
}

struct ProductDetailView: View {
    let product: InsuranceProduct
    @State private var showNewPolicy = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(spacing: 12) {
                    IconTile(systemName: product.icon, tint: product.tint, size: 64)
                    Text(product.name)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(Brand.text)
                        .multilineTextAlignment(.center)
                    PillBadge(text: "Комиссия " + product.commission, color: Brand.success)
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 8)

                Text(product.description)
                    .font(.subheadline)
                    .foregroundStyle(Brand.textMuted)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Что входит")
                        .font(.headline)
                        .foregroundStyle(Brand.text)
                    ForEach(product.features, id: \.self) { feature in
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(product.tint)
                            Text(feature)
                                .font(.subheadline)
                                .foregroundStyle(Brand.text)
                            Spacer()
                        }
                    }
                }
                .brandCard()

                Button("Оформить \(product.shortName)") { showNewPolicy = true }
                    .buttonStyle(PrimaryButtonStyle())
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .brandBackground()
        .navigationTitle(product.shortName)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showNewPolicy) { NewPolicySheet() }
    }
}

#Preview {
    ProductsView().environmentObject(AppState())
}
