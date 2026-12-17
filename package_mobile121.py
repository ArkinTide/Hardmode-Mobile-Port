"""Package new platform VMs with the supplied Hardmode 1.2.0 runners."""

import argparse
import sys
import importlib.util
from pathlib import Path
if importlib.util.find_spec("PIL") is None:
    sys.path.insert(0, str(Path(__file__).resolve().parent / "release1200/pngshim"))
import copy
import os
from pathlib import Path
import plistlib
import re
import struct
import subprocess
import zipfile

from package_mobile import BUILD, PACKAGE, ROOT, VERSION, prepare


IOS_APP_ORIENTATION_METHOD_OFFSET = 0x38DEEC
IOS_APP_ORIENTATION_METHOD_ORIGINAL = bytes.fromhex(
    "68 2f 00 d0 08 61 0d 91 00 01 40 f9 40 00 00 b4"
    " 59 59 0e 14 c0 03 80 52 c0 03 5f d6"
)
IOS_APP_ORIENTATION_METHOD_PATCH = bytes.fromhex("c0 03 80 52 c0 03 5f d6")


def update_manifest(raw):
    manifest = bytearray(raw)
    read_word = lambda offset: struct.unpack_from("<I", manifest, offset)[0]
    read_short = lambda offset: struct.unpack_from("<H", manifest, offset)[0]
    namespace_ids = []
    version_name = None
    updated_code = False
    pool_offset = None
    offset = read_short(2)
    while offset < len(manifest):
        kind, header_size, size = struct.unpack_from("<HHI", manifest, offset)
        assert size >= header_size >= 8
        if kind == 1:
            pool_offset = offset
        elif kind == 0x180:
            namespace_ids = [item[0] for item in struct.iter_unpack(
                "<I", manifest[offset + header_size:offset + size]
            )]
        elif kind == 0x102:
            extension = offset + header_size
            attributes = extension + read_short(extension + 8)
            stride = read_short(extension + 10)
            for index in range(read_short(extension + 12)):
                attribute = attributes + index * stride
                name = read_word(attribute + 4)
                resource = namespace_ids[name] if name < len(namespace_ids) else 0
                if resource == 0x0101021B:
                    assert read_word(attribute + 16) == 24
                    struct.pack_into("<I", manifest, attribute + 16, BUILD)
                    updated_code = True
                elif resource == 0x0101021C:
                    assert manifest[attribute + 15] == 3
                    version_name = read_word(attribute + 16)
            break
        offset += size
    assert updated_code and version_name is not None and pool_offset is not None
    entry = pool_offset + read_short(pool_offset + 2) + version_name * 4
    position = pool_offset + read_word(pool_offset + 20) + read_word(entry)
    utf8 = bool(read_word(pool_offset + 16) & 0x100)
    if utf8:
        assert manifest[position:position + 2] == bytes([5, 5])
        position += 2
        encoding = "utf-8"
    else:
        assert read_short(position) == 5
        position += 2
        encoding = "utf-16le"
    before, after = "1.2.0".encode(encoding), VERSION.encode(encoding)
    assert len(before) == len(after) and manifest[position:position + len(before)] == before
    manifest[position:position + len(before)] = after
    return manifest


def write_android_entry(archive, entry, data):
    entry = copy.copy(entry)
    entry.extra = b""
    if entry.compress_type == zipfile.ZIP_STORED:
        alignment = 16384 if entry.filename.startswith("lib/") else 4
        payload_offset = archive.fp.tell() + 30 + len(entry.filename.encode("utf-8"))
        padding = (-payload_offset) % alignment
        if padding:
            padding += alignment if padding < 4 else 0
            entry.extra = struct.pack("<HH", 0xD935, padding - 4) + bytes(padding - 4)
    archive.writestr(entry, data)


def android(source, output, assets):
    toolchain = ROOT.parents[1] / "analysis/ntultra-20261119/android-toolchain"
    sdk = ROOT / "platforms/android/sdk/build-tools/34.0.0"
    java = toolchain / "jdk-17.0.2/bin/java.exe"
    signer = [java, "-jar", sdk / "lib/apksigner.jar"]
    signing = ROOT.parent / "hardmode-mobile-1119/platforms/android/signing"
    import json
    identity = json.loads((signing / "identity.json").read_text(encoding="utf-8"))
    environ = {**os.environ, "HARDMODE_APK_SIGNING_PASSWORD": identity["password"]}
    unsigned = ROOT / "release1210/android-unsigned.apk"
    prefix = "assets/"
    old_vm = None
    with zipfile.ZipFile(source) as old, zipfile.ZipFile(unsigned, "w") as out:
        pending = dict(assets)
        for entry in old.infolist():
            name = entry.filename
            if re.fullmatch(r"META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))", name, re.I):
                continue
            if name == "AndroidManifest.xml":
                write_android_entry(out, entry, update_manifest(old.read(entry)))
                continue
            key = name.removeprefix(prefix)
            if name.startswith(prefix) and key in pending:
                if key == "game.droid":
                    old_vm = old.read(entry)
                write_android_entry(out, entry, pending.pop(key))
            else:
                write_android_entry(out, entry, old.read(entry))
        for name, data in pending.items():
            entry = zipfile.ZipInfo(prefix + name)
            entry.compress_type = zipfile.ZIP_DEFLATED
            write_android_entry(out, entry, data)
    assert old_vm is not None and old_vm != assets["game.droid"]
    subprocess.run(signer + [
        "sign", "--ks", signing / "hardmode-release.p12", "--ks-type", "PKCS12",
        "--ks-key-alias", identity["alias"], "--ks-pass", "env:HARDMODE_APK_SIGNING_PASSWORD",
        "--out", output, unsigned,
    ], check=True, env=environ)

    def certificate(path):
        report = subprocess.check_output(
            signer + ["verify", "--verbose", "--print-certs", path], text=True
        )
        assert "Verified using v2 scheme (APK Signature Scheme v2): true" in report
        return re.search(r"Signer #1 certificate SHA-256 digest: (\w+)", report)[1]

    assert certificate(source) == certificate(output)
    badging = subprocess.check_output([sdk / "aapt.exe", "dump", "badging", output], text=True)
    assert f"package: name='{PACKAGE}' versionCode='{BUILD}' versionName='{VERSION}'" in badging
    with zipfile.ZipFile(output) as out, zipfile.ZipFile(source) as old, output.open("rb") as stream:
        assert out.testzip() is None and len(out.namelist()) == len(set(out.namelist()))
        for name, data in assets.items():
            assert out.read(prefix + name) == data, name
        for name in old.namelist():
            if name == "classes.dex" or name.startswith(("res/", "lib/")):
                assert out.read(name) == old.read(name), name
            if name.startswith("lib/") and name.endswith(".so"):
                entry = out.getinfo(name)
                stream.seek(entry.header_offset + 26)
                namesize, extrasize = struct.unpack("<HH", stream.read(4))
                assert entry.compress_type == zipfile.ZIP_STORED
                assert (entry.header_offset + 30 + namesize + extrasize) % 16384 == 0


def ios(source, output, assets):
    with zipfile.ZipFile(source) as old:
        info_path = next(name for name in old.namelist() if name.endswith(".app/Info.plist"))
        app = info_path.removesuffix("Info.plist")
        info = plistlib.loads(old.read(info_path))
        assert info["CFBundleIdentifier"] == PACKAGE and info["CFBundleVersion"] == "24"
        info.update(CFBundleShortVersionString=VERSION, CFBundleVersion=str(BUILD))
        # The baseline Runner delegates the app-level orientation query to
        # RunnerViewController, which restricts gameplay to landscape. A
        # UIAlertController presented in portrait then has no common app
        # orientation in LiveContainer. Keep the game view controller's
        # landscape behavior and make the app delegate advertise all
        # orientations for system presentations.
        info.pop("UIInterfaceOrientations", None)
        orientations = [
            "UIInterfaceOrientationLandscapeLeft",
            "UIInterfaceOrientationLandscapeRight",
            "UIInterfaceOrientationPortrait",
            "UIInterfaceOrientationPortraitUpsideDown",
        ]
        info["UISupportedInterfaceOrientations"] = orientations
        info["UISupportedInterfaceOrientations~ipad"] = orientations
        executable_path = app + info["CFBundleExecutable"]
        assert old.read(app + "games/game.ios") != assets["game.ios"]
        with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as out:
            for entry in old.infolist():
                name = entry.filename
                if name.startswith(app + "games/") or "/_CodeSignature/" in name or name.endswith("/embedded.mobileprovision"):
                    continue
                data = plistlib.dumps(info, fmt=plistlib.FMT_BINARY, sort_keys=False) if name == info_path else old.read(entry)
                if name == executable_path:
                    assert data[IOS_APP_ORIENTATION_METHOD_OFFSET:IOS_APP_ORIENTATION_METHOD_OFFSET + len(IOS_APP_ORIENTATION_METHOD_ORIGINAL)] == IOS_APP_ORIENTATION_METHOD_ORIGINAL
                    start = IOS_APP_ORIENTATION_METHOD_OFFSET
                    end = start + len(IOS_APP_ORIENTATION_METHOD_PATCH)
                    data = data[:start] + IOS_APP_ORIENTATION_METHOD_PATCH + data[end:]
                out.writestr(copy.copy(entry), data)
            for name, data in assets.items():
                out.writestr(app + "games/" + name, data)
        with zipfile.ZipFile(output) as out:
            assert out.testzip() is None and len(out.namelist()) == len(set(out.namelist()))
            assert plistlib.loads(out.read(info_path)) == info
            assert out.read(executable_path)[IOS_APP_ORIENTATION_METHOD_OFFSET:IOS_APP_ORIENTATION_METHOD_OFFSET + len(IOS_APP_ORIENTATION_METHOD_PATCH)] == IOS_APP_ORIENTATION_METHOD_PATCH
            for name in out.namelist():
                if name == executable_path:
                    original_executable = old.read(name)
                    start = IOS_APP_ORIENTATION_METHOD_OFFSET
                    end = start + len(IOS_APP_ORIENTATION_METHOD_PATCH)
                    expected_executable = original_executable[:start] + IOS_APP_ORIENTATION_METHOD_PATCH + original_executable[end:]
                    assert out.read(name) == expected_executable, name
                elif name != info_path and not name.startswith(app + "games/"):
                    assert out.read(name) == old.read(name), name
            for name, data in assets.items():
                assert out.read(app + "games/" + name) == data, name


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("target", choices=("android", "ios"))
    cli.add_argument("source", type=Path)
    cli.add_argument("output", type=Path)
    args = cli.parse_args()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    assets, _ = prepare(args.target)
    # The baseline Runner consumes these files without a source-specific build.
    with zipfile.ZipFile(args.source) as source:
        name = next(n for n in source.namelist() if n.endswith("/options.ini"))
        assets["options.ini"] = source.read(name)
    assert sum("/snowbigbandit/" in path for path in assets) == 8
    assert sum("/igotgunz/" in path for path in assets) == 107
    (android if args.target == "android" else ios)(args.source, args.output, assets)
    print(args.output)


if __name__ == "__main__":
    main()
