import SwiftUI

extension PlayConnect.Home {
    struct SessionView {
        
    }
}

extension PlayConnect.Home.SessionView: View {
    var body: some View {
        VStack {
            Text("Ready for a playdate?")
                .font(.title)
                .bold()
                .padding(.bottom)
            Text("Start a session and invite your\n friend group")
                .multilineTextAlignment(.center)
            PlayConnect.UIComponent.BasicButton(variant: .primary) {
                print("🤖 Starting a session not implemented")
            } label: {
                Text("Start New Session")
                    .font(.title2)
                    .bold()
            }
            .padding(.top)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 50)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.white)
                .shadow(radius: 10)
        )
    }
}


#Preview {
    ScrollView {
        PlayConnect.Home.SessionView()
    }
}
