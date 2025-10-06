# 如何在Xcode模拟器/iPhone本地运行 LedgerAI-iOS

## 1. 环境准备
- 安装 Xcode 16 或更高版本（App Store 或官网下载）
- MacBook Pro（Apple Silicon/Intel均可，Apple Silicon更快）
- 无需真机，iOS模拟器即可体验本地Swift/Excel解析/规则AI逻辑

> iPhone 15 Pro及以后（含模拟器）支持Core ML硬件加速。PoC规则AI和本地Excel解析在所有iOS 16+设备均可运行。

---

## 2. 新建Xcode工程
1. 打开Xcode，选择“Create a new Xcode project”
2. 选择“App”，点击“Next”
3. Product Name 填写 `LedgerAI-IOS`
4. Interface 选 `SwiftUI`，Language 选 `Swift`
5. 保存到你的`ledgerAI-IOS`文件夹

---

## 3. 添加PoC代码文件
1. 在Xcode左侧导航栏，点开`ledgerAI-IOS`（主代码目录，包含ContentView.swift、ledgerAI_IOSApp.swift等）
2. 右键`ledgerAI-IOS`，选择“Add Files to 'ledgerAI-IOS'...”
3. 选择你本地的：
   - `ContentView.swift`（用你的PoC版本覆盖原有文件）
   - `ExcelParser.swift`
   - `ModelRunner.swift`
4. 添加后，确保这三个文件和`ledgerAI_IOSApp.swift`同级

---

## 4. 运行项目
1. 顶部工具栏，选择目标设备为“iPhone 16 Pro Max (Simulator)”或“iPhone 17 Pro Max (Simulator)”
2. 点击“Run”（或快捷键`Cmd+R`）
3. 模拟器会自动启动，App 会自动安装并运行
4. 你可以在模拟器中体验上传 Excel/CSV、对话等功能

> 如有真机（iPhone 16/17 Pro Max），插上手机，信任开发者证书，也可直接运行到真机，体验更流畅

---

## 5. 常见问题
- **Excel解析失败？** PoC只支持CSV文本，复杂Excel需用CoreXLSX等库
- **模型推理慢？** 模拟器无硬件加速，真机更快
- **如何集成Core ML模型？** 见README“后续集成Core ML模型指导”

---

## 6. 其它说明
- `ledgerAI-IOSTests` 和 `ledgerAI-IOSUITests` 目录为自动生成的测试目录，不影响主程序运行，可保留也可忽略
- 只需关注`ledgerAI-IOS`主代码目录， 其他自动生成的文件也无需删除

---

如遇到任何编译或运行报错，把报错信息发给我即可帮你解决！
