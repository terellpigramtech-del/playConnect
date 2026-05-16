import SwiftUI

extension PlayConnect.SignUp {
    struct EnableLocation {
        
    }
}

extension PlayConnect.SignUp.EnableLocation: View {
    var body: some View {
        ScrollView {
            VStack (spacing: 25) {
                ZStack{
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.clear)
						.playConnectGradientBackground()
						.cornerRadius(18)
                        
                    Image(systemName: "safari")
                        .resizable()
                        .padding(18)
                        .foregroundStyle(Color.white)
                }
                .frame(width: 125, height: 125)
                
                
                Text("Enable Location")
                    .bold()
                    .font(.title)
                
                Text("PlayConnect uses your location to help you find nearby playdate spots and notify friends when you start a session")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.gray)
                    .font(.title3)
                
                
                HStack(alignment: .top, spacing: 16) {
                    PlayConnect.UIComponent.GreenCheckmarkCircle(
                        size: 40,
                        checkmarkImagePadding: 13
                    )
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Find Nearby Places")
                            .font(.title3)
                            .bold()
                        Text("Discover parks, playgrounds and cafes near you")
                            .foregroundStyle(Color.gray)
                    }
                    Spacer()
                }
                .padding(.top, 26)
                
                HStack(alignment: .top, spacing: 16) {
                    PlayConnect.UIComponent.GreenCheckmarkCircle(
                        size: 40,
                        checkmarkImagePadding: 13
                    )
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Share Your Location")
                            .font(.title3)
                            .bold()
                        Text("Let friends know where you're playing")
                            .foregroundStyle(Color.gray)
                    }
                    Spacer()
                }
                .padding(.top, 26)
                
                HStack(alignment: .top, spacing: 16) {
                    PlayConnect.UIComponent.GreenCheckmarkCircle(
                        size: 40,
                        checkmarkImagePadding: 13
                    )
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Safety First")
                            .font(.title3)
                            .bold()
                        Text("Location is only shared when you start a session")
                            .foregroundStyle(Color.gray)
                    }
                    Spacer()
                }
                .padding(.top, 26)
                
                PlayConnect.UIComponent.LocationDisclaimer()
                
                PlayConnect.UIComponent.BasicButton(variant: .primary) {
                    print("Enable location")
                } label: {
                    Text("Enable Location")
                        .frame(maxWidth: .infinity)
                }
                
                PlayConnect.UIComponent.BasicButton(variant: .text) {
                    print("Skip")
                } label: {
                    Text("Skip for Now")
                }
            }
            .padding(30)
        }

    }
}

#Preview {
    PlayConnect.SignUp.EnableLocation()
}
