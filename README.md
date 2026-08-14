# Lo Shu certificates

Lean 4.23.0 + Mathlib v4.23.0. Not physlib.

Two maps from a civil date:

- **Lo Shu occupancy** — `Nat.digits` of day, month, year on the square
  `4 9 2 / 3 5 7 / 8 1 6`
- **Ephemeris snapshot** — recorded sidereal longitudes (Swiss Eph / Lahiri),
  then whole-sign houses, D9, D60

They are not the same function. A traditional 1–9 overlay makes them
comparable. Naive identification of written digits with “strong”
planets is **not a law**. Complementarity (missing digits = conversion
set) is **not a law**. Both fail on `11/11/1111` and on a random corpus.

This is a methods / formalization package. It is not a forecast and
not a psychology study.

## Build

```bash
lake build
python3 scripts/spectral.py
python3 scripts/corpus_test.py --n 300 --seed 0
```

## Results

| Item | Where |
|---|---|
| Magic sums, `L 1 = 15 · 1` | `LoShu.Square` |
| `χ_L(t)=(t−15)(t²+24)`, `χ_H(t)=(t−15)(t²−3)` | `LoShu.Poly` |
| Occupancy of 24/12/1999 | `LoShu.Date`, `Dob` |
| Trait bijection (data) | `LoShu.Traits` |
| Independence; this-natal complementarity | `LoShu.Coupling` |
| Counterexample; not a law | `LoShu.General` |
| D9 / D60 arithmetic | `LoShu.Vargas` |
| Corpus rates (~0% law) | `scripts/corpus_test.py` |
| Methods note | [`PAPER.md`](PAPER.md) · release `v0.1.0` |

Worked example date: 24 December 1999 (digits only). Time and place of
any person are omitted from this tree. Longitudes in `LoShu.Source`
are a recorded snapshot for that civil date.

## License

MIT. Not advice.
