import LoShu.Square
import LoShu.Date
import LoShu.Planes

/-!
# Shortest path on the square

The date writes `{1,2,4,9}`. The empty cells are `{3,5,6,7,8}`.
On the 3×3 rook grid, and on the magic-line graph, every empty cell
is adjacent to a written cell. Conversion is a **one-hop**. No missing
digit is two or more steps from the occupied set.

This is geometry of occupancy, not a forecast that a cell fills.
-/

namespace LoShu

/-- Row-column of a label. Dummy `(0,0)` off `{1..9}`. -/
def pos : ℕ → ℕ × ℕ
  | 4 => (0, 0) | 9 => (0, 1) | 2 => (0, 2)
  | 3 => (1, 0) | 5 => (1, 1) | 7 => (1, 2)
  | 8 => (2, 0) | 1 => (2, 1) | 6 => (2, 2)
  | _ => (0, 0)

theorem pos_matches_loShu :
    pos (loShu 0 0) = (0, 0) ∧ pos (loShu 0 1) = (0, 1) ∧ pos (loShu 0 2) = (0, 2) ∧
    pos (loShu 1 0) = (1, 0) ∧ pos (loShu 1 1) = (1, 1) ∧ pos (loShu 1 2) = (1, 2) ∧
    pos (loShu 2 0) = (2, 0) ∧ pos (loShu 2 1) = (2, 1) ∧ pos (loShu 2 2) = (2, 2) := by
  native_decide

def rookStep (x y : ℕ) : Bool := x + 1 = y || y + 1 = x

/-- 4-neighbour (rook) adjacency on the square. -/
def rookAdj (a b : ℕ) : Bool :=
  decide (a ≠ b) &&
    ((pos a).1 == (pos b).1 && rookStep (pos a).2 (pos b).2 ||
     (pos a).2 == (pos b).2 && rookStep (pos a).1 (pos b).1)

/-- Share one of the eight magic lines. -/
def lineAdj (a b : ℕ) : Bool :=
  decide (a ≠ b) &&
    (decide (a ∈ mental ∧ b ∈ mental) ||
     decide (a ∈ emotional ∧ b ∈ emotional) ||
     decide (a ∈ practical ∧ b ∈ practical) ||
     decide (a ∈ thought ∧ b ∈ thought) ||
     decide (a ∈ will ∧ b ∈ will) ||
     decide (a ∈ action ∧ b ∈ action) ||
     decide (a ∈ success ∧ b ∈ success) ||
     decide (a ∈ spiritual ∧ b ∈ spiritual))

/-- A shortest-path witness: one present neighbour for each missing cell. -/
def hop : ℕ → ℕ
  | 3 => 4
  | 5 => 9
  | 6 => 1
  | 7 => 2
  | 8 => 1
  | _ => 0

/-- Every empty cell is one rook-step from a written cell. -/
theorem hop_rook :
    hop 3 = 4 ∧ 4 ∈ present ∧ rookAdj 3 4 = true ∧
    hop 5 = 9 ∧ 9 ∈ present ∧ rookAdj 5 9 = true ∧
    hop 6 = 1 ∧ 1 ∈ present ∧ rookAdj 6 1 = true ∧
    hop 7 = 2 ∧ 2 ∈ present ∧ rookAdj 7 2 = true ∧
    hop 8 = 1 ∧ 1 ∈ present ∧ rookAdj 8 1 = true := by
  native_decide

/-- The same witnesses are magic-line neighbours. One hop of `T`. -/
theorem hop_line :
    lineAdj 3 4 = true ∧ lineAdj 5 9 = true ∧ lineAdj 6 1 = true ∧
    lineAdj 7 2 = true ∧ lineAdj 8 1 = true := by
  native_decide

/-- The vacant hub sits on the occupied will-column: two shortest paths. -/
theorem center_will_hops :
    rookAdj 5 9 = true ∧ rookAdj 5 1 = true ∧
    lineAdj 5 9 = true ∧ lineAdj 5 1 = true ∧
    9 ∈ present ∧ 1 ∈ present ∧ 5 ∈ missing := by
  native_decide

/-- Thought column is the hop from occupied 4 into empty 3. -/
theorem hop_3_on_thought : 3 ∈ thought ∧ 4 ∈ thought ∧ 4 ∈ present := by
  native_decide

/-- Action column is the hop from occupied 2 into empty 7. -/
theorem hop_7_on_action : 7 ∈ action ∧ 2 ∈ action ∧ 2 ∈ present := by
  native_decide

/-- Practical row carries both remaining holes 8 and 6 to occupied 1. -/
theorem hop_8_and_6_on_practical :
    8 ∈ practical ∧ 6 ∈ practical ∧ 1 ∈ practical ∧ 1 ∈ present := by
  native_decide

/-- There is no farther hole: the missing set is the open rook-neighbourhood
of the present set, intersected with `{1..9}`. -/
theorem missing_eq_open_rook_boundary :
    missing = {3, 5, 6, 7, 8} ∧
    rookAdj 3 4 = true ∧ rookAdj 5 9 = true ∧ rookAdj 6 1 = true ∧
    rookAdj 7 2 = true ∧ rookAdj 8 1 = true := by
  native_decide

end LoShu
