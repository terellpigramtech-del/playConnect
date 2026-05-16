import SwiftUI
import Amplify

extension PlayConnect.SignUp {
    struct CreateAccount {
        @State var email: String = ""
        @State var password: String = ""
        @State var confirmPassword: String = ""
        @State var agreeToTermsOfServiceAndPrivacyPolicy: Bool = false
        @State var canContinue: Bool = false
		@State private var isLoading: Bool = false
		@State private var showOTP: Bool = false
		@Environment(PlayConnect.Authorization.Manager.self) var authorizationManager
		
		private var signUpManager: PlayConnect.SignUp.Manager {
			PlayConnect.SignUp.Manager(authorizationManager: authorizationManager)
		}
    }
}

extension PlayConnect.SignUp.CreateAccount: View {
    var body: some View {
		NavigationStack {
			ZStack {
				ScrollView {
					VStack(alignment: .leading, spacing: 16) {
						HStack {
							Text("Create Account")
								.font(.title)
								.bold()
							Spacer()
						}
						
						HStack {
							Text("Let's start with your email and password")
								.foregroundStyle(Color.gray)
						}
						.padding(.top, 5)
						
						PlayConnect.UIComponent.BasicSection(title: "Email Address") {
							PlayConnect.UIComponent.BasicTextField(
								placeHolder: "your@email",
								text: $email
							)
						}
						
						PlayConnect.UIComponent.BasicSection(title: "Password") {
							PlayConnect.UIComponent.BasicTextField(
								placeHolder: "At least 8 characters",
								text: $password
							)
						}
						
						PlayConnect.UIComponent.PasswordStatus(password: password)
						
						PlayConnect.UIComponent.BasicSection(title: "Confirm Password") {
							PlayConnect.UIComponent.BasicTextField(
								placeHolder: "Re-enter password",
								text: $confirmPassword
							)
						}
						
						HStack (alignment: .top){
							PlayConnect.UIComponent.BasicCheckbox(isChecked: $agreeToTermsOfServiceAndPrivacyPolicy)
							Text("I agree to the Terms of Service and Privacy Policy")
						}
						
						PlayConnect.UIComponent.BasicButton(
							variant: .primary,
							disabled: !canContinue
						) {
							Task {
								isLoading = true
								let result = await signUpManager.setCredentials(
									email: email,
									password: password,
									agreeToTermsAndPolicy: true
								)
								isLoading = false
								
								if let result {
									switch result {
										case .confirmUser(let details, let info, let userid):
											showOTP = true
										case .completeAutoSignIn(let session):
											PlayConnect.Logger.debug("completeAutoSignIn")
											print("completeAutoSignIn")
											PlayConnect.Logger.debug(session)
										case .done:
											PlayConnect.Logger.debug("donwi with signin")
									}
								}
							}
						} label: {
							Text("Continue")
								.frame(maxWidth: .infinity)
						}
						.disabled(!canContinue)
						
					}
					.padding()
				}
			}
			.onChange(of: email) { oldValue, newValue in
				canContinue = passEvaluation()
			}
			.onChange(of: password) { oldValue, newValue in
				canContinue = passEvaluation()
			}
			.onChange(of: confirmPassword) { oldValue, newValue in
				canContinue = passEvaluation()
			}
			.onChange(of: agreeToTermsOfServiceAndPrivacyPolicy) { oldValue, newValue in
				canContinue = passEvaluation()
			}
			.navigationDestination(isPresented: $showOTP) {
				PlayConnect.SignUp.ConfirmOTP(email: email)
			}
			.loadingOverlay(isLoading: $isLoading)
		}
    }
}

extension PlayConnect.SignUp.CreateAccount {
    private func passEvaluation() -> Bool {
        if !email.isValidEmail {
            return false
        }
        
        if password.isValidPassword() != (true, true, true, true, true) {
            return false
        }
        
        if confirmPassword != password {
            return false
        }
        
        if agreeToTermsOfServiceAndPrivacyPolicy == false {
            return false
        }
        return true
    }
    
    private func updatePasswordValidationStatus() {
        
    }
}
#Preview {
    PlayConnect.SignUp.CreateAccount()
}
