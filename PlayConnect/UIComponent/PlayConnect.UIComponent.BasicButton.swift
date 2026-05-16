import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicButton<Label: View> {
        private var variant: Variant = .primary
        private let action: () -> Void
        private let label: Label
        private var disabled: Bool
        
        
        init(
            variant: Variant,
            disabled: Bool = false,
            action: @escaping () -> Void,
            @ViewBuilder label: () -> Label
        ) {
            self.action = action
            self.label = label()
            self.variant = variant
            self.disabled = disabled
        }
    }
}

extension PlayConnect.UIComponent.BasicButton {
    enum Variant {
        case primary
        case secondary
        case text
    }
}
extension PlayConnect.UIComponent.BasicButton: View {
    @ViewBuilder
    var body: some View {
        switch variant {
        case .primary:
            Button(action: action) {
                label
            }
            .buttonStyle(
                PrimaryButtonStyle(disabled: disabled)
            )
        case .secondary:
            Button(action: action) {
                label
            }
            .buttonStyle(SecondaryButtonStyle(disabled: disabled))
        case .text:
            Button (action: action){
                label
            }
            .buttonStyle(TextButtonStyle())
        }
    }
    
    struct PrimaryButtonStyle: ButtonStyle {
        internal var disabled: Bool
        
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .bold()
                .foregroundStyle(disabled ? Color.gray : Color.white)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(disabled ? Color.gray.opacity(0.5) : Color.black)
                )
                
        }
    }
    
    struct SecondaryButtonStyle: ButtonStyle {
        internal var disabled: Bool
        
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .bold()
                .foregroundStyle(disabled ? Color.gray: Color.white)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(disabled ? Color.gray.opacity(0.5) : Color.white, lineWidth: 2)
                )
        }
    }
    
    struct TextButtonStyle: ButtonStyle {
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .bold()
                .padding()
                .foregroundStyle(Color.gray)
        }
    }
}

#Preview {
    ZStack {
        VStack {
            PlayConnect.UIComponent.BasicButton(variant: .primary
            ) {
                print("Do something")
            } label: {
                Text("Login")
            }
            .padding()
            
            PlayConnect.UIComponent.BasicButton(
                variant: .primary,
                disabled: true
            ) {
                print("Do something")
            } label: {
                Text("Login")
            }
            .padding()
            
            PlayConnect.UIComponent.BasicButton(variant: .secondary) {
                print("Do something")
            } label: {
                Text("Sign Up")
            }
            .padding()
            
            PlayConnect.UIComponent.BasicButton(
                variant: .secondary,
                disabled: true
            ) {
                print("Do something")
            } label: {
                Text("Sign Up")
            }
            .padding()
            
            PlayConnect.UIComponent.BasicButton(
                variant: .text,
                disabled: true
            ) {
                print("Do something")
            } label: {
                Text("Sign Up")
            }
            .padding()
        }
        
    }
	.playConnectGradientBackground()
}
