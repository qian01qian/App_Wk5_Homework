import SwiftUI
import UIKit
import Observation

struct PhotoRecord: Identifiable {
    let id = UUID()
    let question: String
    let image: UIImage
}


@Observable 
class GlobalState {

    static let shared = GlobalState()
    let questionBank: [String] = [
        "拍一張紅色的物品",
        "上傳一張風景照",
        "拍一下你今天喝的飲料",
        "找一個圓形的東西拍下來"
    ]
    

    var uploadedRecords: [PhotoRecord] = []
    

    func getNextQuestion() -> String? {
        let answeredQuestions = uploadedRecords.map { $0.question }
        return questionBank.first { !answeredQuestions.contains($0) }
    }
    

    func saveRecord(question: String, image: UIImage) {
        let newRecord = PhotoRecord(question: question, image: image)
        uploadedRecords.append(newRecord)
    }
}
