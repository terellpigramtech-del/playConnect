import SwiftUI

extension PlayConnect.SignUp {
    struct YourKids {
        @State var childName = ""
        @State var gender = "Select"
        @State var genderOptions = ["Male", "Female", "Select"]
        @State var interests: String = ""
        @State var addAnotherChild: Bool = false
    }
}

extension PlayConnect.SignUp.YourKids: View {
    var body: some View {
        ScrollView {
            VStack (spacing: 26) {
                PlayConnect.UIComponent.BasicPageTitle(
                    title: "Your Kids",
                    subtitle: "Add your children's Information"
                )
                
                PlayConnect.UIComponent.BasicSection(
                    title: "Child 1"
                ) {
                    VStack (spacing: 24){
                        PlayConnect.UIComponent.BasicTextField(
                            placeHolder: "Child's Name",
                            title: "Name",
                            text: $childName
                        )
                        PlayConnect.UIComponent.BasicTextField(
                            placeHolder: "Age",
                            title: "Age",
                            text: $childName
                        )
                        PlayConnect.UIComponent.BasicSelector(
                            selected: $gender,
                            selections: genderOptions,
                            title: "Gender (Optional)"
                        )
                        PlayConnect.UIComponent.BasicTextArea(
                            text: $interests,
                            placeholder: "e.g., sports, art, reading, spiderman",
                            title: "Interests (Optional)"
                        )
                    }
                }
                
                HStack {
                    PlayConnect.UIComponent.BasicCheckbox(isChecked: $addAnotherChild)
                    Text("Add Another child")
                        .bold()
                    
                    Spacer()
                }
                
                PlayConnect.UIComponent.BasicButton(variant: .primary) {
                    print("Continue")
                } label: {
                    Text("Continue")
                        .frame(maxWidth: .infinity)
                }
                
                
            }
            .padding()
            
            

        }
        
    }
}

#Preview {
    PlayConnect.SignUp.YourKids()
}
