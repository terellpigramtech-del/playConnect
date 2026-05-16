import SwiftUI

extension PlayConnect {
    struct TabBar {
        
    }
}

extension PlayConnect.TabBar: View {
    var body: some View {
        TabView {
            PlayConnect.Home()
                .tabItem {
                    Label {
                        Text("Home")
                    } icon: {
                        Image(systemName: "house")
                    }
                }
            PlayConnect.Explore()
                .tabItem {
                    Label {
                        Text("Explore")
                    } icon: {
                        Image(systemName: "magnifyingglass")
                    }
                }
            PlayConnect.Groups()
                .tabItem {
                    Label {
                        Text("Groups")
                    } icon: {
                        Image(systemName: "person.2")
                    }
                }
            PlayConnect.Settings()
                .tabItem {
                    Label {
                        Text("Settings")
                    } icon: {
                        Image(systemName: "gearshape")
                    }
                }
        }
    }
}

#Preview {
    PlayConnect.TabBar()
}
