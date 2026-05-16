//
//  MainTabView.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Discover", systemImage: "map.fill", value: 0) {
                LocationsView()
            }
            
            Tab("Sessions", systemImage: "play.circle.fill", value: 1) {
//                SessionsView()
            }
            
            Tab("Friends", systemImage: "person.2.fill", value: 2) {
//                FriendsView()
            }
            
            Tab("Settings", systemImage: "gear", value: 3) {
//                SettingsView()
            }
        }
    }
}

#Preview {
    MainTabView()
        .environment(AuthViewModel())
}
