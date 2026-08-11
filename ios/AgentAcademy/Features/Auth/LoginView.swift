import SwiftUI

/// Экран входа агента в личный кабинет.
struct LoginView: View {
    @EnvironmentObject private var appState: AppState
    @State private var phone = ""
    @State private var password = ""
    @State private var showRegistration = false

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                Spacer(minLength: 40)

                // Логотип
                VStack(spacing: 14) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .fill(Brand.accentGradient)
                            .frame(width: 76, height: 76)
                        Image(systemName: "graduationcap.fill")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(Color(hex: 0x1A0E08))
                    }
                    Text("Агент Академия")
                        .font(.title.weight(.bold))
                        .foregroundStyle(Brand.text)
                    Text("Платформа №1 для страховых агентов")
                        .font(.subheadline)
                        .foregroundStyle(Brand.textMuted)
                        .multilineTextAlignment(.center)
                }

                // Форма
                VStack(spacing: 16) {
                    BrandTextField(title: "Телефон", placeholder: "+7 999 999-99-99",
                                   text: $phone, keyboard: .phonePad)
                    BrandTextField(title: "Пароль", placeholder: "••••••••",
                                   text: $password, isSecure: true)

                    HStack {
                        Spacer()
                        Button("Забыли пароль?") {}
                            .font(.footnote.weight(.medium))
                            .foregroundStyle(Brand.accent)
                    }

                    Button("Войти") { appState.login() }
                        .buttonStyle(PrimaryButtonStyle())

                    Button("Регистрация") { showRegistration = true }
                        .buttonStyle(GhostButtonStyle())
                }
                .brandCard(padding: 20)

                // Преимущества
                VStack(spacing: 12) {
                    LoginPerk(icon: "bolt.fill", text: "Оформление полиса за минуты")
                    LoginPerk(icon: "banknote.fill", text: "Вывод комиссии без задержек")
                    LoginPerk(icon: "person.fill.checkmark", text: "Личный куратор в вашем регионе")
                }

                Text("Нажимая «Войти», вы соглашаетесь с обработкой персональных данных.")
                    .font(.caption2)
                    .foregroundStyle(Brand.textSoft)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer(minLength: 20)
            }
            .padding(.horizontal, 20)
        }
        .brandBackground()
        .sheet(isPresented: $showRegistration) {
            RegistrationView()
        }
    }
}

private struct LoginPerk: View {
    let icon: String
    let text: String
    var body: some View {
        HStack(spacing: 12) {
            IconTile(systemName: icon, size: 36)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Brand.text)
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// Форма заявки на подключение к платформе.
struct RegistrationView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var appState: AppState

    @State private var name = ""
    @State private var phone = ""
    @State private var email = ""
    @State private var city = ""
    @State private var agree = false
    @State private var submitted = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Оставьте заявку — куратор в вашем регионе свяжется с вами, поможет настроить кабинет и проведёт обучение.")
                        .font(.subheadline)
                        .foregroundStyle(Brand.textMuted)

                    BrandTextField(title: "ФИО", placeholder: "Иван Иванов", text: $name)
                    BrandTextField(title: "Телефон", placeholder: "+7 999 999-99-99", text: $phone, keyboard: .phonePad)
                    BrandTextField(title: "Электронная почта", placeholder: "you@example.com", text: $email, keyboard: .emailAddress)
                    BrandTextField(title: "Город проживания", placeholder: "Новосибирск", text: $city)

                    Toggle(isOn: $agree) {
                        Text("Согласен с политикой конфиденциальности")
                            .font(.footnote)
                            .foregroundStyle(Brand.textMuted)
                    }
                    .tint(Brand.accent)

                    Button("Отправить заявку") {
                        submitted = true
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(!agree || name.isEmpty || phone.isEmpty)
                    .opacity((!agree || name.isEmpty || phone.isEmpty) ? 0.5 : 1)
                }
                .padding(20)
            }
            .brandBackground()
            .navigationTitle("Регистрация")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Закрыть") { dismiss() }
                        .foregroundStyle(Brand.textMuted)
                }
            }
            .alert("Заявка отправлена", isPresented: $submitted) {
                Button("Отлично") { dismiss() }
            } message: {
                Text("Спасибо! Куратор свяжется с вами в ближайшее время.")
            }
        }
    }
}

#Preview {
    LoginView().environmentObject(AppState())
}
