//
//  PlayConnectApp.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/25/26.
//

import SwiftUI


extension PlayConnect {
	struct App {
		
		init() {
			let appState = PlayConnect.AppState.Manager()
			_appState = State(initialValue: appState)
			_authorizationManager = State(initialValue: PlayConnect.Authorization.Manager(applicationState: appState))
		}
		
		// MARK: PlayConnect.App - Properties
		@State private var appState: PlayConnect.AppState.Manager = .init()
		@State private var authorizationManager: PlayConnect.Authorization.Manager
		@State var code: String = ""
	}
}

@main
extension PlayConnect.App: App {
	var body: some Scene {
		WindowGroup {
			Group {
				switch appState.currentState {
					case .signedIn:
						PlayConnect.TabBar.init()
					case .signedOut:
						PlayConnect.Login.Credentials()
					case .forgotPassword:
						PlayConnect.Authorization.ResetPassword {
							appState.updateState(newState: .signedOut)
						}
					case .signup:
						PlayConnect.SignUp.CreateAccount()
				}
			}
			.environment(authorizationManager)
			.environment(appState)
			.transition(.opacity)
		}
	}
}
