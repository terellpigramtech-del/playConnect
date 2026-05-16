extension PlayConnect.Authorization {
	enum AuthorizationState {
		case signedIn
		case signedOut
		case userDeleted
		case sessionExpired
	}
}
