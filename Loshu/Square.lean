import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Multiset.Basic
import Mathlib.Data.Finset.Card

/-!
# The Lo Shu magic square

Physlib (`leanprover-community/physlib`) formalises continuum / quantum
mechanics and is the wrong home for this combinatorics. The square is a
`Matrix (Fin 3) (Fin 3) ℕ` in Mathlib.
-/

namespace LoShu

open Matrix

/-- Classical Lo Shu square

```
4 9 2
3 5 7
8 1 6
```
-/
def loShu : Matrix (Fin 3) (Fin 3) ℕ :=
  Matrix.of fun
    | 0, 0 => 4 | 0, 1 => 9 | 0, 2 => 2
    | 1, 0 => 3 | 1, 1 => 5 | 1, 2 => 7
    | 2, 0 => 8 | 2, 1 => 1 | 2, 2 => 6

/-- Same square via Mathlib matrix literal; equal to `loShu` by `rfl`. -/
def loShuLiteral : Matrix (Fin 3) (Fin 3) ℕ :=
  !![4, 9, 2;
     3, 5, 7;
     8, 1, 6]

theorem loShu_eq_literal : loShu = loShuLiteral := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

@[simp] theorem loShu_00 : loShu 0 0 = 4 := rfl
@[simp] theorem loShu_01 : loShu 0 1 = 9 := rfl
@[simp] theorem loShu_02 : loShu 0 2 = 2 := rfl
@[simp] theorem loShu_10 : loShu 1 0 = 3 := rfl
@[simp] theorem loShu_11 : loShu 1 1 = 5 := rfl
@[simp] theorem loShu_12 : loShu 1 2 = 7 := rfl
@[simp] theorem loShu_20 : loShu 2 0 = 8 := rfl
@[simp] theorem loShu_21 : loShu 2 1 = 1 := rfl
@[simp] theorem loShu_22 : loShu 2 2 = 6 := rfl

def magicConstant : ℕ := 15

def rowSum (i : Fin 3) : ℕ := loShu i 0 + loShu i 1 + loShu i 2
def colSum (j : Fin 3) : ℕ := loShu 0 j + loShu 1 j + loShu 2 j
def mainDiagSum : ℕ := loShu 0 0 + loShu 1 1 + loShu 2 2
def antiDiagSum : ℕ := loShu 0 2 + loShu 1 1 + loShu 2 0

theorem rowSum_eq_15 : ∀ i : Fin 3, rowSum i = 15 := fun
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl

theorem colSum_eq_15 : ∀ j : Fin 3, colSum j = 15 := fun
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl

theorem mainDiagSum_eq_15 : mainDiagSum = 15 := rfl
theorem antiDiagSum_eq_15 : antiDiagSum = 15 := rfl

/-- All eight magic lines sum to 15. -/
theorem loShu_is_magic :
    (∀ i, rowSum i = 15) ∧ (∀ j, colSum j = 15) ∧
    mainDiagSum = 15 ∧ antiDiagSum = 15 :=
  ⟨rowSum_eq_15, colSum_eq_15, mainDiagSum_eq_15, antiDiagSum_eq_15⟩

/-- The nine entries as a multiset. -/
def loShuMultiset : Multiset ℕ :=
  {loShu 0 0, loShu 0 1, loShu 0 2,
   loShu 1 0, loShu 1 1, loShu 1 2,
   loShu 2 0, loShu 2 1, loShu 2 2}

/-- The nine entries are a permutation of `{1, …, 9}`. -/
theorem loShuMultiset_eq_icc :
    loShuMultiset = ({1, 2, 3, 4, 5, 6, 7, 8, 9} : Multiset ℕ) := by
  native_decide

def loShuFinset : Finset ℕ :=
  {loShu 0 0, loShu 0 1, loShu 0 2,
   loShu 1 0, loShu 1 1, loShu 1 2,
   loShu 2 0, loShu 2 1, loShu 2 2}

theorem loShuFinset_eq_icc :
    loShuFinset = ({1, 2, 3, 4, 5, 6, 7, 8, 9} : Finset ℕ) := by
  native_decide

theorem loShuFinset_card : loShuFinset.card = 9 := by
  native_decide

/-- Magic eigenmode: `L 1 = 15 · 1`. -/
theorem loShu_mulVec_ones :
    loShu *ᵥ ![1, 1, 1] = ![15, 15, 15] := by
  native_decide

end LoShu
