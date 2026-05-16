import SwiftUI

extension PlayConnect {
    struct Explore {
        @State var searchText: String = ""
        @State private var selectedTab: SelectionTab = .all
    }
}

extension PlayConnect.Explore {
    private enum SelectionTab: String, CaseIterable, Identifiable {
        case all = "All"
        case parks = "Parks"
        case indoor = "Indoor"
        case cafes = "Cafes"
        var id: Self { self }
    }
}

extension PlayConnect.Explore: View {
    var body: some View {
        VStack {
            PlayConnect.UIComponent.SearchBar(
                placeHoder: "Search playgrounds, parks, cafe",
                text: $searchText
            )
            
            PlayConnect.UIComponent.SegmentedControl(selection: $selectedTab)
                .frame(width: .infinity, height: 50, alignment: .center)
                .padding(.vertical)
            
            PlayConnect.UIComponent.BasicSection(title: "Nearby") {
                ScrollView {
                    PlayConnect.Explore.SearchResultItemView(isFeatured: true)
                    PlayConnect.Explore.SearchResultItemView()
                    PlayConnect.Explore.SearchResultItemView()
                    PlayConnect.Explore.SearchResultItemView()
                }
            
            }
        }
        .padding(.horizontal)
        .padding(.top)
    }
}

#Preview {
    PlayConnect.Explore()
}
