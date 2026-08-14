import LoShu.Square
import LoShu.Date

/-!
# Classical Lo Shu planes / arrows

Each plane is a 3-element set of labels `{1..9}` (equivalently, of cells
of `loShu`). Status is computed from **date digits only**.
-/

namespace LoShu

/-- Top row: mental / intellectual plane. -/
def mental : Finset ℕ := {4, 9, 2}

/-- Middle row: emotional / intuitive plane. -/
def emotional : Finset ℕ := {3, 5, 7}

/-- Bottom row: practical / material plane. -/
def practical : Finset ℕ := {8, 1, 6}

/-- Left column: thought / planning. -/
def thought : Finset ℕ := {4, 3, 8}

/-- Center column: will / determination (vertical). -/
def will : Finset ℕ := {9, 5, 1}

/-- Right column: action. -/
def action : Finset ℕ := {2, 7, 6}

/-- Main diagonal `4-5-6`: success / determination. -/
def success : Finset ℕ := {4, 5, 6}

/-- Anti-diagonal `2-5-8`: spiritual / compassion. -/
def spiritual : Finset ℕ := {2, 5, 8}

theorem mental_is_row0 :
    mental = {loShu 0 0, loShu 0 1, loShu 0 2} := by native_decide

theorem emotional_is_row1 :
    emotional = {loShu 1 0, loShu 1 1, loShu 1 2} := by native_decide

theorem practical_is_row2 :
    practical = {loShu 2 0, loShu 2 1, loShu 2 2} := by native_decide

theorem thought_is_col0 :
    thought = {loShu 0 0, loShu 1 0, loShu 2 0} := by native_decide

theorem will_is_col1 :
    will = {loShu 0 1, loShu 1 1, loShu 2 1} := by native_decide

theorem action_is_col2 :
    action = {loShu 0 2, loShu 1 2, loShu 2 2} := by native_decide

theorem success_is_mainDiag :
    success = {loShu 0 0, loShu 1 1, loShu 2 2} := by native_decide

theorem spiritual_is_antiDiag :
    spiritual = {loShu 0 2, loShu 1 1, loShu 2 0} := by native_decide

/-- Occupancy of a 3-cell plane from date digits. -/
inductive PlaneStatus
  | fullyOccupied
  | partiallyOccupied
  | empty
  deriving DecidableEq, Repr, Inhabited

def presentIn (s : Finset ℕ) : Finset ℕ :=
  s.filter (fun d => occupancyOf d ≠ 0)

def planeStatus (s : Finset ℕ) : PlaneStatus :=
  let p := presentIn s
  if p.card = s.card then .fullyOccupied
  else if p.card = 0 then .empty
  else .partiallyOccupied

theorem mental_fullyOccupied :
    planeStatus mental = .fullyOccupied := by native_decide

theorem emotional_empty :
    planeStatus emotional = .empty := by native_decide

theorem practical_partial :
    planeStatus practical = .partiallyOccupied := by native_decide

theorem thought_partial :
    planeStatus thought = .partiallyOccupied := by native_decide

theorem will_partial :
    planeStatus will = .partiallyOccupied := by native_decide

theorem action_partial :
    planeStatus action = .partiallyOccupied := by native_decide

theorem success_partial :
    planeStatus success = .partiallyOccupied := by native_decide

theorem spiritual_partial :
    planeStatus spiritual = .partiallyOccupied := by native_decide

theorem presentIn_mental : presentIn mental = {4, 9, 2} := by native_decide
theorem presentIn_emotional : presentIn emotional = ∅ := by native_decide
theorem presentIn_practical : presentIn practical = {1} := by native_decide
theorem presentIn_thought : presentIn thought = {4} := by native_decide
theorem presentIn_will : presentIn will = {9, 1} := by native_decide
theorem presentIn_action : presentIn action = {2} := by native_decide
theorem presentIn_success : presentIn success = {4} := by native_decide
theorem presentIn_spiritual : presentIn spiritual = {2} := by native_decide

/-- Only the mental plane is fully occupied; only the emotional plane is empty. -/
theorem planeStatus_summary :
    planeStatus mental = .fullyOccupied ∧
    planeStatus emotional = .empty ∧
    planeStatus practical = .partiallyOccupied ∧
    planeStatus thought = .partiallyOccupied ∧
    planeStatus will = .partiallyOccupied ∧
    planeStatus action = .partiallyOccupied ∧
    planeStatus success = .partiallyOccupied ∧
    planeStatus spiritual = .partiallyOccupied := by
  native_decide

end LoShu
