// swift-tools-version: 5.9
import PackageDescription

let version = "7.12.1"
let baseURL = "https://xdsdk-public.oss-cn-beijing.aliyuncs.com/pkg/iOS/SPM/7.12.1"

let package = Package(
    name: "XDSDKBinary",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(name: "XDSDKCN", targets: ["XDCommonSDK", "XDAccountSDK", "XDCNWrapper", "XDPaymentSDK"]),
        .library(name: "XDSDKGlobal", targets: ["XDCommonSDK", "XDAccountSDK", "XDGlobalWrapper", "XDPaymentSDK"]),
        .library(name: "XDSDKGlobalCrashlytics", targets: ["XDCommonSDK", "XDAccountSDK", "XDGlobalWrapperCrashlytics", "XDPaymentSDK"]),
        .library(name: "XDSDKTap", targets: ["XDCommonSDK", "XDAccountSDK", "XDTapSDK4WrapperSDK"]),
        .library(name: "XDSDKTapPlus", targets: ["XDCommonSDK", "XDAccountSDK", "XDTapSDK4WrapperSDKPlus"]),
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
            name: "XDTapSDK4WrapperSDKPlus",
            url: "\(baseURL)/XDTapSDK4WrapperSDKPlus.xcframework.zip",
            checksum: checksum("XDTapSDK4WrapperSDKPlus.xcframework.zip")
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
        "XDCommonSDK.xcframework.zip": "590a470d24052c891eaddc4825e4c8d5e48117eea37a25d0bad69a74dd8a6179",
        "XDAccountSDK.xcframework.zip": "484440c8368a7f9be3506686aff794400e4391daf276cae988091880d0d6677b",
        "XDPaymentSDK.xcframework.zip": "aab17e3c0868b23aa67036eaa4683c935ea8a0db1b8dbcfa8f0841a7cf418651",
        "XDDouyinGameWrapperSDK.xcframework.zip": "57cef9998f3d1aa1d6fe9425b7e5a3e1e24588e0f79c0b5d3c95831aadc2f35c",
        "XDCNWrapper.xcframework.zip": "06633f09dc565516614f5ba2b5d2583136a09f45a96c68578f00f03b2462cad5",
        "XDGlobalWrapper.xcframework.zip": "519416700a856f0ef6b3bf265fe8b6ab92103d1c1ad67751286905bbb001395b",
        "XDGlobalWrapperCrashlytics.xcframework.zip": "93ec5147644cd38145579b24c6481e9ad983849c343c86b41b77801ab470ce66",
        "XDTapSDK4WrapperSDK.xcframework.zip": "4fbfe6bd29c8546e6576bb39ea2e6372735df5d72fe207f82b52205d7dcddb1e",
        "XDTapSDK4WrapperSDKPlus.xcframework.zip": "958ef9dcb812f7330d67c336667277a62877d05a72ca9f34eecfadc68047d1f4",
        "UnionOpenPlatformCore.xcframework.zip": "64cc11b775099d702b3eb71686c363bc6ab517f5c8a8d28230251c020e891506",
        "UnionOpenPlatformDataLink.xcframework.zip": "1acf24c4cff3cb9fec7e744298c700c451d220d9b6280dc4059b20576adbd68e",
    ]

    guard let value = checksums[fileName] else {
        preconditionFailure("Missing checksum for \(fileName)")
    }
    return value
}
