import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicPageTitle {
        internal var title: String
        internal var subtitle: String
    }
}

extension PlayConnect.UIComponent.BasicPageTitle: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(title)
                    .font(.title)
                    .bold()
                Spacer()
            }
            
            HStack {
                Text(subtitle)
                    .foregroundStyle(Color.gray)
                Spacer()
            }
        }
    }
}

#Preview {
    VStack {
        PlayConnect.UIComponent.BasicPageTitle(title: "Your Kids", subtitle: "Add your children's information")
    }
    .padding()
}
