import LoShu.Square
import LoShu.Date
import LoShu.Planes
import LoShu.Derived
import LoShu.Operator
import LoShu.Graha
import LoShu.Traits
import LoShu.Source
import LoShu.Coupling
import LoShu.Path
import LoShu.Result
import LoShu.Combo
import LoShu.Vargas
import LoShu.Poly
import LoShu.General

/-!
# Lo Shu analysis of 24 December 1999

Mathlib-only formalization of the classical 3×3 Lo Shu square, the natal
digit occupancy of 24/12/1999, the eight planes/arrows, the labelled
driver / destiny / life-path variant, and the Swiss-Eph / overlay coupling.

Physlib (`leanprover-community/physlib`) is the wrong home for numerology;
this package stays on Mathlib (`Matrix`, `Finset`, `Multiset`, `Fin`).
Swiss Ephemeris itself is not in Lean; `LoShu.Source` records a witness.
-/
