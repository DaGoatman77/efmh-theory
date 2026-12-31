/-
  EFMH / The Lean Code — EFMH.Flip
  =================================
  The flip law, the ±2 gap, and the +1 limit (Horus §4.4, §6).

  Sources: `~/workspace/your_files/HORUS_The_Language_of_EFMH.md`
  (H26, H42–H49, H60); `efmh_sandbox/scroll/equations_master.py` (§B, §F, §A2);
  `efmh_sandbox/collagen/collagen_holder_sim.py`.
-/
import EFMH.Frac

/-- H43: the flip law. s_release = 10/16 = 0.625 = 8/16 + 2/16. -/
theorem flip_fraction : feq (fq 10 16) (fq 625 1000) = true := by decide

/-- H43: 10/16 is 5/8, and 8/16 + 2/16 is 10/16. -/
theorem flip_fraction_parts :
    feq (fq 10 16) (fq 5 8) = true ∧
    feq (fadd (fq 8 16) (fq 2 16)) (fq 10 16) = true := by
  constructor <;> decide

/-- H49: 62.5% = 10/16 saturation; 12.5% arrival = 2/16. -/
theorem theory_numbers :
    feq (fq 10 16) (fq 625 1000) = true ∧
    feq (fq 2 16) (fq 125 1000) = true := by
  constructor <;> decide

/-- H26: the quad gap magnitude. |−2 − (+2)| = 4 = QUAD. -/
theorem gap_magnitude : (-2 - 2 : Int).natAbs = 4 := by decide

/-- H48: freed energy at release. E_freed = 10·C, derived, not simulated. -/
def eFreed (C : Int) : Int := 10 * C

/-- H48: at capacity C per state, total ΣE = 10C gives s = 10/16 (H34 worked calculation). -/
theorem worked_calculation :
    feq (fdiv (fq (10 * 1) 1) (fq 16 1)) (fq 10 16) = true := by decide

/-- H47: exact conservation through the flip — energy_err = 0.0. RECORDED from
    the flip sims (three-body run, Horus §7); Lean states the value as data and
    proves the arithmetic that uses it. The 0.0 itself is the sim's output. -/
def energyErrThroughFlip : Int := 0

/-- Horus §14.1 prediction 4 / §15 Q7: the dark-energy deviation window is the
    saturation interval [0.50, 0.625] = angles [180°, 225°], width 45°. -/
theorem deviation_window :
    feq (fmul (fq 5 10) (fq 360 1)) (fq 180 1) = true ∧
    feq (fmul (fq 5 8) (fq 360 1)) (fq 225 1) = true ∧
    225 - 180 = 45 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- H60: the exact-+1 limit rule. child = 0.9997, POP_GAP = 0.0003, child < 1.0.
    1 − 0.9997 = 0.0003 = POP_GAP, exactly. -/
theorem plus_one_limit :
    feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true ∧
    9997 < 10000 := by
  constructor <;> decide

/-- H60: the child value, as an exact fraction. -/
def childValue : Frac := fq 9997 10000

/-- H60: POP_GAP, as an exact fraction. -/
def popGap : Frac := fq 3 10000

/-- H44–H46: RECORDED, not formalizable in core Lean — they need π and ln,
    which Lean 4 core does not provide (no real analysis without Mathlib).
    Δs = 0.05π per container step (H44); t/τ → ln(8/3) ≈ 0.9808292530 (H45);
    t/τ = 1.715 scale-invariant release (H46). The decimals are the values on
    file in Horus §16; Lean does not prove them. -/
def recordedDeltaS : String := "0.05π per container step"

def recordedLogRatio : String := "ln(8/3) ≈ 0.9808292530"

def recordedReleaseTau : String := "t/τ = 1.715"
