import Foundation

struct ExcelParser {
    // PoC: 只做极简CSV解析，真实项目可用CoreXLSX等库
    static func parse(url: URL) -> String {
        guard let content = try? String(contentsOf: url) else {
            return "无法读取文件"
        }
        // 简单查找cost/salary关键词并统计
        let lines = content.components(separatedBy: "\n")
        var costTotal: Double = 0
        var salaryTotal: Double = 0
        for line in lines {
            let lower = line.lowercased()
            if lower.contains("cost") || lower.contains("支出") {
                costTotal += ExcelParser.extractAmount(line: line)
            }
            if lower.contains("salary") || lower.contains("收入") {
                salaryTotal += ExcelParser.extractAmount(line: line)
            }
        }
        return "总支出: \(costTotal)\n总收入: \(salaryTotal)"
    }
    static func extractAmount(line: String) -> Double {
        // 简单提取数字
        let pattern = "-?\\d+(?:\\.\\d+)?"
        if let match = line.range(of: pattern, options: .regularExpression) {
            return Double(line[match]) ?? 0
        }
        return 0
    }
}
