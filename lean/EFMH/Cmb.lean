/-
  EFMH / The Lean Code — EFMH.Cmb
  =================================
  CMB containment and the temperature floor (Horus §11, H75, §15 Q4).

  Sources: `efmh_sandbox/cmb/cmb_containment_sim.py` (re-run Nov 15, 2026,
  exit 0); `efmh_sandbox/cmb/sim_floor.py`; Horus §11, §15 Q4.

  `cmb/sim_contain.py` is EXCLUDED: its toy R8 guard broke the involution
  (max error 0.7494) and was corrected — the correction is documented in
  `cmb/PAPER_FIX_R8.md`, and the corrected sim is `cmb_containment_sim.py`.
  The abandoned guard is in the aborted-runs record, not in this library.
-/
import EFMH.Frac

/-- H75: hull temperature T₀ = 2.725 K; 16 readings, one per lattice place.
    Mean 2.724980 K, std 0.123 mK, max |D| 0.286 mK (bound 0.8 mK). -/
def cmbHull : Frac := fq 2725 1000

def cmbMean : Frac := fq 2724980 1000000

/-- Q4: mean vs hull relative difference |2.724980 − 2.725|/2.725 = 1/136250
    ≈ 7.34e-06 — inside the 10⁻⁵–10⁻⁷ band. The exact fraction is 1/136250;
    7.34e-06 is its two-significant-figure rounding. -/
theorem cmb_mean_relative :
    feq (fdiv (fsub cmbHull cmbMean) cmbHull) (fq 1 136250) = true := by decide

/-- Q4: std relative 0.123 mK / 2.725 K = 123/2725000 ≈ 4.51e-05. -/
theorem cmb_std_relative :
    feq (fdiv (fq 123 1000000) (fq 2725 1000)) (fq 123 2725000) = true := by decide

/-- Q4: max relative 0.286 mK / 2.725 K = 286/2725000 ≈ 1.05e-04. -/
theorem cmb_max_relative :
    feq (fdiv (fq 286 1000000) (fq 2725 1000)) (fq 286 2725000) = true := by decide

/-- Q4: hard bound 0.8 mK = 8/27250 relative ≈ 2.94e-04. -/
theorem cmb_bound_relative :
    feq (fdiv (fq 8 10000) (fq 2725 1000)) (fq 8 27250) = true := by decide

/-- H75: R₈² = id max error 1.11e-16 (RECORDED float — the exact involution is
    proved in EFMH.Lattice); after 2,000 rounds divergence 1.94e-09 (RECORDED). -/
def cmbR8Err : String := "R8² = id max error 1.11e-16; 2000-round divergence 1.94e-09 (RECORDED)"

/-- sim_floor: T_open(a) = T₀/a. The open-cooling values, exactly:
    a=1 → 2.725, a=2 → 1.3625, a=5 → 0.545, a=10 → 0.2725, a=50 → 0.0545,
    a=100 → 0.02725 K. -/
theorem cmb_floor_open :
    feq (fdiv (fq 2725 1000) (fq 1 1)) (fq 2725 1000) = true ∧
    feq (fdiv (fq 2725 1000) (fq 2 1)) (fq 13625 10000) = true ∧
    feq (fdiv (fq 2725 1000) (fq 5 1)) (fq 545 1000) = true ∧
    feq (fdiv (fq 2725 1000) (fq 10 1)) (fq 2725 10000) = true ∧
    feq (fdiv (fq 2725 1000) (fq 50 1)) (fq 545 10000) = true ∧
    feq (fdiv (fq 2725 1000) (fq 100 1)) (fq 2725 100000) = true := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- sim_floor: T_closed needs the exponential (1 − e^(−k·a)) — STATED
    (no exp in core Lean). -/
def cmbFloorClosed : String := "T_closed needs exp — STATED"
