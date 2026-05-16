import SwiftUI

extension PlayConnect.UIComponent {
    struct GreenPlayCircle {
        
    }
}

extension PlayConnect.UIComponent.GreenPlayCircle: View {
    var body: some View {
        ZStack {
            Image(systemName: "arrowtriangle.right")
                .resizable()
                .frame(width: 40, height: 50)
                .offset(x: 5)
                .foregroundStyle(.white)
                .bold()
        }
        .frame(width: 130, height: 130)
        .background(
            Circle()
                .fill(.greenCheckMark)
        )
    }
}

#Preview {
    PlayConnect.UIComponent.GreenPlayCircle()
}
