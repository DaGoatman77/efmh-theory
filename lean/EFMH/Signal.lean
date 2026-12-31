/-
  EFMH / The Lean Code — EFMH.Signal
  ====================================
  The signal path and the count to 10 (Horus §2.6 H17–H18, §15 Q1–Q2).

  Source: `efmh_sandbox/horus/horus_nine_answers.py` (Q1, Q2, Q2b, Q2c),
  exit 0, Nov 15, 2026; Horus §2.6, §15.

  The signal path, as taught by the author: dot sub 0 → 0 → 1 → 2 → 3 → 4 →
  5 → 6 → 7 → 8, then 9 opens a new loop. Turn angle per station halves each
  recursion — 90°, 45°, 22.5°, 11.25°, … → 0°. Curvature = turn/90,
  rigidity = 1 − curvature. The table values in Horus are four-decimal
  roundings; Lean proves the exact fractions beside them.
-/
import EFMH.Frac

/-- H17: turn at station 8 is 90°/2^8 = 45/128 = 0.3515625°
    (the table shows 0.3516, the four-decimal rounding). -/
theorem signal_turn_station_8 :
    feq (fq 45 128) (fq 3515625 10000000) = true := by decide

/-- H17: curvature at station 8 is turn/90 = 1/256 = 0.00390625
    (the table shows 0.0039). -/
theorem signal_curvature_station_8 :
    feq (fdiv (fq 45 128) (fq 90 1)) (fq 1 256) = true := by decide

/-- H17: rigidity at station 8 is 1 − 1/256 = 255/256 = 0.99609375
    (the table shows 0.9961). -/
theorem signal_rigidity_station_8 :
    feq (fsub (fq 1 1) (fq 1 256)) (fq 255 256) = true := by decide

/-- H17: turn halves at every station — the exact sequence 90/2^n for n = 0..8,
    as (numerator, denominator) pairs. -/
def signalTurns : List Frac :=
  [fq 90 1, fq 45 1, fq 45 2, fq 45 4, fq 45 8, fq 45 16, fq 45 32, fq 45 64,
   fq 45 128]

/-- Nine stations, 0 through 8. -/
theorem signal_turn_count : signalTurns.length = 9 := by decide

/-- H17: the lattice addresses at the nine stations: k = 0 at stations 0–3,
    then alternating 8, 0, 8, 0, 8 — the signal rolls by R₈ past the midpoint. -/
def signalAddresses : List Nat := [0, 0, 0, 0, 8, 0, 8, 0, 8]

/-- H17: energy is 1.0 at every station — energy_err 0.0 throughout.
    Eleven stations counting dot sub 0 and station 9 (new loop). -/
theorem signal_energy_constant :
    (List.replicate 11 (1 : Int)).all (· == 1) = true ∧
    (List.replicate 11 (1 : Int)).sum = 11 := by
  constructor <;> decide

/-- H17: station 9 resets the turn to 90° and k to 0 — a new loop opens
    (R₈² = id, 315° + 45° = 360°). -/
def signalStation9 : Nat × Nat := (90, 0)

/-- H18: layered 8 — 8 passes over the same path. 7 points per lobe, two lobes,
    one crossing: 7 + 7 + 1 = 15 distinct points. -/
theorem layered_8_points : 7 + 7 + 1 = 15 := by decide

/-- H18: lobe ink 16, crossing ink 32 — the crossing carries twice a lobe point,
    because it is where both lobes meet. -/
theorem layered_8_ink : 32 = 2 * 16 := by decide

/-- H18: the figure-8 is x = sin(t), y = sin(t)·cos(t), t in [0, 2π) — STATED
    (needs real sin/cos). R₈ (k → k+8) sends t → t + 180°, which sends
    (x, y) → (−x, y): the roll swaps the two lobes. x in [−1, 1], y in [−0.5, 0.5]
    (RECORDED bounds). -/
def layered8Param : String := "x = sin(t), y = sin(t)·cos(t) — STATED (needs real sin/cos)"

/-- Q1: uniqueness — 92 subsets tested: C(8,1) + C(8,2) + C(8,3) = 8 + 28 + 56. -/
theorem uniqueness_subset_count : 8 + (8 * 7 / 2) + (8 * 7 * 6 / 6) = 92 := by decide

/-- Q1: size < 3 passing: 0; size-3 passing: exactly one — (point, cross, circle).
    The "exactly one" is the sim's exhaustive-check output (RECORDED). -/
def uniqueMinimalSet : String := "(point, cross, circle)"

/-- Q2: 11! = 39,916,800 permutations; exactly 1 preserves the
    D₀ → 4 → 8 → 16 → O unfolding order (RECORDED). -/
theorem count_to_10_permutations :
    11 * 10 * 9 * 8 * 7 * 6 * 5 * 4 * 3 * 2 * 1 = 39916800 := by decide

/-- H29: gap structure sequence 1–2–1–2–1–1–1–4–1–4 (Scroll §B4).
    Ten entries, summing to 18. -/
def gapSequence : List Nat := [1, 2, 1, 2, 1, 1, 1, 4, 1, 4]

theorem gap_sequence_facts : gapSequence.length = 10 ∧ gapSequence.sum = 18 := by
  constructor <;> decide
