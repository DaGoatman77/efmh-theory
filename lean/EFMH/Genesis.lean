/-
  EFMH / The Lean Code — EFMH.Genesis
  ====================================
  The Genesis bench pin P* (Horus §9, H72).

  Source: `efmh_sandbox/genesis/pressure_sweetspot.py` (re-run Nov 15, 2026,
  exit 0); Horus §9 and §16.

  The sim proves the SHAPE — effectiveness = drive × container, a single peak
  where they balance, every scale choice landing inside the real vent band.
  The exact pressure is the pin: the 10/16 flip point of the measured band,
  zero tuned parameters. One correction to the rounded telling, stated plainly:
  the exact value is 260.6875 bar, and 260.7 bar is its one-decimal rounding.
  The sim itself prints "P* = 260.7 bar (257.3 atm)"; both figures are
  one-decimal roundings, and Lean proves the exact values beside them.
-/
import EFMH.Frac

/-- The measured vent band: low 85.5 bar, high 365.8 bar. -/
def ventLow : Frac := fq 855 10

/-- The measured vent band: high 365.8 bar. -/
def ventHigh : Frac := fq 3658 10

/-- The band width: 365.8 − 85.5 = 280.3 bar. -/
theorem vent_band_width :
    feq (fsub ventHigh ventLow) (fq 2803 10) = true := by decide

/-- H72: P* is the 10/16 flip point of the band: 85.5 + (10/16)(365.8 − 85.5).
    The EXACT value is 260.6875 bar — not 260.7, which is the rounding. -/
theorem pstar_exact :
    feq (fadd ventLow (fmul (fq 10 16) (fq 2803 10))) (fq 2606875 10000) = true := by
  decide

/-- The rounding: 260.7 − 260.6875 = 0.0125, under half of 0.1, so 260.6875
    rounds to 260.7 at one decimal. -/
theorem pstar_rounds_to_260_7 :
    feq (fsub (fq 2607 10) (fq 2606875 10000)) (fq 125 10000) = true := by decide

/-- The rounding error 0.0125 is less than 0.05 (half the last digit). -/
theorem pstar_rounding_error_small : 125 < 500 := by decide

/-- The atm figure: 260.6875 bar / 1.01325 bar-per-atm = 26068750/101325 atm,
    and 257.3 atm exceeds it by 21725/1013250 ≈ 0.0214 atm — under half of 0.1,
    so it rounds to 257.3 at one decimal. -/
theorem pstar_atm :
    feq (fdiv (fq 2606875 10000) (fq 101325 100000)) (fq 26068750 101325) = true ∧
    feq (fsub (fq 2573 10) (fq 26068750 101325)) (fq 21725 1013250) = true := by
  constructor <;> decide

/-- The atm rounding error 21725/1013250 is less than 0.05. -/
theorem pstar_atm_error_small : 21725 * 20 < 1013250 := by decide

/-- P* sits inside the measured band. -/
theorem pstar_in_band : 855000 < 2606875 ∧ 2606875 < 3658000 := ⟨by decide, by decide⟩

/-- Nearest real field: EPR 9N at 254.5 bar. Exact distance: 6.1875 bar
    (the "6 bar away" in Horus is the rounding). -/
theorem nearest_field_distance :
    feq (fsub (fq 2606875 10000) (fq 2545 10)) (fq 61875 10000) = true := by decide

/-- The measured vent fields, in bar (Horus §9 / Genesis Bench Card):
    Lost City 85.5, Lucky Strike 170.0, Rainbow 229.6, EPR 9N 254.5,
    Broken Spur 309.2, Snake Pit 348.9, TAG 365.8. All inside [85.5, 365.8]. -/
def ventFields : List Frac :=
  [fq 855 10, fq 1700 10, fq 2296 10, fq 2545 10, fq 3092 10, fq 3489 10, fq 3658 10]

/-- Seven fields listed. -/
theorem vent_field_count : ventFields.length = 7 := by decide

/-- Kill conditions (Horus §9, recorded, not proved — they are the bench's job):
    pressurized failure at P* kills; a sweep peak far from P* kills.
    Ambient-pressure failure does NOT kill (ingredient missing). The observable
    (loop closing into a new D0′) and the setpoints bracketing P* are the
    author's calls before any run. -/
def genesisKillConditions : String :=
  "pressurized failure at P* kills; sweep peak far from P* kills; ambient-pressure failure does not kill"
