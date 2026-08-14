import Mathlib.Data.Multiset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Digits.Defs

/-!
# DOB 24 / 12 / 1999 — one file, every arithmetic step

Self-contained. Does not import `LoShu.*`.
Occupancy uses **written date digits only**.
Driver / destiny / life path are labelled and seated only in the variant.

`Nat.digits 10 n` is least-significant-first.
-/

namespace Dob

/-! ## Step 0 — write the civil date -/

def day : ℕ := 24
def month : ℕ := 12
def year : ℕ := 1999

theorem step0_day : day = 24 := rfl
theorem step0_month : month = 12 := rfl
theorem step0_year : year = 1999 := rfl

/-! ## Step 1 — peel each numeral into base-10 digits

`Nat.digits 10` lists remainders modulo 10, last digit first.
-/

theorem step1_day_mod : 24 % 10 = 4 := rfl
theorem step1_day_div : 24 / 10 = 2 := rfl
theorem step1_day_digits : Nat.digits 10 24 = [4, 2] := by native_decide

theorem step1_month_mod : 12 % 10 = 2 := rfl
theorem step1_month_div : 12 / 10 = 1 := rfl
theorem step1_month_digits : Nat.digits 10 12 = [2, 1] := by native_decide

theorem step1_year_mod0 : 1999 % 10 = 9 := rfl
theorem step1_year_div0 : 1999 / 10 = 199 := rfl
theorem step1_year_mod1 : 199 % 10 = 9 := rfl
theorem step1_year_div1 : 199 / 10 = 19 := rfl
theorem step1_year_mod2 : 19 % 10 = 9 := rfl
theorem step1_year_div2 : 19 / 10 = 1 := rfl
theorem step1_year_digits : Nat.digits 10 1999 = [9, 9, 9, 1] := by native_decide

/-! ## Step 2 — put every written digit in one bag

Order is discarded. `{4,2} + {2,1} + {9,9,9,1} = {2,4,1,2,1,9,9,9}`.
Eight glyphs on the page `24/12/1999`.
-/

def natalDigits : Multiset ℕ :=
  Multiset.ofList (Nat.digits 10 day) +
  Multiset.ofList (Nat.digits 10 month) +
  Multiset.ofList (Nat.digits 10 year)

theorem step2_digits :
    natalDigits = ({2, 4, 1, 2, 1, 9, 9, 9} : Multiset ℕ) := by
  native_decide

theorem step2_card : natalDigits.card = 8 := by
  native_decide

/-! ## Step 3 — occupancy: how many times each of 1..9 is written -/

def occ (d : ℕ) : ℕ := natalDigits.count d

theorem step3_occ1 : occ 1 = 2 := by native_decide
theorem step3_occ2 : occ 2 = 2 := by native_decide
theorem step3_occ3 : occ 3 = 0 := by native_decide
theorem step3_occ4 : occ 4 = 1 := by native_decide
theorem step3_occ5 : occ 5 = 0 := by native_decide
theorem step3_occ6 : occ 6 = 0 := by native_decide
theorem step3_occ7 : occ 7 = 0 := by native_decide
theorem step3_occ8 : occ 8 = 0 := by native_decide
theorem step3_occ9 : occ 9 = 3 := by native_decide

theorem step3_table :
    occ 1 = 2 ∧ occ 2 = 2 ∧ occ 3 = 0 ∧ occ 4 = 1 ∧
    occ 5 = 0 ∧ occ 6 = 0 ∧ occ 7 = 0 ∧ occ 8 = 0 ∧ occ 9 = 3 :=
  ⟨step3_occ1, step3_occ2, step3_occ3, step3_occ4,
   step3_occ5, step3_occ6, step3_occ7, step3_occ8, step3_occ9⟩

/-! ## Step 4 — present / missing cells -/

def onesToNine : Finset ℕ := {1, 2, 3, 4, 5, 6, 7, 8, 9}
def missing : Finset ℕ := onesToNine.filter (fun d => occ d = 0)
def present : Finset ℕ := onesToNine.filter (fun d => occ d ≠ 0)

theorem step4_missing : missing = {3, 5, 6, 7, 8} := by native_decide
theorem step4_present : present = {1, 2, 4, 9} := by native_decide
theorem step4_partition : missing ∪ present = onesToNine := by native_decide
theorem step4_disjoint : missing ∩ present = ∅ := by native_decide

/-! ## Step 5 — driver number = digital root of the **day**

24 = 2×10 + 4, so digit-sum 4+2 = 6. Already a single digit.
-/

def digitSum (n : ℕ) : ℕ :=
  if h : n < 10 then n else n % 10 + digitSum (n / 10)
termination_by n
decreasing_by
  have hn : 10 ≤ n := Nat.le_of_not_lt h
  have hpos : 0 < n := Nat.lt_of_lt_of_le (by decide : 0 < 10) hn
  exact Nat.div_lt_self hpos (by decide : 1 < 10)

def digitalRoot (n : ℕ) : ℕ :=
  let s := digitSum n
  if s < 10 then s else digitSum s

theorem step5_24_split : 24 = 10 * 2 + 4 := rfl
theorem step5_4_plus_2 : 4 + 2 = 6 := rfl
theorem step5_digitSum_24 : digitSum 24 = 6 := by native_decide
theorem step5_driver : digitalRoot 24 = 6 := by native_decide

def driver : ℕ := digitalRoot day
theorem step5_driver_eq : driver = 6 := step5_driver

/-! ## Step 6 — destiny = digital root of the **digit sum of the date**

2+4+1+2+1+9+9+9 = 37, then 3+7 = 10, then 1+0 = 1.
-/

theorem step6_left : 2 + 4 + 1 + 2 = 9 := rfl
theorem step6_nines : 9 + 9 + 9 = 27 := rfl
theorem step6_plus_1 : 9 + 1 = 10 := rfl
theorem step6_37 : 9 + 1 + 27 = 37 := rfl
/-- Sum of the eight written digits, spelled out. Avoids `Multiset.sum`. -/
def natalDigitTotal : ℕ := 2 + 4 + 1 + 2 + 1 + 9 + 9 + 9

theorem step6_total_eq : natalDigitTotal = 37 := rfl

theorem step6_37_split : 37 = 10 * 3 + 7 := rfl
theorem step6_3_plus_7 : 3 + 7 = 10 := rfl
theorem step6_digitSum_37 : digitSum 37 = 10 := by native_decide
theorem step6_10_split : 10 = 10 * 1 + 0 := rfl
theorem step6_1_plus_0 : 1 + 0 = 1 := rfl
theorem step6_digitSum_10 : digitSum 10 = 1 := by native_decide
theorem step6_destiny : digitalRoot 37 = 1 := by native_decide

def destiny : ℕ := digitalRoot natalDigitTotal
theorem step6_destiny_eq : destiny = 1 := by native_decide

/-! ## Step 7 — life path = digital root of day + month + year

24 + 12 + 1999 = 2035, then 2+0+3+5 = 10, then 1+0 = 1.
Same conductor as destiny, different route.
-/

theorem step7_24_plus_12 : 24 + 12 = 36 := rfl
theorem step7_36_plus_1999 : 36 + 1999 = 2035 := rfl
theorem step7_ymd : day + month + year = 2035 := rfl

theorem step7_2035_mod : 2035 % 10 = 5 := rfl
theorem step7_2035_div : 2035 / 10 = 203 := rfl
theorem step7_203_mod : 203 % 10 = 3 := rfl
theorem step7_203_div : 203 / 10 = 20 := rfl
theorem step7_20_mod : 20 % 10 = 0 := rfl
theorem step7_20_div : 20 / 10 = 2 := rfl
theorem step7_digits_of_2035 : 5 + 3 + 0 + 2 = 10 := rfl
theorem step7_digitSum_2035 : digitSum 2035 = 10 := by native_decide
theorem step7_lifePath : digitalRoot 2035 = 1 := by native_decide

def lifePath : ℕ := digitalRoot (day + month + year)
theorem step7_lifePath_eq : lifePath = 1 := by native_decide

theorem step7_destiny_eq_lifePath : destiny = lifePath := by
  rw [step6_destiny_eq, step7_lifePath_eq]

/-! ## Step 8 — seat the digits on the Lo Shu square -/

/--
```
4 9 2
3 5 7
8 1 6
```
-/
def loShu : ℕ → ℕ → ℕ
  | 0, 0 => 4 | 0, 1 => 9 | 0, 2 => 2
  | 1, 0 => 3 | 1, 1 => 5 | 1, 2 => 7
  | 2, 0 => 8 | 2, 1 => 1 | 2, 2 => 6
  | _, _ => 0

theorem step8_magic :
    loShu 0 0 + loShu 0 1 + loShu 0 2 = 15 ∧
    loShu 1 0 + loShu 1 1 + loShu 1 2 = 15 ∧
    loShu 2 0 + loShu 2 1 + loShu 2 2 = 15 ∧
    loShu 0 0 + loShu 1 0 + loShu 2 0 = 15 ∧
    loShu 0 1 + loShu 1 1 + loShu 2 1 = 15 ∧
    loShu 0 2 + loShu 1 2 + loShu 2 2 = 15 ∧
    loShu 0 0 + loShu 1 1 + loShu 2 2 = 15 ∧
    loShu 0 2 + loShu 1 1 + loShu 2 0 = 15 := by
  native_decide

def mental : Finset ℕ := {4, 9, 2}
def emotional : Finset ℕ := {3, 5, 7}
def practical : Finset ℕ := {8, 1, 6}
def thought : Finset ℕ := {4, 3, 8}
def will : Finset ℕ := {9, 5, 1}
def action : Finset ℕ := {2, 7, 6}
def success : Finset ℕ := {4, 5, 6}
def spiritual : Finset ℕ := {2, 5, 8}

inductive PlaneStatus
  | fullyOccupied | partiallyOccupied | empty
  deriving DecidableEq, Repr

def presentIn (s : Finset ℕ) : Finset ℕ := s.filter (fun d => occ d ≠ 0)

def planeStatus (s : Finset ℕ) : PlaneStatus :=
  let p := presentIn s
  if p.card = s.card then .fullyOccupied
  else if p.card = 0 then .empty
  else .partiallyOccupied

theorem step8_mental_full : planeStatus mental = .fullyOccupied := by native_decide
theorem step8_emotional_empty : planeStatus emotional = .empty := by native_decide
theorem step8_practical_partial : planeStatus practical = .partiallyOccupied := by native_decide
theorem step8_present_mental : presentIn mental = {4, 9, 2} := by native_decide
theorem step8_present_emotional : presentIn emotional = ∅ := by native_decide
theorem step8_present_practical : presentIn practical = {1} := by native_decide
theorem step8_present_will : presentIn will = {9, 1} := by native_decide

/-! ## Step 9 — labelled variant: seat driver 6 and destiny 1

Not mixed into `occ`. Emotional `{3,5,7}` stays empty.
-/

def natalDigitsWithDerived : Multiset ℕ := natalDigits + {6, 1}
def occDerived (d : ℕ) : ℕ := natalDigitsWithDerived.count d

theorem step9_occ1 : occDerived 1 = 3 := by native_decide
theorem step9_occ6 : occDerived 6 = 1 := by native_decide
theorem step9_occ5 : occDerived 5 = 0 := by native_decide

theorem step9_missing : ({3, 5, 6, 7, 8} : Finset ℕ).erase 6 = {3, 5, 7, 8} := by
  native_decide

def presentDerived (s : Finset ℕ) : Finset ℕ :=
  s.filter (fun d => occDerived d ≠ 0)

theorem step9_practical : presentDerived practical = {1, 6} := by native_decide
theorem step9_emotional : presentDerived emotional = ∅ := by native_decide

/-! ## Step 10 — trait dictionary (tradition as data)

One primary key each. Overlay of the written date:

present `{1,2,4,9}` = Sun, Moon, Rahu, Mars
missing `{3,5,6,7,8}` = Jupiter, Mercury, Venus, Ketu, Saturn
-/

inductive Graha
  | sun | moon | mars | mercury | jupiter | venus | saturn | rahu | ketu
  deriving DecidableEq, Repr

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

theorem step10_present_grahas :
    present.image grahaOf = {.sun, .moon, .rahu, .mars} := by
  native_decide

theorem step10_missing_grahas :
    missing.image grahaOf = {.jupiter, .mercury, .venus, .ketu, .saturn} := by
  native_decide

theorem step10_driver_is_venus : driver = 6 ∧ grahaOf 6 = .venus :=
  ⟨step5_driver_eq, rfl⟩

theorem step10_destiny_is_sun : destiny = 1 ∧ grahaOf 1 = .sun := by
  native_decide

/-! ## Step 11 — the whole DOB calculation in one line -/

theorem dob_24_12_1999 :
    day = 24 ∧ month = 12 ∧ year = 1999 ∧
    Nat.digits 10 24 = [4, 2] ∧
    Nat.digits 10 12 = [2, 1] ∧
    Nat.digits 10 1999 = [9, 9, 9, 1] ∧
    natalDigits = ({2, 4, 1, 2, 1, 9, 9, 9} : Multiset ℕ) ∧
    natalDigits.card = 8 ∧
    occ 1 = 2 ∧ occ 2 = 2 ∧ occ 3 = 0 ∧ occ 4 = 1 ∧
    occ 5 = 0 ∧ occ 6 = 0 ∧ occ 7 = 0 ∧ occ 8 = 0 ∧ occ 9 = 3 ∧
    present = ({1, 2, 4, 9} : Finset ℕ) ∧
    missing = ({3, 5, 6, 7, 8} : Finset ℕ) ∧
    digitSum 24 = 6 ∧ driver = 6 ∧
    natalDigitTotal = 37 ∧ digitSum 37 = 10 ∧ digitSum 10 = 1 ∧ destiny = 1 ∧
    day + month + year = 2035 ∧ digitSum 2035 = 10 ∧ lifePath = 1 ∧
    planeStatus mental = .fullyOccupied ∧
    planeStatus emotional = .empty ∧
    occDerived 6 = 1 ∧ presentDerived emotional = ∅ := by
  native_decide

end Dob
