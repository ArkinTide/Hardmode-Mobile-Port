# Building Hardmode 1.1.9 / build 23

Use the maintained GameMaker project at `project/nuclearthronemobile.yyp`
and the release settings in `release_config.py`. Supply a compatible
GameMaker toolchain, the original game and Hardmode b24 resources, the native
runners and your private signing files separately.

```powershell
pwsh -File build_local.ps1 -Target windows
pwsh -File build_local.ps1 -Target android
python -B package_mobile.py android
python -B patch_android109.py
pwsh -File assemble_android.ps1
python -B validate_android.py
pwsh -File build_local.ps1 -Target ios
python -B package_mobile.py ios
```

The Windows host verifies generation, boss behavior and save/resume at 30
and 60 FPS through private, muted test runs. Android and iOS packages are
verified against their freshly compiled game resources. The IPA uses a
compatible retained runner and requires re-signing. Phone performance and
playability require separate device testing.
