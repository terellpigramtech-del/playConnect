import SwiftUI

extension PlayConnect.Settings {
    struct UpgradeCard {
        
    }
}

extension PlayConnect.Settings.UpgradeCard: View {
    var body: some View {
        VStack {
            HStack {
                Text("Free Plan")
                    .font(.title3)
                    .bold()
                    .foregroundStyle(Color.white)
                Spacer()
            }
            
            HStack {
                Text("Basic playdate features")
                    .font(.subheadline)
                    .foregroundStyle(Color.white)
                Spacer()
            }
            
            PlayConnect.UIComponent.UpgradeButton {
                print("Upgrade not implemented")
            } label: {
                Text("Upgrade to Premium")
            }
            .padding(.top)
        }
        .frame(maxWidth: .infinity)
        .padding(30)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.upgradeCard)
        )
    }
}

#Preview {
    VStack {
        PlayConnect.Settings.UpgradeCard()
    }
    .padding()
}
