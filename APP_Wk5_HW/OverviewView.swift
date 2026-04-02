import SwiftUI

struct OverviewView: View {
    var globalState = GlobalState.shared
    
    var body: some View {
        NavigationView {
            List(globalState.uploadedRecords) { record in
                VStack(alignment: .leading, spacing: 10) {
                    Text(record.question)
                        .font(.headline)
                        .foregroundColor(.blue)
                    
                    Image(uiImage: record.image)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 200)
                        .frame(maxWidth: .infinity)
                        .clipped()
                        .cornerRadius(8)
                }
                .padding(.vertical, 5)
            }
            .navigationTitle("照片總覽")
            .overlay(Group {
                if globalState.uploadedRecords.isEmpty {
                    Text("目前還沒有上傳任何照片喔！")
                        .foregroundColor(.gray)
                }
            })
        }
    }
}
