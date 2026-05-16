import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicSection<Content: View> {
        public var title: String
        public var content: Content
        
        init(
            title: String,
            @ViewBuilder content: () -> Content
        ) {
            self.title = title
            self.content = content()
        }
    }
}

extension PlayConnect.UIComponent.BasicSection: View {
    var body: some View {
        VStack{
            HStack {
                Text(title)
                    .foregroundStyle(Color.gray.opacity(0.9))
                    .font(.headline)
                    .bold()
                    .padding(.bottom)
                Spacer()
            }
            content
        }
    }
}

#Preview {
    PlayConnect.UIComponent.BasicSection(title: "Quick Actions") {
        HStack{
            RoundedRectangle(cornerRadius: 8)
                .frame(width: .infinity, height: 50)
            RoundedRectangle(cornerRadius: 8)
                .frame(width: .infinity, height: 50)
            RoundedRectangle(cornerRadius: 8)
                .frame(width: .infinity, height: 50)
        }
    }
    .padding(.horizontal)
}
