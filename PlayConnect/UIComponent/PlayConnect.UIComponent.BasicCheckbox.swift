import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicCheckbox {
        @Binding var isChecked: Bool
    }
}

extension PlayConnect.UIComponent.BasicCheckbox: View {
    var body: some View {
        ZStack {
            if isChecked {
                Image(systemName: "checkmark")
                    .foregroundStyle(Color.white)
                    .bold()
            }
        }
        .frame(width: 25, height: 25)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.appTheme)
        )
        .cornerRadius(6)
        .onTapGesture {
            isChecked.toggle()
        }
    }
}

#Preview {
    @Previewable @State var checked: Bool = false
    PlayConnect.UIComponent.BasicCheckbox(isChecked: $checked)
}
