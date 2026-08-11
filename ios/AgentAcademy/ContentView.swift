import SwiftUI
import UIKit

/// Корневой экран: показывает вход или основную навигацию.
struct RootView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        Group {
            if appState.isAuthenticated {
                MainTabView()
                    .transition(.opacity)
            } else {
                LoginView()
                    .transition(.opacity)
            }
        }
    }
}

/// Нижняя таб-навигация приложения.
struct MainTabView: View {
    init() {
        // Тёмный фон таб-бара под фирменный стиль.
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Brand.bgAlt)
        appearance.shadowColor = UIColor(Brand.border)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance

        let nav = UINavigationBarAppearance()
        nav.configureWithOpaqueBackground()
        nav.backgroundColor = UIColor(Brand.bg)
        nav.titleTextAttributes = [.foregroundColor: UIColor(Brand.text)]
        nav.largeTitleTextAttributes = [.foregroundColor: UIColor(Brand.text)]
        UINavigationBar.appearance().standardAppearance = nav
        UINavigationBar.appearance().scrollEdgeAppearance = nav
    }

    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Главная", systemImage: "square.grid.2x2.fill") }

            PoliciesView()
                .tabItem { Label("Полисы", systemImage: "doc.text.fill") }

            ProductsView()
                .tabItem { Label("Продукты", systemImage: "shippingbox.fill") }

            FinanceView()
                .tabItem { Label("Финансы", systemImage: "creditcard.fill") }

            ProfileView()
                .tabItem { Label("Профиль", systemImage: "person.crop.circle.fill") }
        }
    }
}
