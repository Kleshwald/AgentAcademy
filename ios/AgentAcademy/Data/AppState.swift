import Foundation
import SwiftUI

/// Глобальное состояние приложения: аутентификация и демо-данные агента.
///
/// Данные замоканы — в реальной интеграции здесь будет сетевой слой к API платформы.
@MainActor
final class AppState: ObservableObject {
    @Published var isAuthenticated = false
    @Published var profile: AgentProfile = MockData.profile

    @Published var products: [InsuranceProduct] = MockData.products
    @Published var policies: [Policy] = MockData.policies
    @Published var clients: [Client] = MockData.clients
    @Published var transactions: [Transaction] = MockData.transactions
    @Published var claims: [Claim] = MockData.claims

    // MARK: - Аутентификация

    func login() {
        withAnimation(.easeInOut) { isAuthenticated = true }
    }

    func logout() {
        withAnimation(.easeInOut) { isAuthenticated = false }
    }

    // MARK: - Производные показатели

    /// Доступный к выводу баланс КВ.
    var balance: Int {
        transactions.reduce(0) { $0 + $1.amount }
    }

    /// Начислено комиссии за текущий условный месяц (демо).
    var earnedThisMonth: Int {
        transactions
            .filter { $0.kind == .commission || $0.kind == .bonus }
            .reduce(0) { $0 + $1.amount }
    }

    var activePoliciesCount: Int {
        policies.filter { $0.status == .active || $0.status == .expiring }.count
    }

    var expiringPolicies: [Policy] {
        policies.filter { $0.status == .expiring }
    }

    var openClaimsCount: Int {
        claims.filter { $0.status != .paid }.count
    }
}
