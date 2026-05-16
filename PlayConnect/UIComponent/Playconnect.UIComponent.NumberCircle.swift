import SwiftUI

extension PlayConnect.UIComponent {
    struct NumberCircle {
        internal var numberValue: Int = 1
    }
}

extension PlayConnect.UIComponent.NumberCircle: View {
    var body: some View {
        ZStack {
            Text("\(numberValue)")
                .foregroundStyle(Color.white)
                .bold()
                .font(.title2)
        }
        .frame(width: 45, height: 45, alignment: .center)
        .background(
            Circle()
                .fill(.appTheme)
        )
    }
}

#Preview {
    PlayConnect.UIComponent.NumberCircle()
}
