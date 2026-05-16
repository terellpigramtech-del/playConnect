import SwiftUI

// MARK: - Gradient Background View Modifier
struct PlayConnectGradientBackground: ViewModifier {
	func body(content: Content) -> some View {
		ZStack {
			// Background gradient
			LinearGradient(
				gradient: Gradient(colors: [
					Color(red: 1.0, green: 0.42, blue: 0.62),  // #FF6B9D
					Color(red: 0.77, green: 0.27, blue: 0.41)  // #C44569
				]),
				startPoint: .topLeading,
				endPoint: .bottomTrailing
			)
			.ignoresSafeArea()
			
			content
		}
	}
}

extension View {
	func playConnectGradientBackground() -> some View {
		modifier(PlayConnectGradientBackground())
	}
}

// MARK: - Loading Overlay View Modifier
struct LoadingOverlay: ViewModifier {
	@Binding var isLoading: Bool
	var variant: PlayConnect.UIComponent.LoadingView.Variant
	var withFloatingBackground: Bool
	
	func body(content: Content) -> some View {
		ZStack {
			content
			
			if isLoading {
				PlayConnect.UIComponent.LoadingView(
					variant: variant,
					withFloadingBackground: withFloatingBackground
				)
				.ignoresSafeArea()
				.transition(.opacity)
			}
		}
		.animation(.easeInOut(duration: 0.3), value: isLoading)
	}
}

extension View {
	/// Adds a loading overlay that can be shown/hidden with a binding
	/// - Parameters:
	///   - isLoading: Binding to control visibility of the loading view
	///   - variant: The style of loading animation (default: .logoWithAnimation)
	///   - withFloatingBackground: Whether to show floating shapes and icons (default: false)
	func loadingOverlay(
		isLoading: Binding<Bool>,
		variant: PlayConnect.UIComponent.LoadingView.Variant = .dots,
		withFloatingBackground: Bool = false
	) -> some View {
		modifier(LoadingOverlay(
			isLoading: isLoading,
			variant: variant,
			withFloatingBackground: withFloatingBackground
		))
	}
}

extension PlayConnect.UIComponent {
	struct LoadingView {
		var variant: Variant = .logoWithAnimation
		var withFloadingBackground: Bool = false
	}
}

extension PlayConnect.UIComponent.LoadingView {
	enum Variant {
		case logoWithAnimation
		case dots
		case text
		case progressBar
	}
}


// MARK: - Main Loading View
extension PlayConnect.UIComponent.LoadingView: View {
	var body: some View {
		ZStack {
			Color.black.opacity(0.4)
				.ignoresSafeArea()
				.blur(radius: 0, opaque: true)
			
			if withFloadingBackground {
				// Floating background shapes
				FloatingBackgroundShapes()
				
				// Floating playful icons
				FloatingIcons()
			}
			
			// Main content
			VStack(spacing: 20) {
				switch variant {
					case .logoWithAnimation:
						LogoWithAnimations()
					case .dots:
						BouncingDots()
					case .text:
						LoadingText()
					case .progressBar:
						ProgressBar()
						
				}
			}
		}
	}
}

// MARK: - Floating Background Shapes
struct FloatingBackgroundShapes: View {
	@State private var isAnimating = false
	
	var body: some View {
		ZStack {
			// Shape 1
			Circle()
				.fill(Color.white.opacity(0.15))
				.frame(width: 300, height: 300)
				.offset(x: -150, y: -250)
				.offset(y: isAnimating ? -30 : 0)
				.scaleEffect(isAnimating ? 1.1 : 1.0)
			
			// Shape 2
			Circle()
				.fill(Color.white.opacity(0.15))
				.frame(width: 200, height: 200)
				.offset(x: 150, y: 300)
				.offset(y: isAnimating ? -30 : 0)
				.scaleEffect(isAnimating ? 1.1 : 1.0)
			
			// Shape 3
			Circle()
				.fill(Color.white.opacity(0.15))
				.frame(width: 150, height: 150)
				.offset(x: 120, y: -100)
				.offset(y: isAnimating ? -30 : 0)
				.scaleEffect(isAnimating ? 1.1 : 1.0)
		}
		.onAppear {
			withAnimation(
				Animation.easeInOut(duration: 20)
					.repeatForever(autoreverses: true)
			) {
				isAnimating = true
			}
		}
	}
}

// MARK: - Floating Icons
struct FloatingIcons: View {
	@State private var offset1: CGFloat = 0
	@State private var offset2: CGFloat = 0
	@State private var offset3: CGFloat = 0
	@State private var offset4: CGFloat = 0
	
	var body: some View {
		ZStack {
			Text("⚽")
				.font(.system(size: 32))
				.opacity(0.2)
				.offset(x: -120, y: -250)
				.offset(y: offset1)
			
			Text("🎨")
				.font(.system(size: 32))
				.opacity(0.2)
				.offset(x: -130, y: 200)
				.offset(y: offset2)
			
			Text("🎈")
				.font(.system(size: 32))
				.opacity(0.2)
				.offset(x: 130, y: -220)
				.offset(y: offset3)
			
			Text("🧸")
				.font(.system(size: 32))
				.opacity(0.2)
				.offset(x: 120, y: 250)
				.offset(y: offset4)
		}
		.onAppear {
			withAnimation(
				Animation.easeInOut(duration: 15)
					.repeatForever(autoreverses: true)
			) {
				offset1 = -20
			}
			
			withAnimation(
				Animation.easeInOut(duration: 15)
					.repeatForever(autoreverses: true)
					.delay(2)
			) {
				offset2 = -20
			}
			
			withAnimation(
				Animation.easeInOut(duration: 15)
					.repeatForever(autoreverses: true)
					.delay(4)
			) {
				offset3 = -20
			}
			
			withAnimation(
				Animation.easeInOut(duration: 15)
					.repeatForever(autoreverses: true)
					.delay(6)
			) {
				offset4 = -20
			}
		}
	}
}

// MARK: - Logo with Animations
struct LogoWithAnimations: View {
	@State private var isRotating = false
	@State private var isPulsing = false
	@State private var orbitRotation1: Double = 0
	@State private var orbitRotation2: Double = 0
	@State private var orbitRotation3: Double = 0
	
	var body: some View {
		ZStack {
			// Orbiting dots container
			ZStack {
				// Orbit 1
				Circle()
					.fill(Color.white)
					.frame(width: 16, height: 16)
					.offset(y: -80)
					.rotationEffect(.degrees(orbitRotation1))
					.shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 4)
				
				// Orbit 2
				Circle()
					.fill(Color.white)
					.frame(width: 16, height: 16)
					.offset(y: -80)
					.rotationEffect(.degrees(orbitRotation2))
					.shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 4)
				
				// Orbit 3
				Circle()
					.fill(Color.white)
					.frame(width: 16, height: 16)
					.offset(y: -80)
					.rotationEffect(.degrees(orbitRotation3))
					.shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 4)
			}
			.frame(width: 160, height: 160)
			
			// Rotating circle (spinner)
			Circle()
				.stroke(
					AngularGradient(
						gradient: Gradient(colors: [
							Color.white.opacity(0.3),
							Color.white,
							Color.white.opacity(0.3)
						]),
						center: .center,
						startAngle: .degrees(0),
						endAngle: .degrees(360)
					),
					lineWidth: 4
				)
				.frame(width: 140, height: 140)
				.rotationEffect(.degrees(isRotating ? 360 : 0))
			
			// Logo icon background
			RoundedRectangle(cornerRadius: 24)
				.fill(Color.white)
				.frame(width: 80, height: 80)
				.shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 10)
				.scaleEffect(isPulsing ? 1.05 : 1.0)
			
			// Play triangle
			PlayTriangle()
				.fill(Color(red: 1.0, green: 0.42, blue: 0.62))
				.frame(width: 28, height: 36)
				.offset(x: 3)
				.scaleEffect(isPulsing ? 1.05 : 1.0)
		}
		.frame(width: 140, height: 140)
		.onAppear {
			// Rotating circle animation
			withAnimation(
				Animation.linear(duration: 1.5)
					.repeatForever(autoreverses: false)
			) {
				isRotating = true
			}
			
			// Pulsing animation
			withAnimation(
				Animation.easeInOut(duration: 2)
					.repeatForever(autoreverses: true)
			) {
				isPulsing = true
			}
			
			// Orbit animations with different delays
			withAnimation(
				Animation.linear(duration: 3)
					.repeatForever(autoreverses: false)
			) {
				orbitRotation1 = 360
			}
			
			withAnimation(
				Animation.linear(duration: 3)
					.repeatForever(autoreverses: false)
					.delay(0.5)
			) {
				orbitRotation2 = 360
			}
			
			withAnimation(
				Animation.linear(duration: 3)
					.repeatForever(autoreverses: false)
					.delay(1.0)
			) {
				orbitRotation3 = 360
			}
		}
	}
}

// MARK: - Play Triangle Shape
struct PlayTriangle: Shape {
	func path(in rect: CGRect) -> Path {
		var path = Path()
		path.move(to: CGPoint(x: rect.minX, y: rect.minY))
		path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
		path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
		path.closeSubpath()
		return path
	}
}

// MARK: - Bouncing Dots
struct BouncingDots: View {
	@State private var bounce1 = false
	@State private var bounce2 = false
	@State private var bounce3 = false
	
	var body: some View {
		HStack(spacing: 12) {
			Circle()
				.fill(Color.white)
				.frame(width: 12, height: 12)
				.scaleEffect(bounce1 ? 1.2 : 0.8)
				.opacity(bounce1 ? 1 : 0.5)
			
			Circle()
				.fill(Color.white)
				.frame(width: 12, height: 12)
				.scaleEffect(bounce2 ? 1.2 : 0.8)
				.opacity(bounce2 ? 1 : 0.5)
			
			Circle()
				.fill(Color.white)
				.frame(width: 12, height: 12)
				.scaleEffect(bounce3 ? 1.2 : 0.8)
				.opacity(bounce3 ? 1 : 0.5)
		}
		.onAppear {
			withAnimation(
				Animation.easeInOut(duration: 1.4)
					.repeatForever(autoreverses: true)
			) {
				bounce1 = true
			}
			
			withAnimation(
				Animation.easeInOut(duration: 1.4)
					.repeatForever(autoreverses: true)
					.delay(0.2)
			) {
				bounce2 = true
			}
			
			withAnimation(
				Animation.easeInOut(duration: 1.4)
					.repeatForever(autoreverses: true)
					.delay(0.4)
			) {
				bounce3 = true
			}
		}
	}
}

// MARK: - Loading Text
struct LoadingText: View {
	@State private var opacity: Double = 0.6
	
	var body: some View {
		Text("PLAYCONNECT")
			.font(.system(size: 18, weight: .bold, design: .default))
			.tracking(1)
			.foregroundColor(.white)
			.opacity(opacity)
			.onAppear {
				withAnimation(
					Animation.easeInOut(duration: 2)
						.repeatForever(autoreverses: true)
				) {
					opacity = 1.0
				}
			}
	}
}

// MARK: - Progress Bar
struct ProgressBar: View {
	@State private var progress: CGFloat = 0
	
	var body: some View {
		ZStack(alignment: .leading) {
			// Background
			RoundedRectangle(cornerRadius: 2)
				.fill(Color.white.opacity(0.3))
				.frame(width: 200, height: 4)
			
			// Progress
			RoundedRectangle(cornerRadius: 2)
				.fill(Color.white)
				.frame(width: 200 * progress, height: 4)
		}
		.padding(.top, 10)
		.onAppear {
			withAnimation(
				Animation.easeInOut(duration: 2)
					.repeatForever(autoreverses: false)
			) {
				progress = 1.0
			}
		}
	}
}

#Preview {
	PlayConnect.UIComponent.LoadingView()
}
