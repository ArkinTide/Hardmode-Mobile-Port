# Hardmode 1.2.2 (build 27)

Open project/nuclearthronemobile.yyp with the compatible GameMaker toolchain. Supply the matching game resources, Hardmode b25 and IGOTGUNZ v9 inputs, platform runners and signing identity privately. The repository contains text sources only.

Use build_local.ps1 for the Windows, Android and iOS targets. package_mobile121.py accepts the target, the supplied 1.2.0 runner package and an output path. Adapt the local toolchain and signing paths before building. Validate the package ID, build number and Android certificate. Sign the iOS package before device testing.

Run bake_snow122.py after supplying the eight original Snow Big Bandit sprite strips. This builds their frame textures. Rerun the weapon integration if updating IGOTGUNZ. The supplied runner packages provide the native extensions.
