# XYZRealm SwiftPM / 支持说明
iOS/iPadOS 18+, Swift 6, Swift tools 6.2+. In Xcode Add Package Dependencies choose the `main` branch. This is not a stable release.

```swift
.package(url: "https://github.com/brandy2015/XYZRealm.git", branch: "main")
.product(name: "XYZRealm", package: "XYZRealm")
// source:
import XYZRealm
```

- SPM 固定 RealmSwift 20.0.6（Realm Core 20.1.5）；只直接链接 RealmSwift，避免测试宿主重复链接 Realm。
- The upgrade applies to SwiftPM consumers; RealmObserver releases Realm on its owning executor. The CocoaPods version and application schema are unchanged.
- 验证 / Validation: M6-2 / Xcode 27.3 / Swift 6.4.4, iOS 18 deployment target. iOS 27.3 simulator test covered isolated file creation/write, read-only reopen and schema version. It did not open an existing customer database.
- Original Podspec remains available; do not link both the Pod and SPM in one target.
- Hosted CI, iOS 18 physical runtime, full Pods integration, and signed release archive not verified.

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZRealm/tree/ffdcc2beea74a825b45e5c0ca520b30c31dc28fb). No CocoaPods release is part of this cutover.
