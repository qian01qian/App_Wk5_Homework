import SwiftUI

struct TaskView: View {
    
    var globalState = GlobalState.shared
    
    @State private var showingActionSheet = false
    @State private var showingImagePicker = false
    @State private var pickerSourceType: UIImagePickerController.SourceType = .photoLibrary
    @State private var temporaryImage: UIImage? = nil
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                if let currentQuestion = globalState.getNextQuestion() {
                    Text("目前的題目：")
                        .font(.title2)
                        .foregroundColor(.gray)
                    
                    Text(currentQuestion)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    if let image = temporaryImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 300)
                            .cornerRadius(12)
                        
                        Button("確認上傳此照片") {
                            globalState.saveRecord(question: currentQuestion, image: image)
                            temporaryImage = nil
                        }
                        .font(.title3)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                        
                        Button("重新選擇") {
                            temporaryImage = nil
                        }
                        .foregroundColor(.red)
                    } else {
                        Button(action: {
                            showingActionSheet = true
                        }) {
                            Text("上傳 / 拍攝照片")
                                .font(.title2)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                                .padding(.horizontal)
                        }
                    }
                } else {
                    Text(" 恭喜！")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("你已經完成所有題目！")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            .navigationTitle("拍照題目")
            .confirmationDialog("選擇照片來源", isPresented: $showingActionSheet, titleVisibility: .visible) {
                Button("開啟相機") {
                    pickerSourceType = .camera
                    showingImagePicker = true
                }
                Button("從相簿挑選") {
                    pickerSourceType = .photoLibrary
                    showingImagePicker = true
                }
                Button("取消", role: .cancel) {}
            }
            .sheet(isPresented: $showingImagePicker) {
                ImagePicker(selectedImage: $temporaryImage, sourceType: pickerSourceType)
            }
        }
    }
}
