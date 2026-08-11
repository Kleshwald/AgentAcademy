import Foundation
import SwiftUI

/// Демо-данные, приближенные к реальному наполнению платформы Agent Academy.
enum MockData {
    private static func daysFromNow(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: days, to: Date()) ?? Date()
    }

    static let profile = AgentProfile(
        fullName: "Юлия Волкова",
        region: "Хабаровский край",
        curator: "Мария Никитина",
        level: "Профи · КВ +20%",
        email: "yulia.volkova@example.ru",
        phone: "+7 914 555-31-20",
        rating: 4.9,
        yearsOnPlatform: 2
    )

    static let products: [InsuranceProduct] = [
        InsuranceProduct(
            name: "ОСАГО для ФЛ и ЮЛ",
            shortName: "ОСАГО",
            icon: "car.fill",
            tint: Brand.accent,
            description: "Адаптированные тарифы под районный центр. Все формы юрлиц, включая ИП и КФХ.",
            features: [
                "Одобрение до 95% по ключевым сегментам",
                "Категории A, B, C, F, мотоциклы и спецтехника",
                "Оплата по счёту и банковской картой",
                "Изменения, расторжения и урегулирование онлайн"
            ],
            commission: "до 25%",
            popular: true
        ),
        InsuranceProduct(
            name: "МиниКАСКО и доп. защита",
            shortName: "МиниКАСКО",
            icon: "shield.lefthalf.filled",
            tint: Brand.info,
            description: "Защита при ДТП по вине водителя без ОСАГО. Без предстрахового осмотра.",
            features: [
                "Страховая сумма до 400 000 ₽",
                "Без предстрахового осмотра",
                "Оформление за несколько минут"
            ],
            commission: "до 40%",
            popular: true
        ),
        InsuranceProduct(
            name: "Несчастные случаи",
            shortName: "НС",
            icon: "cross.case.fill",
            tint: Brand.success,
            description: "Страхование от несчастных случаев: дети, взрослые, спортсмены.",
            features: [
                "Гибкие программы покрытия",
                "Договоры с ЦРБ в вашем районе",
                "Быстрое урегулирование по фото"
            ],
            commission: "до 60%",
            popular: false
        ),
        InsuranceProduct(
            name: "Ипотечное страхование",
            shortName: "Ипотека",
            icon: "house.fill",
            tint: Color(hex: 0xA78BFA),
            description: "Ипотечное страхование по всем основным банкам.",
            features: [
                "Все основные банки",
                "Жизнь, имущество и титул",
                "Ежегодная пролонгация в пару кликов"
            ],
            commission: "до 45%",
            popular: false
        ),
        InsuranceProduct(
            name: "Страхование от клеща",
            shortName: "Клещ",
            icon: "ladybug.fill",
            tint: Color(hex: 0xF472B6),
            description: "Покрытие до 2 млн ₽ при укусе клеща.",
            features: [
                "Покрытие до 2 000 000 ₽",
                "Сезонный высокий спрос",
                "Оформление на всю семью"
            ],
            commission: "до 80%",
            popular: false
        )
    ]

    static let clients: [Client] = [
        Client(fullName: "Пётр Смирнов", phone: "+7 914 111-22-33", city: "Хабаровск", policiesCount: 3, vehicle: "Toyota Corolla"),
        Client(fullName: "Анна Кузнецова", phone: "+7 924 444-55-66", city: "Комсомольск-на-Амуре", policiesCount: 1, vehicle: "Kia Rio"),
        Client(fullName: "Игорь Соколов", phone: "+7 914 777-88-99", city: "Хабаровск", policiesCount: 2, vehicle: "УАЗ Патриот"),
        Client(fullName: "ООО «АмурСтрой»", phone: "+7 4212 20-30-40", city: "Хабаровск", policiesCount: 5, vehicle: "Автопарк · 8 ТС"),
        Client(fullName: "Марина Попова", phone: "+7 924 222-11-00", city: "Амурск", policiesCount: 1, vehicle: nil)
    ]

    static let policies: [Policy] = [
        Policy(number: "ААА 2031456789", productShortName: "ОСАГО", clientName: "Пётр Смирнов",
               insurer: "Ингосстрах", premium: 8420, commission: 2105,
               startDate: daysFromNow(-40), endDate: daysFromNow(325), status: .active),
        Policy(number: "МК 0044219", productShortName: "МиниКАСКО", clientName: "Анна Кузнецова",
               insurer: "Согласие", premium: 4900, commission: 1960,
               startDate: daysFromNow(-12), endDate: daysFromNow(353), status: .active),
        Policy(number: "ААА 2030998812", productShortName: "ОСАГО", clientName: "Игорь Соколов",
               insurer: "Росгосстрах", premium: 11200, commission: 2800,
               startDate: daysFromNow(-350), endDate: daysFromNow(15), status: .expiring),
        Policy(number: "ИП 7781234", productShortName: "Ипотека", clientName: "Марина Попова",
               insurer: "СберСтрахование", premium: 15600, commission: 7020,
               startDate: daysFromNow(-5), endDate: daysFromNow(360), status: .pending),
        Policy(number: "НС 5540021", productShortName: "НС", clientName: "ООО «АмурСтрой»",
               insurer: "АльфаСтрахование", premium: 22000, commission: 13200,
               startDate: daysFromNow(-120), endDate: daysFromNow(245), status: .active),
        Policy(number: "ААА 2029551140", productShortName: "ОСАГО", clientName: "ООО «АмурСтрой»",
               insurer: "Ингосстрах", premium: 96400, commission: 24100,
               startDate: daysFromNow(-400), endDate: daysFromNow(-35), status: .expired)
    ]

    static let transactions: [Transaction] = [
        Transaction(title: "КВ по полису ОСАГО", subtitle: "ААА 2031456789 · Пётр Смирнов",
                    amount: 2105, date: daysFromNow(-2), kind: .commission),
        Transaction(title: "КВ по полису МиниКАСКО", subtitle: "МК 0044219 · Анна Кузнецова",
                    amount: 1960, date: daysFromNow(-12), kind: .commission),
        Transaction(title: "Бонус за объём", subtitle: "Более 20 полисов за месяц",
                    amount: 5000, date: daysFromNow(-15), kind: .bonus),
        Transaction(title: "Вывод на карту", subtitle: "•••• 4417 · Т-Банк",
                    amount: -12000, date: daysFromNow(-18), kind: .payout),
        Transaction(title: "КВ по полису НС", subtitle: "НС 5540021 · ООО «АмурСтрой»",
                    amount: 13200, date: daysFromNow(-30), kind: .commission),
        Transaction(title: "КВ по полису ОСАГО", subtitle: "ААА 2029551140 · ООО «АмурСтрой»",
                    amount: 24100, date: daysFromNow(-45), kind: .commission)
    ]

    static let claims: [Claim] = [
        Claim(number: "У-2024-0091", clientName: "Игорь Соколов", policyNumber: "ААА 2030998812",
              amount: 78000, date: daysFromNow(-6), status: .review),
        Claim(number: "У-2024-0088", clientName: "Пётр Смирнов", policyNumber: "ААА 2031456789",
              amount: 42500, date: daysFromNow(-14), status: .docsNeeded),
        Claim(number: "У-2024-0080", clientName: "Анна Кузнецова", policyNumber: "МК 0044219",
              amount: 31000, date: daysFromNow(-25), status: .approved),
        Claim(number: "У-2024-0072", clientName: "ООО «АмурСтрой»", policyNumber: "НС 5540021",
              amount: 120000, date: daysFromNow(-40), status: .paid)
    ]
}
