import Foundation
import SwiftUI

// MARK: - Продукты

/// Страховой продукт, доступный агенту для оформления.
struct InsuranceProduct: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let shortName: String
    let icon: String            // SF Symbol
    let tint: Color
    let description: String
    let features: [String]
    let commission: String      // размер КВ, напр. "до 25%"
    let popular: Bool
}

// MARK: - Полисы

enum PolicyStatus: String, CaseIterable {
    case active = "Действует"
    case pending = "На оформлении"
    case expiring = "Истекает"
    case expired = "Завершён"

    var color: Color {
        switch self {
        case .active: return Brand.success
        case .pending: return Brand.info
        case .expiring: return Brand.warning
        case .expired: return Brand.textSoft
        }
    }
}

/// Оформленный полис в портфеле агента.
struct Policy: Identifiable, Hashable {
    let id = UUID()
    let number: String
    let productShortName: String
    let clientName: String
    let insurer: String         // страховая компания
    let premium: Int            // страховая премия, ₽
    let commission: Int         // комиссионное вознаграждение, ₽
    let startDate: Date
    let endDate: Date
    var status: PolicyStatus
}

// MARK: - Клиенты

struct Client: Identifiable, Hashable {
    let id = UUID()
    let fullName: String
    let phone: String
    let city: String
    let policiesCount: Int
    let vehicle: String?        // основное ТС, если есть
}

// MARK: - Финансы

enum TransactionKind {
    case commission             // начисление КВ
    case payout                 // вывод средств
    case bonus                  // бонус

    var icon: String {
        switch self {
        case .commission: return "arrow.down.left.circle.fill"
        case .payout: return "arrow.up.right.circle.fill"
        case .bonus: return "gift.fill"
        }
    }

    var tint: Color {
        switch self {
        case .commission: return Brand.success
        case .payout: return Brand.info
        case .bonus: return Brand.accent
        }
    }
}

struct Transaction: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let amount: Int             // положительное — начисление, отрицательное — вывод
    let date: Date
    let kind: TransactionKind

    static func == (lhs: Transaction, rhs: Transaction) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

// MARK: - Урегулирование убытков

enum ClaimStatus: String {
    case review = "На рассмотрении"
    case docsNeeded = "Нужны документы"
    case approved = "Одобрено"
    case paid = "Выплачено"

    var color: Color {
        switch self {
        case .review: return Brand.info
        case .docsNeeded: return Brand.warning
        case .approved: return Brand.success
        case .paid: return Brand.accent
        }
    }

    var progress: Double {
        switch self {
        case .review: return 0.35
        case .docsNeeded: return 0.5
        case .approved: return 0.8
        case .paid: return 1.0
        }
    }
}

struct Claim: Identifiable, Hashable {
    let id = UUID()
    let number: String
    let clientName: String
    let policyNumber: String
    let amount: Int
    let date: Date
    var status: ClaimStatus
}

// MARK: - Профиль агента

struct AgentProfile {
    var fullName: String
    var region: String
    var curator: String
    var level: String           // уровень агента / статус
    var email: String
    var phone: String
    var rating: Double
    var yearsOnPlatform: Int
}

// MARK: - Форматирование

enum Formatters {
    static let ruble: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.groupingSeparator = " "
        f.maximumFractionDigits = 0
        return f
    }()

    static func money(_ value: Int) -> String {
        let sign = value < 0 ? "−" : ""
        let abs = Swift.abs(value)
        let number = ruble.string(from: NSNumber(value: abs)) ?? "\(abs)"
        return "\(sign)\(number) ₽"
    }

    static let shortDate: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "d MMM yyyy"
        return f
    }()

    static func date(_ value: Date) -> String {
        shortDate.string(from: value)
    }
}
