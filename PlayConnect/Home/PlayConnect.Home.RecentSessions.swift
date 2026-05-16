import SwiftUI

extension PlayConnect.Home {
    struct RecentSessions {
        
    }
}

extension PlayConnect.Home.RecentSessions: View {
    var body: some View {
        PlayConnect.UIComponent.BasicSection(title: "Recent Sessions") {
            PlayConnect.Home.RecentSessions.Item(
                item: .init(
                    locationName: "Sunny Park Visit",
                    timeStamp: Date(),
                    duration: "1h 25m",
                    kidCount: 4
                )
            )
            PlayConnect.Home.RecentSessions.Item(
                item: .init(
                    locationName: "Sunny Park Visit",
                    timeStamp: Date(),
                    duration: "1h 25m",
                    kidCount: 4
                )
            )
        }
    }
}

extension PlayConnect.Home.RecentSessions {
    struct Item {
        var item: PlayConnect.Model.SessionHistoryItem
    }
}

extension PlayConnect.Home.RecentSessions.Item: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(item.locationName)
                    .font(.title3)
                    .bold()
                Text("🕓 2 days aog • 1h 25m")
            }
            Spacer()
            Text("\(item.kidCount) \(item.kidCount == 1 ? "kid" : "kids")")
                .bold()
                .foregroundStyle(Color.appTheme)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(radius: 8)
        )
    }
}

#Preview {
    VStack {
        PlayConnect.Home.RecentSessions()
    }
    .padding()
    
}
