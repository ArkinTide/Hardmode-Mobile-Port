# Hardmode Mobile Port 1.2.3 (build 31)

Sleeping assassins now lie still and blink. Build 30 could freeze a frog, a gator or broken pixels in place because the sprite itself contained the wrong images. This update restores all 14 frames and their source layers. Damage and nearby players still wake the assassin. The jungle variant keeps its own hiding animation.

[Download the APK, IPA and SHA-256 file on MEGA](https://mega.nz/folder/7TY3wZRB#PgQeCYQzxvrVGjfjX6YefA). Choose the files ending in `-build31`. Back up your saves before updating. Android keeps the existing app ID and certificate. Re-sign the IPA before installation.

## Compatibility and testing

The APK uses version code 31. Android signature schemes v1 and v2, ZIP alignment and archive integrity passed verification. The native libraries match build 30. The iOS executable and orientation settings also match build 30, including the landscape game view and support for system alerts.

The Windows gameplay runner passed 13 scenarios with 1,101 checks. We compared all 14 frames in the APK, IPA and Windows game data with the reference artwork and checked the rendered animation at 30 and 60 FPS. Installation, startup and performance on physical phones remain untested.

## SHA-256

```
0ce464f33702c273cb495ee39a2400b6623a34ad5179703bf610825d1b005f96  NuclearThrone.Hardmode-Android-1.2.3-build31.apk
5db77cccc0b6085eb358bb0f2950b3112c27e18be545bf16fedf950b6148181e  NuclearThrone.Hardmode-iOS-1.2.3-build31.ipa
```

# Hardmode Mobile Port 1.2.3 (build 30)

- Android now spends less time waiting actively between frames. Projectile callbacks, actor drawing and common instance queries also do less work. The 30 Hz simulation and the selected display rate are unchanged.
- Bomb Launcher shots check the path to the next position, bounce off walls and recover from point-blank launches inside a wall. The fuse still runs for 60 logic ticks.
- Each sleeping assassin keeps one disguise until it wakes.
- Hardmode settings load before the run starts. Changes are checked on disk and a previous valid copy is kept. Android also queues local edits while shared storage is unavailable.

## Compatibility and testing

The Android build retains the original app ID, certificate and native libraries, with version code 30. Both APK signature schemes v1 and v2, archive integrity and ZIP alignment passed verification. The iOS app executable and landscape settings match build 29, including orientation handling for system alerts. Re-sign the IPA before use.

The Windows runner passed 11 scenarios with 652 checks, including the new 30 and 60 FPS regression cases. An additional run of the old rat-revival test in the Loop 3 sewers accessed an uninitialized field on both build 29 and build 30. Its original 1-1 scenario passed at both rates. Phone installation, startup and frame rates remain untested.

## Package checksums

```
65143e3e0ceb62a7773cd7f68d80d5ca6110b9bd05f3a95bbf67f9c2d2c073d8  NuclearThrone.Hardmode-Android-1.2.3.apk
2bbbf1743b03dca3fb5f1a59cd7a0d49bbf5336da9ea44e3fec2966832949977  NuclearThrone.Hardmode-iOS-1.2.3.ipa
```

# Hardmode Mobile Port 1.2.2 build 29

## Changes

- Fixed the Hyper Wrench swing, the Burst Pistol's repeated fire, and the Splinter Wave Gun's shot pattern. Added mobile sprites for all three IGOTGUNZ weapons.
- Starting on Loop 1, HQ and replacement Captain encounters use 80% of the previous interval between skill starts.
- Added the Precise Movement setting. Both modes retain 360-degree control. With the setting off, the stick controls direction and movement uses full speed past the dead zone.
- Entering Venuz by the golden car unlocks Y.V. and immediately saves the unlock in eligible runs.
- Restored the iOS landscape viewport proportions used by the earlier 1.2.2 build. The game stays in landscape while the app-level orientation callback allows system alerts to choose a compatible orientation in LiveContainer.

## PC behavior and mobile differences

The NTT mod also unlocks and saves Y.V. on entering its Venuz route during an eligible run. The touch movement setting, iOS orientation handling, and bundled IGOTGUNZ weapon changes apply to the mobile port.

## Files and patches

- GameMaker source contains the mobile gameplay and landscape viewport changes.
- `package_mobile121.py` applies the app-level iOS orientation handling to the supplied 1.2.0 packaging shell.
- `docs/patches/ntt-1.2.2-build29-yv.patch` applies the Y.V. fix to the build 27 NTT source.

## Checks

Windows runner checks covered the weapon behavior, Captain timing at 30 and 60 FPS, Y.V. in normal and custom runs, and the iOS viewport calculation. The NTT runner confirmed that Y.V. remained unlocked after reloading the profile. Package checks confirmed the Android signing certificate and the IPA orientation metadata and executable changes.

## Status

Android and iOS physical-device testing remains pending. The IPA requires re-signing for ordinary installation.

[Download the build 29 Android and iOS packages, NTT mod, and checksums](https://mega.nz/folder/7TY3wZRB#PgQeCYQzxvrVGjfjX6YefA)

## Hardmode 1.2.2

本次更新修复了 8 件近战武器不挥动、黄金闪电手枪与超级闪电炮的闪电不传播、警局黄金坦克颜色及火箭速度不符的问题。Loop 1 起，局长的两种出场方式共用 b25 战斗计时。1-3 关底三种大匪等概率出现，雪地大匪使用独立贴图。修复泰坦战车死亡后 5-3 偶尔无法开门的问题。

修复沙漠额外大匪生成后被误删、雪地大匪贴图重叠和高血量关底 Boss 血条位置。0-0、7-5、王冠密室和 HQ-5 禁止随机额外 Boss。调整警局坦克抽取、下水道随从分布、停车场机枪怪间距与 7-5 警门，补齐 Hyper 系列专属特效。

构建 27 包含 IGOTGUNZ 简体中文，包含 68 件武器的名称与短评、13 条伤害来源文字、游戏设置和自定义分类。选择「枪械扩展」即可开关。切换语言不会改变存档。

- 移植版新增 IGOTGUNZ 的 68 把武器。可在「设置 → 游戏」开关，默认开启，自定义武器列表中单独分组。关闭时已保存的模组金武器会暂时换成黄金左轮，重新开启时按角色恢复。
- 困难模式从 H2 起才允许局长或 DA GUN GOD 替换关底 Boss。修正反弹伤害、黄金坦克蓝弹、IDPD 友伤和死亡爆炸。
- 修正移植版局长战斗节奏、大匪追踪瞄准、额外 Boss 每轮血量成长、石柱激活状态和红毯显示。
- 两端保留 7-5 平台和浮岛。击败王座二后恢复各自旧版的离场判定。
- NTT b25 修复了 IDPD 子弹触发的未定义变量错误。IGOTGUNZ 仅包含在手机移植版。

[下载 Android、iOS、NTT 模组及 SHA-256 校验表](https://mega.nz/folder/7TY3wZRB#PgQeCYQzxvrVGjfjX6YefA)

Windows 运行器通过 83 组、1,804 项检查，另做了 NTT 离场回放和安装包核验。iOS 需重新签名。尚未进行 Android 或 iOS 真机测试。
