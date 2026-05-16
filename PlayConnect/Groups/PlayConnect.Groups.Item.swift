import SwiftUI

extension PlayConnect.Groups {
    struct Item {
        
    }
}

extension PlayConnect.Groups.Item: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color.appTheme)
                            .frame(width: 80, height: 80)
                        Text("MS")
                            .font(.title)
                            .bold()
                            .foregroundStyle(Color.white)
                    }
                    
                    
                    
                    VStack (alignment: .leading, spacing: 12) {
                        Text("Mom Squad")
                            .font(.title2)
                            .bold()
                        
                        HStack(spacing: 8) {
                            Text("8 Members")
                                .font(.subheadline)
                                .foregroundStyle(Color.gray)
                        }
                    }
                    .padding()
                    .frame(maxHeight: 80)
                }
                Spacer()
            }
            PlayConnect.UIComponent.StackedAvatars(
                members: [
                    .init(initials: "JD", color: .blue),
                    .init(initials: "SM", color: .green),
                    .init(initials: "KL", color: .purple),
                    .init(initials: "TW", color: .orange),
                    .init(initials: "RP", color: .red),
                    .init(initials: "MJ", color: .pink),
                    .init(initials: "LB", color: .indigo),
                    .init(initials: "NK", color: .teal)
                ],
                maxVisible: 3,
                circleSize: 45,
                overlapOffset: 10
            )
            Text("View Group →")
                .font(.title3)
                .bold()
                .foregroundStyle(Color.appTheme)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1),radius: 5)
        )
    }
}

#Preview {
    VStack {
        PlayConnect.Groups.Item()
    }
    .padding()
}
