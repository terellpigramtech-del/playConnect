import SwiftUI

extension PlayConnect.UIComponent {
    struct LocationDisclaimer {
        
    }
}

extension PlayConnect.UIComponent.LocationDisclaimer: View {
    var body: some View {
        ZStack {
            Text("🔒Your location is private and only visible to your friend groups. You can change this anytime in settings.")
        }
        .font(.footnote)
        .padding(26)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.locationDisclaimerBG)
        )
    }
}

#Preview {
    VStack {
        PlayConnect.UIComponent.LocationDisclaimer()
    }
}
