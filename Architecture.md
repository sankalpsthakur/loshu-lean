# Architecture — proof boundary

This package is Mathlib-only, Lean 4.23.0. Physlib is out of scope.
Swiss Ephemeris is out of Lean: it is a recorded witness.

## Three layers (do not collapse)

| Layer | Where | Status |
|---|---|---|
| Source | `Date`, `Source` | Integers and predicates. Occupancy from `Nat.digits`. Longitudes from `scripts/swisseph_natal.py`. Houses are whole-sign arithmetic. |
| Tradition | `Graha`, plane names, driver/destiny | Data. The 1–9 overlay, plane labels, and dasha meanings are not theorems of astronomy. |
| Field | `Planes`, `Coupling`, `Square`, `Operator` | Theorems about those data: empty/full planes, `L 1 = 15 · 1`, `missingGrahas = conversionGrahas` for this natal, `presentGrahas ≠ strengthGrahas`. |

## What is proved

- Lo Shu is magic; entries are `{1..9}`; `L 1 = 15 · 1`.
- Occupancy of `24/12/1999` and the eight plane statuses.
- Driver 6, destiny 1, life path 1, labelled variant.
- Overlay of present/missing digits.
- Snapshot arithmetic: rasi, house, nakshatra index, lords, dignities.
- Independence: occupancy ignores clock time; lagna does not.
- Non-convergence: overlay(present) ≠ own-sign ∪ exalted-sign ∪ lagna-lord ∪ lagna-occupant.
- Complementarity **for this natal**: overlay(missing) = conversion grahas defined from the source layer alone.
- One-hop geometry: every missing cell is rook-adjacent and line-adjacent to a present cell (`LoShu.Path`).
- Spine: `LoShu.shortest_certified_path` is the single conjunction of the above.

## What is recorded, not proved

- Swiss Eph longitudes, ayanamsa, speeds, retrogrades.
- The private time and place used to produce the recorded longitudes.
- Traditional names (Mula, Punarvasu, “combust”, mahadasha).

## What is interpretation, not Lean

- Any biographical or dasha reading.
- That `T` “should” be applied to `W`.
- Any claim that a cell will fill, or that a dasha will cause an event.

## Non-goals

- Formalising VSOP87 or `sweph`.
- A general law that every natal is complementary in this way.
- Mixing driver/destiny into `occupancy` without the `WithDerived` label.
- Physlib / continuum quantum mechanics.
