import Mathlib.Data.Multiset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Digits.Defs

/-!
# Natal date 24/12/1999 as a digit multiset

Occupancy is computed from **written date digits only** (day, month, year).
Driver / destiny numbers are *not* mixed in here; see `LoShu.Derived`.
-/

namespace LoShu

/-- Day, month, year of the natal under study. -/
def natalDay : ℕ := 24
def natalMonth : ℕ := 12
def natalYear : ℕ := 1999

/-- Digit multiset of the written date 24/12/1999. -/
def natalDigits : Multiset ℕ := {2, 4, 1, 2, 1, 9, 9, 9}

/-- Same multiset reconstructed from `Nat.digits 10` of day, month, year. -/
theorem natalDigits_from_ymd :
    natalDigits =
      Multiset.ofList (Nat.digits 10 natalDay) +
      Multiset.ofList (Nat.digits 10 natalMonth) +
      Multiset.ofList (Nat.digits 10 natalYear) := by
  native_decide

theorem natalDigits_card : natalDigits.card = 8 := by
  native_decide

/-- `Fin 9` indexes the digits `1..9` via `n ↦ n + 1`. -/
@[simp] def digitOf (n : Fin 9) : ℕ := n.val + 1

/-- How many times each of `1..9` occurs among the date digits. -/
def occupancy (n : Fin 9) : ℕ := natalDigits.count (digitOf n)

def occupancyOf (d : ℕ) : ℕ := natalDigits.count d

theorem occupancy_one : occupancy (0 : Fin 9) = 2 := by native_decide
theorem occupancy_two : occupancy (1 : Fin 9) = 2 := by native_decide
theorem occupancy_three : occupancy (2 : Fin 9) = 0 := by native_decide
theorem occupancy_four : occupancy (3 : Fin 9) = 1 := by native_decide
theorem occupancy_five : occupancy (4 : Fin 9) = 0 := by native_decide
theorem occupancy_six : occupancy (5 : Fin 9) = 0 := by native_decide
theorem occupancy_seven : occupancy (6 : Fin 9) = 0 := by native_decide
theorem occupancy_eight : occupancy (7 : Fin 9) = 0 := by native_decide
theorem occupancy_nine : occupancy (8 : Fin 9) = 3 := by native_decide

/--
Date-digit occupancy table:

`1 ↦ 2`, `2 ↦ 2`, `3 ↦ 0`, `4 ↦ 1`, `5 ↦ 0`, `6 ↦ 0`, `7 ↦ 0`, `8 ↦ 0`, `9 ↦ 3`.
-/
theorem occupancy_table :
    occupancy (0 : Fin 9) = 2 ∧
    occupancy (1 : Fin 9) = 2 ∧
    occupancy (2 : Fin 9) = 0 ∧
    occupancy (3 : Fin 9) = 1 ∧
    occupancy (4 : Fin 9) = 0 ∧
    occupancy (5 : Fin 9) = 0 ∧
    occupancy (6 : Fin 9) = 0 ∧
    occupancy (7 : Fin 9) = 0 ∧
    occupancy (8 : Fin 9) = 3 := by
  native_decide

def onesToNine : Finset ℕ := {1, 2, 3, 4, 5, 6, 7, 8, 9}

def missing : Finset ℕ :=
  onesToNine.filter (fun d => occupancyOf d = 0)

def present : Finset ℕ :=
  onesToNine.filter (fun d => occupancyOf d ≠ 0)

theorem missing_eq : missing = {3, 5, 6, 7, 8} := by
  native_decide

theorem present_eq : present = {1, 2, 4, 9} := by
  native_decide

theorem missing_union_present :
    missing ∪ present = onesToNine := by
  native_decide

theorem missing_disjoint_present :
    missing ∩ present = ∅ := by
  native_decide

end LoShu
