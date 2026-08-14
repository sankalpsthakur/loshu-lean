import LoShu.Date
import LoShu.Graha

/-!
# Source-layer snapshot (Swiss Ephemeris, recorded)

Lean does **not** contain Swiss Ephemeris. The integers below are a
recorded Lahiri / mean-node snapshot for the civil date 24 Dec 1999.
Time and geodetic coordinates are omitted from this tree.

What is proved here is only arithmetic on that snapshot: rasi, whole-sign
house, nakshatra index, dignity predicates. Re-run the script to audit
the constants. Do not treat these theorems as a formalisation of VSOP87.
-/

namespace LoShu

/-- Sidereal longitude in centidegrees, `0 ≤ lon < 36000`. -/
def lonSun : ℕ := 24796
def lonMoon : ℕ := 8744
def lonMercury : ℕ := 23515
def lonVenus : ℕ := 20761
def lonMars : ℕ := 29760
def lonJupiter : ℕ := 118
def lonSaturn : ℕ := 1677
def lonRahu : ℕ := 10163
def lonKetu : ℕ := 28163
def lonAsc : ℕ := 26135

/-- Same civil date, same place, 00:00 IST. Witness that lagna moves. -/
def lonAscMidnight : ℕ := 15311

def rasiIndex (lon : ℕ) : ℕ := lon / 3000
def houseOf (rasi : ℕ) : ℕ := (rasi + 12 - rasiIndex lonAsc) % 12 + 1
def nakIndex (lon : ℕ) : ℕ := lon * 3 / 4000
def nakPada (lon : ℕ) : ℕ := lon * 3 % 4000 / 1000 + 1

/-- Lord of a rasi index `0 = Mesha, …, 8 = Dhanu`. -/
def lordOf : ℕ → Graha
  | 0 => .mars
  | 1 => .venus
  | 2 => .mercury
  | 3 => .moon
  | 4 => .sun
  | 5 => .mercury
  | 6 => .venus
  | 7 => .mars
  | 8 => .jupiter
  | 9 => .saturn
  | 10 => .saturn
  | 11 => .jupiter
  | _ => .sun

/-! ## Snapshot arithmetic -/

theorem sun_rasi_house : rasiIndex lonSun = 8 ∧ houseOf 8 = 1 := by native_decide
theorem moon_rasi_house : rasiIndex lonMoon = 2 ∧ houseOf 2 = 7 := by native_decide
theorem mercury_rasi_house : rasiIndex lonMercury = 7 ∧ houseOf 7 = 12 := by native_decide
theorem venus_rasi_house : rasiIndex lonVenus = 6 ∧ houseOf 6 = 11 := by native_decide
theorem mars_rasi_house : rasiIndex lonMars = 9 ∧ houseOf 9 = 2 := by native_decide
theorem jupiter_rasi_house : rasiIndex lonJupiter = 0 ∧ houseOf 0 = 5 := by native_decide
theorem saturn_rasi_house : rasiIndex lonSaturn = 0 ∧ houseOf 0 = 5 := by native_decide
theorem rahu_rasi_house : rasiIndex lonRahu = 3 ∧ houseOf 3 = 8 := by native_decide
theorem ketu_rasi_house : rasiIndex lonKetu = 9 ∧ houseOf 9 = 2 := by native_decide
theorem asc_rasi : rasiIndex lonAsc = 8 := by native_decide

theorem sun_nak : nakIndex lonSun = 18 ∧ nakPada lonSun = 3 := by native_decide
theorem moon_nak : nakIndex lonMoon = 6 ∧ nakPada lonMoon = 3 := by native_decide
theorem asc_nak : nakIndex lonAsc = 19 ∧ nakPada lonAsc = 3 := by native_decide
theorem mercury_nak : nakIndex lonMercury = 17 ∧ nakPada lonMercury = 3 := by native_decide

/-- Ketu is the opposite point of the mean node, at this rounding. -/
theorem ketu_opposite_rahu : (lonRahu + 18000) % 36000 = lonKetu := by native_decide

theorem jupiter_saturn_same_rasi :
    rasiIndex lonJupiter = rasiIndex lonSaturn := by native_decide

theorem mars_ketu_same_rasi :
    rasiIndex lonMars = rasiIndex lonKetu := by native_decide

/-- Mars in Makara (exaltation sign). Exact exaltation degree 28° is not claimed. -/
theorem mars_in_exaltation_sign : rasiIndex lonMars = 9 := by native_decide

/-- Venus in Tula (own sign). -/
theorem venus_in_own_sign : rasiIndex lonVenus = 6 := by native_decide

/-- Saturn in Mesha (debilitation sign), recorded retrograde in the witness. -/
theorem saturn_in_debilitation_sign : rasiIndex lonSaturn = 0 := by native_decide

def saturnRetrograde : Bool := true

theorem lagna_lord : lordOf (rasiIndex lonAsc) = .jupiter := by native_decide
theorem seventh_lord : lordOf ((rasiIndex lonAsc + 6) % 12) = .mercury := by native_decide
theorem tenth_lord : lordOf ((rasiIndex lonAsc + 9) % 12) = .mercury := by native_decide

/-- Angular separation Sun–Mercury in centidegrees (smaller arc). -/
def mercurySunSep : ℕ :=
  let d := if lonSun ≥ lonMercury then lonSun - lonMercury else lonMercury - lonSun
  min d (36000 - d)

theorem mercury_sun_sep : mercurySunSep = 1281 := by native_decide

/-- Same civil YMD as the Lo Shu occupancy date. -/
theorem source_ymd_eq_occupancy_ymd :
    natalDay = 24 ∧ natalMonth = 12 ∧ natalYear = 1999 := by
  native_decide

/-- Midnight IST at the same place: lagna has moved from Dhanu to Kanya. -/
theorem midnight_lagna_ne_natal_lagna :
    rasiIndex lonAsc = 8 ∧ rasiIndex lonAscMidnight = 5 ∧
    rasiIndex lonAsc ≠ rasiIndex lonAscMidnight := by
  native_decide

end LoShu
