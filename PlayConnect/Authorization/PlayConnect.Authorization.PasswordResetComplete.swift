import SwiftUI

extension PlayConnect.Authorization {
	struct PasswordResetComplete {
		@Environment(PlayConnect.AppState.Manager.self) var appState
	}
}

extension PlayConnect.Authorization.PasswordResetComplete: View {
	var body: some View {
		VStack(spacing: 28) {
			Spacer()
			
			PlayConnect.UIComponent.CompleteCheckmark()
			Text("Password Reset! 🎉")
				.font(.largeTitle)
				.bold()
			
			Text("Your password has been successfully updated. You can now log in with your new password.")
			
			PlayConnect.UIComponent.BannerView(
				text: "🔒 For security, you've been logged out of all devices. Please log in again with your new password.",
				varient: .info
			)
			
			Spacer()
			
			PlayConnect.UIComponent.BasicButton(
				variant: .primary) {
					appState.currentState = .signedOut
				} label: {
					Text("Go to Login")
						.frame(maxWidth: .infinity)
				}
		}
		.padding()
	}
}

#Preview {
	PlayConnect.Authorization.PasswordResetComplete()
}
