import LoShu.Date
import LoShu.Planes

/-!
# Driver, destiny, life path — labelled variant

These derived numbers are **not** mixed into `occupancy`. The variant
`occupancyWithDerived` is the only place they occupy cells.
-/

namespace LoShu

/-- Sum of base-10 digits. -/
def digitSum (n : ℕ) : ℕ :=
  if h : n < 10 then n else n % 10 + digitSum (n / 10)
termination_by n
decreasing_by
  have hn : 10 ≤ n := Nat.le_of_not_lt h
  have hpos : 0 < n := Nat.lt_of_lt_of_le (by decide : 0 < 10) hn
  exact Nat.div_lt_self hpos (by decide : 1 < 10)

/--
Digital root by at most two digit-sums. Sufficient for every numeral in
this file (`≤ 2035`); a general well-founded digital-root is not needed.
-/
def digitalRoot (n : ℕ) : ℕ :=
  let s := digitSum n
  if s < 10 then s else digitSum s

/-- Psychic / driver number: digital root of the day 24. -/
def driverNumber : ℕ := digitalRoot natalDay

/-- Destiny / conductor: digital root of the sum of all date digits. -/
def destinyNumber : ℕ := digitalRoot natalDigits.sum

/-- Alternative life path: digital root of day + month + year. -/
def lifePathNumber : ℕ := digitalRoot (natalDay + natalMonth + natalYear)

theorem digitSum_24 : digitSum 24 = 6 := by native_decide
theorem digitSum_37 : digitSum 37 = 10 := by native_decide
theorem digitSum_10 : digitSum 10 = 1 := by native_decide
theorem digitSum_2035 : digitSum 2035 = 10 := by native_decide

theorem natalDigits_sum : natalDigits.sum = 37 := by native_decide
theorem ymd_sum : natalDay + natalMonth + natalYear = 2035 := rfl

theorem driverNumber_eq : driverNumber = 6 := by native_decide
theorem destinyNumber_eq : destinyNumber = 1 := by native_decide
theorem lifePathNumber_eq : lifePathNumber = 1 := by native_decide

theorem destiny_via_37 :
    digitalRoot 37 = 1 ∧ digitalRoot 10 = 1 := by native_decide

theorem lifePath_via_2035 :
    digitalRoot 2035 = 1 := by native_decide

/--
**Variant** (labelled): date digits plus the driver `6` and the destiny `1`.
Not interchangeable with `natalDigits` / `occupancy`.
-/
def natalDigitsWithDerived : Multiset ℕ := natalDigits + {6, 1}

def occupancyWithDerived (n : Fin 9) : ℕ :=
  natalDigitsWithDerived.count (digitOf n)

def occupancyOfWithDerived (d : ℕ) : ℕ := natalDigitsWithDerived.count d

/--
Variant table: `1 ↦ 3`, `2 ↦ 2`, `3 ↦ 0`, `4 ↦ 1`, `5 ↦ 0`,
`6 ↦ 1`, `7 ↦ 0`, `8 ↦ 0`, `9 ↦ 3`.
-/
theorem occupancyWithDerived_table :
    occupancyWithDerived (0 : Fin 9) = 3 ∧
    occupancyWithDerived (1 : Fin 9) = 2 ∧
    occupancyWithDerived (2 : Fin 9) = 0 ∧
    occupancyWithDerived (3 : Fin 9) = 1 ∧
    occupancyWithDerived (4 : Fin 9) = 0 ∧
    occupancyWithDerived (5 : Fin 9) = 1 ∧
    occupancyWithDerived (6 : Fin 9) = 0 ∧
    occupancyWithDerived (7 : Fin 9) = 0 ∧
    occupancyWithDerived (8 : Fin 9) = 3 := by
  native_decide

def missingWithDerived : Finset ℕ :=
  onesToNine.filter (fun d => occupancyOfWithDerived d = 0)

def presentWithDerived : Finset ℕ :=
  onesToNine.filter (fun d => occupancyOfWithDerived d ≠ 0)

theorem missingWithDerived_eq : missingWithDerived = {3, 5, 7, 8} := by
  native_decide

theorem presentWithDerived_eq : presentWithDerived = {1, 2, 4, 6, 9} := by
  native_decide

def presentInWithDerived (s : Finset ℕ) : Finset ℕ :=
  s.filter (fun d => occupancyOfWithDerived d ≠ 0)

def planeStatusWithDerived (s : Finset ℕ) : PlaneStatus :=
  let p := presentInWithDerived s
  if p.card = s.card then .fullyOccupied
  else if p.card = 0 then .empty
  else .partiallyOccupied

/-- Driver 6 fills a hole on the practical and action / success planes;
    the emotional plane `{3,5,7}` stays empty. -/
theorem planeStatusWithDerived_summary :
    planeStatusWithDerived mental = .fullyOccupied ∧
    planeStatusWithDerived emotional = .empty ∧
    planeStatusWithDerived practical = .partiallyOccupied ∧
    planeStatusWithDerived thought = .partiallyOccupied ∧
    planeStatusWithDerived will = .partiallyOccupied ∧
    planeStatusWithDerived action = .partiallyOccupied ∧
    planeStatusWithDerived success = .partiallyOccupied ∧
    planeStatusWithDerived spiritual = .partiallyOccupied := by
  native_decide

theorem presentInWithDerived_practical :
    presentInWithDerived practical = {1, 6} := by native_decide

theorem presentInWithDerived_action :
    presentInWithDerived action = {2, 6} := by native_decide

theorem presentInWithDerived_success :
    presentInWithDerived success = {4, 6} := by native_decide

theorem presentInWithDerived_emotional :
    presentInWithDerived emotional = ∅ := by native_decide

end LoShu
