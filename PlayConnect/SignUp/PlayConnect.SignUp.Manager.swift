import SwiftUI
import Combine
import Amplify

extension PlayConnect.SignUp {
	
	@Observable
	class Manager {
		
		init(authorizationManager: PlayConnect.Authorization.Manager){
			self.authorizationManager = authorizationManager
		}
		
		private var email: String?
		private var password: String?
		private var agreeToTermsAndPolicy: Bool = false
		private var firstName: String?
		private var lastName: String?
		private var phoneNumber: Int?
		private var profileImage: String? // base64
		private var aboutMe: String?
		private var children: [PlayConnect.Model.Child] = []
		private var authorizationManager: PlayConnect.Authorization.Manager
		
		internal func setCredentials(
			email: String,
			password: String,
			agreeToTermsAndPolicy: Bool
		) async -> AuthSignUpStep? {
			self.email = email
			self.password = password
			self.agreeToTermsAndPolicy = agreeToTermsAndPolicy
			
			return await authorizationManager.signUp(email: email, password: password)
		}
		
		internal func setProfileInfo(
			firstName: String,
			lastName: String,
			profileImage: String, // base64
			phoneNumber: Int?,
			aboutMe: String?
		) async {
			self.firstName = firstName
			self.lastName = lastName
			self.profileImage = profileImage
			self.phoneNumber = phoneNumber
			self.aboutMe = aboutMe
		}
		
		internal func addChildren(
			_ children: [PlayConnect.Model.Child]
		) {
			self.children = children
		}
	}
}
