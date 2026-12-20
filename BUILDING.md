# Hardmode 1.2.3 (build 31)

Open project/nuclearthronemobile.yyp with the compatible GameMaker toolchain. Supply the matching game resources, Hardmode b25 and IGOTGUNZ v9 inputs, platform runners and signing identity privately. The repository contains text sources only.

Use build_local.ps1 for the Windows, Android and iOS targets. package_mobile121.py accepts the target, the supplied 1.2.0 runner package and an output path. Adapt the local toolchain and signing paths before building. Validate the package ID, build number and Android certificate. Sign the iOS package before device testing.

Run bake_snow122.py after supplying the eight original Snow Big Bandit sprite strips. This builds their frame textures. Rerun the weapon integration if updating IGOTGUNZ. The supplied runner packages provide the native extensions.

## Verify sleeping assassins

Install Pillow. Supply the private `project/sprites/sprMeleeFake` frames and layers. To repair a working copy, run `python verify_assassin.py --source <intact-sprMeleeFake-directory>`. The script checks ordered pixel data before writing. Run `python verify_assassin.py` to check all 14 composites and their layers without changes. The build script also runs this check.

Run the Windows VM with `--hardmode-gameplay-tests`, `--hardmode-test-root=<empty-directory>` and one of these arguments. Use a separate test directory per run.

- `--hardmode-scenario=3,1,1,30,125,42,assassin31`
- `--hardmode-scenario=3,1,1,60,125,42,assassin31`
- `--hardmode-scenario=1,1,0,30,115,42,mobile123`
- `--hardmode-scenario=1,1,0,60,115,42,mobile123`

The first pair checks the idle pose, blink sequence, damage, proximity and jungle variant. The second pair also covers bomb bounces, fuse expiry and settings recovery.

Run `python verify_assassin_vm.py <game.win> <build31.apk> <build31.ipa>` on the compiled artifacts. Supply the saved `assassin-frames.png` from each run to the same verifier to compare the two rendered strips.

## Package checks

Use the compiled GameMaker VM data with the existing native runners. Compare the APK manifest, certificate, ZIP alignment and native libraries against build 30. The iOS executable must match build 30 byte for byte, with only version fields changed in Info.plist. Verify the app ID, version 1.2.3 and build 31 on both platforms.
