import LoShu.Date
import LoShu.Planes
import LoShu.Derived
import LoShu.Graha
import LoShu.Source

/-!
# What can be proved about Swiss Eph vs Lo Shu

Two maps from the same natal event:

* `Φ_LS`  — occupancy of the **written civil date** (`LoShu.occupancy`)
* `Φ_SE`  — sidereal positions from Swiss Eph (`LoShu.Source`, recorded)

They are **not the same function**. Occupancy ignores time and place;
lagna does not. They are **not a strength calculator for each other**
under the classical overlay. On *this* natal they are **complementary**
once conversion grahas are defined from the source layer alone.

None of this is a forecast. None of this formalises celestial mechanics.
-/

namespace LoShu

/-! ## 1. Independence of the two maps -/

/-- Occupancy is reconstructed from YMD digits only. Time and place
do not appear. -/
theorem occupancy_is_date_digits :
    natalDigits =
      Multiset.ofList (Nat.digits 10 natalDay) +
      Multiset.ofList (Nat.digits 10 natalMonth) +
      Multiset.ofList (Nat.digits 10 natalYear) :=
  natalDigits_from_ymd

/-- Concrete witness: same civil date and place, two clock times,
two lagnas (Dhanu vs Kanya), one occupancy. -/
theorem same_date_two_lagnas_one_occupancy :
    natalDay = 24 ∧ natalMonth = 12 ∧ natalYear = 1999 ∧
    rasiIndex lonAsc ≠ rasiIndex lonAscMidnight ∧
    occupancy (0 : Fin 9) = 2 := by
  native_decide

/-! ## 2. Naive convergence is false on this natal -/

/-- Source-layer "strong" set, defined **without** looking at occupancy:
own-sign Venus, exalted-sign Mars, lagna-lord Jupiter, lagna-occupant Sun. -/
def strengthGrahas : Finset Graha := {.sun, .mars, .jupiter, .venus}

theorem venus_is_own_sign_eleventh :
    rasiIndex lonVenus = 6 ∧ houseOf 6 = 11 ∧ lordOf 6 = .venus := by
  native_decide

theorem mars_is_exalted_second :
    rasiIndex lonMars = 9 ∧ houseOf 9 = 2 := by
  native_decide

theorem jupiter_is_lagna_lord_fifth :
    lordOf (rasiIndex lonAsc) = .jupiter ∧ houseOf 0 = 5 := by
  native_decide

theorem sun_occupies_lagna :
    rasiIndex lonSun = rasiIndex lonAsc ∧ houseOf 8 = 1 := by
  native_decide

/-- Overlay of the written date is **not** the strength set.
Venus (own-sign H11) and Jupiter (lagna lord) are missing from the date.
Moon and Rahu are written and are not in `strengthGrahas`. -/
theorem overlay_present_ne_strength :
    presentGrahas ≠ strengthGrahas := by
  native_decide

theorem strength_minus_present :
    strengthGrahas \ presentGrahas = {.jupiter, .venus} := by
  native_decide

theorem present_minus_strength :
    presentGrahas \ strengthGrahas = {.moon, .rahu} := by
  native_decide

/-! ## 3. Complementarity on this natal -/

/-- Core conversion set from the source layer **only**, no Lo Shu:

* lagna lord
* 7th lord and 10th lord (same planet for Dhanu lagna)
* own-sign occupant of H11
* retrograde occupant sharing the lagna-lord's rasi

Ketu is *not* in this core. Including it requires an extra clause. -/
def conversionCore : Finset Graha :=
  {lordOf (rasiIndex lonAsc),
    lordOf ((rasiIndex lonAsc + 6) % 12),
    lordOf ((rasiIndex lonAsc + 9) % 12)} ∪
  (if rasiIndex lonVenus = 6 ∧ houseOf 6 = 11 then {.venus} else (∅ : Finset Graha)) ∪
  (if rasiIndex lonSaturn = rasiIndex lonJupiter ∧ saturnRetrograde = true
    then {.saturn} else ∅)

theorem conversionCore_eq :
    conversionCore = {.jupiter, .mercury, .venus, .saturn} := by
  native_decide

/-- Optional fifth clause: co-occupant of the exalted-Mars rasi. -/
def conversionGrahas : Finset Graha :=
  conversionCore ∪
  (if rasiIndex lonKetu = rasiIndex lonMars then {.ketu} else ∅)

theorem conversionGrahas_eq :
    conversionGrahas = {.jupiter, .mercury, .venus, .saturn, .ketu} := by
  native_decide

/-- Four of the five missing overlay grahas are the core conversion set.
Ketu is the residual. -/
theorem missing_eq_core_union_ketu :
    missingGrahas = conversionCore ∪ {.ketu} := by
  native_decide

/-- With the Ketu clause included, kernel and conversion set coincide.
A fact about 24/12/1999, not a law of nativities. -/
theorem complementarity_1999_12_24 :
    missingGrahas = conversionGrahas := by
  native_decide

/-- The date writes identity / other / hidden / execution:
Sun H1, Moon H7, Rahu H8, Mars exalted H2. -/
theorem written_axis :
    rasiIndex lonSun = 8 ∧ houseOf 8 = 1 ∧
    rasiIndex lonMoon = 2 ∧ houseOf 2 = 7 ∧
    rasiIndex lonRahu = 3 ∧ houseOf 3 = 8 ∧
    rasiIndex lonMars = 9 ∧ houseOf 9 = 2 := by
  native_decide

theorem overlay_present_eq_written_axis :
    presentGrahas = {.sun, .moon, .rahu, .mars} :=
  presentGrahas_eq

/-! ## 4. Driver / destiny sit on the overlay, labelled separately -/

theorem driver_is_venus_cell :
    driverNumber = 6 ∧ grahaOf 6 = .venus := by
  native_decide

theorem destiny_is_sun_cell :
    destinyNumber = 1 ∧ grahaOf 1 = .sun := by
  native_decide

/-- Seating the driver fills the Venus cell. Emotional `{3,5,7}`
(Jupiter, Mercury, Ketu) and Saturn stay empty. -/
theorem variant_fills_venus_only_among_conversion :
    presentWithDerived.image grahaOf =
      presentGrahas ∪ {.venus} ∧
    ({.jupiter, .mercury, .ketu, .saturn} : Finset Graha) ⊆
      missingWithDerived.image grahaOf := by
  native_decide

/-- Empty emotional row is unchanged by driver and destiny. -/
theorem emotional_stays_empty_with_derived :
    planeStatusWithDerived emotional = .empty ∧
    emotional.image grahaOf = {.jupiter, .mercury, .ketu} := by
  native_decide

end LoShu
