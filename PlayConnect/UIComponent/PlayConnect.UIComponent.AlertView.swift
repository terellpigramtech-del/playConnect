import SwiftUI

// MARK: - Alert Type Enum
extension PlayConnect.UIComponent {
	enum PlayConnectAlertType {
		case success
		case error
		case warning
		case info
		
		var icon: String {
			switch self {
				case .success: return "checkmark.circle.fill"
				case .error: return "xmark.circle.fill"
				case .warning: return "exclamationmark.triangle.fill"
				case .info: return "info.circle.fill"
			}
		}
		
		var gradient: [Color] {
			switch self {
				case .success:
					return [
						Color(red: 0.0, green: 0.72, blue: 0.58),  // #00b894
						Color(red: 0.0, green: 0.81, blue: 0.79)   // #00cec9
					]
				case .error:
					return [
						Color(red: 0.84, green: 0.19, blue: 0.19), // #d63031
						Color(red: 1.0, green: 0.27, blue: 0.32)   // #ff4757
					]
				case .warning:
					return [
						Color(red: 1.0, green: 0.63, blue: 0.07),  // #ffa012
						Color(red: 0.95, green: 0.61, blue: 0.07)  // #f39c12
					]
				case .info:
					return [
						Color(red: 0.46, green: 0.73, blue: 1.0),  // #74b9ff
						Color(red: 0.04, green: 0.52, blue: 0.89)  // #0984e3
					]
			}
		}
	}
}


// MARK: - Custom Alert View
extension PlayConnect.UIComponent {
	struct PlayConnectAlert: View {
		let type: PlayConnectAlertType
		let title: String
		let message: String
		let primaryButtonTitle: String
		let secondaryButtonTitle: String?
		let primaryAction: () -> Void
		let secondaryAction: (() -> Void)?
		
		@State private var scale: CGFloat = 0.5
		@State private var opacity: Double = 0
		@State private var offsetY: CGFloat = 20
		@State private var iconScale: CGFloat = 0
		@State private var iconRotation: Double = -180
		
		var body: some View {
			ZStack {
				// Backdrop blur
				Color.black.opacity(0.4)
					.ignoresSafeArea()
					.opacity(opacity)
				
				// Alert card
				VStack(spacing: 0) {
					// Icon header with gradient
					ZStack {
						// Gradient background
						LinearGradient(
							gradient: Gradient(colors: type.gradient),
							startPoint: .topLeading,
							endPoint: .bottomTrailing
						)
						.frame(height: 120)
						
						// Decorative circles
						Circle()
							.fill(Color.white.opacity(0.15))
							.frame(width: 100, height: 100)
							.offset(x: -40, y: -20)
						
						Circle()
							.fill(Color.white.opacity(0.1))
							.frame(width: 60, height: 60)
							.offset(x: 50, y: 30)
						
						// Icon
						Image(systemName: type.icon)
							.font(.system(size: 50, weight: .bold))
							.foregroundColor(.white)
							.scaleEffect(iconScale)
							.rotationEffect(.degrees(iconRotation))
					}
					.frame(maxWidth: .infinity)
					
					// Content
					VStack(spacing: 16) {
						// Title
						Text(title)
							.font(.system(size: 22, weight: .bold, design: .default))
							.foregroundColor(Color(red: 0.18, green: 0.20, blue: 0.21)) // #2d3436
							.multilineTextAlignment(.center)
							.padding(.top, 24)
							.padding(.horizontal, 18)
						
						// Message
						Text(message)
							.font(.system(size: 15, weight: .regular))
							.foregroundColor(Color(red: 0.39, green: 0.43, blue: 0.45)) // #636e72
							.multilineTextAlignment(.center)
							.lineSpacing(4)
							.padding(.horizontal, 20)
						
						// Buttons
						VStack(spacing: 12) {
							// Primary button
							Button(action: {
								withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
									primaryAction()
								}
							}) {
								Text(primaryButtonTitle)
									.font(.system(size: 16, weight: .bold))
									.foregroundColor(.white)
									.frame(maxWidth: .infinity)
									.frame(height: 50)
									.background(
										LinearGradient(
											gradient: Gradient(colors: type.gradient),
											startPoint: .leading,
											endPoint: .trailing
										)
									)
									.cornerRadius(16)
									.shadow(color: type.gradient[0].opacity(0.3), radius: 8, x: 0, y: 4)
							}
							
							// Secondary button (if provided)
							if let secondaryTitle = secondaryButtonTitle,
							   let secondaryActionHandler = secondaryAction {
								Button(action: {
									withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
										secondaryActionHandler()
									}
								}) {
									Text(secondaryTitle)
										.font(.system(size: 16, weight: .semibold))
										.foregroundColor(Color(red: 0.39, green: 0.43, blue: 0.45))
										.frame(maxWidth: .infinity)
										.frame(height: 50)
										.background(Color(red: 0.95, green: 0.96, blue: 0.97)) // #f1f3f5
										.cornerRadius(16)
								}
							}
						}
						.padding(.horizontal, 24)
						.padding(.top, 8)
						.padding(.bottom, 24)
					}
					.background(Color.white)
				}
				.frame(width: 340)
				.cornerRadius(28)
				.shadow(color: .black.opacity(0.2), radius: 30, x: 0, y: 10)
				.scaleEffect(scale)
				.opacity(opacity)
				.offset(y: offsetY)
			}
			.onAppear {
				// Backdrop animation
				withAnimation(.easeOut(duration: 0.3)) {
					opacity = 1.0
				}
				
				// Card entrance animation
				withAnimation(.spring(response: 0.6, dampingFraction: 0.7, blendDuration: 0)) {
					scale = 1.0
					offsetY = 0
				}
				
				// Icon animation with delay
				withAnimation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.2)) {
					iconScale = 1.0
					iconRotation = 0
				}
			}
		}
	}
}


// MARK: - Alert Modifier
extension PlayConnect.UIComponent {
	struct PlayConnectAlertModifier: ViewModifier {
		@Binding var isPresented: Bool
		let type: PlayConnectAlertType
		let title: String
		let message: String
		let primaryButtonTitle: String
		let secondaryButtonTitle: String?
		let primaryAction: () -> Void
		let secondaryAction: (() -> Void)?
		
		func body(content: Content) -> some View {
			ZStack {
				content
				
				if isPresented {
					PlayConnectAlert(
						type: type,
						title: title,
						message: message,
						primaryButtonTitle: primaryButtonTitle,
						secondaryButtonTitle: secondaryButtonTitle,
						primaryAction: {
							dismissAlert()
							primaryAction()
						},
						secondaryAction: secondaryAction != nil ? {
							dismissAlert()
							secondaryAction?()
						} : nil
					)
					.transition(.opacity)
					.zIndex(1000)
				}
			}
			.animation(.easeInOut(duration: 0.3), value: isPresented)
		}
		
		private func dismissAlert() {
			isPresented = false
		}
	}
}

extension PlayConnect.UIComponent {
	
}

// MARK: - View Extension
extension View {
	func playConnectAlert(
		isPresented: Binding<Bool>,
		type: PlayConnect.UIComponent.PlayConnectAlertType,
		title: String,
		message: String,
		primaryButtonTitle: String = "OK",
		secondaryButtonTitle: String? = nil,
		primaryAction: @escaping () -> Void = {},
		secondaryAction: (() -> Void)? = nil
	) -> some View {
		self.modifier(
			PlayConnect.UIComponent.PlayConnectAlertModifier(
				isPresented: isPresented,
				type: type,
				title: title,
				message: message,
				primaryButtonTitle: primaryButtonTitle,
				secondaryButtonTitle: secondaryButtonTitle,
				primaryAction: primaryAction,
				secondaryAction: secondaryAction
			)
		)
	}
}

// MARK: - Toast Notification (Bonus)
extension PlayConnect.UIComponent {
	struct PlayConnectToast: View {
		let type: PlayConnectAlertType
		let message: String
		@Binding var isShowing: Bool
		
		@State private var offsetY: CGFloat = -100
		@State private var opacity: Double = 0
		
		var body: some View {
			VStack {
				HStack(spacing: 12) {
					// Icon
					Image(systemName: type.icon)
						.font(.system(size: 20, weight: .bold))
						.foregroundColor(.white)
					
					// Message
					Text(message)
						.font(.system(size: 14, weight: .semibold))
						.foregroundColor(.white)
						.lineLimit(2)
					
					Spacer()
				}
				.padding(16)
				.background(
					LinearGradient(
						gradient: Gradient(colors: type.gradient),
						startPoint: .leading,
						endPoint: .trailing
					)
				)
				.cornerRadius(16)
				.shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
				.padding(.horizontal, 20)
				.offset(y: offsetY)
				.opacity(opacity)
				
				Spacer()
			}
			.onAppear {
				// Slide down animation
				withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
					offsetY = 60
					opacity = 1.0
				}
				
				// Auto dismiss after 3 seconds
				DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
					withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
						offsetY = -100
						opacity = 0
					}
					
					DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
						isShowing = false
					}
				}
			}
		}
	}
}


// MARK: - Toast Modifier
struct PlayConnectToastModifier: ViewModifier {
	@Binding var isShowing: Bool
	let type: PlayConnect.UIComponent.PlayConnectAlertType
	let message: String
	
	func body(content: Content) -> some View {
		ZStack {
			content
			
			if isShowing {
				PlayConnect.UIComponent.PlayConnectToast(type: type, message: message, isShowing: $isShowing)
					.zIndex(1000)
			}
		}
	}
}

// MARK: - Toast Extension
extension View {
	func playConnectToast(
		isShowing: Binding<Bool>,
		type: PlayConnect.UIComponent.PlayConnectAlertType,
		message: String
	) -> some View {
		self.modifier(
			PlayConnectToastModifier(
				isShowing: isShowing,
				type: type,
				message: message
			)
		)
	}
}

// MARK: - Demo/Preview View
struct PlayConnectAlertDemo: View {
	@State private var showSuccessAlert = false
	@State private var showErrorAlert = false
	@State private var showWarningAlert = false
	@State private var showInfoAlert = false
	@State private var showToast = false
	
	var body: some View {
		ZStack {
			// Background
			LinearGradient(
				gradient: Gradient(colors: [
					Color(red: 1.0, green: 0.42, blue: 0.62),
					Color(red: 0.77, green: 0.27, blue: 0.41)
				]),
				startPoint: .topLeading,
				endPoint: .bottomTrailing
			)
			.ignoresSafeArea()
			
			ScrollView {
				VStack(spacing: 20) {
					Text("PlayConnect Alerts Demo")
						.font(.system(size: 28, weight: .bold))
						.foregroundColor(.white)
						.padding(.top, 60)
					
					// Alert Buttons
					VStack(spacing: 16) {
						alertButton(title: "Success Alert", color: .green) {
							showSuccessAlert = true
						}
						
						alertButton(title: "Error Alert", color: .red) {
							showErrorAlert = true
						}
						
						alertButton(title: "Warning Alert", color: .orange) {
							showWarningAlert = true
						}
						
						alertButton(title: "Info Alert", color: .blue) {
							showInfoAlert = true
						}
						
						alertButton(title: "Show Toast", color: .purple) {
							showToast = true
						}
					}
					.padding(.horizontal, 24)
				}
			}
		}
		// Success Alert
		.playConnectAlert(
			isPresented: $showSuccessAlert,
			type: .success,
			title: "Session Started! 🎉",
			message: "Your playdate session has been created and 8 parents have been notified.",
			primaryButtonTitle: "Got It",
			secondaryButtonTitle: "View Details",
			primaryAction: {
				print("Primary action tapped")
			},
			secondaryAction: {
				print("Secondary action tapped")
			}
		)
		// Error Alert
		.playConnectAlert(
			isPresented: $showErrorAlert,
			type: .error,
			title: "Connection Failed",
			message: "We couldn't connect to the server. Please check your internet connection and try again.",
			primaryButtonTitle: "Retry",
			secondaryButtonTitle: "Cancel",
			primaryAction: {
				print("Retry tapped")
			},
			secondaryAction: {
				print("Cancel tapped")
			}
		)
		// Warning Alert
		.playConnectAlert(
			isPresented: $showWarningAlert,
			type: .warning,
			title: "Location Required",
			message: "To start a playdate session, we need access to your location. Would you like to enable it now?",
			primaryButtonTitle: "Enable Location",
			secondaryButtonTitle: "Not Now",
			primaryAction: {
				print("Enable location tapped")
			},
			secondaryAction: {
				print("Not now tapped")
			}
		)
		// Info Alert
		.playConnectAlert(
			isPresented: $showInfoAlert,
			type: .info,
			title: "Upgrade to Premium",
			message: "Unlock unlimited friend groups, priority notifications, and exclusive playdate spots.",
			primaryButtonTitle: "Learn More",
			secondaryButtonTitle: "Maybe Later",
			primaryAction: {
				print("Learn more tapped")
			},
			secondaryAction: {
				print("Maybe later tapped")
			}
		)
		// Toast
		.playConnectToast(
			isShowing: $showToast,
			type: .success,
			message: "Playdate invitation sent to Mom Squad!"
		)
	}
	
	private func alertButton(title: String, color: Color, action: @escaping () -> Void) -> some View {
		Button(action: action) {
			Text(title)
				.font(.system(size: 16, weight: .bold))
				.foregroundColor(.white)
				.frame(maxWidth: .infinity)
				.frame(height: 56)
				.background(color)
				.cornerRadius(16)
				.shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
		}
	}
}

// MARK: - Preview
struct PlayConnectAlertDemo_Previews: PreviewProvider {
	static var previews: some View {
		PlayConnectAlertDemo()
	}
}
