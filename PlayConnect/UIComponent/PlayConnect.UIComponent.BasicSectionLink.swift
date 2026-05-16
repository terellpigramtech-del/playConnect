import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicSectionLink<Destination>: View where Destination : View {
    
        init(
            label: String,
            @ViewBuilder destination: @escaping () -> Destination
        ) {
            self.label = label
            self.destination = destination()
        }
        
        private let label: String
        private let destination:Destination
    }
}

extension PlayConnect.UIComponent.BasicSectionLink {
    var body: some View {
        NavigationLink {
            destination
        } label: {
            HStack {
                Text(label)
                    .font(.title3)
                Spacer()
                Image(systemName: "arrow.right")
                    .foregroundStyle(Color.gray)
                    
            }
            .foregroundColor(Color.black)
            .padding(25)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white)
                    .shadow(color: Color.gray.opacity(0.25), radius: 5)
            )
        }
    }
}

#Preview {
    VStack {
        NavigationStack {
            PlayConnect.UIComponent.BasicSectionLink(label: "Profile") {
                Text("Hello World")
            }
            .padding()
        }
    }
}
