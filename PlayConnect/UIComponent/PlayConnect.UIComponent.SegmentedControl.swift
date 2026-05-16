import SwiftUI

extension PlayConnect.UIComponent {
    struct SegmentedControl<T: RawRepresentable & CaseIterable & Hashable & Identifiable>{
        
        @Binding var selection: T
        @Namespace private var namespace
        
    }
}

extension PlayConnect.UIComponent.SegmentedControl: View where T.RawValue == String  {
    var body: some View {
        HStack {
            ForEach(Array(T.allCases)) { item in
                ZStack {
                    if selection == item {
                        Capsule()
                            .fill(Color.appTheme) // Pill color
                            .matchedGeometryEffect(id: "selection", in: namespace)
                    } else {
                        Capsule()
                            .fill(Color.clear)
                    }
                    
                    Text(item.rawValue)
                        .bold()
                        .foregroundColor(selection == item ? .white : .gray)
                        .padding(.vertical, 10)
                        .padding(.horizontal, 15)
                }
                .contentShape(Capsule()) // Makes the whole area tappable
                .onTapGesture {
                    withAnimation(.spring()) { // Animates the pill movement
                        selection = item
                    }
                }
            }
        }
        .padding(5)
    }
}

fileprivate enum SelectionTab: String, CaseIterable, Identifiable {
    case first = "First"
    case second = "Second"
    var id: Self { self }
}


#Preview {
    @Previewable @State var selectedTab: SelectionTab = .first
    return PlayConnect.UIComponent.SegmentedControl(selection: $selectedTab)
}
