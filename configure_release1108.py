"""Set the 1.1.8 identity and bind existing build tools to retained inputs."""

import json
from pathlib import Path


ROOT = Path(__file__).resolve().parent
WORKSPACE = ROOT.parents[1]
RECOVERED = WORKSPACE / "analysis/hardmode-restore-20261112/recovered/qi"


def rewrite(path, pairs):
    original = path.read_bytes()
    text = original
    for old, new in pairs:
        source, dest = old.encode("utf-8"), new.encode("utf-8")
        if text.count(source) != 1:
            if text.count(source) == 0 and text.count(dest) == 1:
                continue
            raise ValueError(f"Unexpected setting in {path}: {old}")
        text = text.replace(source, dest)
    if text != original:
        path.write_bytes(text)


def derive(source, target, substitutions):
    text = (ROOT / source).read_text(encoding="utf-8")
    for before, after in substitutions:
        if before not in text:
            raise ValueError(f"Missing {before} in {source}")
        text = text.replace(before, after)
    destination = ROOT / target
    if destination.exists() and destination.read_text(encoding="utf-8") != text:
        raise ValueError(f"Preserve locally edited {target}")
    destination.write_text(text, encoding="utf-8", newline="\n")


def main():
    assert ROOT.name == "hardmode-mobile-1118"
    package = ROOT / "project"
    rewrite(ROOT / "release_config.py", [("VERSION = '1.1.7'", "VERSION = '1.1.8'"),
        ("BUILD = 21", "BUILD = 22"), ("DIRECTORY = 'release1107'", "DIRECTORY = 'release1108'")])
    for platform, pairs in (
        ("windows", [('"option_windows_version": "1.1.7.0"', '"option_windows_version": "1.1.8.0"')]),
        ("android", [('"option_android_version": "1.1.7"', '"option_android_version": "1.1.8"')]),
        ("ios", [('"option_ios_version": "1.1.7"', '"option_ios_version": "1.1.8"'),
                 ('"option_ios_build_number": 21', '"option_ios_build_number": 22')]),
    ):
        rewrite(package / f"options/{platform}/options_{platform}.yy", pairs)
    runtime = package / "objects/UberCont/Create_0.gml"
    assert runtime.read_bytes().count(b"#macro GAME_BUILD 3004") == 1
    rewrite(runtime, [('#macro GAME_VERSION "Hardmode 1.1.7"', '#macro GAME_VERSION "Hardmode 1.1.8"')])

    jdk = WORKSPACE / "analysis/ntultra-20261119/android-toolchain/jdk-17.0.2"
    gradle = RECOVERED / "work/ntte-complete/android-delivery/toolchain/gradle-8.9"
    sdk = ROOT / "platforms/android/sdk"
    ndk = sdk / "ndk/28.2.13676358"
    if not (ndk / "source.properties").is_file():
        ndk = WORKSPACE / "analysis/ntultra-20261119/android-toolchain/sdk/ndk/28.2.13676358"
    ipa = RECOVERED / "outputs/NuclearThroneIOS.ipa"
    for support in (jdk / "bin/java.exe", jdk / "bin/javac.exe", gradle / "bin/gradle.bat",
                    sdk / "platforms/android-36/android.jar", ndk / "source.properties", ipa):
        if not support.is_file():
            raise FileNotFoundError(support)

    android_user = ROOT / "platforms/android/user/local_settings.json"
    options = json.loads(android_user.read_text(encoding="utf-8-sig"))
    for leaf, path in zip(("jdk_location", "sdk_location", "ndk_location"), (jdk, sdk, ndk)):
        key = "machine.Platform Settings.Android.Paths." + leaf
        assert key in options
        options[key] = path.as_posix()
    android_user.write_text(json.dumps(options, indent=2), encoding="utf-8")

    old_jdk = "$env:JAVA_HOME = (Get-ChildItem -LiteralPath $toolchainRoot -Directory -Filter 'jdk-17*' | Select-Object -First 1).FullName"
    new_jdk = "$env:JAVA_HOME = Join-Path $PSScriptRoot '../../analysis/ntultra-20261119/android-toolchain/jdk-17.0.2'"
    # The canonical Windows path and Android Gradle assembly share the same official runtime inputs.
    rewrite(ROOT / "build_local.ps1", [(old_jdk, new_jdk),
        ("$env:ANDROID_HOME = Join-Path $toolchainRoot 'sdk'", "$env:ANDROID_HOME = Join-Path $PSScriptRoot 'platforms/android/sdk'")])
    rewrite(ROOT / "assemble_android.ps1", [(old_jdk, new_jdk),
        ("Join-Path (Split-Path $PSScriptRoot) 'ntte-complete/android-delivery/toolchain'",
         "Join-Path $PSScriptRoot '../../analysis/hardmode-restore-20261112/recovered/qi/work/ntte-complete/android-delivery/toolchain'")])
    rewrite(ROOT / "validate_android.py", [("jdk=next(TOOLS.glob('jdk-17*'))",
        "jdk=ROOT.parents[1]/'analysis/ntultra-20261119/android-toolchain/jdk-17.0.2'")])
    rewrite(ROOT / "package_mobile.py", [("ROOT/'../../outputs/NuclearThroneIOS.ipa'",
        "ROOT.parents[1]/'analysis/hardmode-restore-20261112/recovered/qi/outputs/NuclearThroneIOS.ipa'")])
    derive("build_checked1107.py", "build_checked1108.py", [("release1107", "release1108"),
        ("('1.1.7', 21)", "('1.1.8', 22)")])
    derive("run_release1107_checks.py", "run_release1108_checks.py", [("release1107", "release1108"),
        ("HardmodeMobile1107Audit", "HardmodeMobile1108Audit")])
    derive("test_android1107.py", "test_android1108.py", [("release1107", "release1108"),
        ("jdk=next(TOOLS.glob('jdk-17*'))", "jdk=ROOT.parents[1]/'analysis/ntultra-20261119/android-toolchain/jdk-17.0.2'")])
    derive("audit_mobile_storage1107.py", "audit_mobile_storage1108.py", [("release1107", "release1108"),
        ("ROOT/'../../outputs/NuclearThroneIOS.ipa'", "ROOT.parents[1]/'analysis/hardmode-restore-20261112/recovered/qi/outputs/NuclearThroneIOS.ipa'")])
    derive("build_mobile1107.py", "build_mobile1108.py", [("release1107", "release1108"),
        ("1.1.7", "1.1.8"), ("('1.1.8',21)", "('1.1.8',22)"),
        ("test_android1107.py", "test_android1108.py"), ("audit_mobile_storage1107.py", "audit_mobile_storage1108.py")])
    derive("package_gate1107.py", "package_gate1108.py", [("release1107", "release1108"),
        ("1.1.7 package", "1.1.8 package"), ("hardmode-mobile-1116", "hardmode-mobile-1117"),
        ("1.1.6", "1.1.7"), ("(PACKAGE, '1.1.7', 20)", "(PACKAGE, '1.1.7', 21)")])
    (ROOT / "release1108").mkdir(exist_ok=True)
    print("Hardmode 1.1.8/build 22. Android/iOS inputs verified. Save protocol 3004.")


if __name__ == "__main__":
    main()
