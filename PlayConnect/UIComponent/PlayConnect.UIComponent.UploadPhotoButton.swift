import SwiftUI
import PhotosUI

extension PlayConnect.UIComponent {
    struct UploadPhotoButton {
        @Binding var selectedItem: PhotosPickerItem?
        @Binding var selectedImage: Image?
    }
}

extension PlayConnect.UIComponent.UploadPhotoButton: View {
    var body: some View {
        PhotosPicker(
            selection: $selectedItem,
            matching: .images,
            preferredItemEncoding: .current) {
                Text("Upload Photo")
                    .foregroundStyle(Color.white)
                    .bold()
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.clear)
					.playConnectGradientBackground()
					.cornerRadius(8)
            )
    }
}

#Preview {
    @Previewable @State var selectedItem: PhotosPickerItem? = nil
    @Previewable @State var selectedImage: Image? = nil
    
    VStack {
        PlayConnect.UIComponent.UploadPhotoButton(
            selectedItem: $selectedItem,
            selectedImage: $selectedImage
        )
    }.padding()
}
