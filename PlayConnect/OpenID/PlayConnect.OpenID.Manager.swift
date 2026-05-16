import AppAuth

//extension PlayConnect.OpenID {
//	class Manager {
//		init(){}
//		
//		/**
//		 The OIDC issuer from which the configuration will be discovered.
//		 */
//		let issuer: String = "https://cognito-idp.us-east-1.amazonaws.com/us-east-1_qfxx8cb38";
//		
//		/**
//		 The OAuth client ID.
//		 */
//		let clientID: String = "6squhres55vjo5k3o07oit3dnb";
//		
//		/**
//		 The OAuth redirect URI for the client
//		 */
//		let redirectURI: String = "https://example.com";
//		
//		/**
//		 The OAuth logout URI for the client.
//		 */
//		let logoutURL: String = "<logout uri>";
//	}
//}
//
//extension PlayConnect.OpenID.Manager {
//	
//	internal func discoverEndpoints() {
//		// discovers endpoints
//		guard let forIssuer = URL(string: issuer) else {
//			print("Error creating URL for : \(issuer)")
//			return
//		}
//		
//		OIDAuthorizationService.discoverConfiguration(forIssuer: forIssuer) { configuration, error in
//			guard let config = configuration else {
//				print("Error retrieving discovery document: \(error?.localizedDescription ?? "DEFAULT_ERROR")")
//				return
//			}
//			// ...
//		}
//	}
//}
