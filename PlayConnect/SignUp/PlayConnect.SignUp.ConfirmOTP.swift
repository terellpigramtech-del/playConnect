import SwiftUI
import Amplify

extension PlayConnect.SignUp {
	struct ConfirmOTP {
		init(email: String) {
			self.email = email
		}
		
		@State private var code: String = ""
		@State private var showComplete: Bool = false
		private var email: String
		@Environment(PlayConnect.Authorization.Manager.self) var authManager
	}
}

extension PlayConnect.SignUp.ConfirmOTP: View {
	var body: some View {
		ZStack {
			VStack {
				Text("Enter Verification Code")
					.font(.title)
					.bold()
				Text("We sent a 6-digit code to")
				Text(email)
					.bold()
				PlayConnect.UIComponent.OTPCodeField(code: $code)
				
			}
			
			VStack {
				Spacer()
				PlayConnect.UIComponent.BasicButton(variant: .primary) {
					Task {
						do {
							let result = try await authManager.verifyCode(username: email, code: code)
							if result.isSignUpComplete {
								showComplete = true
							}
						} catch {
							dump(error)
						}
					}
				} label: {
					Text("Confirm")
						.frame(maxWidth: .infinity)
				}
			}
		}
		.padding(.horizontal)
		.navigationDestination(isPresented: $showComplete) {
			PlayConnect.SignUp.Complete()
		}
	}
}

#Preview {
	PlayConnect.SignUp.ConfirmOTP(email: "terell.pigram@gmail.com")
}
