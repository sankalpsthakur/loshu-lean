import LoShu.Date
import LoShu.Graha
import LoShu.Source

/-!
# Planet × constellation combinations

pyswisseph computes **positions** (sidereal longitude).
Lo Shu algebra computes **occupancy** of date-digit cells.
Neither engine contains “effects.”

The combination that *is* algebraic is the product

    (graha, cell, written?, rasi, house, nakshatra, pada, nak-lord)

Positions come from `LoShu.Source` (SE witness).
Cell / written come from `grahaOf` and `occupancy`.
Nakshatra lord is the Vimshottari cycle (tradition as data).

Traditional *meanings* of those tuples stay outside Lean.
-/

namespace LoShu

/-- Inverse of `grahaOf` on `{1..9}`. -/
def cellOf : Graha → ℕ
  | .sun => 1
  | .moon => 2
  | .jupiter => 3
  | .rahu => 4
  | .mercury => 5
  | .venus => 6
  | .ketu => 7
  | .saturn => 8
  | .mars => 9

theorem grahaOf_cellOf (g : Graha) : grahaOf (cellOf g) = g := by
  cases g <;> rfl

def lonOf : Graha → ℕ
  | .sun => lonSun
  | .moon => lonMoon
  | .mercury => lonMercury
  | .venus => lonVenus
  | .mars => lonMars
  | .jupiter => lonJupiter
  | .saturn => lonSaturn
  | .rahu => lonRahu
  | .ketu => lonKetu

/-- The date writes this graha’s cell. -/
def written (g : Graha) : Bool := decide (occupancyOf (cellOf g) ≠ 0)

/-- Vimshottari nakshatra lords, index `0 = Ashwini`. Cycle of 9, thrice. -/
def nakLord : ℕ → Graha
  | n =>
    match n % 9 with
    | 0 => .ketu
    | 1 => .venus
    | 2 => .sun
    | 3 => .moon
    | 4 => .mars
    | 5 => .rahu
    | 6 => .jupiter
    | 7 => .saturn
    | _ => .mercury

def comboRasi (g : Graha) : ℕ := rasiIndex (lonOf g)
def comboHouse (g : Graha) : ℕ := houseOf (comboRasi g)
def comboNak (g : Graha) : ℕ := nakIndex (lonOf g)
def comboPada (g : Graha) : ℕ := nakPada (lonOf g)
def comboNakLord (g : Graha) : Graha := nakLord (comboNak g)

/-! ## This natal: one tuple per graha -/

theorem combo_sun :
    cellOf .sun = 1 ∧ written .sun = true ∧
    comboRasi .sun = 8 ∧ comboHouse .sun = 1 ∧
    comboNak .sun = 18 ∧ comboPada .sun = 3 ∧
    comboNakLord .sun = .ketu := by
  native_decide

theorem combo_moon :
    cellOf .moon = 2 ∧ written .moon = true ∧
    comboRasi .moon = 2 ∧ comboHouse .moon = 7 ∧
    comboNak .moon = 6 ∧ comboPada .moon = 3 ∧
    comboNakLord .moon = .jupiter := by
  native_decide

theorem combo_mars :
    cellOf .mars = 9 ∧ written .mars = true ∧
    comboRasi .mars = 9 ∧ comboHouse .mars = 2 ∧
    comboNak .mars = 22 ∧ comboPada .mars = 2 ∧
    comboNakLord .mars = .mars := by
  native_decide

theorem combo_rahu :
    cellOf .rahu = 4 ∧ written .rahu = true ∧
    comboRasi .rahu = 3 ∧ comboHouse .rahu = 8 ∧
    comboNak .rahu = 7 ∧ comboPada .rahu = 3 ∧
    comboNakLord .rahu = .saturn := by
  native_decide

theorem combo_mercury :
    cellOf .mercury = 5 ∧ written .mercury = false ∧
    comboRasi .mercury = 7 ∧ comboHouse .mercury = 12 ∧
    comboNak .mercury = 17 ∧ comboPada .mercury = 3 ∧
    comboNakLord .mercury = .mercury := by
  native_decide

theorem combo_venus :
    cellOf .venus = 6 ∧ written .venus = false ∧
    comboRasi .venus = 6 ∧ comboHouse .venus = 11 ∧
    comboNak .venus = 15 ∧ comboPada .venus = 3 ∧
    comboNakLord .venus = .jupiter := by
  native_decide

theorem combo_jupiter :
    cellOf .jupiter = 3 ∧ written .jupiter = false ∧
    comboRasi .jupiter = 0 ∧ comboHouse .jupiter = 5 ∧
    comboNak .jupiter = 0 ∧ comboPada .jupiter = 1 ∧
    comboNakLord .jupiter = .ketu := by
  native_decide

theorem combo_saturn :
    cellOf .saturn = 8 ∧ written .saturn = false ∧
    comboRasi .saturn = 0 ∧ comboHouse .saturn = 5 ∧
    comboNak .saturn = 1 ∧ comboPada .saturn = 2 ∧
    comboNakLord .saturn = .venus := by
  native_decide

theorem combo_ketu :
    cellOf .ketu = 7 ∧ written .ketu = false ∧
    comboRasi .ketu = 9 ∧ comboHouse .ketu = 2 ∧
    comboNak .ketu = 21 ∧ comboPada .ketu = 1 ∧
    comboNakLord .ketu = .moon := by
  native_decide

theorem combo_asc :
    rasiIndex lonAsc = 8 ∧ houseOf 8 = 1 ∧
    nakIndex lonAsc = 19 ∧ nakPada lonAsc = 3 ∧
    nakLord 19 = .venus := by
  native_decide

/-! ## Structural coupling: constellation lord vs written cell -/

/-- The nakshatra-lord’s Lo Shu cell is empty on the date. -/
def nakLordSilent (g : Graha) : Bool :=
  decide (occupancyOf (cellOf (comboNakLord g)) = 0)

/-- Three of the four **written** grahas sit in a constellation
whose lord is a **silent** cell. Mars is the exception (self-ruled). -/
theorem written_nakLord_mostly_silent :
    written .sun = true ∧ nakLordSilent .sun = true ∧ comboNakLord .sun = .ketu ∧
    written .moon = true ∧ nakLordSilent .moon = true ∧ comboNakLord .moon = .jupiter ∧
    written .rahu = true ∧ nakLordSilent .rahu = true ∧ comboNakLord .rahu = .saturn ∧
    written .mars = true ∧ nakLordSilent .mars = false ∧ comboNakLord .mars = .mars := by
  native_decide

/-- Among silent grahas, only Ketu sits in a constellation whose lord
is written (Moon). The other four point at silent lords. -/
theorem silent_nakLord_mostly_silent :
    written .jupiter = false ∧ nakLordSilent .jupiter = true ∧
    written .mercury = false ∧ nakLordSilent .mercury = true ∧
    written .venus = false ∧ nakLordSilent .venus = true ∧
    written .saturn = false ∧ nakLordSilent .saturn = true ∧
    written .ketu = false ∧ nakLordSilent .ketu = false ∧
    comboNakLord .ketu = .moon := by
  native_decide

/-- Dignity that is positional, not interpretive. -/
theorem combo_dignity :
    comboRasi .mars = 9 ∧
    comboRasi .venus = 6 ∧
    comboRasi .saturn = 0 := by
  native_decide

end LoShu
