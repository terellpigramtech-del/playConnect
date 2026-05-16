import SwiftUI

extension PlayConnect.UIComponent {
    struct GreenCheckmarkCircle {
        internal var size: CGFloat = 50
        internal var checkmarkImagePadding: CGFloat = 16
    }
}

extension PlayConnect.UIComponent.GreenCheckmarkCircle: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.greenCheckMark)
            Image(systemName: "checkmark")
                .resizable()
                .scaledToFit()
                .padding(checkmarkImagePadding)
                .foregroundStyle(Color.white)
                .bold()
                
        }
        .frame(width: size, height: size)
        
    }
}

#Preview {
    PlayConnect.UIComponent.GreenCheckmarkCircle()
}
