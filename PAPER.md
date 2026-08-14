# Two maps from a civil date

Methods note. Lean 4.23.0 + Mathlib. Not a forecast.

## Result

A civil date determines Lo Shu occupancy via `Nat.digits`.
An ephemeris determines graha longitudes from date, time, and place.
These maps are independent. A traditional 1–9 overlay, stored as data,
makes their images comparable. It does not make them equal.

Two identifications fail as laws:

| Claim | Counterexample | Corpus (n=300, seed 0) |
|---|---|---|
| Written digits = “strong” grahas | `11/11/1111` writes only `{1}` | 1/300 |
| Missing digits = conversion set | eight silent cells ≠ five conversion grahas | 0/300 |

A worked example (24/12/1999) can still satisfy complementarity.
That is a calculation on one date, not a theorem about nativities.

## Proved

| Fact | Lean |
|---|---|
| Magic sums; `L 1 = 15 · 1` | `loShu_is_magic` |
| `det(tI−L)=(t−15)(t²+24)` | `det_charL` |
| `det(tI−H)=(t−15)(t²−3)` | `det_charH` |
| `H=Hᵀ`, `J=−Jᵀ`, `L=H+J` | `H_is_symm`, `J_is_skew` |
| Occupancy ignores the chart | `occupancy_ignores_chart` |
| Neither claim is universal | `convergence_not_universal`, `complementarity_not_universal` |

Swiss Eph is a recorded snapshot, not VSOP87. D9/D60 are integer
arithmetic on that snapshot. The corpus tests two calculi, not persons.

## Not claimed

Predictions. Psychological effects inside `pyswisseph`. A Mathlib
contribution. A human-subjects study.

## Venue

arXiv `cs.LO` or `math.HO` as a note. Not astronomy or psychology.

```
lake build
python3 scripts/corpus_test.py --n 300 --seed 0
```
