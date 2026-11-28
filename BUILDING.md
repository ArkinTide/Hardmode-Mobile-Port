# Building Hardmode 1.1.8 / build 22

Use the maintained project at `project/nuclearthronemobile.yyp` and
`release_config.py`. Supply the compatible GameMaker toolchain, original
game and Hardmode b24 resources, compatible native runners and private
signing files separately. Keep the published 1.1.7 Android APK and its
validation receipt available for checking signing and inherited platform
resources.

```powershell
python -B build_checked1108.py
python -B release1108_test_plan.py --run
python -B freeze_source.py final --directory release1108
python -B build_mobile1108.py
python -B make_release1108_receipt.py
```

The host build records the project contents and compiled VM digest. The test
driver uses isolated, muted Windows host runs. The delivery gate binds those
results to the frozen project, Android APK and iOS IPA and inspects the new
packaged game resources. The IPA uses a compatible native runner and requires
re-signing. Host and package checks leave phone performance to device testing.

The source-only GitHub release uses the verified 1.1.7 source commit as its
base. A separate delivery gate binds the installer and mod files to the
existing MEGA destination by full SHA-256 download readback.
