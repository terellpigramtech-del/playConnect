import SwiftUI

extension PlayConnect {
    struct Settings {
		@Environment(PlayConnect.Authorization.Manager.self) var authManager
		@State private var isLoading: Bool = false
    }
}

extension PlayConnect.Settings: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
				PlayConnect.UIComponent.BasicSection(title: "Subscription") {
					PlayConnect.Settings.UpgradeCard()
				}
				
                PlayConnect.UIComponent.BasicSection(title: "Accounts") {
                    PlayConnect.UIComponent.BasicSectionLink(label: "Profile") {
                        
                    }
                    PlayConnect.UIComponent.BasicSectionLink(label: "Kids Information") {
                        
                    }
                }
                
                PlayConnect.UIComponent.BasicSection(title: "Notifications") {
                    PlayConnect.UIComponent.BasicSectionToggle(
                        label: "Session Invites",
                        isOn: .constant(true)
                    )
                    PlayConnect.UIComponent.BasicSectionToggle(
                        label: "Group Messages",
                        isOn: .constant(false)
                    )
                    PlayConnect.UIComponent.BasicSectionToggle(
                        label: "Location Updates",
                        isOn: .constant(true)
                    )
                }
                
                PlayConnect.UIComponent.BasicSection(title: "Privacy & Security") {
                    PlayConnect.UIComponent.BasicSectionLink(label: "Location Sharing") {
                        
                    }
                    PlayConnect.UIComponent.BasicSectionLink(label: "Blocked Users") {
                        
                    }
                }
                
				PlayConnect.UIComponent.BasicSection(title: "") {
					PlayConnect.UIComponent.BasicButton(variant: .primary) {
						Task {
							isLoading = true
							await authManager.logout()
							isLoading = false
						}
					} label: {
						Text("Log Out")
							.frame(maxWidth: .infinity)
					}
				}
            }
            .padding()
			

        }
		.loadingOverlay(isLoading: $isLoading)
        
        
        
    }
}

#Preview {
    PlayConnect.Settings()
}
