import SwiftUI

extension PlayConnect.UIComponent {
	struct CompleteCheckmark {
		
	}
}

extension PlayConnect.UIComponent.CompleteCheckmark: View {
	var body: some View {
		ZStack {
			Circle()
				.fill(.greenCheckMark)
			Image(systemName: "checkmark")
				.resizable()
				.scaledToFit()
				.padding(55)
				.foregroundStyle(.white)
		}
		.frame(width: 150, height: 150)
	}
}

#Preview {
	PlayConnect.UIComponent.CompleteCheckmark()
}
