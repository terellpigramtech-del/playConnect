import SwiftUI

extension PlayConnect.UIComponent {
    struct SearchBar {
        var placeHoder: String
        @Binding var text: String
    }
}

extension PlayConnect.UIComponent.SearchBar: View {
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .padding(.trailing, 8)
            TextField(placeHoder, text: $text)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(radius: 8)
        )
    }
}

#Preview {
    PlayConnect.UIComponent.SearchBar(placeHoder: "Search playgrounds, parks, cafes...", text: .constant(""))
}
