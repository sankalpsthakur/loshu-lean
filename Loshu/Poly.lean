import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import LoShu.Square

/-!
# Characteristic polynomials of L and H

Algebra, independent of any natal date.

`charL t` is `tI − L` by construction.
`det (charL t) = (t−15)(t²+24)`.
`det (charH t) = (t−15)(t²−3)`.
-/

namespace LoShu

open Matrix

def loShuZ : Matrix (Fin 3) (Fin 3) ℤ :=
  !![(4 : ℤ), 9, 2;
     3, 5, 7;
     8, 1, 6]

theorem loShuZ_eq_nat :
    ∀ i j, loShuZ i j = (loShu i j : ℤ) := by
  intro i j
  fin_cases i <;> fin_cases j <;> rfl

def H : Matrix (Fin 3) (Fin 3) ℤ :=
  !![(4 : ℤ), 6, 5;
     6, 5, 4;
     5, 4, 6]

theorem H_is_symm : H.transpose = H := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

theorem H_eq_avg :
    ∀ i j, 2 * H i j = loShuZ i j + loShuZ.transpose i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> native_decide

def J : Matrix (Fin 3) (Fin 3) ℤ :=
  !![(0 : ℤ), 3, -3;
     -3, 0, 3;
     3, -3, 0]

theorem J_is_skew : J.transpose = -J := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

theorem L_eq_H_add_J : loShuZ = H + J := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- `tI − L`. -/
def charL (t : ℤ) : Matrix (Fin 3) (Fin 3) ℤ :=
  !![(t - 4), -9, -2;
     -3, (t - 5), -7;
     -8, -1, (t - 6)]

/-- `tI − H`. -/
def charH (t : ℤ) : Matrix (Fin 3) (Fin 3) ℤ :=
  !![(t - 4), -6, -5;
     -6, (t - 5), -4;
     -5, -4, (t - 6)]

theorem charL_is_tI_sub_L (t : ℤ) :
    ∀ i j, charL t i j = (if i = j then t else 0) - loShuZ i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> rfl

theorem charH_is_tI_sub_H (t : ℤ) :
    ∀ i j, charH t i j = (if i = j then t else 0) - H i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> rfl

theorem det_charL (t : ℤ) :
    (charL t).det = t ^ 3 - 15 * t ^ 2 + 24 * t - 360 := by
  rw [det_fin_three]
  simp [charL]
  ring

theorem det_charH (t : ℤ) :
    (charH t).det = t ^ 3 - 15 * t ^ 2 - 3 * t + 45 := by
  rw [det_fin_three]
  simp [charH]
  ring

theorem loShuZ_factor (t : ℤ) :
    (t - 15) * (t ^ 2 + 24) = t ^ 3 - 15 * t ^ 2 + 24 * t - 360 := by
  ring

theorem H_factor (t : ℤ) :
    (t - 15) * (t ^ 2 - 3) = t ^ 3 - 15 * t ^ 2 - 3 * t + 45 := by
  ring

theorem det_charL_at_15 : (charL 15).det = 0 := by
  rw [det_charL]
  native_decide

theorem det_charH_at_15 : (charH 15).det = 0 := by
  rw [det_charH]
  native_decide

end LoShu
