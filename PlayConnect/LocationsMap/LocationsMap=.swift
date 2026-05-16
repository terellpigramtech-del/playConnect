import SwiftUI

extension PlayConnect {
    struct LocationsMap {
        init(locations: [PlayDateLocation]){}
    }
}

extension PlayConnect.LocationsMap: View {
    var body: some View {
        Text("MapView")
    }
}
