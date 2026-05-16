import SwiftUI

extension PlayConnect.Authorization {
	struct VerifyOTPCode {
		@State var otpCode: String = ""
		@State var newPassword: String = ""
		@State var passwordResetComplete: Bool = false
		internal var email: String
		@Environment(PlayConnect.Authorization.Manager.self) var authorizationManager
	}
}

extension PlayConnect.Authorization.VerifyOTPCode: View {
	var body: some View {
		ZStack {
			VStack(spacing: 28){
				Text("Enter Verification\nCode")
					.font(.largeTitle)
					.bold()
					.multilineTextAlignment(.center)
				
				Text("We sent a 6-digit code to your email")
				PlayConnect.UIComponent.OTPCodeField(
					title: "",
					code: $otpCode
				)
				
				PlayConnect.UIComponent.BasicTextField(placeHolder: "New Password", title: nil, text: $newPassword)
				
				Text("Didn't receive the code?")
				
				PlayConnect.UIComponent.BasicButton(variant: .text) {
					Task {
						await authorizationManager.resendCode(username: email)
					}
				} label: {
					Text("Resend Code")
						.foregroundStyle(Color.appTheme)
				}
			}
			
			VStack {
				Spacer()
				
				PlayConnect.UIComponent.BasicButton(variant: .primary) {
					Task {
						await authorizationManager.confirmReset(
							username: email,
							otpCode: otpCode,
							newPassword: newPassword
						) {
							passwordResetComplete.toggle()
						}
					}
				} label: {
					Text("Verify Code")
						.frame(maxWidth: .infinity)
				}
				.navigationDestination(isPresented: $passwordResetComplete) {
					PlayConnect.Authorization.PasswordResetComplete()
				}

			}
		}
		.padding()
	}
}

#Preview {
	PlayConnect.Authorization.VerifyOTPCode(email: "terell.pigram@gmail.com")
}
