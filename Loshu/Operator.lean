/-
Lo Shu as a 3×3 Nat matrix. Magic eigenmode L 1 = 15 · 1.
No Mathlib required. On this case-insensitive volume the file lives next
to the Mathlib modules as `LoShu/Operator.lean` (same inode as `Loshu/`).
The Mathlib square is `LoShu.loShu` in `LoShu.Square`.
-/

namespace Loshu

def L : Fin 3 → Fin 3 → Nat
  | 0, 0 => 4 | 0, 1 => 9 | 0, 2 => 2
  | 1, 0 => 3 | 1, 1 => 5 | 1, 2 => 7
  | 2, 0 => 8 | 2, 1 => 1 | 2, 2 => 6

def ones : Fin 3 → Nat := fun _ => 1

def mulVec (A : Fin 3 → Fin 3 → Nat) (v : Fin 3 → Nat) : Fin 3 → Nat :=
  fun i => A i 0 * v 0 + A i 1 * v 1 + A i 2 * v 2

def rowSum (i : Fin 3) : Nat := L i 0 + L i 1 + L i 2
def colSum (j : Fin 3) : Nat := L 0 j + L 1 j + L 2 j

theorem rowSum_eq_15 : ∀ i, rowSum i = 15 := fun
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl
theorem colSum_eq_15 : ∀ j, colSum j = 15 := fun
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl
theorem diag_eq_15 : L 0 0 + L 1 1 + L 2 2 = 15 := rfl
theorem antidiag_eq_15 : L 0 2 + L 1 1 + L 2 0 = 15 := rfl

theorem magic_eigenmode : mulVec L ones = fun _ => 15 := by
  funext i
  match i with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl

/-- Digit counts of 24/12/1999. -/
def dateDigits : List Nat := [2, 4, 1, 2, 1, 9, 9, 9]

def occ (n : Nat) : Nat := dateDigits.count n

theorem occ_table :
    occ 1 = 2 ∧ occ 2 = 2 ∧ occ 3 = 0 ∧ occ 4 = 1 ∧
    occ 5 = 0 ∧ occ 6 = 0 ∧ occ 7 = 0 ∧ occ 8 = 0 ∧ occ 9 = 3 := by
  native_decide

theorem driver_day : 2 + 4 = 6 := rfl
theorem destiny_digit_sum :
    2 + 4 + 1 + 2 + 1 + 9 + 9 + 9 = 37 := rfl

end Loshu
