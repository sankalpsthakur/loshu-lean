#!/usr/bin/env python3
"""Computational test: Lo Shu overlay vs source-layer chart predicates.

Samples civil dates × UTC hours at a fixed reference point (not a
personal birthplace). Swiss Eph gives sidereal longitudes (Lahiri).
Lo Shu occupancy is digits of Y-M-D only.

This is a test of two symbolic maps, not a psychological study and
not a forecast. It estimates how often naive convergence and
complementarity hold off the worked example.

    python3 scripts/corpus_test.py
    python3 scripts/corpus_test.py --n 400 --seed 1
"""

from __future__ import annotations

import argparse
import json
import random
from collections import Counter
from pathlib import Path

import swisseph as swe

SIGNS = 12
GRAHA = ["sun", "moon", "mars", "mercury", "jupiter", "venus", "saturn", "rahu", "ketu"]
CELL = {
    "sun": 1,
    "moon": 2,
    "jupiter": 3,
    "rahu": 4,
    "mercury": 5,
    "venus": 6,
    "ketu": 7,
    "saturn": 8,
    "mars": 9,
}
OWN = {
    "sun": {4},
    "moon": {3},
    "mars": {0, 7},
    "mercury": {2, 5},
    "jupiter": {8, 11},
    "venus": {1, 6},
    "saturn": {9, 10},
}
EXALT = {"mars": 9, "venus": 11, "sun": 0, "moon": 1, "jupiter": 3, "mercury": 5, "saturn": 6}
LORD = [1, 5, 3, 1, 0, 3, 5, 1, 4, 6, 6, 4]  # rasi → graha index in GRAHA[:7]
# Mesha Mars, Vrishabha Venus, Mithuna Me, Karka Moon, Simha Sun, Kanya Me,
# Tula Ve, Vrischika Ma, Dhanu Ju, Makara Sa, Kumbha Sa, Meena Ju
LORD_NAME = [
    "mars",
    "venus",
    "mercury",
    "moon",
    "sun",
    "mercury",
    "venus",
    "mars",
    "jupiter",
    "saturn",
    "saturn",
    "jupiter",
]

# Reference geodetic point: null island. Not a birthplace.
LAT, LON = 0.0, 0.0


def occupancy(d: int, m: int, y: int) -> dict[int, int]:
    """Match Lean `Nat.digits 10` (no zero-padding; 0s do not occupy 1..9)."""
    occ = {k: 0 for k in range(1, 10)}
    for n in (d, m, y):
        if n == 0:
            continue
        for ch in str(n):
            if ch != "0":
                occ[int(ch)] += 1
    return occ


def present_missing(occ: dict[int, int]) -> tuple[set[int], set[int]]:
    present = {k for k, v in occ.items() if v}
    missing = {k for k in range(1, 10) if occ[k] == 0}
    return present, missing


def overlay(cells: set[int]) -> set[str]:
    inv = {v: k for k, v in CELL.items()}
    return {inv[c] for c in cells}


def jd_ut(y: int, m: int, d: int, hour: float) -> float:
    return swe.julday(y, m, d, hour)


def chart(jd: float) -> dict:
    swe.set_sid_mode(swe.SIDM_LAHIRI)
    flags = swe.FLG_SWIEPH | swe.FLG_SIDEREAL | swe.FLG_SPEED
    bodies = {
        "sun": swe.SUN,
        "moon": swe.MOON,
        "mercury": swe.MERCURY,
        "venus": swe.VENUS,
        "mars": swe.MARS,
        "jupiter": swe.JUPITER,
        "saturn": swe.SATURN,
        "rahu": swe.MEAN_NODE,
    }
    out = {}
    for name, ipl in bodies.items():
        xx, _ = swe.calc_ut(jd, ipl, flags)
        lon = xx[0] % 360.0
        out[name] = {"lon": lon, "rasi": int(lon // 30), "rx": xx[3] < 0}
    out["ketu"] = {
        "lon": (out["rahu"]["lon"] + 180) % 360,
        "rasi": int(((out["rahu"]["lon"] + 180) % 360) // 30),
        "rx": True,
    }
    _, ascmc = swe.houses_ex(jd, LAT, LON, b"P", flags)
    out["asc"] = {"lon": ascmc[0] % 360.0, "rasi": int((ascmc[0] % 360.0) // 30)}
    return out


def house(rasi: int, lagna: int) -> int:
    return (rasi - lagna) % 12 + 1


def strength(ch: dict) -> set[str]:
    lagna = ch["asc"]["rasi"]
    s = set()
    for g, info in ch.items():
        if g == "asc":
            continue
        if g in OWN and info["rasi"] in OWN[g]:
            s.add(g)
        if g in EXALT and info["rasi"] == EXALT[g]:
            s.add(g)
    # lagna occupant
    for g, info in ch.items():
        if g != "asc" and info["rasi"] == lagna:
            s.add(g)
    # lagna lord
    s.add(LORD_NAME[lagna])
    return s


def conversion(ch: dict) -> set[str]:
    lagna = ch["asc"]["rasi"]
    core = {LORD_NAME[lagna], LORD_NAME[(lagna + 6) % 12], LORD_NAME[(lagna + 9) % 12]}
    # own-sign occupant of H11
    for g, info in ch.items():
        if g == "asc":
            continue
        if house(info["rasi"], lagna) == 11 and g in OWN and info["rasi"] in OWN[g]:
            core.add(g)
    # rx sharing lagna-lord rasi
    ll = LORD_NAME[lagna]
    ll_rasi = ch[ll]["rasi"]
    for g, info in ch.items():
        if g in ("asc", ll):
            continue
        if info.get("rx") and info["rasi"] == ll_rasi:
            core.add(g)
    # ketu with exalted mars
    if ch["mars"]["rasi"] == EXALT["mars"] and ch["ketu"]["rasi"] == ch["mars"]["rasi"]:
        core.add("ketu")
    return core


def sample_ymd(rng: random.Random) -> tuple[int, int, int]:
    y = rng.randint(1900, 2020)
    m = rng.randint(1, 12)
    dim = [31, 29 if y % 4 == 0 and (y % 100 != 0 or y % 400 == 0) else 28,
           31, 30, 31, 30, 31, 31, 30, 31, 30, 31][m - 1]
    d = rng.randint(1, dim)
    return d, m, y


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--n", type=int, default=300)
    ap.add_argument("--seed", type=int, default=0)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    hours = [0.0, 6.0, 12.0, 18.0]

    n = 0
    conv = 0
    comp = 0
    comp_ketu = 0
    present_sizes = Counter()
    miss_sizes = Counter()

    for _ in range(args.n):
        d, m, y = sample_ymd(rng)
        hour = rng.choice(hours)
        occ = occupancy(d, m, y)
        present, missing = present_missing(occ)
        pres_g = overlay(present)
        miss_g = overlay(missing)
        ch = chart(jd_ut(y, m, d, hour))
        st = strength(ch)
        core = conversion(ch)
        n += 1
        if pres_g == st:
            conv += 1
        if miss_g == core:
            comp += 1
        if miss_g == core | {"ketu"}:
            comp_ketu += 1
        present_sizes[len(present)] += 1
        miss_sizes[len(missing)] += 1

    out = {
        "n": n,
        "seed": args.seed,
        "place": {"lat": LAT, "lon": LON, "note": "reference point, not a birthplace"},
        "hours_utc": hours,
        "naive_convergence_rate": conv / n,
        "complementarity_core_rate": comp / n,
        "complementarity_core_or_ketu_rate": comp_ketu / n,
        "present_size_hist": dict(sorted(present_sizes.items())),
        "missing_size_hist": dict(sorted(miss_sizes.items())),
        "claim": (
            "Rates near zero mean neither naive convergence nor "
            "complementarity is a law of nativities."
        ),
    }
    dest = Path(__file__).with_name("corpus_test.json")
    dest.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=2))


if __name__ == "__main__":
    main()
