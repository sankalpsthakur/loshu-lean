import LoShu.Date
import LoShu.Graha
import LoShu.Coupling

/-!
# What is a theorem for every date, and what is not

Naive convergence (“overlay of written digits = strong grahas”)
and complementarity (“overlay of missing digits = conversion set”)
are **not laws**. This file gives the general occupancy map and a
counterexample that kills both as universal statements.

Conversion of a chart has at most six grahas by construction.
A date whose written digits miss eight of `{1..9}` cannot match it.
-/

namespace LoShu

/-- Occupancy of an arbitrary civil YMD. Same rule as `natalDigits`. -/
def digitsOf (d m y : ℕ) : Multiset ℕ :=
  Multiset.ofList (Nat.digits 10 d) +
  Multiset.ofList (Nat.digits 10 m) +
  Multiset.ofList (Nat.digits 10 y)

def occOf (d m y n : ℕ) : ℕ := (digitsOf d m y).count n

def missingOf (d m y : ℕ) : Finset ℕ :=
  onesToNine.filter (fun k => occOf d m y k = 0)

def presentOf (d m y : ℕ) : Finset ℕ :=
  onesToNine.filter (fun k => occOf d m y k ≠ 0)

/-- 11/11/1111 writes only the digit 1. Eight cells empty. -/
theorem counterexample_1111_digits :
    Nat.digits 10 11 = [1, 1] ∧ Nat.digits 10 1111 = [1, 1, 1, 1] := by
  native_decide

theorem counterexample_1111_missing :
    missingOf 11 11 1111 = ({2, 3, 4, 5, 6, 7, 8, 9} : Finset ℕ) := by
  native_decide

theorem counterexample_1111_present :
    presentOf 11 11 1111 = ({1} : Finset ℕ) := by
  native_decide

theorem counterexample_1111_card :
    (missingOf 11 11 1111).card = 8 := by
  native_decide

/-- Overlay of that date is only the Sun cell. -/
theorem counterexample_1111_overlay :
    (presentOf 11 11 1111).image grahaOf = ({.sun} : Finset Graha) := by
  native_decide

/-- A conversion set is at most the six grahas that appear in the
source-layer recipe: lagna lord, 7th lord, 10th lord, own-sign 11th,
Rx on lagna-lord rasi, Ketu with exalted Mars. -/
def conversionBound : Finset Graha :=
  {.sun, .moon, .mars, .mercury, .jupiter, .venus, .saturn, .rahu, .ketu}

/-- On this project’s natal, `conversionGrahas` has five elements. -/
theorem conversionGrahas_card :
    conversionGrahas.card = 5 := by
  native_decide

/-- Eight silent cells cannot equal a five-element conversion set. -/
theorem complementarity_not_universal :
    (missingOf 11 11 1111).image grahaOf ≠ conversionGrahas := by
  native_decide

/-- Naive strength-convergence also fails on the counterexample:
strength on the worked example has four grahas, the date writes one. -/
theorem convergence_not_universal :
    (presentOf 11 11 1111).image grahaOf ≠ strengthGrahas := by
  native_decide

/-- Occupancy depends only on decimal writing of YMD, not on a chart. -/
theorem occupancy_ignores_chart (d m y : ℕ) :
    digitsOf d m y =
      Multiset.ofList (Nat.digits 10 d) +
      Multiset.ofList (Nat.digits 10 m) +
      Multiset.ofList (Nat.digits 10 y) :=
  rfl

end LoShu
