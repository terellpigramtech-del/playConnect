import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicTextArea {
        @Binding internal var text: String
        internal var placeholder: String = ""
        var title: String?
    }
}

extension PlayConnect.UIComponent.BasicTextArea: View {
    var body: some View {
        VStack (alignment: .leading){
                if let title {
                    Text(title)
                        .font(.headline)
                        .bold()
                }
                ZStack (alignment: .topLeading) {
                    if text.isEmpty {
                        VStack{
                            HStack {
                                Text(placeholder)
                                    .foregroundColor(Color(.placeholderText)) // Use system placeholder color
                                    .padding(.horizontal, 8) // Match TextEditor's internal padding
                                    .padding(.vertical, 12)
                                Spacer()
                            }
                            Spacer()
                        }
                    }
                    
                    TextEditor(text: $text)
                        .padding(4)
                        .scrollContentBackground(.hidden)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .frame(height: 150)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white)
                        .shadow(radius: 5)
                )
            }
    }
}

#Preview {
    @Previewable @State var text: String = ""
    
    VStack {
        PlayConnect.UIComponent.BasicTextArea(
            text: $text,
            placeholder: "Tell other parents a bit about yourself and you interests",
            title: "Interests (Optinal)"
        )
    }.padding()
    
}
