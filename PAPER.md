# Two maps from a civil date

A methods note. Not a forecast. Not a law of nativities.

## Claim

A civil date determines a digit occupancy on the Lo Shu square.
An ephemeris determines graha longitudes from date, time, and place.
These are different functions. They become comparable only after a
traditional 1–9 overlay, stored as data, not derived from astronomy.

Two naive identifications fail as universal statements:

1. **Convergence.** Overlay of written digits equals the set of
   source-layer “strong” grahas (own sign, exaltation sign, lagna
   lord, lagna occupant).
2. **Complementarity.** Overlay of missing digits equals a
   conversion set built from lagna/7th/10th lords, own-sign 11th,
   retrograde on the lagna-lord’s rasi, and Ketu with exalted Mars.

Both fail on a one-line counterexample (`11/11/1111` writes only
`1`; eight cells empty). On 300 random dates × UTC hours at a
reference point (seed 0): naive convergence 1/300, complementarity
core 0/300, core-or-Ketu 0/300 (`scripts/corpus_test.json`). They
can still hold for a *particular* worked example; that is a
calculation, not a law.

## What is proved (Lean 4.23, Mathlib only)

| Statement | Name |
|---|---|
| Lo Shu is magic; `L 1 = 15 · 1` | `loShu_is_magic`, `loShu_mulVec_ones` |
| `det(tI−L)=(t−15)(t²+24)` | `det_charL`, `loShuZ_factor` |
| `det(tI−H)=(t−15)(t²−3)` | `det_charH`, `H_factor` |
| `H` symmetric, `J` skew, `L=H+J` | `H_is_symm`, `J_is_skew`, `L_eq_H_add_J` |
| Occupancy of a YMD is `Nat.digits` | `occupancy_ignores_chart` |
| `11/11/1111` missing eight cells | `counterexample_1111_card` |
| Complementarity is not universal | `complementarity_not_universal` |
| Convergence is not universal | `convergence_not_universal` |

Swiss Ephemeris is a recorded snapshot (`LoShu.Source`), not VSOP87
in Lean. Vargas D9/D60 are integer arithmetic on that snapshot.

## What is not claimed

- That astrology or numerology predicts events.
- That pyswisseph computes psychological effects.
- That Mathlib should absorb this package.
- That a human-subjects psychology study was run. The corpus is a
  test of two symbolic maps, not of persons.

## Venue

This is a short methods / formalization note (arXiv `cs.LO` or
`math.HO`). It is not a result for an astronomy or psychology
journal. Those venues would need pre-registered human outcomes.
The corpus estimates how often two *calculi* agree. That is the
empirical content that exists.

## Reproduction

```
lake build
python3 scripts/corpus_test.py --n 300 --seed 0
python3 scripts/spectral.py
```
