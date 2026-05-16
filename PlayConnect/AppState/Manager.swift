import SwiftUI
extension PlayConnect.AppState {
	
	@Observable
	class Manager {
		internal var currentState: ApplicationState = .signedOut
	
		internal func updateState(newState: ApplicationState) {
			withAnimation {
				currentState = newState
			}
		}
	}
}
