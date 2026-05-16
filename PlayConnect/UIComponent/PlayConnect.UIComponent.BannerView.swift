import SwiftUI

extension PlayConnect.UIComponent {
	struct BannerView {
		internal var text: String
		internal var varient: Varient
	}
}

extension PlayConnect.UIComponent.BannerView: View  {
	var body: some View {
		ZStack {
			Text(text)
		}
		.padding(30)
		.background(
			RoundedRectangle(cornerRadius: 18)
				.fill(varient.backgroundColor)
		)
	}
}


// MARK: PlayConnect.UIComponent.AlertView - Varients
extension PlayConnect.UIComponent.BannerView {
	enum Varient {
		case info
		case warning
		case error
		
		var backgroundColor: Color {
			switch self {
				default:
						.informationAlert
			}
		}
	}
}
#Preview {
	VStack {
		PlayConnect.UIComponent.BannerView(
			text: "We'll send a 6-digit code to this email. Make sure it's the email you used to sign up.",
			varient: .info
		)
	}
	.padding()
}
