# XDSDK Binary SPM

通过 Swift Package Manager 分发的 XDSDK iOS SDK。

## 环境要求

- `XDSDKCN`、`XDSDKTap`、`XDSDKTapPlus`、`XDSDKDouYinGame` 最低支持 iOS 13.0+
- `XDSDKGlobal`、`XDSDKGlobalCrashlytics` 最低支持 iOS 15.0+
- 仅支持真机，不支持 Simulator

## 添加依赖

### 1. 添加 Git 仓库

在 Xcode 中选择 `File → Add Package Dependencies...`，输入 XDSDK SPM 仓库地址：

```text
https://github.com/xindong/XDSDK-SPM.git
```

如果在无法正常访问 GitHub 环境的网络下使用，可切换成 GitCode 地址：

```text
https://gitcode.com/XDSDK/XDSDK-SPM.git
```

Dependency Rule 建议按发布阶段选择：

- 正式版本：选择 `Up to Next Major Version`，填入当前正式版本号，例如 `7.12.1`
- RC / beta 验证：选择 `Exact Version`，填入完整版本号，例如 `7.12.1-rc.1`

### 2. 选择一个主产品

**从 7.12.1 起，主产品不再附带 TapSDK。** 从旧版升级时，保留原来的主产品，并按下一节给 App target 补选 Tap 产品。即使游戏没有直接导入 Tap 模块，使用 TapTap 登录或 Tap 防沉迷也需要补选。

| 场景 | 主产品（均含账号和支付） |
|---|---|
| 中国大陆 | `XDSDKCN` |
| 海外 | `XDSDKGlobal` |
| 海外，含 Firebase Crashlytics | `XDSDKGlobalCrashlytics` |

### 3. 按需添加 Tap 或抖音产品

在 Xcode 的 Add Package 页面把需要的产品添加到同一个 App target。已接入的项目可以在 Target → General → Frameworks, Libraries, and Embedded Content 下点击 `+` 补选。

| Tap 功能 | 额外选择的产品 | Swift 直接调用 Tap 接口时的导入 |
|---|---|---|
| 不使用 Tap | 无 | 无 |
| 登录、合规、动态、事件等基础功能 | `XDSDKTap` | `import XDTapSDK4WrapperSDK` |
| 基础功能、成就、云存档、UI 版好友 | `XDSDKTapPlus` | `import XDTapSDK4WrapperSDKPlus` |

**需要 Tap 时，两个产品只选一个。** Plus 已包含标准版的全部功能，两者同时接入会加载重复的类。例如，国内游戏使用好友时选择 `XDSDKCN` 和 `XDSDKTapPlus`。海外游戏也可以搭配任一 Tap 产品。抖音小游戏按需额外选择 `XDSDKDouYinGame`。

- 已使用成就或云存档的项目需要选 Plus，并将原有 Tap 模块导入改为上表中的 Plus 模块。Objective-C 入口头为 `#import <XDTapSDK4WrapperSDKPlus/XDTapSDK4WrapperSDKPlus.h>`，标准版沿用 `#import <XDTapSDK4WrapperSDK/XDTapSDK4WrapperSDK.h>`。公开类名和方法名保持不变。
- 使用 Tap 时，在 `XDConfig.json` 中配置 `tapsdk.client_id`。下方脚本会注册登录和邀请回调所需的 `tt{client_id}` 和 `tds{client_id}`。不使用 Tap 时，移除不再使用的 Tap 配置，并确认登录和合规流程不依赖 Tap。
- 好友聊天支持拍照和选图。启用时请在 App 的 `Info.plist` 中提供 `NSCameraUsageDescription` 和 `NSPhotoLibraryUsageDescription`。

## 配置 App Target

添加 Product 后，还需要在 App target 添加两个 Run Script Build Phase：拷贝资源、自动配置 `Info.plist`。

> 两个脚本都直接调用 SPM checkout 路径下的版本，**请勿**复制到自己工程，这样升级 SPM 时脚本会同步更新。

### 1. 拷贝资源

在 App target → `Build Phases` 添加 Run Script Phase，命名为 `Copy XDSDK Resources`，填入：

```bash
SCRIPT_PATH="${BUILD_DIR%/Build/*}/SourcePackages/checkouts/XDSDK-SPM/Scripts/copy_xdsdk_resources.sh"
if [[ -f "$SCRIPT_PATH" ]]; then
    bash "$SCRIPT_PATH"
else
    echo "warning: XDSDK SPM resource script not found at $SCRIPT_PATH"
fi
```

脚本会读取 `XDConfig.json` 的 `region_type`：CN 复制 `CN` 资源，Global 复制 `Oversea` 资源，不再把另一地区资源一起打进 `.app`。TapSDK 的资源包已内置在所选 Tap 产品的 framework 中，不需要拷进 `.app`；脚本会删除旧版本拷进 `.app` 的 TapSDK 资源包。如果 App target 的 Copy Bundle Resources 里手动加过 `TapTap*Resource.bundle`，请一并移除。

要求：

- 把这个 phase 拖到 Build Phases 的最后（`Embed Frameworks` / `[CP] Embed Pods Frameworks` 之后）
- 取消勾选 `Based on dependency analysis`
- `Build Settings` 中把 `User Script Sandboxing`（`ENABLE_USER_SCRIPT_SANDBOXING`）设为 `NO`
- 默认在 `${SRCROOT}/${PRODUCT_NAME}/XDConfig.json` 查找配置；如不在该路径，需要在这个 Run Script 内设置 `XDSDK_CONFIG_PATH=/绝对/路径/XDConfig.json`

### 2. 自动配置 `Info.plist`

读取 App 工程下的 `XDConfig.json`，根据 `region_type` 按需写入当前区域的 `CFBundleURLTypes` / `LSApplicationQueriesSchemes`，并为 Global 配置写入 Facebook 必需的顶层键，免去手动维护。通用 XDSDK / TapTap 参数始终按配置内容生成；CN 只生成微信、QQ、微博、小红书、抖音、快手等国内平台参数，Global 只生成 Facebook、Line、Twitter、Google、TikTok 等海外平台参数。

再添加一个 Run Script Phase，命名为 `Configure XDSDK Info.plist`，填入：

```bash
SCRIPT_PATH="${BUILD_DIR%/Build/*}/SourcePackages/checkouts/XDSDK-SPM/Scripts/configure_xdsdk_info_plist.py"
if [[ -f "$SCRIPT_PATH" ]]; then
    /usr/bin/env python3 "$SCRIPT_PATH"
else
    echo "warning: XDSDK SPM info-plist script not found at $SCRIPT_PATH"
fi
```

要求：

- 这个 phase 必须排在 `Compile Sources` **之前**
- 取消勾选 `Based on dependency analysis`
- `User Script Sandboxing` 同样设为 `NO`
- 默认在 `${SRCROOT}/${PRODUCT_NAME}/XDConfig.json` 查找配置；如不在该路径，可在 Run Script 环境里设置 `XDSDK_CONFIG_PATH=/绝对/路径/XDConfig.json`

如果一个 App 显式携带多份 CN / Global 配置，需要在两个 Run Script Phase 中设置相同的 `XDSDK_EXTRA_CONFIG_PATHS`，值为冒号分隔的额外配置路径；两个脚本会分别合并这些配置需要的 plist 参数和区域资源。Facebook 顶层键会从全部 Global 配置中合并；如果不同配置提供了冲突的 `FacebookAppID` 或 `FacebookClientToken`，构建会直接失败，避免静默使用错误配置。

### 3. 验证

`Product → Clean Build Folder` 后再 Build，构建日志中应能看到 `Copied <BundleName>.bundle` 的输出；产物 `.app`（右键 Show Package Contents）根目录应包含对应的 `.bundle`。

### 可选：Firebase Crashlytics 符号上传

如果使用 `XDSDKGlobalCrashlytics`，添加 Run Script Phase，命名为 `Upload Crashlytics Symbols`：

```bash
SCRIPT_PATH="${BUILD_DIR%/Build/*}/SourcePackages/checkouts/XDSDK-SPM/Scripts/FirebaseCrashlytics/run"
if [[ -f "$SCRIPT_PATH" ]]; then
    "$SCRIPT_PATH"
else
    echo "warning: Firebase Crashlytics script not found at $SCRIPT_PATH"
fi
```

要求：

- 此 Phase 必须放在 `Embed Frameworks` / `[CP] Embed Pods Frameworks` **之后**（脚本依赖链接产生的 dSYM）
- 取消勾选 `Based on dependency analysis`
- `User Script Sandboxing` 设为 `NO`
- 在脚本的 **Input Files** 中添加 `$(BUILT_PRODUCTS_DIR)/$(INFOPLIST_PATH)` 和 `$(DWARF_DSYM_FOLDER_PATH)/$(DWARF_DSYM_FILE_NAME)`，确保 dSYM 能被正确读取

## 注意事项

- 多 target（App + App Clip + Extension 等）：每个需要资源 / scheme 的 target 都要单独添加上述两个 Run Script Phase
- CI / Xcode Cloud 同样需要上述 sandbox 设置
- 带 `xdsdk.` 前缀的 `CFBundleURLName` 条目由脚本管理，每次构建会被覆盖，要改请改 `XDConfig.json`
- 当前仓库采用二进制分发，`.xcframework.zip` 会从 `Package.swift` 中声明的 URL 下载
