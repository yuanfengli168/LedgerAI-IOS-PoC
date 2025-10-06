import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var showFileImporter = false
    @State private var excelText: String = "请上传Excel文件"
    @State private var userInput: String = ""
    @State private var chatHistory: [String] = []
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("LedgerAI iOS PoC")
                    .font(.largeTitle)
                    .bold()
                Button("上传Excel文件") {
                    showFileImporter = true
                }
                .fileImporter(
                    isPresented: $showFileImporter,
                    allowedContentTypes: [UTType(filenameExtension: "xlsx")!, UTType(filenameExtension: "xls")!, UTType(filenameExtension: "csv")!],
                    allowsMultipleSelection: false
                ) { result in
                    switch result {
                    case .success(let urls):
                        if let url = urls.first {
                            excelText = ExcelParser.parse(url: url)
                            chatHistory.append("[系统] 已分析Excel: \n" + excelText)
                        }
                    case .failure(let error):
                        excelText = "文件导入失败: \(error.localizedDescription)"
                    }
                }
                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(chatHistory, id: \ .self) { msg in
                            Text(msg).padding(6).background(Color.gray.opacity(0.1)).cornerRadius(6)
                        }
                    }
                }.frame(height: 200)
                HStack {
                    TextField("请输入问题...", text: $userInput)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button("发送") {
                        let reply = ModelRunner.simpleReply(user: userInput, excel: excelText)
                        chatHistory.append("[你] " + userInput)
                        chatHistory.append("[AI] " + reply)
                        userInput = ""
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
