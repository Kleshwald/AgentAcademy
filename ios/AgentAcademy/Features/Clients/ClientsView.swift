import SwiftUI

/// Список клиентов агента.
struct ClientsView: View {
    @EnvironmentObject private var appState: AppState
    @State private var search = ""

    private var filtered: [Client] {
        search.isEmpty ? appState.clients :
            appState.clients.filter { $0.fullName.localizedCaseInsensitiveContains(search) }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(filtered) { client in
                    ClientRow(client: client)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .brandBackground()
        .navigationTitle("Клиенты")
        .searchable(text: $search, prompt: "Имя клиента")
    }
}

struct ClientRow: View {
    let client: Client

    private var initials: String {
        let parts = client.fullName.split(separator: " ")
        let letters = parts.prefix(2).compactMap { $0.first }
        return String(letters).uppercased()
    }

    var body: some View {
        HStack(spacing: 14) {
            Text(initials)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(Brand.accent)
                .frame(width: 46, height: 46)
                .background(Brand.accentSoft)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(client.fullName)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Brand.text)
                HStack(spacing: 6) {
                    Image(systemName: "mappin.circle.fill")
                        .font(.caption2)
                        .foregroundStyle(Brand.textSoft)
                    Text(client.city)
                        .font(.caption)
                        .foregroundStyle(Brand.textMuted)
                }
                if let vehicle = client.vehicle {
                    Text(vehicle)
                        .font(.caption2)
                        .foregroundStyle(Brand.textSoft)
                }
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                PillBadge(text: "\(client.policiesCount) полис.", color: Brand.info)
                Link(destination: URL(string: "tel:\(client.phone.filter { $0.isNumber || $0 == "+" })")!) {
                    Image(systemName: "phone.fill")
                        .font(.footnote)
                        .foregroundStyle(Brand.success)
                }
            }
        }
        .brandCard()
    }
}

#Preview {
    NavigationStack { ClientsView().environmentObject(AppState()) }
}
