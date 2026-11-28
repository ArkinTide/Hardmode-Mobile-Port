"""Run current Hardmode 1.1.8 checks against the same private, muted host VM."""

import argparse
import json
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parent
OUT = ROOT / "release1108"


def cases_for(rate):
    return [
        f"1,1,0,{rate},45,42,controls118",
        f"1,1,0,{rate},80,42,fix114names,Simplified Chinese",
        f"1,1,0,{rate},160,42,presentation117titles,Simplified Chinese",
        f"1,1,3,{rate},220,42,extra1115hunter",
        f"1,1,3,{rate},220,42,extra1115crystal",
        f"1,1,3,{rate},220,42,extra1115cursed",
        f"1,1,3,{rate},260,42,policy116crystals",
        f"1,1,1,{rate},1800,42,chief117full",
        f"1,1,3,{rate},1800,42,chief117half",
    ]


REQUIRED = cases_for(30) + cases_for(60) + [
    "HQ,3,0,30,220,42,progression118",
    "HQ,3,2,60,220,42,progression118",
    "HQ,1,0,30,220,42,progression118",
    "HQ,1,1,60,220,42,progression118",
    "caves,1,3,60,160,42,clear118",
]
REGRESSIONS = [
    "1,1,1,60,360,42,clock117travel",
    "1,1,1,60,900,42,clock117auto",
    "1,1,1,60,120,42,clock117powered",
    "palace,3,3,60,215,42,guardian116fire",
    "sewers,1,10,60,65,715005,sync115waterprofile",
    "sewers,1,10,60,50,42,floors116",
    "oasis,1,10,60,50,42,floors116",
    "1,1,0,60,180,42,continue",
]


def all_cases():
    cases = REQUIRED + REGRESSIONS
    assert len(cases) == len(set(cases))
    return cases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", action="store_true")
    parser.add_argument("--jobs", type=int, choices=(1, 2), default=2)
    args = parser.parse_args()
    OUT.mkdir(exist_ok=True)
    cases = all_cases()
    (OUT / "test-plan.json").write_text(json.dumps(dict(required=REQUIRED, regressions=REGRESSIONS, all=cases),
        indent=2) + "\n", encoding="utf-8")
    if args.run:
        subprocess.run([sys.executable, "-B", str(ROOT / "run_release1108_checks.py"),
                        "--jobs", str(args.jobs), "--keep-going", *cases], cwd=ROOT, check=True)
    else:
        print(f"Planned {len(cases)} selected scenarios")


if __name__ == "__main__":
    main()
