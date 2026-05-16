import SwiftUI

extension PlayConnect {
    struct Groups {
        
    }
}

extension PlayConnect.Groups: View {
    var body: some View {
        ScrollView {
            VStack {
                PlayConnect.Groups.Item()
                PlayConnect.Groups.Item()
                PlayConnect.Groups.Item()
            }
            .padding()
        }
        
    }
}

#Preview {
    PlayConnect.Groups()
}
