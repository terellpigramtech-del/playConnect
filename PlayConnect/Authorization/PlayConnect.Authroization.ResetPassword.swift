import SwiftUI

extension PlayConnect.Authorization {
	struct ResetPassword {
		@State var email = ""
		
		@Environment(PlayConnect.Authorization.Manager.self) var authorizationManager
		@State var verifyOTP: Bool = false
		internal var onCancel: () -> ()
	}
}
extension PlayConnect.Authorization.ResetPassword: View {
	var body: some View{
		NavigationStack {
			VStack (spacing: 26) {
				PlayConnect.UIComponent.BasicPageTitle(
					title: "Reset Password",
					subtitle: "Enter your email address and we'll send you a one-time password to verify your identity"
				)
				
				PlayConnect.UIComponent.BasicTextField(
					placeHolder: "your@email.com",
					title: "Email Address",
					text: $email
				)
				
				PlayConnect.UIComponent.BannerView(
					text: "💡 We'll send a 6-digit code to this email. Make sure it's the email you used to sign up.",
					varient: .info
				)
				Spacer()
				
				PlayConnect.UIComponent.BasicButton(
					variant: .primary,
					disabled: !email.isValidEmail
				) {
					Task {
						await sendOTP()
					}
				} label: {
					Text("Send Code")
						.frame(maxWidth: .infinity)
				}
				
				PlayConnect.UIComponent.BasicButton(
					variant: .text,
					action: {
						onCancel()
					},
					label: {
						Text("Cancel")
					}
				)
				.navigationDestination(isPresented: $verifyOTP) {
					PlayConnect.Authorization.VerifyOTPCode(email: email)
				}
			}
			.padding()
		}
	}
}

// MARK: Actions
extension PlayConnect.Authorization.ResetPassword {
	private func sendOTP() async {
		await authorizationManager.sendOTP(to: email) {
			verifyOTP.toggle()
		}
	}
}

#Preview {
	PlayConnect.Authorization.ResetPassword {}
}
