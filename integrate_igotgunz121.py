"""Compile IGOTGUNZ v9 into the native mobile module and weapon lifecycle."""
from pathlib import Path
import json
import re
import shutil
import uuid

from create_project import load
from gml_parser import definitions
from native_compiler import Emitter
from register_native import PROJECT, ROOT, register_script, write
from runtime_schema import module_key
from igotgunz_art122 import WEAPON_ART, generate


SOURCE = ROOT / "reference/igotgunz-v9/IGotGunz"
ASSET_DESTINATION = PROJECT / "datafiles/hardmode/igotgunz"
HELPER = ROOT / "native/igotgunz121.gml"
COMPILED_SCRIPT = "scrHMCompiledIGotGunz121"
NATIVE_SCRIPT = "scrHMIGotGunz121"


def mobile_lightning(source, event, code):
    """The mobile Lightning object is a segment. NTT Alarm 0 does not exist here."""
    calls = {
        ("IGotGunz/MoreGold/Golden Lightning Pistol.wep.gml", "weapon_fire"):
            "scrLightningCreate(x, y, gunangle + random_range(-20, 20) * accuracy, 16);",
        ("IGotGunz/Super Lightning Cannon.wep.gml", "slcstep"):
            "scrLightningCreate(x, y, random(360), irandom_range(6, 18));",
        ("IGotGunz/Super Lightning Cannon.wep.gml", "slcdestroy"):
            "scrLightningCreate(x, y, i, irandom_range(12, 24));",
    }
    call = calls.get((source, event))
    if not call:
        return code
    start = code.index("{ var __hm_with1 = scrHMInstances(instance_create(x, y, Lightning)),")
    end = code.index("if(__hm_break3) break;\n}}", start) + len("if(__hm_break3) break;\n}}")
    assert "alarm[0] = 1;" in code[start:end] and "LightningSpawn" in code[start:end]
    return code[:start] + call + code[end:]


def mobile_weapon(source, event, code):
    """Supply the missing mobile art and fire events without altering the source ZIP."""
    name = source.removeprefix("IGotGunz/").removesuffix(".wep.gml")
    if name not in ("Hyper Wrench", "Burst Pistol", "Splinter Wave Gun"):
        return code
    key = "weapon:igotgunz/" + name.lower()
    if event == "init":
        file = name.lower().replace(" ", "") + ".png"
        ox, oy, _ = WEAPON_ART[file]
        body = f'global.hm_module_vars[$ "{key}"].sprite = scrHMIGotGunzSpriteWeapon121("{file}", {ox}, {oy});'
    elif event == "weapon_fire":
        body = "scrHM" + name.replace(" ", "") + "122();"
    elif name == "Burst Pistol" and event == "weapon_load":
        # One game tick between shots. A zero rearm skips the mobile ready transition.
        body = "return 1;"
    elif name == "Splinter Wave Gun" and event in ("weapon_name", "weapon_text"):
        label = "SPLINTER WAVE GUN" if event == "weapon_name" else "WAVES OF SPLINTERS"
        body = f'return "{label}";'
    else:
        return code
    return code.partition("{")[0] + "{\n    " + body + "\n}"


def compile_modules():
    paths = sorted(SOURCE.rglob("*.wep.gml"))
    assert len(paths) == 68, f"Expected all 68 IGOTGUNZ weapon scripts, found {len(paths)}"
    paths.append(SOURCE / "secretweps.mod.gml")
    modules = {}
    for path in paths:
        source = path.relative_to(SOURCE.parent).as_posix()
        parsed = definitions(path.read_text(encoding="utf8"), source)
        if any(item.name == "weapon_fire" and any(
                node.kind == "identifier" and node.args[0] == "argument0"
                for node in walk(item.body)) for item in parsed):
            for item in parsed:
                if item.name == "weapon_fire":
                    item.parameters = ["_hm_weapon"]
        modules[source] = parsed

    names = {path: {item.name for item in parsed} for path, parsed in modules.items()}
    output = []
    records = []
    failures = []
    for path, parsed in modules.items():
        for item in parsed:
            try:
                emitter = Emitter(path, item, names, {})
                code = mobile_lightning(path, item.name, emitter.emit())
                code = mobile_weapon(path, item.name, code)
                # The source expects the current custom-weapon selection.
                if item.name == "weapon_fire" and "argument0" in code:
                    raise AssertionError(f"Unlowered firing weapon ID in {path}")
                output.append(f"// {path}::{item.name}\n{code}")
                records.append({"source": path, "module": module_key(path),
                                "definition": item.name, "native": emitter.native_name,
                                "calls": sorted(emitter.calls)})
            except Exception as error:
                failures.append({"source": path, "definition": item.name,
                                 "error": repr(error)[:400]})
    assert not failures, json.dumps(failures, ensure_ascii=False, indent=2)
    return paths, modules, "\n\n".join(output) + "\n", records


def copy_assets():
    ASSET_DESTINATION.mkdir(parents=True, exist_ok=True)
    names = set()
    records = []
    for source in SOURCE.rglob("*.png"):
        name = source.name.lower()
        assert name not in names, f"IGOTGUNZ asset filename collision after Android case-folding: {name}"
        names.add(name)
        destination = ASSET_DESTINATION / name
        shutil.copyfile(source, destination)
        assert destination.read_bytes() == source.read_bytes()
        records.append({"name": name, "bytes": destination.stat().st_size})
    assert len(records) == 104, f"Expected 104 image assets, got {len(records)}"
    assert not names.intersection(WEAPON_ART)
    generate(ASSET_DESTINATION)
    for name in WEAPON_ART:
        records.append({"name":name,"bytes":(ASSET_DESTINATION/name).stat().st_size})
    return records


def register_modules(project, modules, records):
    registry_path = PROJECT / "scripts/scrHMRegistry/scrHMRegistry.gml"
    registry = registry_path.read_text(encoding="utf8")
    inserted = []
    already_registered = '"mod:igotgunz/secretweps"' in registry
    for source, parsed in modules.items():
        key = module_key(source)
        functions = []
        for item in parsed:
            native = "hm_" + re.sub(r"\W", "_", source) + "_" + item.name
            functions.append(f'"{item.name}": {native}')
            inserted.append({"source": source, "module": key,
                             "hook": item.name, "native": native})
        if already_registered:
            continue
        assert f'"{key}"' not in registry, key
        module_code = f'scrHMRegisterModule("{key}", {{\n' + ",\n".join(functions) + "\n});"
        marker = "\n}\n"
        end = registry.rfind(marker)
        assert end >= 0
        registry = registry[:end] + "\n" + module_code + registry[end:]
    if not already_registered:
        write("scripts/scrHMRegistry/scrHMRegistry.gml", registry)
    (ROOT / "release1210/igotgunz-registry.json").write_text(
        json.dumps(inserted, ensure_ascii=False, indent=2) + "\n", encoding="utf8")


def update_group_ui():
    path = PROJECT / "objects/CustomModeWeaponSelector/Other_11.gml"
    source = path.read_text(encoding="utf8")
    source = source.replace(
        """\t// Secret/contextual MOD weapons intentionally have no ordinary drop tier.
	// Their custom-loadout availability must not change the natural drop table.
	if (scrHMIGotGunzWeapon121(_weapon_id)) {
		if (igotgunz_group_index >= 0) array_push(groups[igotgunz_group_index], _weapon_id)
		continue
	}
	if (hm_group_index >= 0 && !is_undefined(global.hm_weapon_keys[$ string(_weapon_id)])) {
		array_push(groups[hm_group_index], _weapon_id)
		continue
	}
""", """\t// IGOTGUNZ and Hardmode each have an independent custom weapon group.
	if (scrHMIGotGunzWeapon121(_weapon_id)) {
		if (igotgunz_group_index >= 0) array_push(groups[igotgunz_group_index], _weapon_id)
		continue
	}
	if (hm_group_index >= 0 && !is_undefined(global.hm_weapon_keys[$ string(_weapon_id)])) {
		array_push(groups[hm_group_index], _weapon_id)
		continue
	}
""")
    path.write_text(source, encoding="utf8")


def main():
    paths, modules, compiled, records = compile_modules()
    assets = copy_assets()
    project = load(PROJECT / "nuclearthronemobile.yyp")
    register_script(project, NATIVE_SCRIPT, HELPER.read_text(encoding="utf8"))
    register_script(project, COMPILED_SCRIPT, compiled)
    for row in assets:
        entry = {"$GMIncludedFile": "", "%Name": row["name"], "CopyToMask": -1,
                 "filePath": "datafiles/hardmode/igotgunz", "name": row["name"],
                 "resourceType": "GMIncludedFile", "resourceVersion": "2.0"}
        if not any(item.get("filePath") == entry["filePath"] and item.get("name") == entry["name"]
                   for item in project["IncludedFiles"]):
            project["IncludedFiles"].append(entry)
    write("nuclearthronemobile.yyp", json.dumps(project, ensure_ascii=False, indent=2) + "\n")
    register_modules(project, modules, records)
    update_group_ui()
    registry = json.loads(json.dumps(records))
    receipt = {"weapons": len(paths) - 1, "modules": len(modules),
               "definitions": len(records), "assets": len(assets),
               "asset_bytes": sum(row["bytes"] for row in assets),
               "weapon_modules": sum(1 for source in modules if source.lower().endswith(".wep.gml")),
               "moregold_weapons": sum(1 for source in modules if "moregold/" in source.lower()),
               "registry_entries": sum(1 for row in registry)}
    (ROOT / "release1210/igotgunz-integration.json").write_text(
        json.dumps(receipt, ensure_ascii=False, indent=2) + "\n", encoding="utf8")
    print(json.dumps(receipt, ensure_ascii=False))


def walk(node):
    from gml_parser import Node
    if isinstance(node, Node):
        yield node
        for child in node.args:
            yield from walk(child)
    elif isinstance(node, (tuple, list)):
        for child in node:
            yield from walk(child)


if __name__ == "__main__":
    main()
