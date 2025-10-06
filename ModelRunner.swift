import Foundation

struct ModelRunner {
    // PoC: 仅用规则模拟AI回复，实际可集成Core ML模型
    static func simpleReply(user: String, excel: String) -> String {
        if excel.contains("总支出") && excel.contains("总收入") {
            if user.contains("cost") || user.contains("支出") {
                return excel.components(separatedBy: "\n").first ?? "支出信息未找到"
            }
            if user.contains("salary") || user.contains("收入") {
                return excel.components(separatedBy: "\n").last ?? "收入信息未找到"
            }
            if user.contains("summary") || user.contains("总结") {
                return "本月总支出和总收入已统计，详情如下：\n" + excel
            }
        }
        return "很抱歉，目前仅支持询问支出(cost)、收入(salary)或summary。"
    }
}
