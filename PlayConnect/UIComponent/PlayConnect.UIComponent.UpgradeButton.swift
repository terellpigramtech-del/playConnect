import SwiftUI

extension PlayConnect.UIComponent {
    struct UpgradeButton<Label: View> {
        private let action: () -> Void
        private let label: Label
        
        init(
            action: @escaping () -> Void,
            @ViewBuilder label: () -> Label
        ) {
            self.action = action
            self.label = label()
        }
    }
}

extension PlayConnect.UIComponent.UpgradeButton: View {
    var body: some View {
        Button(action: action) {
            label
                .bold()
                .foregroundStyle(Color.upgradeCard)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
        )
    }
    
    
}

#Preview {
    ZStack {
        Color.upgradeCard
            .ignoresSafeArea()
        PlayConnect.UIComponent.UpgradeButton {
            print("upgrade pressed")
        } label: {
            Text("Upgrad to Premium")
        }
        .padding()
    }
    
}
