import SwiftUI
import PhotosUI

extension PlayConnect.UIComponent {
    struct ProfileImageEdit {
        @State private var selectedItem: PhotosPickerItem? = nil
        @State private var selectedImage: Image? = nil
    }
}

extension PlayConnect.UIComponent.ProfileImageEdit: View {
    var body: some View {
        HStack (spacing: 16) {
            if let selectedImage {
                selectedImage
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
            } else {
                ZStack {
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 100, height: 100, alignment: .center)
                    Image(systemName: "person.2")
                        .resizable()
                        .frame(width: 50, height: 40, alignment: .center)
                    
                }
            }
            
            VStack (alignment: .leading, spacing: 10) {
                PlayConnect.UIComponent.UploadPhotoButton(
                    selectedItem: $selectedItem,
                    selectedImage: $selectedImage
                )
                Text("JPG or PNG, max 5MB")
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.1))
        )
        .onChange(of: selectedItem) { oldValue, newValue in
            Task {
                // Load the image data asynchronously
                if let data = try? await newValue?.loadTransferable(type: Data.self) {
                    if let uiImage = UIImage(data: data) {
                        selectedImage = Image(uiImage: uiImage)
                    }
                }
            }
        }
    }
}

#Preview {
    VStack {
        PlayConnect.UIComponent.ProfileImageEdit()
    }
    .padding()
    
}
