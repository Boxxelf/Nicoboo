import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeTabView()
                .tabItem {
                    Image("tab_home_active")
                    Text("Home")
                }

            Text("Info coming soon")
                .font(AppTypography.body)
                .tabItem {
                    Image("tab_info_inactive")
                    Text("Info")
                }

            Text("Participation coming soon")
                .font(AppTypography.body)
                .tabItem {
                    Image("tab_participation_inactive")
                    Text("Participation")
                }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppState())
}
