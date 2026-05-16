import SwiftUI

extension PlayConnect.Authorization {
	struct CreateNewPassword {
		
		// MARK: Initialization
		public init() {}
		
		// MARK: Properties
		@State private var password: String = ""
		@State private var confirmPassword: String = ""
	}
}

extension PlayConnect.Authorization.CreateNewPassword: View {
	var body: some View {
		ZStack {
			ScrollView {
				VStack(spacing: 28) {
					PlayConnect.UIComponent.BasicPageTitle(
						title: "Create New Password",
						subtitle: "Choose a strong password to secure your account"
					)
					
					PlayConnect.UIComponent.BasicTextField(
						placeHolder: "Enter Password",
						title: "New Password",
						text: $password
					)
					
					PlayConnect.UIComponent.BasicTextField(
						placeHolder: "Re-enter password",
						title: "Confirm New Password",
						text: $confirmPassword
					)
					
					PlayConnect.UIComponent.PasswordStatus(password: password)
					
				}
				.padding()
			}
			VStack {
				Spacer()
				
				PlayConnect.UIComponent.BasicButton(variant: .primary) {
					print("Reset Password")
				} label: {
					Text("Reset Password")
						.frame(maxWidth: .infinity)
				}
			}
			.padding()
		}
		
		
	}
}

#Preview {
	PlayConnect.Authorization.CreateNewPassword()
}
