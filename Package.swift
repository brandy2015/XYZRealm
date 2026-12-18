// swift-tools-version: 6.2
import PackageDescription
let package = Package(
    name: "XYZRealm", platforms: [.iOS(.v18)],
    products: [.library(name: "XYZRealm", targets: ["XYZRealm"])],
    dependencies: [
        .package(url: "https://github.com/realm/realm-swift.git", exact: "20.0.6"),
        .package(url: "https://github.com/saoudrizwan/Disk.git", "0.6.4"..<"0.7.0"),
        .package(url: "https://github.com/ReactiveX/RxSwift.git", "6.9.0"..<"6.10.0"),
        .package(url: "https://github.com/brandy2015/XYZPathKit.git", branch: "spm-ios18"),
        .package(url: "https://github.com/brandy2015/XYZVCX.git", branch: "spm-ios18"),
    ],
    targets: [.target(name: "XYZRealm", dependencies: [
        .product(name: "RealmSwift", package: "realm-swift"),
        .product(name: "Disk", package: "Disk"),
        .product(name: "RxSwift", package: "RxSwift"),
        .product(name: "RxCocoa", package: "RxSwift"),
        .product(name: "XYZPathKit", package: "XYZPathKit"),
        .product(name: "XYZVCX", package: "XYZVCX"),
    ], path: "XYZRealm/Source", swiftSettings: [.defaultIsolation(MainActor.self)]),
        .testTarget(name: "XYZRealmTests", dependencies: ["XYZRealm", .product(name: "RealmSwift", package: "realm-swift")])
    ],
    swiftLanguageModes: [.v6]
)
