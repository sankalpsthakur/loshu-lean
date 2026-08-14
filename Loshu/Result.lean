import LoShu.Square
import LoShu.Date
import LoShu.Planes
import LoShu.Derived
import LoShu.Graha
import LoShu.Traits
import LoShu.Source
import LoShu.Coupling
import LoShu.Path

/-!
# Shortest certified chain

One theorem. The whole load-bearing spine.

1. Square is magic, `L 1 = 15 · 1`.
2. Date digits of 24/12/1999, occupancy, present / missing.
3. Mental plane full, emotional plane empty.
4. Trait bijection: overlay = primary-trait dictionary.
5. Swiss Eph snapshot: written axis vs conversion core.
6. Non-convergence of strength; complementarity up to Ketu.
7. Every missing cell is one rook-step and one magic-line hop
   from a present cell.
-/

namespace LoShu

theorem shortest_certified_path :
    (∀ i : Fin 3, rowSum i = 15) ∧
    (∀ j : Fin 3, colSum j = 15) ∧
    mainDiagSum = 15 ∧
    antiDiagSum = 15 ∧
    natalDigits = ({2, 4, 1, 2, 1, 9, 9, 9} : Multiset ℕ) ∧
    occupancy (0 : Fin 9) = 2 ∧ occupancy (1 : Fin 9) = 2 ∧
    occupancy (2 : Fin 9) = 0 ∧ occupancy (3 : Fin 9) = 1 ∧
    occupancy (4 : Fin 9) = 0 ∧ occupancy (5 : Fin 9) = 0 ∧
    occupancy (6 : Fin 9) = 0 ∧ occupancy (7 : Fin 9) = 0 ∧
    occupancy (8 : Fin 9) = 3 ∧
    present = ({1, 2, 4, 9} : Finset ℕ) ∧
    missing = ({3, 5, 6, 7, 8} : Finset ℕ) ∧
    planeStatus mental = .fullyOccupied ∧
    planeStatus emotional = .empty ∧
    driverNumber = 6 ∧ destinyNumber = 1 ∧ lifePathNumber = 1 ∧
    grahaOf 1 = .sun ∧ grahaOf 2 = .moon ∧ grahaOf 3 = .jupiter ∧
    grahaOf 4 = .rahu ∧ grahaOf 5 = .mercury ∧ grahaOf 6 = .venus ∧
    grahaOf 7 = .ketu ∧ grahaOf 8 = .saturn ∧ grahaOf 9 = .mars ∧
    presentTraits = {.identity, .polarity, .disruption, .heat} ∧
    missingTraits = {.expansion, .mediation, .bond, .detachment, .structure} ∧
    presentGrahas = {.sun, .moon, .rahu, .mars} ∧
    presentGrahas ≠ strengthGrahas ∧
    missingGrahas = conversionCore ∪ {.ketu} ∧
    rasiIndex lonSun = 8 ∧ houseOf 8 = 1 ∧
    rasiIndex lonMoon = 2 ∧ houseOf 2 = 7 ∧
    rasiIndex lonRahu = 3 ∧ houseOf 3 = 8 ∧
    rasiIndex lonMars = 9 ∧ houseOf 9 = 2 ∧
    rookAdj 3 4 = true ∧ rookAdj 5 9 = true ∧ rookAdj 5 1 = true ∧
    rookAdj 6 1 = true ∧ rookAdj 7 2 = true ∧ rookAdj 8 1 = true ∧
    lineAdj 3 4 = true ∧ lineAdj 5 9 = true ∧ lineAdj 6 1 = true ∧
    lineAdj 7 2 = true ∧ lineAdj 8 1 = true := by
  native_decide

end LoShu
