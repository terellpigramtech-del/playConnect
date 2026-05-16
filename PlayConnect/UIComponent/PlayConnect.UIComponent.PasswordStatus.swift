import SwiftUI

extension PlayConnect.UIComponent {
    struct PasswordStatus {
        var password: String = ""
    }
}

// MARK: PlayConnect.SignUp.CreateAccount.PasswordStatus - Configuration
extension PlayConnect.UIComponent.PasswordStatus {
    private var passwordData: (Bool, Bool, Bool, Bool, Bool) {
        password.isValidPassword()
    }
}

extension PlayConnect.UIComponent.PasswordStatus: View {
    var body: some View {
        HStack {
            VStack (alignment: .leading, spacing: 10) {
                Text("Passwork Requirments")
                    .bold()
                HStack {
                    Image(systemName: passwordData.0 ? "checkmark" : "xmark")
                        .foregroundStyle(passwordData.0 ? Color.green : Color.red)
                    Text("At least 1 lowercase letter")
                }
                HStack {
                    Image(systemName: passwordData.1 ? "checkmark" : "xmark")
                        .foregroundStyle(passwordData.1 ? Color.green : Color.red)
                    Text("At least 1 uppercase letter")
                }
                HStack {
                    Image(systemName: passwordData.2 ? "checkmark" : "xmark")
                        .foregroundStyle(passwordData.2 ? Color.green : Color.red)
                    Text("At least 1 digit")
                }
                HStack {
                    Image(systemName: passwordData.3 ? "checkmark" : "xmark")
                        .foregroundStyle(passwordData.3 ? Color.green : Color.red)
                    Text("At least 1 special character")
                }
                HStack {
                    Image(systemName: passwordData.4 ? "checkmark" : "xmark")
                        .foregroundStyle(passwordData.4 ? Color.green : Color.red)
                    Text("At least 8 characters")
                }
            }
            Spacer()
        }
		.padding()
		.background(
			RoundedRectangle(cornerRadius: 18)
				.fill(Color.gray.opacity(0.1))
		)
        
    }
}

#Preview {
	VStack {
		PlayConnect.UIComponent.PasswordStatus(
			password: ""
		)
	}
	.padding()
    
}

