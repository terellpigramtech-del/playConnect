import AuthenticationServices
import SwiftUI

extension PlayConnect.UIComponent {
    struct SignInWithAppleBtn{
		internal var handleAuthorization: (ASAuthorization) -> Void
    }
}

extension PlayConnect.UIComponent.SignInWithAppleBtn: View {
    var body: some View {
        SignInWithAppleButton(.signIn) { request in
            request.requestedScopes = [.fullName, .email]
        } onCompletion: { result in
            switch result {
            case .success(let auth):
                handleAuthorization(auth)
            case .failure(let error):
                print("Authorization Failed: \(error)")
            }
        }
		.frame(height: 60)
        .frame(maxWidth: .infinity)
    }
}



#Preview {
    VStack {
        PlayConnect.UIComponent.SignInWithAppleBtn { authorization in
            print("Preview: Authorization received")
        }
    }
    .padding()
}
