import SwiftUI

extension PlayConnect.SignUp {
    struct Complete {
		@Environment(PlayConnect.AppState.Manager.self) var appState
    }
}

extension PlayConnect.SignUp.Complete: View {
    var body: some View {
        VStack {
            PlayConnect.UIComponent.GreenPlayCircle()
            
            Text("Welcome to")
                .font(.title)
                .bold()
            
            Text("PlayConnect")
                .font(.title)
                .bold()
            
            Text("You're all set! Let's start connecting with other families")
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding()
            
            Spacer()
            
            ZStack {
                VStack(alignment: .leading) {
                    Text("Next Steps:")
                        .bold()
                        .font(.title2)
                        .padding(.bottom)
                    
                    HStack(spacing: 20){
                        PlayConnect.UIComponent.NumberCircle(
                            numberValue: 1
                        )
                        Text("Create your first friend group")
                            .font(.body)
                    }
                    
                    HStack(spacing: 20){
                        PlayConnect.UIComponent.NumberCircle(
                            numberValue: 2
                        )
                        Text("Invite other parents to join")
                            .font(.body)
                    }
                    
                    HStack(spacing: 20){
                        PlayConnect.UIComponent.NumberCircle(
                            numberValue: 3
                        )
                        Text("Start your first playdate session!")
                            .font(.body)
                    }
                }
                .padding(30)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 26)
                        .fill(Color.gray.opacity(0.1))
                )
            }
            
            Spacer()
            
            PlayConnect.UIComponent.BasicButton(variant: .primary) {
				appState.updateState(newState: .signedOut)
            } label: {
                Text("Sign In")
                    .frame(maxWidth: .infinity)
            }
        }
        .padding()
		.navigationBarBackButtonHidden(true)
    }
}

#Preview {
    PlayConnect.SignUp.Complete()
}
