import SwiftUI

extension PlayConnect.UIComponent {
    struct OTPCodeField {
        var title: String?
        @Binding var code: String
        @FocusState private var focusedField: Int?
        
        private let digitCount: Int = 6
        
        init(title: String? = nil, code: Binding<String>) {
            self.title = title
            self._code = code
        }
    }
}

extension PlayConnect.UIComponent.OTPCodeField: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let title {
                Text(title)
                    .font(.headline)
                    .bold()
            }
            
            ZStack {
                // Hidden TextField for actual input
                TextField("", text: $code)
					.keyboardType(.default)
                    .textContentType(.oneTimeCode)
                    .focused($focusedField, equals: 0)
                    .opacity(0)
                    .frame(width: 1, height: 1)
                    .onChange(of: code) { oldValue, newValue in
                        handleCodeChange(oldValue: oldValue, newValue: newValue)
                    }
                
                // Visual representation
                HStack(spacing: 12) {
                    ForEach(0..<digitCount, id: \.self) { index in
                        OTPDigitField(
                            digit: digitAt(index),
                            isFocused: focusedField == 0 && index == code.count
                        )
                        .onTapGesture {
                            focusedField = 0
                        }
                    }
                }
            }
        }
        .onAppear {
            focusedField = 0
        }
    }
    
    // MARK: - Helper Views
    
    struct OTPDigitField: View {
        let digit: String
        let isFocused: Bool
        
        var body: some View {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white)
                    .shadow(radius: 5)
                
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isFocused ? Color.black : Color.gray.opacity(0.3), lineWidth: isFocused ? 2 : 1)
                
                Text(digit)
                    .font(.title)
                    .bold()
                    .foregroundColor(.black)
            }
            .frame(width: 50, height: 60)
        }
    }
    
    // MARK: - Helper Methods
    
    private func digitAt(_ index: Int) -> String {
        guard index < code.count else { return "" }
        let digitIndex = code.index(code.startIndex, offsetBy: index)
        return String(code[digitIndex])
    }
    
    private func handleCodeChange(oldValue: String, newValue: String) {
        // Only allow numeric characters
        let filtered = newValue.filter { $0.isNumber }
        
        // Limit to 6 digits
        let limited = String(filtered.prefix(digitCount))
        
        if limited != newValue {
            code = limited
        }
        
        // Dismiss keyboard when all digits are entered
        if limited.count == digitCount {
            focusedField = nil
        }
    }
}

#Preview {
    ZStack {
        VStack(spacing: 30) {
            PlayConnect.UIComponent.OTPCodeField(
                title: "Enter Verification Code",
                code: .constant("")
            )
            .padding()
            
            PlayConnect.UIComponent.OTPCodeField(
                code: .constant("123")
            )
            .padding()
            
            PlayConnect.UIComponent.OTPCodeField(
                title: "OTP Code",
                code: .constant("123456")
            )
            .padding()
        }
    }
	.playConnectGradientBackground()
}
