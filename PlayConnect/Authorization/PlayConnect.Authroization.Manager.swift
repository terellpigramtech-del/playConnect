import SwiftUI
import Combine
import AuthenticationServices
import Amplify
import AWSAPIPlugin
import AWSCognitoAuthPlugin
import OSLog



extension PlayConnect.Authorization {
	
	/// A manager class responsible for handling all authentication and authorization operations
	/// within the PlayConnect application.
	///
	/// This class provides a centralized interface for user authentication, including sign in,
	/// sign up, password reset, OTP verification, and session management. It integrates with
	/// AWS Amplify and Cognito to provide secure authentication services.
	///
	/// ## Topics
	///
	/// ### Authentication State
	/// - ``authStatus``
	///
	/// ### Sign In & Sign Out
	/// - ``handleAuthorization(with:password:)``
	/// - ``logout()``
	/// - ``checkUserStatus()``
	///
	/// ### Sign Up & Verification
	/// - ``signUp(email:password:)``
	/// - ``verifySignUpOTP(username:otpCode:)``
	/// - ``verfyCode(username:code:)``
	/// - ``resendCode(username:)``
	///
	/// ### Password Reset
	/// - ``sendOTP(to:completion:)``
	/// - ``confirmReset(username:otpCode:newPassword:completion:)``
	///
	/// ### Session Management
	/// - ``getCurrentSession()``
	/// - ``observeAuthEvents()``
	///
	/// ## Usage
	///
	/// ```swift
	/// let authManager = PlayConnect.Authorization.Manager()
	///
	/// // Sign in a user
	/// await authManager.handleAuthorization(
	///     with: "user@example.com",
	///     password: "SecurePassword123"
	/// )
	///
	/// // Check current auth status
	/// if authManager.authStatus == .signedIn {
	///     print("User is authenticated")
	/// }
	/// ```
	@Observable
	class Manager {
		/// Initializes a new authorization manager instance.
		///
		/// During initialization, the manager:
		/// 1. Configures the Amplify framework with AWS Cognito authentication plugin
		/// 2. Fetches the current user session to determine initial auth state
		///
		/// Both operations are performed asynchronously in a background task.
		init(applicationState: PlayConnect.AppState.Manager) {
			self.applicationState = applicationState
			
			Task {
				await configureAmplify()
				await getCurrentSession()
				observeAuthEvents()
			}
		}
		
		private var applicationState: PlayConnect.AppState.Manager
		/// Status codes for OTP (One-Time Password) verification operations.
		enum OTPVerificationStatus {
			/// The OTP verification was successful.
			case success
			
			/// The OTP verification failed.
			case failed
		}
		
		/// Signs the current user out of the application.
		///
		/// This method performs a sign out operation through AWS Amplify, clearing
		/// the user's authentication session. After calling this method, the user
		/// will need to sign in again to access protected resources.
		///
		/// The method automatically triggers auth event observers which will update
		/// the ``authStatus`` property to `.signedOut`.
		///
		/// - Note: This is an asynchronous operation that should be awaited.
		///
		/// ## Example
		///
		/// ```swift
		/// await authManager.logout()
		/// ```
		internal func logout() async {
			_ = await Amplify.Auth.signOut()
		}
		
		/// Configures the Amplify framework with necessary authentication plugins.
		///
		/// This private method initializes the AWS Cognito authentication plugin and
		/// configures Amplify with the application's settings from `amplifyOutputs`.
		///
		/// - Important: This method should only be called once during initialization.
		///   Calling it multiple times may result in configuration errors.
		///
		/// Any configuration errors are dumped to the console for debugging purposes.
		private func configureAmplify() async {
			do {
				try Amplify.add(plugin: AWSCognitoAuthPlugin())
				try Amplify.add(plugin: AWSAPIPlugin())
				try Amplify.configure(with: .amplifyOutputs)
				PlayConnect.Logger.auth.info("Amplify configured successfully")
			} catch {
				PlayConnect.Logger.logAmplifyConfigurationError(error)
			}
		}
		
		/// Updates the authentication status with animation.
		///
		/// This private helper method updates the ``authStatus`` property within an
		/// animation block, ensuring smooth visual transitions in the UI when the
		/// authentication state changes.
		///
		/// - Parameter newState: The new authentication status to set.
		private func updateAppState(to newState: PlayConnect.AppState.ApplicationState) {
			withAnimation {
				applicationState.currentState = newState
			}
		}
		
		/// Authenticates a user with their email and password.
		///
		/// This method attempts to sign in a user using their credentials. Upon successful
		/// authentication, it handles various next steps required by the authentication flow,
		/// such as password changes or multi-factor authentication.
		///
		/// - Parameters:
		///   - email: The user's email address, used as the username.
		///   - password: The user's password.
		///
		/// - Note: The method handles different authentication challenges automatically:
		///   - `.confirmSignInWithNewPassword`: User needs to change their password
		///   - `.done`: Sign in is complete and ``authStatus`` is updated to `.signedIn`
		///
		/// ## Example
		///
		/// ```swift
		/// await authManager.handleAuthorization(
		///     with: "user@example.com",
		///     password: "MySecurePassword"
		/// )
		/// ```
		///
		/// - Important: Any sign in errors (such as invalid credentials or user not found)
		///   are printed to the console for debugging.
		internal func handleAuthorization(with email: String, password: String) async throws(AuthError) {
			do {
				PlayConnect.Logger.auth.info("Sign in attempt for user: \(email, privacy: .private)")
				let result = try await Amplify.Auth.signIn(
					username: email,
					password: password
				)
				
				switch result.nextStep {
					case .confirmSignInWithNewPassword:
						PlayConnect.Logger.auth.notice("New password required for user: \(email, privacy: .private)")
						// Logic: Transition to a "Change Password" UI
						
					case .confirmSignInWithSMSMFACode(let deliveryDetails, let info):
						PlayConnect.Logger.auth.info("SMS MFA required. Details: \(String(describing: deliveryDetails))")
						PlayConnect.Logger.auth.info("Info: \(String(describing: info))")
						// Logic: Show MFA input field
						
					case .confirmSignInWithCustomChallenge(let parameters):
						PlayConnect.Logger.auth.info("Custom challenge received: \(parameters?.description ?? "")")
						
					case .confirmSignUp(let deliveryDetails):
						PlayConnect.Logger.auth.notice("User not confirmed. Delivery details: \(String(describing: deliveryDetails))")
						// Logic: Redirect to OTP/Verification screen
						
					case .resetPassword(let deliveryDetails):
						PlayConnect.Logger.auth.notice("Password reset required: \(String(describing: deliveryDetails))")
						
					case .done:
						PlayConnect.Logger.auth.info("Sign in complete for user: \(email, privacy: .private)")
						updateAppState(to: .signedIn)
						
					default:
						PlayConnect.Logger.auth.warning("Unhandled authentication challenge: \(String(describing: result.nextStep))")
				}
				
			} catch let error as AuthError {
				throw error
			} catch {
				PlayConnect.Logger.logAuthError(error, operation: "Sign In", username: email)
			}
		}
		
		private func handleSpecificAuthError(_ error: AuthError, email: String) {
			switch error {
				case .notAuthorized(let message, _, _):
					PlayConnect.Logger.auth.error("Invalid credentials for \(email): \(message)")
				
				case .service(let message, _, let underlyingError):
					PlayConnect.Logger.auth.error("AWS Service error: \(message). Underlying: \(String(describing: underlyingError))")
				default:
					PlayConnect.Logger.auth.error("Amplify Auth error: \(error.localizedDescription)")
			}
		}
		
		/// Retrieves and validates the current authentication session.
		///
		/// This private method fetches the current user's authentication session from
		/// AWS Amplify and updates the ``authStatus`` accordingly. If no valid session
		/// exists, the user is marked as signed out.
		///
		/// - Note: This method is called during initialization to determine the initial
		///   authentication state of the application.
		private func getCurrentSession() async {
			let session = try? await Amplify.Auth.fetchAuthSession()
			guard let session else {
				updateAppState(to: .signedOut)
				return
			}
			updateAppState(to: session.isSignedIn ? .signedIn : .signedOut)
		}
		
		/// Observes and responds to authentication events from AWS Amplify.
		///
		/// This method sets up a listener for authentication-related events broadcasted
		/// through Amplify's Hub system. It automatically updates the ``authStatus``
		/// when users sign in, sign out, or when their session expires.
		///
		/// The following events are handled:
		/// - `signedIn`: Updates status to `.signedIn`
		/// - `signedOut`: Updates status to `.signedOut`
		/// - `sessionExpired`: Updates status to `.signedOut`
		///
		/// - Important: The listener uses a weak reference to `self` to prevent retain cycles.
		///
		/// ## Example
		///
		/// ```swift
		/// authManager.observeAuthEvents()
		/// // Now the manager will automatically respond to auth state changes
		/// ```
		internal func observeAuthEvents() {
			PlayConnect.Logger.auth.info("Auth event observation started")
			_ = Amplify.Hub.listen(to: .auth) { [weak self] payload in
				PlayConnect.Logger.auth.debug("Auth event received: \(payload.eventName)")
				switch payload.eventName {
					case HubPayload.EventName.Auth.signedIn:
						PlayConnect.Logger.auth.info("User signed in")
						self?.updateAppState(to: .signedIn)
					case HubPayload.EventName.Auth.signedOut:
						PlayConnect.Logger.auth.info("User signed out")
						self?.updateAppState(to: .signedOut)
					case HubPayload.EventName.Auth.sessionExpired:
						PlayConnect.Logger.auth.warning("User session expired")
						self?.updateAppState(to: .signedOut)
					default:
						return
				}
			}
		}
		
		/// Checks and updates the current user's authentication status.
		///
		/// This method fetches the current authentication session and updates the
		/// ``authStatus`` property based on whether the user is signed in or not.
		/// It's useful for verifying the user's authentication state at specific
		/// points in the application lifecycle.
		///
		/// - Note: If the session fetch fails, the user is marked as signed out.
		///
		/// ## Example
		///
		/// ```swift
		/// // Check auth status when app becomes active
		/// await authManager.checkUserStatus()
		/// ```
		internal func checkUserStatus() async {
			do {
				let session = try await Amplify.Auth.fetchAuthSession()
				if session.isSignedIn {
					PlayConnect.Logger.auth.info("User is signed in")
					self.updateAppState(to: .signedIn)
				} else {
					PlayConnect.Logger.auth.info("User is a guest or signed out")
					self.updateAppState(to: .signedOut)
				}
			} catch {
				PlayConnect.Logger.logAuthError(error, operation: "Fetch Session")
				updateAppState(to: .signedOut)
			}
		}
		
		/// Initiates a password reset by sending an OTP to the user's email.
		///
		/// This method starts the password reset flow by requesting a one-time password
		/// (OTP) to be sent to the specified email address. The OTP can then be used with
		/// ``confirmReset(username:otpCode:newPassword:completion:)`` to complete the
		/// password reset process.
		///
		/// - Parameters:
		///   - email: The email address of the user requesting a password reset.
		///   - completion: A closure that is called when the OTP has been successfully sent.
		///
		/// The method handles two possible outcomes:
		/// - `.confirmResetPasswordWithCode`: An OTP has been sent (most common case)
		/// - `.done`: Password reset completed without requiring a code (rare)
		///
		/// ## Example
		///
		/// ```swift
		/// await authManager.sendOTP(to: "user@example.com") {
		///     // Navigate to OTP entry screen
		///     showOTPScreen = true
		/// }
		/// ```
		///
		/// - Note: The delivery details indicate whether the code was sent via SMS or email.
		internal func sendOTP(to email: String, completion: () -> ()) async {
			do {
				PlayConnect.Logger.auth.info("Password reset requested for: \(email, privacy: .private)")
				let result = try await Amplify.Auth.resetPassword(for: email)
				
				switch result.nextStep {
					case .confirmResetPasswordWithCode(let deliveryDetails, _):
						PlayConnect.Logger.auth.info("Password reset code sent to: \(String(describing: deliveryDetails))")
						completion()
					case .done:
						PlayConnect.Logger.auth.notice("Password reset completed without code")
						completion()
				}
			} catch {
				PlayConnect.Logger.logAuthError(error, operation: "Password Reset Request", username: email)
			}
		}
		
		/// Verifies a user's account using an OTP received after sign up.
		///
		/// This method confirms a user's sign up by validating the OTP code sent to
		/// their email or phone number. This is typically called after a user creates
		/// an account and receives a verification code.
		///
		/// - Parameters:
		///   - username: The username (typically email) of the user to verify.
		///   - otpCode: The one-time password code received by the user.
		///
		/// - Note: The method automatically trims whitespace from the OTP code before
		///   verification to handle user input errors.
		///
		/// ## Example
		///
		/// ```swift
		/// await authManager.verifySignUpOTP(
		///     username: "user@example.com",
		///     otpCode: "123456"
		/// )
		/// ```
		///
		/// - Important: If verification fails, the error is logged to the console.
		///   Check for `AuthError` types for specific failure reasons.
		internal func verifySignUpOTP(username: String, otpCode: String) async {
			do {
				PlayConnect.Logger.auth.debug("Verifying sign up for: \(username, privacy: .private) with code: \(otpCode, privacy: .private)")
				let result = try await Amplify.Auth.confirmSignUp(
					for: username,
					confirmationCode: otpCode.trimmingCharacters(in: .whitespacesAndNewlines)
				)
				
				if result.isSignUpComplete {
					PlayConnect.Logger.auth.info("User verification complete for: \(username, privacy: .private)")
				} else {
					PlayConnect.Logger.auth.notice("Additional verification steps required: \(String(describing: result.nextStep))")
				}
			} catch let error as AuthError {
				PlayConnect.Logger.logAuthError(error, operation: "Sign Up Verification", username: username)
			} catch {
				PlayConnect.Logger.auth.error("Unexpected verification error: \(error.localizedDescription)")
			}
		}
		
		/// Resends a verification code to a user who hasn't completed sign up.
		///
		/// This method is useful when a user didn't receive their initial verification
		/// code or if the code has expired. It triggers a new verification code to be
		/// sent to the user's registered contact method (email or phone).
		///
		/// - Parameter username: The username (typically email) of the user requesting
		///   a new code.
		///
		/// ## Example
		///
		/// ```swift
		/// await authManager.resendCode(username: "user@example.com")
		/// ```
		///
		/// - Note: The destination where the code was sent is logged to the console.
		internal func resendCode(username: String) async {
			do {
				PlayConnect.Logger.auth.info("Resending verification code for: \(username, privacy: .private)")
				let resendResult = try await Amplify.Auth.resendSignUpCode(for: username)
				PlayConnect.Logger.auth.info("Verification code resent to: \(String(describing: resendResult.destination))")
			} catch {
				PlayConnect.Logger.logAuthError(error, operation: "Resend Verification Code", username: username)
			}
		}
		
		/// Completes the password reset process with an OTP and new password.
		///
		/// This method is the second step in the password reset flow, following
		/// ``sendOTP(to:completion:)``. It validates the OTP code and sets the
		/// new password for the user's account.
		///
		/// - Parameters:
		///   - username: The username (typically email) of the user resetting their password.
		///   - otpCode: The one-time password code received by the user.
		///   - newPassword: The new password to set for the account.
		///   - completion: A closure called when the password has been successfully reset.
		///
		/// ## Example
		///
		/// ```swift
		/// await authManager.confirmReset(
		///     username: "user@example.com",
		///     otpCode: "123456",
		///     newPassword: "NewSecurePassword123"
		/// ) {
		///     // Navigate to sign in screen
		///     showSignInScreen = true
		/// }
		/// ```
		///
		/// - Important: Ensure the new password meets your application's password
		///   requirements (complexity, length, etc.) before calling this method.
		internal func confirmReset(
			username: String,
			otpCode: String,
			newPassword: String,
			completion: () -> ()
		) async {
			do {
				PlayConnect.Logger.auth.info("Confirming password reset for: \(username, privacy: .private)")
				try await Amplify.Auth.confirmResetPassword(
					for: username,
					with: newPassword,
					confirmationCode: otpCode
				)
				PlayConnect.Logger.auth.info("Password reset successful for: \(username, privacy: .private)")
				completion()
			} catch let error as AuthError {
				PlayConnect.Logger.logAuthError(error, operation: "Confirm Password Reset", username: username)
			} catch {
				PlayConnect.Logger.auth.error("Unexpected password reset error: \(error.localizedDescription)")
			}
		}
		
		/// Registers a new user account with email and password.
		///
		/// This method initiates the sign up process for a new user. Upon successful
		/// registration, the user will typically receive a verification code that must
		/// be confirmed using ``verifySignUpOTP(username:otpCode:)`` or
		/// ``verfyCode(username:code:)`` before they can sign in.
		///
		/// - Parameters:
		///   - email: The email address for the new account (used as username).
		///   - password: The password for the new account.
		///
		/// - Returns: An optional `AuthSignUpStep` indicating the next step in the
		///   sign up process, or `nil` if sign up failed.
		///
		/// The returned step typically indicates that email verification is required
		/// before the account is fully activated.
		///
		/// ## Example
		///
		/// ```swift
		/// if let nextStep = await authManager.signUp(
		///     email: "newuser@example.com",
		///     password: "SecurePassword123"
		/// ) {
		///     // Handle next step (usually verification)
		///     print("Next step: \(nextStep)")
		/// }
		/// ```
		///
		/// - Note: Errors during sign up (such as weak passwords or existing accounts)
		///   are logged to the console and result in a `nil` return value.
		internal func signUp(
			email: String,
			password: String
		) async -> AuthSignUpStep? {
			do {
				PlayConnect.Logger.auth.info("Sign up attempt for: \(email, privacy: .private)")
				let result = try await Amplify.Auth.signUp(username: email, password: password)
				PlayConnect.Logger.auth.info("Sign up successful for: \(email, privacy: .private). Next step: \(String(describing: result.nextStep))")
				return result.nextStep
			} catch {
				PlayConnect.Logger.logAuthError(error, operation: "Sign Up", username: email)
				return nil
			}
		}
		
		/// Verifies a user's sign up with a confirmation code.
		///
		/// This is an alternative throwing version of ``verifySignUpOTP(username:otpCode:)``
		/// that allows the caller to handle errors directly using try/catch.
		///
		/// - Parameters:
		///   - username: The username (typically email) of the user to verify.
		///   - code: The verification code received by the user.
		///
		/// - Returns: An `AuthSignUpResult` indicating whether sign up is complete
		///   and any additional steps required.
		///
		/// - Throws: An `AuthError` if verification fails, or other errors for
		///   unexpected failures.
		///
		/// ## Example
		///
		/// ```swift
		/// do {
		///     let result = try await authManager.verfyCode(
		///         username: "user@example.com",
		///         code: "123456"
		///     )
		///     if result.isSignUpComplete {
		///         print("Verification successful!")
		///     }
		/// } catch {
		///     print("Verification failed: \(error)")
		/// }
		/// ```
		///
		internal func verifyCode(username: String, code: String) async throws -> AuthSignUpResult {
			do {
				return try await Amplify.Auth.confirmSignUp(for: username, confirmationCode: code)
			} catch let error as AuthError {
				throw error
			} catch {
				throw error
			}
		}
	}
}
