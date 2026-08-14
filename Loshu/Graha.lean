import LoShu.Date
import LoShu.Planes

/-!
# Classical 1–9 planetary overlay

This numbering is **tradition as data**, not a theorem of astronomy.
It is the standard Vedic-numerology / Lo Shu graha map, justified by
shared primary traits in `LoShu.Traits` (`grahaOf_eq_trait`):

```
1 Sun · 2 Moon · 3 Jupiter · 4 Rahu · 5 Mercury
6 Venus · 7 Ketu · 8 Saturn · 9 Mars
```

It is fixed independently of the natal. Coupling theorems in
`LoShu.Coupling` apply this map to the already-certified occupancy.
-/

namespace LoShu

inductive Graha
  | sun | moon | mars | mercury | jupiter | venus | saturn | rahu | ketu
  deriving DecidableEq, Repr, Inhabited

/-- Classical overlay. Dummy `sun` on non-digits so the function is total. -/
def grahaOf : ℕ → Graha
  | 1 => .sun
  | 2 => .moon
  | 3 => .jupiter
  | 4 => .rahu
  | 5 => .mercury
  | 6 => .venus
  | 7 => .ketu
  | 8 => .saturn
  | 9 => .mars
  | _ => .sun

theorem grahaOf_table :
    grahaOf 1 = .sun ∧ grahaOf 2 = .moon ∧ grahaOf 3 = .jupiter ∧
    grahaOf 4 = .rahu ∧ grahaOf 5 = .mercury ∧ grahaOf 6 = .venus ∧
    grahaOf 7 = .ketu ∧ grahaOf 8 = .saturn ∧ grahaOf 9 = .mars := by
  native_decide

def presentGrahas : Finset Graha := present.image grahaOf
def missingGrahas : Finset Graha := missing.image grahaOf

/-- Date-digit support of 24/12/1999, read through the overlay. -/
theorem presentGrahas_eq :
    presentGrahas = {.sun, .moon, .rahu, .mars} := by
  native_decide

/-- Date-digit kernel of 24/12/1999, read through the overlay. -/
theorem missingGrahas_eq :
    missingGrahas = {.jupiter, .mercury, .venus, .ketu, .saturn} := by
  native_decide

theorem presentGrahas_missingGrahas_disjoint :
    presentGrahas ∩ missingGrahas = ∅ := by
  native_decide

/-- Empty emotional plane `{3,5,7}` is Jupiter–Mercury–Ketu. -/
theorem emotional_overlay :
    emotional.image grahaOf = {.jupiter, .mercury, .ketu} := by
  native_decide

/-- Occupied mental plane `{4,9,2}` is Rahu–Mars–Moon. -/
theorem mental_overlay :
    mental.image grahaOf = {.rahu, .mars, .moon} := by
  native_decide

end LoShu
