import SwiftUI

extension PlayConnect.SignUp {
    struct AboutYou {
        @State var name: String = ""
        @State var phoneNumber: String = ""
        @State var aboutMe: String = ""
        @State var canContinue: Bool = false
    }
}

extension PlayConnect.SignUp.AboutYou: View {
    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    HStack {
                        Text("About You")
                            .font(.title)
                            .bold()
                        Spacer()
                    }
                    
                    HStack {
                        Text("Help other parents get to know you")
                            .foregroundStyle(Color.gray)
                    }
                    .padding(.top, 5)
                    
                    PlayConnect.UIComponent.BasicSection(title: "Your Name") {
                        PlayConnect.UIComponent.BasicTextField(
                            placeHolder: "First and Last Name",
                            text: $name
                        )
                    }
                    
                    PlayConnect.UIComponent.BasicSection(title: "Profile Photo (Optional)") {
                        PlayConnect.UIComponent.ProfileImageEdit()
                    }
                    
                    PlayConnect.UIComponent.BasicSection(title: "Phone Number (Optional)") {
                        PlayConnect.UIComponent.BasicTextField(
                            placeHolder: "(555) 123-4567",
                            text: $phoneNumber
                        )
                    }
                    
                    PlayConnect.UIComponent.BasicSection(title: "About Me") {
                        PlayConnect.UIComponent.BasicTextArea(text: $aboutMe, placeholder: "Tell other parents a bit about yourself and your interest...")
                    }
                    
                    
                    
                    PlayConnect.UIComponent.BasicButton(
                        variant: .primary,
                        disabled: !canContinue
                    ) {
                        print("Continue")
                    } label: {
                        Text("Continue")
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(!canContinue)
                    
                }
                .padding()
            }
        }
    }
}

#Preview {
    PlayConnect.SignUp.AboutYou()
}
