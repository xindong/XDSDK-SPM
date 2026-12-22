// swift-tools-version: 5.9
import PackageDescription

let version = "7.12.0"
let baseURL = "https://xdsdk-public.oss-cn-beijing.aliyuncs.com/pkg/iOS/SPM/7.12.0"

let package = Package(
    name: "XDSDKBinary",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(name: "XDSDKCN", targets: ["XDCommonSDK", "XDAccountSDK", "XDTapSDK4WrapperSDK", "XDCNWrapper", "XDPaymentSDK"]),
        .library(name: "XDSDKGlobal", targets: ["XDCommonSDK", "XDAccountSDK", "XDTapSDK4WrapperSDK", "XDGlobalWrapper", "XDPaymentSDK"]),
        .library(name: "XDSDKGlobalCrashlytics", targets: ["XDCommonSDK", "XDAccountSDK", "XDTapSDK4WrapperSDK", "XDGlobalWrapperCrashlytics", "XDPaymentSDK"]),
        .library(name: "XDSDKDouYinGame", targets: ["XDCommonSDK", "XDDouyinGameWrapperSDK", "UnionOpenPlatformCore", "UnionOpenPlatformDataLink"]),
    ],
    targets: [
        .binaryTarget(
            name: "XDCommonSDK",
            url: "\(baseURL)/XDCommonSDK.xcframework.zip",
            checksum: checksum("XDCommonSDK.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDAccountSDK",
            url: "\(baseURL)/XDAccountSDK.xcframework.zip",
            checksum: checksum("XDAccountSDK.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDPaymentSDK",
            url: "\(baseURL)/XDPaymentSDK.xcframework.zip",
            checksum: checksum("XDPaymentSDK.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDDouyinGameWrapperSDK",
            url: "\(baseURL)/XDDouyinGameWrapperSDK.xcframework.zip",
            checksum: checksum("XDDouyinGameWrapperSDK.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDCNWrapper",
            url: "\(baseURL)/XDCNWrapper.xcframework.zip",
            checksum: checksum("XDCNWrapper.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDGlobalWrapper",
            url: "\(baseURL)/XDGlobalWrapper.xcframework.zip",
            checksum: checksum("XDGlobalWrapper.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDGlobalWrapperCrashlytics",
            url: "\(baseURL)/XDGlobalWrapperCrashlytics.xcframework.zip",
            checksum: checksum("XDGlobalWrapperCrashlytics.xcframework.zip")
        ),
        .binaryTarget(
            name: "XDTapSDK4WrapperSDK",
            url: "\(baseURL)/XDTapSDK4WrapperSDK.xcframework.zip",
            checksum: checksum("XDTapSDK4WrapperSDK.xcframework.zip")
        ),
        .binaryTarget(
            name: "UnionOpenPlatformCore",
            url: "\(baseURL)/UnionOpenPlatformCore.xcframework.zip",
            checksum: checksum("UnionOpenPlatformCore.xcframework.zip")
        ),
        .binaryTarget(
            name: "UnionOpenPlatformDataLink",
            url: "\(baseURL)/UnionOpenPlatformDataLink.xcframework.zip",
            checksum: checksum("UnionOpenPlatformDataLink.xcframework.zip")
        ),
    ]
)

private func checksum(_ fileName: String) -> String {
    let checksums: [String: String] = [
        "XDCommonSDK.xcframework.zip": "aa760083354abceeb036a44be1eef7510c9ab1f15656c8bd90f792b07c84df77",
        "XDAccountSDK.xcframework.zip": "6377f1a540880d3d24bf05dc1e518ddbd8f714d620c34a402ba73709387af2fe",
        "XDPaymentSDK.xcframework.zip": "baf7ad103a36b306d0e4e01a52195b693a7d93b66483c74548b0deb956282fd7",
        "XDDouyinGameWrapperSDK.xcframework.zip": "6bd3ba02091ae07943fda7b46fd9211f0d3458e36b17a2fc50eba934178c3add",
        "XDCNWrapper.xcframework.zip": "227762604787cabe2e3c855030ed7717ed1f0286f7dd32c17ae821f670fcf116",
        "XDGlobalWrapper.xcframework.zip": "f3a7c1ab5da5eebff87723c507f382541acf85d54232d5cfc416484f728c3d1a",
        "XDGlobalWrapperCrashlytics.xcframework.zip": "7f9b907ed5d79ea04ddb816f0409de434da6a4dea88e52b0fb1c9566b464b704",
        "XDTapSDK4WrapperSDK.xcframework.zip": "dede0ef43b7ac16de34d0d22af142820243b10256cdc4bcae62606fd005d3a17",
        "UnionOpenPlatformCore.xcframework.zip": "128a8b16b241f0af76cf9b7da0ee213d8e0e0443d31d6be7c9ae5bf29a543a70",
        "UnionOpenPlatformDataLink.xcframework.zip": "61ea6f91be1ef6c54af387a87f921d00957270df89b24c350cb3177520a51fda",
    ]

    guard let value = checksums[fileName] else {
        preconditionFailure("Missing checksum for \(fileName)")
    }
    return value
}
