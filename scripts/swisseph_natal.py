#!/usr/bin/env python3
"""Optional Swiss Eph witness for the civil date 24 Dec 1999.

Lean does not contain VSOP87. `LoShu.Source` holds the recorded
longitudes. This script is a template: set LOSHU_HOUR, LOSHU_LAT,
LOSHU_LON if you want to regenerate a private snapshot. Defaults do
not encode a personal birthplace.

Reproduce:
    python3 scripts/swisseph_natal.py
"""

from __future__ import annotations

import json
import os
from datetime import datetime, timezone
from pathlib import Path

import swisseph as swe

LAT = float(os.environ.get("LOSHU_LAT", "0"))
LON = float(os.environ.get("LOSHU_LON", "0"))
HOUR = float(os.environ.get("LOSHU_HOUR", "12"))
LOCAL = datetime(1999, 12, 24, int(HOUR), int(round((HOUR % 1) * 60)), tzinfo=timezone.utc)
MIDNIGHT = datetime(1999, 12, 24, 0, 0, tzinfo=timezone.utc)

RASIS = [
    "Mesha",
    "Vrishabha",
    "Mithuna",
    "Karka",
    "Simha",
    "Kanya",
    "Tula",
    "Vrischika",
    "Dhanu",
    "Makara",
    "Kumbha",
    "Meena",
]
NAKSHATRAS = [
    "Ashwini",
    "Bharani",
    "Krittika",
    "Rohini",
    "Mrigashira",
    "Ardra",
    "Punarvasu",
    "Pushya",
    "Ashlesha",
    "Magha",
    "PurvaPhalguni",
    "UttaraPhalguni",
    "Hasta",
    "Chitra",
    "Swati",
    "Vishakha",
    "Anuradha",
    "Jyeshtha",
    "Mula",
    "PurvaAshadha",
    "UttaraAshadha",
    "Shravana",
    "Dhanishta",
    "Shatabhisha",
    "PurvaBhadrapada",
    "UttaraBhadrapada",
    "Revati",
]


def jd_ut(dt: datetime) -> float:
    utc = dt.astimezone(timezone.utc)
    return swe.julday(
        utc.year, utc.month, utc.day, utc.hour + utc.minute / 60 + utc.second / 3600
    )


def unpack(lon: float) -> dict:
    lon = lon % 360.0
    idx = int(lon // 30)
    nak_idx = int((lon % 360.0) / (40.0 / 3.0))
    pada = int(((lon % 360.0) % (40.0 / 3.0)) / (10.0 / 3.0)) + 1
    return {
        "longitude": round(lon, 6),
        "centideg": int(round(lon * 100)),
        "rasi": RASIS[idx],
        "rasi_index": idx,
        "degree": round(lon - 30 * idx, 6),
        "nakshatra": NAKSHATRAS[nak_idx],
        "nakshatra_index": nak_idx,
        "pada": pada,
    }


def main() -> None:
    swe.set_sid_mode(swe.SIDM_LAHIRI)
    flags = swe.FLG_SWIEPH | swe.FLG_SIDEREAL | swe.FLG_SPEED
    jd = jd_ut(LOCAL)
    ayan = swe.get_ayanamsa_ut(jd)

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
    out_bodies = {}
    for name, ipl in bodies.items():
        xx, _ = swe.calc_ut(jd, ipl, flags)
        rec = unpack(xx[0])
        rec["speed"] = xx[3]
        rec["retrograde"] = bool(xx[3] < 0)
        out_bodies[name] = rec

    rahu_lon = out_bodies["rahu"]["longitude"]
    ketu = unpack(rahu_lon + 180.0)
    ketu["retrograde"] = True
    ketu["speed"] = out_bodies["rahu"]["speed"]
    out_bodies["ketu"] = ketu

    _, ascmc = swe.houses_ex(jd, LAT, LON, b"P", flags)
    asc = unpack(ascmc[0])
    lagna = asc["rasi_index"]
    for rec in out_bodies.values():
        rec["whole_sign_house"] = (rec["rasi_index"] - lagna) % 12 + 1

    jd0 = jd_ut(MIDNIGHT)
    _, ascmc0 = swe.houses_ex(jd0, LAT, LON, b"P", flags)

    payload = {
        "engine": "pyswisseph",
        "sidereal_mode": "Lahiri",
        "node": "mean",
        "birth": {
            "local": LOCAL.isoformat(),
            "utc": LOCAL.astimezone(timezone.utc).isoformat(),
            "lat": LAT,
            "lon": LON,
            "place": "reference; not a birthplace",
        },
        "jd_ut": jd,
        "ayanamsa": ayan,
        "ascendant": asc,
        "bodies": out_bodies,
        "midnight_same_place": {
            "local": MIDNIGHT.isoformat(),
            "jd_ut": jd0,
            "ascendant": unpack(ascmc0[0]),
        },
    }
    dest = Path(__file__).with_name("swisseph_natal.json")
    dest.write_text(json.dumps(payload, indent=2) + "\n")
    print(f"wrote {dest}")
    print(f"ASC {asc['rasi']} {asc['degree']:.2f}  midnight {payload['midnight_same_place']['ascendant']['rasi']}")
    for name, rec in out_bodies.items():
        print(f"  {name:8} H{rec['whole_sign_house']:<2} {rec['rasi']:10} {rec['degree']:6.2f}  {rec['nakshatra']} p{rec['pada']}")


if __name__ == "__main__":
    main()
