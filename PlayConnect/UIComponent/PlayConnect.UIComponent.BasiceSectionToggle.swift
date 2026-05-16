//
//  PlayConnect.UIComponent.BasiceSectionToggle.swift
//  PlayConnect
//
//  Created by Terell Pigram on 1/30/26.
//
//


import SwiftUI

extension PlayConnect.UIComponent {
    struct BasicSectionToggle {
        var label: String
        @Binding var isOn: Bool
    }
}

extension PlayConnect.UIComponent.BasicSectionToggle: View {
    var body: some View {
        HStack {
            Text(label)
                .font(.title3)
            Spacer()
            
            Toggle(isOn: $isOn) {
                EmptyView()
            }
        }
        .foregroundColor(Color.black)
        .padding(25)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.gray.opacity(0.25), radius: 5)
        )
    }
}

#Preview {
    @Previewable @State var isOn: Bool = true
    PlayConnect.UIComponent.BasicSectionToggle(label: "Testing", isOn: $isOn)
}
