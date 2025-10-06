# LedgerAI-iOS PoC

本项目为iOS端本地AI推理PoC，目标：
- 支持iPhone 17 Pro Max（或模拟器）本地运行
- 支持上传一个Excel文件，自动分析costing和salary部分
- 支持简单对话（基于本地小模型）

## 技术路线
- Swift/SwiftUI原生App
- 使用Core ML集成本地轻量LLM（如TinyLlama、Phi-2等，需提前转换为.mlmodel）
- Excel解析用第三方Swift库（如CoreXLSX）
- 所有数据和推理均在本地完成，无需联网

## 目录结构
- LedgerAI-IOS/
  - LedgerAI-IOS.xcodeproj  (Xcode工程)
  - ContentView.swift       (主界面)
  - ModelRunner.swift       (本地AI推理)
  - ExcelParser.swift       (Excel解析)
  - Assets.xcassets         (资源)
  - ...

## 运行说明
1. 用Xcode 16+ 打开本项目
2. 选择iPhone 17 Pro Max模拟器或真机
3. 运行即可体验本地AI分析和对话

> 注意：PoC仅集成极简本地模型，推理能力有限，仅作演示。
