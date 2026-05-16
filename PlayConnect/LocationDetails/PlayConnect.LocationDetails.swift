import SwiftUI

extension PlayConnect {
    struct LocationDetails {
        init(_ location: PlayDateLocation){
            self.playDateLocation = location
        }
        
        var playDateLocation: PlayDateLocation
    }
}

extension PlayConnect.LocationDetails: View {
    var body: some View {
        
    }
}
