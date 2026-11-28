"""Validate both 1.1.8 packages, the frozen project and the current native runs."""

from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path

from make_release1103_receipt import Game
from make_release1107_receipt import has_edge
from package_gate1108 import verify_packages
from release1108_test_plan import REQUIRED, REGRESSIONS, all_cases
from release_config import VERSION, BUILD, PACKAGE


ROOT = Path(__file__).resolve().parent
OUT = ROOT / "release1108"


def read(path):
    return json.loads(path.read_text(encoding="utf-8"))


def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def source():
    final = read(OUT / "final-source.json")
    built = read(OUT / "desktop-build-source.json")
    vm = ROOT / "build-windows/nuclearthronemobile.win"
    assert built["status"] == "PASS" and built["unchanged_project_during_build"]
    assert (built["version"], built["build"]) == (VERSION, BUILD)
    assert final["project_files"] == built["project_files"]
    current_project = {path.relative_to(ROOT).as_posix() for path in (ROOT / "project").rglob("*") if path.is_file()}
    assert current_project == final["project_files"].keys()
    frozen = {**final["project_files"], **final["development_sources"]}

    def unchanged(item):
        rel, digest = item
        path = (ROOT / rel).resolve()
        assert path.is_relative_to(ROOT) and sha(path) == digest, ("Frozen source changed", rel)

    with ThreadPoolExecutor(max_workers=8) as pool:
        for _ in pool.map(unchanged, frozen.items()):
            pass
    assert sha(vm) == final["desktop_vm_sha256"] == built["desktop_vm_sha256"]
    assert sha(ROOT / "build_local.ps1") == built["build_script_sha256"]
    assert sha(ROOT / "build-windows.log") == built["build_log_sha256"]
    return vm, final, built


def runtime(digest):
    plan = read(OUT / "test-plan.json")
    assert plan == {"required": REQUIRED, "regressions": REGRESSIONS, "all": all_cases()}
    forbidden = ("HARDMODE GAMEPLAY FAILED", "ERROR!!!", "FATAL ERROR", "Stack Overflow detected!!!")
    rows = []
    for scenario in plan["all"]:
        folder = OUT / "tests" / scenario.replace(",", "-").replace(":", "-")
        receipt_path, log_path = folder / "receipt.json", folder / "runner.log"
        row = read(receipt_path)
        assert row["status"] == "PASS" and row["exit"] == 0 and row["scenario"] == scenario, scenario
        assert row["checks"] > 0 and row["vm_sha256"] == digest and row["muted_resources"] > 100, scenario
        assert row["desktop"] == "private, never activated" and row["physical_device_tested"] is False
        log = log_path.read_text(encoding="utf-8", errors="replace")
        assert not any(marker in log for marker in forbidden), scenario
        rows.append(dict(scenario=scenario, checks=row["checks"], vm_sha256=digest,
                         receipt_sha256=sha(receipt_path), runner_log_sha256=sha(log_path)))
    return rows


CODE_EDGES = [
    ("gml_Object_JoystickMove_Other_10", "scrHMTouchStrength1108"),
    ("gml_Object_Player_Step_0", "scrHMTouchSteer1108"),
    ("gml_Object_Player_Step_0", "scrHMTouchAim1108"),
    ("scrHMTouchAim1108", "scrHMTouchAimPick1108"),
    ("scrHMClockBegin1117", "scrHMClockBudget1117"),
    ("scrHMAreaTransit", "scrHMCavesEntrance118"),
    ("hm_areas_HQ_area_gml_area_start", "scrHMHQPopulateTanks118"),
    ("scrHMVanPortalSpawn108", "scrHMHQTankArrive118"),
    ("hm_enemies_mod_gml_IDPDTank_step", "scrHMHQTanksCombatTick118"),
    ("scr_check_enemies", "scrHMClearExemptCount118"),
]


def verify_code(game, functions, pairs, target):
    assert "Hardmode 1.1.8" in game.strings, (target, "compiled display version")
    for caller, callee in pairs:
        assert has_edge(game, caller, callee), (target, "compiled feature wiring", caller, callee)
    for title in ("大鱼", "通信员", "至高守护者", "IDPD坦克"):
        assert any(title in value for value in game.strings), (target, "compiled boss name", title)


def ntt_mod():
    path = ROOT / "deliverables/Hardmode-NTT-1.1.8.zip"
    validation = path.with_suffix(".validation.json")
    proof = read(validation)
    digest = sha(path)
    assert (proof["status"], proof["version"], proof["zip_sha256"]) == ("PASS", VERSION, digest)
    assert "main.txt" in proof["source_files"] and proof["zip_bytes"] == path.stat().st_size
    return dict(path=str(path), name=path.name, bytes=path.stat().st_size, sha256=digest,
                validation_sha256=sha(validation), native_runtime_verified=proof["native_runtime_verified"])


def main():
    assert (VERSION, BUILD, PACKAGE) == ("1.1.8", 22, "com.arkintide.nuclearthronehardmode")
    vm, frozen, built = source()
    digest = built["desktop_vm_sha256"]
    rows = runtime(digest)
    verify_code(Game(vm.read_bytes()), (), CODE_EDGES, "Windows")
    artifacts = verify_packages(digest, (), CODE_EDGES, verify_code)
    report = dict(status="PASS", version=VERSION, build=BUILD, package=PACKAGE, mod="Hardmode b24",
        verified_utc=datetime.now(timezone.utc).isoformat(), installation_packages_generated=True,
        source_manifest_sha256=sha(OUT / "final-source.json"), source_code_archive_sha256=sha(OUT / "final-code.zip"),
        final_desktop_vm_sha256=digest, desktop_source_receipt_sha256=sha(OUT / "desktop-build-source.json"),
        test_plan_sha256=sha(OUT / "test-plan.json"), original_files_verified=frozen["original_files_verified"],
        gameplay_cases=len(REQUIRED), regression_cases=len(REGRESSIONS), total_cases=len(rows),
        runtime_cases=rows, checks=sum(row["checks"] for row in rows), artifacts=artifacts, ntt_mod=ntt_mod(),
        compiled_production_edges=CODE_EDGES, physical_device_tested=False, ios_requires_resigning=True,
        acceptance_scope="Current scoped gameplay and regression checks on the Windows host VM; no physical-device performance guarantee.")
    (OUT / "delivery-receipt.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Verified Hardmode {VERSION} build {BUILD}: {len(rows)} host scenarios and both packages.")


if __name__ == "__main__":
    main()
