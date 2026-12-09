# 运动打卡 iOS 版

原 APK 是 WebView 套壳：`assets/index.html` + 4 张图片，没有原生桥接、没有网络请求。
这里用 WKWebView 加载同一份 HTML，因此界面和逻辑与 Android 版一致。

## 在 Mac 上构建
```bash
brew install xcodegen
xcodegen generate
open SportApp.xcodeproj
```
Xcode 中：Signing & Capabilities → 选择你的 Team → 连接 iPhone 运行；
发布或导出：Product → Archive → Distribute App。

## 没有 Mac
把本目录推到 GitHub，运行 Actions 里的 "Build unsigned IPA"，
可得到未签名 IPA，再用 AltStore / Sideloadly / 自己的证书重签后安装。
