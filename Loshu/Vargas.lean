import LoShu.Source

/-!
# D9 (Navamsa) and D60 (Shashtiamsa)

Computed from the recorded Swiss Eph longitudes in `LoShu.Source`.
Lean does not contain the ephemeris. It contains the varga **arithmetic**.

D9: each rasi is 9 parts of 3°20′. Start sign by element
(fire → Mesha, earth → Makara, air → Tula, water → Karka).

D60: each rasi is 60 parts of 0°30′. Forward count
`(rasi + ⌊deg × 2⌋) mod 12` on every sign. This is the rule that
reproduces the worked-example checks (D9 Tula lagna, Rahu D9 H1,
Ju/Ke D9 Mesha H7, Su/Mo/Ve D9 Mithuna H9, Ma/Sa D9 H12,
Venus D60 Vrishabha, Rahu D60 H1).

Houses are whole-sign from that varga’s lagna.
-/

namespace LoShu

/-- Navamsa pada `0..8` inside the D1 rasi. 3°20′ = 1000/3 centidegrees. -/
def d9Pada (lon : ℕ) : ℕ := (lon % 3000) * 3 / 1000

/-- Element start: fire 0, earth 9, air 6, water 3. -/
def d9Start (rasi : ℕ) : ℕ :=
  match rasi % 4 with
  | 0 => 0
  | 1 => 9
  | 2 => 6
  | 3 => 3
  | _ => 0

def d9Rasi (lon : ℕ) : ℕ := (d9Start (rasiIndex lon) + d9Pada lon) % 12
def d9Lagna : ℕ := d9Rasi lonAsc
def d9House (lon : ℕ) : ℕ := (d9Rasi lon + 12 - d9Lagna) % 12 + 1

/-- Shashtiamsa part `0..59`. 0°30′ = 50 centidegrees. -/
def d60Part (lon : ℕ) : ℕ := (lon % 3000) / 50
def d60Rasi (lon : ℕ) : ℕ := (rasiIndex lon + d60Part lon) % 12
def d60Lagna : ℕ := d60Rasi lonAsc
def d60House (lon : ℕ) : ℕ := (d60Rasi lon + 12 - d60Lagna) % 12 + 1

theorem d9_lagna_tula : d9Lagna = 6 := by native_decide
theorem d60_lagna_mithuna : d60Lagna = 2 := by native_decide

theorem d9_sun : d9Rasi lonSun = 2 ∧ d9House lonSun = 9 := by native_decide
theorem d9_moon : d9Rasi lonMoon = 2 ∧ d9House lonMoon = 9 := by native_decide
theorem d9_mercury : d9Rasi lonMercury = 10 ∧ d9House lonMercury = 5 := by native_decide
theorem d9_venus : d9Rasi lonVenus = 2 ∧ d9House lonVenus = 9 := by native_decide
theorem d9_mars : d9Rasi lonMars = 5 ∧ d9House lonMars = 12 := by native_decide
theorem d9_jupiter : d9Rasi lonJupiter = 0 ∧ d9House lonJupiter = 7 := by native_decide
theorem d9_saturn : d9Rasi lonSaturn = 5 ∧ d9House lonSaturn = 12 := by native_decide
theorem d9_rahu : d9Rasi lonRahu = 6 ∧ d9House lonRahu = 1 := by native_decide
theorem d9_ketu : d9Rasi lonKetu = 0 ∧ d9House lonKetu = 7 := by native_decide

theorem d60_sun : d60Rasi lonSun = 11 ∧ d60House lonSun = 10 := by native_decide
theorem d60_moon : d60Rasi lonMoon = 8 ∧ d60House lonMoon = 7 := by native_decide
theorem d60_mercury : d60Rasi lonMercury = 9 ∧ d60House lonMercury = 8 := by native_decide
theorem d60_venus : d60Rasi lonVenus = 1 ∧ d60House lonVenus = 12 := by native_decide
theorem d60_mars : d60Rasi lonMars = 4 ∧ d60House lonMars = 3 := by native_decide
theorem d60_jupiter : d60Rasi lonJupiter = 2 ∧ d60House lonJupiter = 1 := by native_decide
theorem d60_saturn : d60Rasi lonSaturn = 9 ∧ d60House lonSaturn = 8 := by native_decide
theorem d60_rahu : d60Rasi lonRahu = 2 ∧ d60House lonRahu = 1 := by native_decide
theorem d60_ketu : d60Rasi lonKetu = 8 ∧ d60House lonKetu = 7 := by native_decide

/-- Worked-example D9 skeleton, as arithmetic. -/
theorem d9_matches_deck :
    d9Lagna = 6 ∧
    d9House lonRahu = 1 ∧
    d9Rasi lonJupiter = 0 ∧ d9House lonJupiter = 7 ∧
    d9Rasi lonKetu = 0 ∧ d9House lonKetu = 7 ∧
    d9Rasi lonSun = 2 ∧ d9House lonSun = 9 ∧
    d9Rasi lonMoon = 2 ∧ d9House lonMoon = 9 ∧
    d9Rasi lonVenus = 2 ∧ d9House lonVenus = 9 ∧
    d9House lonMars = 12 ∧ d9House lonSaturn = 12 := by
  native_decide

/-- Worked-example D60 checks that can be read off D1 longitudes. -/
theorem d60_matches_deck :
    d60Rasi lonVenus = 1 ∧
    d60Lagna = 2 ∧ d60House lonRahu = 1 := by
  native_decide

/-- D60 lagna is occupied by Rahu and Jupiter together. -/
theorem d60_lagna_rahu_jupiter :
    d60Rasi lonRahu = d60Lagna ∧
    d60Rasi lonJupiter = d60Lagna := by
  native_decide

end LoShu
