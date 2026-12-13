# HarmonyOS Pilot / 鸿蒙试点

Minimal HarmonyOS NEXT (API 26) ArkTS app to verify the build pipeline:
Muse writes code -> GitHub Actions compiles unsigned HAP -> Brian tests in DevEco emulator.

最小鸿蒙应用，验证流水线：写代码 -> GitHub Actions 自动编译未签名 HAP -> 本地模拟器体验。

## App
- Hello greeting / 问候
- Button counter / 按钮计数器
- Text input with live echo / 输入框实时回显
- Chinese/English toggle / 中英文切换

## Build
Push to main or run workflow manually. Artifact: `hap-unsigned`
(`entry-default-unsigned.hap`). Unsigned HAP cannot install directly:
open project in DevEco Studio, auto-generate signing, run on emulator.
Or re-sign HAP with DevEco/hap-sign-tool.

## Local
Open this folder in DevEco Studio 26, create emulator device, Run.
