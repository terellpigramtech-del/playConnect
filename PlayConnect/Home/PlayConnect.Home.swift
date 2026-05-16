import SwiftUI

extension PlayConnect {
    struct Home {
        private let notifications = PlayConnect.Core.Notifiations.shared
    }
}

extension PlayConnect.Home: View {
    var body: some View {
        VStack(spacing: 0) {
            Header()
            ScrollView {
                PlayConnect.Home.SessionView()
                    .padding()
                    .padding(.top)
                PlayConnect.Home.QuickActions()
                    .padding()
                PlayConnect.Home.RecentSessions()
                    .padding()
            }
            .padding(.bottom, 70)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    PlayConnect.Home()
}
