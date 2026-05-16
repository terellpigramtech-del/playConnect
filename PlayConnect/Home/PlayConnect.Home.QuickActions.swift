import SwiftUI

extension PlayConnect.Home {
    struct QuickActions {
        
    }
}

extension PlayConnect.Home.QuickActions: View {
    var body: some View {
        PlayConnect.UIComponent.BasicSection(title: "Quick Actions") {
            HStack {
                Option(title: "Find\nPlaces", imageName: "magnifyingglass") {
                    print("🤖 Switch to Expore not implemented")
                }
                Spacer()
                Option(title: "Friend\nGroups", imageName: "person.2") {
                    print("🤖 Switch to Groups not implemented")
                }
                Spacer()
                Option(title: "Find\nPlaces", imageName: "person.2") {
                    print("🤖 Switch to Settings not implemented")
                }
            }
        }
    }
}

extension PlayConnect.Home.QuickActions {
    struct Option {
        var title: String
        var imageName: String
        var action: () -> Void
        
        init(
            title: String,
            imageName: String,
            action: @escaping () -> Void
        ) {
            self.title = title
            self.imageName = imageName
            self.action = action
        }
    }
}

extension PlayConnect.Home.QuickActions.Option: View {
    var body: some View {
        VStack (spacing: 12){
            Image(systemName: imageName)
            Text(title)
                .multilineTextAlignment(.center)
                .bold()
        }
        .padding(25)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(radius: 8)
        )
    }
}
#Preview {
    VStack {
        PlayConnect.Home.QuickActions()
            .padding(.horizontal)
    }
}
