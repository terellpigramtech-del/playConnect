import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicSelector {
        @Binding var selected: String
        let selections: [String]
        var title: String?
    }
}

extension PlayConnect.UIComponent.BasicSelector: View {
    var body: some View {
        ZStack {
            VStack (alignment: .leading) {
                if let title {
                    Text(title)
                        .font(.headline)
                }
                HStack{
                    Picker("Make a selection", selection: $selected) {
                        ForEach(selections, id: \.self) { item in
                            Text(item).tag(item)
                        }
                    }
                    Spacer()
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.white)
                        .shadow(radius: 5)
                )
            }
        }
        
    }
}

#Preview {
    @Previewable @State var selected: String = "Select"
    PlayConnect.UIComponent.BasicSelector(
        selected: $selected,
        selections: ["Male", "Female", "Select"],
        title: "My Title"
    
    )
}
