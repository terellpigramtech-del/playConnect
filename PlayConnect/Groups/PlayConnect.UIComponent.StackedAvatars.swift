import SwiftUI

extension PlayConnect.UIComponent {
    struct StackedAvatars {
        let members: [Member]
        var maxVisible: Int = 5
        var circleSize: CGFloat = 40
        var overlapOffset: CGFloat = 12
        
        struct Member: Identifiable {
            let id: String
            let initials: String
            let color: Color
            
            init(id: String = UUID().uuidString, initials: String, color: Color = .appTheme) {
                self.id = id
                self.initials = initials
                self.color = color
            }
        }
    }
}

extension PlayConnect.UIComponent.StackedAvatars: View {
    var body: some View {
        HStack(spacing: -overlapOffset) {
            // Show first 3 members (or fewer if less than 3)
            ForEach(Array(members.prefix(maxVisible).enumerated()), id: \.element.id) { index, member in
                Circle()
                    .fill(member.color)
                    .frame(width: circleSize, height: circleSize)
                    .overlay(
                        Text(member.initials)
                            .font(.system(size: circleSize * 0.35, weight: .semibold))
                            .foregroundColor(.white)
                    )
                    .overlay(
                        Circle()
                            .stroke(Color.white, lineWidth: 2)
                    )
                    .zIndex(Double(maxVisible - index))
            }
            
            // Show "+X" circle if there are more members
            if members.count > maxVisible {
                Circle()
                    .fill(Color.gray)
                    .frame(width: circleSize, height: circleSize)
                    .overlay(
                        Text("+\(members.count - maxVisible)")
                            .font(.system(size: circleSize * 0.35, weight: .semibold))
                            .foregroundColor(.white)
                    )
                    .overlay(
                        Circle()
                            .stroke(Color.white, lineWidth: 2)
                    )
                    .zIndex(0)
            }
        }
    }
}

#Preview("3 Members") {
    VStack(spacing: 30) {
        PlayConnect.UIComponent.StackedAvatars(
            members: [
                .init(initials: "JD", color: .blue),
                .init(initials: "SM", color: .green),
                .init(initials: "KL", color: .purple)
            ]
        )
        
        PlayConnect.UIComponent.StackedAvatars(
            members: [
                .init(initials: "JD", color: .blue),
                .init(initials: "SM", color: .green),
                .init(initials: "KL", color: .purple)
            ],
            circleSize: 50,
            overlapOffset: 15
        )
    }
    .padding()
}

#Preview("8 Members - With Overflow") {
    VStack(spacing: 30) {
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
            ]
        )
        
        Text("Shows first 3 + count circle")
            .font(.caption)
            .foregroundColor(.gray)
    }
    .padding()
}

#Preview("Different Sizes") {
    VStack(spacing: 30) {
        PlayConnect.UIComponent.StackedAvatars(
            members: [
                .init(initials: "AB", color: .blue),
                .init(initials: "CD", color: .green),
                .init(initials: "EF", color: .purple),
                .init(initials: "GH", color: .orange),
                .init(initials: "IJ", color: .red)
            ],
            circleSize: 30,
            overlapOffset: 10
        )
        
        PlayConnect.UIComponent.StackedAvatars(
            members: [
                .init(initials: "AB", color: .blue),
                .init(initials: "CD", color: .green),
                .init(initials: "EF", color: .purple),
                .init(initials: "GH", color: .orange),
                .init(initials: "IJ", color: .red)
            ],
            circleSize: 60,
            overlapOffset: 20
        )
    }
    .padding()
}
