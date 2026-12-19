# Xiaomi Launcher Switcher (Lawnchair)

![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20MIUI%20%7C%20HyperOS-orange)
![Root](https://img.shields.io/badge/Root-Not%20Required-brightgreen)
![Shell](https://img.shields.io/badge/Shell-sh%20%2F%20mksh-blue)
![Tools](https://img.shields.io/badge/Tools-Shizuku%20%7C%20aShell%20%7C%20Termux%20%7C%20ADB-lightgrey)
![License](https://img.shields.io/badge/License-MIT-yellow)

[简体中文](#简体中文) | [English](#english)

---

<a name="简体中文"></a>
## 简体中文

> 风险提示：卸载/恢复 com.miui.home 会触发桌面重置或手势失效
> 在 MIUI / HyperOS 上执行 pm uninstall --user 0 com.miui.home 可能导致桌面图标布局丢失、锁屏/手势异常，甚至无法回到主屏幕。先装好并切到 Lawnchair 再测试，必要时准备电脑 ADB 恢复。

### 核心原理

1. 绕过默认桌面限制：先卸载系统默认桌面（com.miui.home），系统在失去当前主屏幕后会触发回退机制，自动选用其他已安装的第三方桌面作为替代默认桌面。该方法不局限于 Lawnchair，理论上适用于其他第三方桌面，Lawnchair 只是常见示例。
2. 保留系统桌面能力：完成切换后重新装回 com.miui.home，用于尽量保留原系统桌面关联的交互与按键能力（例如多任务/菜单键展示正在运行的程序）。实际表现仍受 HyperOS/MIUI 版本与手势限制影响，不能保证所有机型都完全正常。

### 项目简介

本项目用于在小米 / HyperOS 设备上切换或测试 Lawnchair 作为默认桌面，包含一键卸载、倒计时、恢复与校验脚本。

### 前置条件

- 无需 Root
- 桌面应用：安装仓库中的 Lawnchair 安装包，或从官方 Releases 下载：https://github.com/LawnchairLauncher/lawnchair/releases
- 命令行环境（按需）：Shizuku + aShell，或 Shizuku + Termux + rish

### 使用方法一：aShell（Shizuku Shell）

在 aShell 中执行：

sh ashell.sh

ashell.sh 内容：

#!/system/bin/sh
echo "[1/4] 解除安装小米桌面..."
pm uninstall --user 0 com.miui.home
echo "[2/4] 睡眠 3 秒..."
sleep 1
echo "倒数 2 秒..."
sleep 1
echo "倒数 1 秒..."
sleep 1
echo "[3/4] 安装小米桌面..."
cmd package install-existing com.miui.home
echo "[4/4] 校验中..."
if pm list packages --user 0 | grep -qE '(^|:)com\.miui\.home([[:space:]]|$)' && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q "com.miui.home"; then
  echo "校验成功：安装成功"
else
  echo "校验失败：未确认安装完成"
fi

### 使用方法二：Termux + rish

Android Shell 通常没有 bash，建议用 sh 运行：

sh termux.sh

termux.sh 内容：

#!/data/data/com.termux/files/usr/bin/sh
rish -c '
echo "[1/4] 解除安装小米桌面..."
pm uninstall --user 0 com.miui.home
echo "[2/4] 睡眠 3 秒..."
sleep 1
echo "倒数 2 秒..."
sleep 1
echo "倒数 1 秒..."
sleep 1
echo "[3/4] 安装小米桌面..."
cmd package install-existing com.miui.home
echo "[4/4] 校验中..."
if pm list packages --user 0 | grep -qE "(^|:)com\.miui\.home([[:space:]]|$)" && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q "com.miui.home"; then
  echo "校验成功：安装成功"
else
  echo "校验失败：未确认安装完成"
fi
'

### 使用方法三：电脑 ADB（推荐兜底）

如果手机端 Shizuku / aShell / Termux 掉线、权限失效，或你不想在手机上折腾环境，可以直接用电脑连线执行：

1. 开启手机“开发者选项”与“USB 调试”（HyperOS 需额外留意“USB 调试（安全设置）”）。
2. 用数据线连接电脑并授权调试，在电脑终端验证连接：

adb devices

3. 依次执行卸载、倒计时与恢复校验：

adb shell "echo '[1/4] 解除安装小米桌面...'; pm uninstall --user 0 com.miui.home; echo '[2/4] 睡眠 3 秒...'; sleep 1; echo '倒数 2 秒...'; sleep 1; echo '倒数 1 秒...'; sleep 1; echo '[3/4] 安装小米桌面...'; cmd package install-existing com.miui.home; echo '[4/4] 校验中...'; if pm list packages --user 0 | grep -qE '(^|:)com\.miui\.home([[:space:]]|$)' && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q 'com.miui.home'; then echo '校验成功：安装成功'; else echo '校验失败：未确认安装完成'; fi"

点个小星星求你了😭距离67个🌟我就成为大神🤓了😢。

---

<a name="english"></a>
## English

> Warning: Uninstalling/restoring com.miui.home may reset your layout or break system gestures.
> Running pm uninstall --user 0 com.miui.home on MIUI / HyperOS can cause icon layout loss, lock screen or gesture issues, or even prevent returning to the home screen. Install and switch to Lawnchair first, and keep PC ADB ready for recovery.

### Core Principle

1. Bypass default launcher restriction: Uninstalling the system launcher (com.miui.home) forces Android to fall back to another installed third-party launcher as the default home screen. This is not limited to Lawnchair; it theoretically works with other third-party launchers as well.
2. Keep system launcher capabilities: Reinstalling com.miui.home after the switch attempts to preserve system launcher-linked interactions and buttons (such as the recents/overview menu showing running apps). Actual behavior varies by HyperOS/MIUI version and gesture restrictions.

### Overview

This project helps switch or test Lawnchair as the default launcher on Xiaomi / HyperOS devices with a one-click uninstall, countdown, restore, and verification script.

### Prerequisites

- No Root required
- Launcher app: Install the Lawnchair APK from this repo, or download from official Releases: https://github.com/LawnchairLauncher/lawnchair/releases
- Shell environment (as needed): Shizuku + aShell, or Shizuku + Termux + rish

### Method 1: aShell (Shizuku Shell)

Run in aShell:

sh ashell.sh

Content of ashell.sh:

#!/system/bin/sh
echo "[1/4] 解除安装小米桌面..."
pm uninstall --user 0 com.miui.home
echo "[2/4] 睡眠 3 秒..."
sleep 1
echo "倒数 2 秒..."
sleep 1
echo "倒数 1 秒..."
sleep 1
echo "[3/4] 安装小米桌面..."
cmd package install-existing com.miui.home
echo "[4/4] 校验中..."
if pm list packages --user 0 | grep -qE '(^|:)com\.miui\.home([[:space:]]|$)' && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q "com.miui.home"; then
  echo "校验成功：安装成功"
else
  echo "校验失败：未确认安装完成"
fi

### Method 2: Termux + rish

Android shell usually lacks bash; run it with sh:

sh termux.sh

Content of termux.sh:

#!/data/data/com.termux/files/usr/bin/sh
rish -c '
echo "[1/4] 解除安装小米桌面..."
pm uninstall --user 0 com.miui.home
echo "[2/4] 睡眠 3 秒..."
sleep 1
echo "倒数 2 秒..."
sleep 1
echo "倒数 1 秒..."
sleep 1
echo "[3/4] 安装小米桌面..."
cmd package install-existing com.miui.home
echo "[4/4] 校验中..."
if pm list packages --user 0 | grep -qE "(^|:)com\.miui\.home([[:space:]]|$)" && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q "com.miui.home"; then
  echo "校验成功：安装成功"
else
  echo "校验失败：未确认安装完成"
fi
'

### Method 3: PC ADB (Recommended Fallback)

If Shizuku / aShell / Termux disconnects or lacks permissions on the phone, run it directly via PC:

1. Enable Developer Options and USB Debugging on your phone (also check USB Debugging (Security settings) on HyperOS).
2. Connect via USB, authorize debugging, and verify in your terminal:

adb devices

3. Run uninstall, countdown, restore, and verification:

adb shell "echo '[1/4] 解除安装小米桌面...'; pm uninstall --user 0 com.miui.home; echo '[2/4] 睡眠 3 秒...'; sleep 1; echo '倒数 2 秒...'; sleep 1; echo '倒数 1 秒...'; sleep 1; echo '[3/4] 安装小米桌面...'; cmd package install-existing com.miui.home; echo '[4/4] 校验中...'; if pm list packages --user 0 | grep -qE '(^|:)com\.miui\.home([[:space:]]|$)' && cmd package query-activities --brief -a android.intent.action.MAIN -c android.intent.category.HOME 2>/dev/null | grep -q 'com.miui.home'; then echo '校验成功：安装成功'; else echo '校验失败：未确认安装完成'; fi"

Please drop a star😭 Only 67 stars🌟 away from becoming a pro🤓😢.
