import SwiftUI

extension PlayConnect.Home {
    struct Header {
        
    }
}

extension PlayConnect.Home.Header: View {
    var body: some View {
        VStack {
            HStack {
                VStack(spacing: 20) {
                    HStack {
                        Text("PlayConnect")
                            .font(.title)
                            .bold()
                            .foregroundStyle(Color.white)
                        Spacer()
                    }
                    
                    HStack {
                        Text("Good Afternoon Terell")
                            .foregroundStyle(Color.white)
                        Spacer()
                    }
                    Spacer()
                }
                Spacer()
                VStack {
                    Image(systemName: "bell")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(Color.white)
                    Spacer()
                }
            }
            .padding(.top, 80)
            .padding(.horizontal)
        }
		.playConnectGradientBackground()
        .frame(height: 180)
        
    }
}

#Preview {
    PlayConnect.Home.Header()
}
