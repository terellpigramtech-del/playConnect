import SwiftUI
import Amplify
extension PlayConnect.Login {
    struct Credentials {
		
		
		// MARK: Properties
        @State private var email: String = ""
        @State private var password: String = ""
        @State private var isPasswordVisible: Bool = false
        @State private var isLoading: Bool = false
		@State private var showLoginError: Bool = false
		@State private var loginErrorTitle: String = ""
		@State private var loginErrorMessage: String = ""
		
        private var logoSize: CGFloat = 50
		
		// MARK: Environement Items
		@Environment(PlayConnect.Authorization.Manager.self) var authManager
		@Environment(PlayConnect.AppState.Manager.self) var appState
    }
}

extension PlayConnect.Login.Credentials: View {
    var body: some View {
        ZStack {
            VStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color.white)
                        .frame(width: 100, height: 100, alignment: .center)
                    Image(systemName: "triangle")
                        .resizable()
                        .frame(width: logoSize, height: logoSize)
                        .foregroundStyle(Color.appTheme)
                        .rotationEffect(.degrees(90))
                }
                .padding(30)
                VStack {
                    Text("PlayConnect")
                        .foregroundStyle(Color.white)
                        .font(.system(.largeTitle, design: .rounded, weight: .bold))
                        .bold()
                        .padding(.bottom)
                    Text("Where friendships grow throough play")
                        .foregroundStyle(Color.white)
                        .bold()
                }
                .padding(.bottom, 60)
                
                
                PlayConnect.UIComponent.BasicTextField(placeHolder: "Email", text: $email)
                
                // Password field with visibility toggle
                VStack(alignment: .leading) {
                    if isPasswordVisible {
                        PlayConnect.UIComponent.BasicTextField(placeHolder: "Password", text: $password)
                    } else {
                        PlayConnect.UIComponent.SecureTextField(placeHolder: "Password", text: $password)
                    }
                }
                .overlay(alignment: .trailing) {
                    Button(action: {
                        isPasswordVisible.toggle()
                    }) {
                        Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                            .foregroundColor(.gray)
                            .padding(.trailing, 30)
                    }
                }
				
				PlayConnect.UIComponent.BasicButton(
					variant: .text
				) {
					appState.currentState = .forgotPassword
				} label: {
					Text("Forgot Password")
						.foregroundStyle(Color.white)
						.underline()
				}
                PlayConnect.UIComponent.BasicButton(variant: .primary) {
					Task {
						await handleAuthentication()
					}
                } label: {
                    Text("Log In")
                        .frame(maxWidth: .infinity)
                }
				
                PlayConnect.UIComponent.BasicButton(variant: .text) {
					appState.currentState = .signup
                } label: {
                    Text("Create an Account")
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity)
                }
                Spacer()
                Text("Secure • Private • Parent-Focused")
                    .foregroundStyle(Color.white)
            }
            .padding()
        }
		.playConnectGradientBackground()
		.loadingOverlay(isLoading: $isLoading)
		.playConnectAlert(
			isPresented: $showLoginError,
			type: .error,
			title: loginErrorTitle,
			message: loginErrorMessage)
    }
}


extension PlayConnect.Login.Credentials {
	private func handleAuthentication() async {
		isLoading = true
		do {
			try await authManager.handleAuthorization(
				with: email,
				password: password
			)
		} catch {
			switch error {
				case .validation(_, let descrpition, let suggestion, _):
					loginErrorTitle = descrpition
					loginErrorMessage = suggestion
				case .notAuthorized(let description, let suggestion, _):
					loginErrorTitle = description
					loginErrorMessage = suggestion
				default:
					loginErrorTitle = "Something Went Wrong."
					loginErrorMessage = "Please try again later."
			}
			showLoginError.toggle()
		}
		isLoading = false
	}
}

#Preview {
    PlayConnect.Login.Credentials()
		.environment(PlayConnect.Authorization.Manager(applicationState: PlayConnect.AppState.Manager()))
}
