# Dicee-SwiftUI

一個用 SwiftUI 實作的簡易擲骰子 App，按下按鈕即可同時擲出兩顆骰子，並帶有動畫與觸覺回饋。

![image](https://github.com/appfromapexxx/Dicee-SwiftUI/blob/main/1.png)

## 功能

- 按一下即同時擲出兩顆骰子，點數隨機。
- 3D 旋轉與縮放動畫，互動感更好。
- 觸覺回饋（重擊），提升手感。
- 介面採用漸層按鈕與陰影，視覺更清晰。

## 環境需求

- Xcode 14 或以上
- iOS 14 或以上模擬器／實機

## 快速開始

1. 開啟 `Dicee-SwiftUI.xcodeproj`。
2. 選擇目標模擬器或已連線的 iOS 裝置。
3. 執行 `Run`（⌘+R）即可看到擲骰畫面。

## 主要檔案

- `Dicee-SwiftUI/ContentView.swift`：版面配置、擲骰邏輯、動畫與觸覺回饋。
- `Dicee-SwiftUI/Assets.xcassets`：背景、骰子點數與 Logo 素材。

## 可延伸方向

- 支援「同時擲多顆骰子」或自訂骰面數。
- 記錄歷史擲骰結果或統計數據。
- 重新以 SwiftUI App 生命週期（`@main`）取代 `SceneDelegate`／`AppDelegate`。
