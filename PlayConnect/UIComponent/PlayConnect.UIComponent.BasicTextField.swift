import SwiftUI
extension PlayConnect.UIComponent {
    struct BasicTextField {
        var placeHolder: String
        var title: String?
        @Binding var text: String
    }
}

extension PlayConnect.UIComponent.BasicTextField: View {
    var body: some View {
        VStack (alignment: .leading) {
            if let title {
                Text(title)
                    .font(.headline)
                    .bold()
            }
    
            TextField(placeHolder, text: $text)
                .textFieldStyle(OutlinedTextFieldStyle())
				.disableAutocorrection(true)
				.textInputAutocapitalization(.never)
        }
    }
    
    struct OutlinedTextFieldStyle: TextFieldStyle {
        func _body(configuration: TextField<Self._Label>) -> some View {
            configuration
                .padding(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 0)
                )
                .background(Color.white)
                .cornerRadius(8)
                .shadow(radius: 5)
        }
    }
}

#Preview {
    ZStack {
        
        VStack {
            PlayConnect.UIComponent.BasicTextField(placeHolder: "Email", text: .constant(""))
            PlayConnect.UIComponent.BasicTextField(placeHolder: "Password", text: .constant(""))
            PlayConnect.UIComponent.BasicTextField(placeHolder: "Password", title: "Name", text: .constant(""))
        }
        .padding()
    }
}
