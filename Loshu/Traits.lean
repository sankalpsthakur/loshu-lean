import LoShu.Date
import LoShu.Graha

/-!
# Number–planet dictionary, by primary trait

The overlay `grahaOf` is not an astronomical fact. It is the unique
bijection that pairs each of `{1..9}` with the graha that shares its
**primary trait**. Both assignments are tradition-as-data:

* number traits come from Lo Shu / Vedic numerology cell meanings
* graha traits come from Jyotish karakas

They are written down independently, then proved to induce `grahaOf`.

Western Cheiro uses the same 1–3, 5–6, 8–9 and replaces Rahu/Ketu
with Uranus/Neptune. This file is the nine-graha dictionary.
-/

namespace LoShu

/-- One primary trait per cell and per graha. Secondary colour is
commentary, not a second key — otherwise the bijection fails. -/
inductive Trait
  | identity
  | polarity
  | expansion
  | disruption
  | mediation
  | bond
  | detachment
  | structure
  | heat
  deriving DecidableEq, Repr, Inhabited

/-- Number side (Lo Shu / Vedic numerology). Dummy `identity` off `{1..9}`. -/
def traitOfNumber : ℕ → Trait
  | 1 => .identity
  | 2 => .polarity
  | 3 => .expansion
  | 4 => .disruption
  | 5 => .mediation
  | 6 => .bond
  | 7 => .detachment
  | 8 => .structure
  | 9 => .heat
  | _ => .identity

/-- Graha side (Jyotish karaka). -/
def traitOfGraha : Graha → Trait
  | .sun => .identity
  | .moon => .polarity
  | .jupiter => .expansion
  | .rahu => .disruption
  | .mercury => .mediation
  | .venus => .bond
  | .ketu => .detachment
  | .saturn => .structure
  | .mars => .heat

def grahaOfTrait : Trait → Graha
  | .identity => .sun
  | .polarity => .moon
  | .expansion => .jupiter
  | .disruption => .rahu
  | .mediation => .mercury
  | .bond => .venus
  | .detachment => .ketu
  | .structure => .saturn
  | .heat => .mars

def numberOfTrait : Trait → ℕ
  | .identity => 1
  | .polarity => 2
  | .expansion => 3
  | .disruption => 4
  | .mediation => 5
  | .bond => 6
  | .detachment => 7
  | .structure => 8
  | .heat => 9

theorem traitOfGraha_grahaOfTrait (t : Trait) :
    traitOfGraha (grahaOfTrait t) = t := by
  cases t <;> rfl

theorem grahaOfTrait_traitOfGraha (g : Graha) :
    grahaOfTrait (traitOfGraha g) = g := by
  cases g <;> rfl

theorem traitOfNumber_numberOfTrait (t : Trait) :
    traitOfNumber (numberOfTrait t) = t := by
  cases t <;> rfl

/-- The overlay *is* the trait dictionary, cell by cell. -/
theorem grahaOf_eq_trait :
    grahaOf 1 = grahaOfTrait (traitOfNumber 1) ∧
    grahaOf 2 = grahaOfTrait (traitOfNumber 2) ∧
    grahaOf 3 = grahaOfTrait (traitOfNumber 3) ∧
    grahaOf 4 = grahaOfTrait (traitOfNumber 4) ∧
    grahaOf 5 = grahaOfTrait (traitOfNumber 5) ∧
    grahaOf 6 = grahaOfTrait (traitOfNumber 6) ∧
    grahaOf 7 = grahaOfTrait (traitOfNumber 7) ∧
    grahaOf 8 = grahaOfTrait (traitOfNumber 8) ∧
    grahaOf 9 = grahaOfTrait (traitOfNumber 9) := by
  native_decide

theorem grahaOf_matches_karaka :
    traitOfGraha (grahaOf 1) = traitOfNumber 1 ∧
    traitOfGraha (grahaOf 2) = traitOfNumber 2 ∧
    traitOfGraha (grahaOf 3) = traitOfNumber 3 ∧
    traitOfGraha (grahaOf 4) = traitOfNumber 4 ∧
    traitOfGraha (grahaOf 5) = traitOfNumber 5 ∧
    traitOfGraha (grahaOf 6) = traitOfNumber 6 ∧
    traitOfGraha (grahaOf 7) = traitOfNumber 7 ∧
    traitOfGraha (grahaOf 8) = traitOfNumber 8 ∧
    traitOfGraha (grahaOf 9) = traitOfNumber 9 := by
  native_decide

/-- Unique partner on `{1..9}`: the digit maps to `g` iff they share the trait. -/
theorem unique_trait_pair (n : ℕ) (g : Graha)
    (hn : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨
          n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9) :
    grahaOf n = g ↔ traitOfNumber n = traitOfGraha g := by
  rcases hn with h | h | h | h | h | h | h | h | h <;> subst h <;> cases g <;> native_decide

def presentTraits : Finset Trait := present.image traitOfNumber
def missingTraits : Finset Trait := missing.image traitOfNumber

theorem presentTraits_eq :
    presentTraits = {.identity, .polarity, .disruption, .heat} := by
  native_decide

theorem missingTraits_eq :
    missingTraits = {.expansion, .mediation, .bond, .detachment, .structure} := by
  native_decide

theorem presentTraits_are_presentGrahas :
    presentTraits = presentGrahas.image traitOfGraha := by
  native_decide

theorem missingTraits_are_missingGrahas :
    missingTraits = missingGrahas.image traitOfGraha := by
  native_decide

end LoShu
