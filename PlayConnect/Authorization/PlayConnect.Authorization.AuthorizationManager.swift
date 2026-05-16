import SwiftUI
import Combine
import AuthenticationServices
import Amplify
import AWSCognitoAuthPlugin

/// A protocol defining the interface for authentication and authorization operations.
///
/// Conforming types must provide implementations for user authentication, sign up,
/// password management, and session handling operations.
extension PlayConnect.Authorization {
	protocol AuthorizationManager {
		
		/// The current authentication status of the user.
		var authStatus: PlayConnect.AppState.ApplicationState { get }
		
		// MARK: - Sign In & Sign Out
		
		/// Authenticates a user with their email and password.
		///
		/// - Parameters:
		///   - email: The user's email address, used as the username.
		///   - password: The user's password.
		func handleAuthorization(with email: String, password: String) async
		
		/// Signs the current user out of the application.
		func logout() async
		
		/// Checks and updates the current user's authentication status.
		func checkUserStatus() async
		
		// MARK: - Sign Up & Verification
		
		/// Registers a new user account with email and password.
		///
		/// - Parameters:
		///   - email: The email address for the new account (used as username).
		///   - password: The password for the new account.
		/// - Returns: An optional `AuthSignUpStep` indicating the next step in the
		///   sign up process, or `nil` if sign up failed.
		func signUp(email: String, password: String) async -> AuthSignUpStep?
		
		/// Verifies a user's account using an OTP received after sign up.
		///
		/// - Parameters:
		///   - username: The username (typically email) of the user to verify.
		///   - otpCode: The one-time password code received by the user.
		func verifySignUpOTP(username: String, otpCode: String) async
		
		/// Verifies a user's sign up with a confirmation code.
		///
		/// - Parameters:
		///   - username: The username (typically email) of the user to verify.
		///   - code: The verification code received by the user.
		/// - Returns: An `AuthSignUpResult` indicating whether sign up is complete.
		/// - Throws: An `AuthError` if verification fails.
		func verifyCode(username: String, code: String) async throws -> AuthSignUpResult
		
		/// Resends a verification code to a user who hasn't completed sign up.
		///
		/// - Parameter username: The username (typically email) of the user requesting a new code.
		func resendCode(username: String) async
		
		// MARK: - Password Reset
		
		/// Initiates a password reset by sending an OTP to the user's email.
		///
		/// - Parameters:
		///   - email: The email address of the user requesting a password reset.
		///   - completion: A closure that is called when the OTP has been successfully sent.
		func sendOTP(to email: String, completion: () -> ()) async
		
		/// Completes the password reset process with an OTP and new password.
		///
		/// - Parameters:
		///   - username: The username (typically email) of the user resetting their password.
		///   - otpCode: The one-time password code received by the user.
		///   - newPassword: The new password to set for the account.
		///   - completion: A closure called when the password has been successfully reset.
		func confirmReset(username: String, otpCode: String, newPassword: String, completion: () -> ()) async
		
		// MARK: - Session Management
		
		/// Observes and responds to authentication events.
		func observeAuthEvents()
	}
}
