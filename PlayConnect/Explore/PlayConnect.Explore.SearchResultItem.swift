import SwiftUI

extension PlayConnect.Explore {
    struct SearchResultItemView {
        public var isFeatured: Bool = false
    }
}

extension PlayConnect.Explore.SearchResultItemView: View {
    var body: some View {
        VStack {
            if isFeatured {
                HStack {
                    ZStack {
                        Text("Featured")
                            .bold()
                            .foregroundStyle(Color.featuredItem)
                            .padding(.vertical, 6)
                            .padding(.horizontal, 12)
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(Color.featuredItem.opacity(0.3))
                    )
                    Spacer()
                }
            }
            
            HStack {
                VStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.gray.opacity(0.5))
                        Image(systemName: "tree")
                    }
                    .frame(width: 100, height: 100)
                }
                .frame(maxHeight: 130)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Central Park Playground")
                        .font(.title3)
                        .bold()
                    Text("📍 0.3 mi away • Public Park")
                        .foregroundStyle(Color.black.opacity(0.5))
                    HStack {
                        ZStack {
                            Text("Age 2-8")
                                .foregroundStyle(Color.black.opacity(0.7))
                                .bold()
                                .padding(7)
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.gray.opacity(0.5))
                        )
                        ZStack {
                            Text("Restrooms")
                                .foregroundStyle(Color.black.opacity(0.7))
                                .bold()
                                .padding(7)
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.gray.opacity(0.5))
                        )
                    }
                }
                .frame(maxHeight: 130)
            }
        }
        
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.1), radius: 5)
                if isFeatured {
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.featuredItem, lineWidth: 1)
                }
            }
        )
    }
}

#Preview {
    VStack {
        PlayConnect.Explore.SearchResultItemView()
        PlayConnect.Explore.SearchResultItemView(isFeatured: true)
    }
    .padding()
    
}
