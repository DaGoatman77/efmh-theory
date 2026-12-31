/-
  EFMH / The Lean Code — EFMH.ThreeBody
  ======================================
  The three-body corrective term and its runs (Horus §7, H66–H67, §15 Q3, Q9).

  Sources: `efmh_sandbox/threebody/three_body_sim.py` (re-run Nov 15, 2026,
  exit 0, ALL THREE-BODY CHECKS PASS); `efmh_sandbox/threebody/predict/sim_efmh.py`
  (the TrueFlow 3-body blueprint model — a SEPARATE model with its own
  parameters, flagged below, not to be conflated with H67).

  The H67 parameters are fixed from framework constants already in the record:
  α = 2/16, β = 10/16, ε = POP_GAP. The sim's float outputs (unaccounted
  energy 2.22e-16, drift 0.0, ghost-test values) are RECORDED data; Lean
  proves the exact arithmetic relations between them.
-/
import EFMH.Frac
import EFMH.Lattice

/-- H67: α = 2/16 = 0.125 (the ±2 gap per 16 states). -/
theorem alpha_value : feq (fq 2 16) (fq 125 1000) = true := by decide

/-- H67: β = 10/16 = 0.625 (the flip fraction). -/
theorem beta_value : feq (fq 10 16) (fq 625 1000) = true := by decide

/-- H67: ε = 0.0003 (POP_GAP, H60). -/
theorem epsilon_value : feq (fq 3 10000) (fq 3 10000) = true := by decide

/-- §7 run: torsion |τ(±2)| = |τ(±4)| = 0.25. The product form:
    KAPPA 1.0 × S_PM2 2/16 × OMEGA 2.0 = 1/4. -/
theorem torsion_quarter :
    feq (fmul (fq 1 1) (fmul (fq 2 16) (fq 2 1))) (fq 1 4) = true := by decide

/-- §7 run: polarity [+1, −1, +1] — adjacent bodies alternate. -/
theorem polarity_alternates : (1 : Int) * (-1) = -1 ∧ (-1 : Int) * 1 = -1 := ⟨rfl, rfl⟩

/-- §7 run: E_in = 1.000000, residue M = 0.220174, E_out = 0.779826.
    The two parts sum to the whole, exactly. -/
theorem flow_conserved :
    feq (fadd (fq 220174 1000000) (fq 779826 1000000)) (fq 1 1) = true := by decide

/-- §7 run: unaccounted energy 2.22e-16, assert < 1e-12.
    2.22e-16 = 222/10^18 and 1e-12 = 10^6/10^18, so the check is 222 < 10^6. -/
theorem unaccounted_under_threshold : 222 < 1000000 := by decide

/-- §7 / Q9: E + M = E^1000 over 1000 tiers, drift 0.0 (RECORDED).
    1000 tiers = 62.5 lattice cycles: 1000/16 = 125/2. -/
theorem tiers_to_cycles :
    feq (fdiv (fq 1000 1) (fq 16 1)) (fq 625 10) = true ∧
    1000 = 62 * 16 + 8 := by
  constructor <;> decide

/-- §7 run: chain census 1..16 — first flip at N = 10 (s = 0.625). -/
theorem census_first_flip : feq (fq 10 16) (fq 625 1000) = true := by decide

/-- §7 run: goldilocks band {3, 4}; boundary N = 16, energy_err = 0.0 (RECORDED). -/
def censusGoldilocks : List Nat := [3, 4]

def censusBoundary : Nat := 16

/-- H67 / Q3: a_corr over k = 0..15 ranges 0.499813 to 0.749813 (RECORDED,
    six-decimal roundings). The range width is exactly 0.25 = 2α. -/
theorem acorr_range_width : 749813 - 499813 = 250000 := by decide

/-- The width 0.25 is twice α (0.125). -/
theorem acorr_width_is_two_alpha :
    feq (fmul (fq 2 1) (fq 125 1000)) (fq 25 100) = true := by decide

/-- The recorded range straddles the flip: lower end below 0.5, upper end above 0.625. -/
theorem acorr_range_straddles :
    499813 < 500000 ∧ 625000 < 749813 := ⟨by decide, by decide⟩

/-- The range midpoint 0.624813 sits 0.000187 below the flip 0.625. -/
theorem acorr_midpoint : 499813 + 749813 = 1249626 ∧ 625000 - 624813 = 187 := by
  constructor <;> decide

/-- Q3: sin term zero at k = 0, 8; max at k = 4, 12 (RECORDED — needs real sin). -/
def acorrSinZero : List Nat := [0, 8]

def acorrSinMax : List Nat := [4, 12]

/-- §7 run: ghost test, 0.001 nudge (ledger). Newton 0.70546 vs EFMH 0.00110.
    EFMH stays under 0.1; Newton crosses it. The gap between them is 0.70436. -/
theorem ghost_test_gap :
    feq (fsub (fq 70546 100000) (fq 110 100000)) (fq 70436 100000) = true ∧
    110 < 10000 ∧ 10000 < 70546 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- §7 run: chaos twins — a 1e-6 nudge grows to separation 6.3, a factor of 6.3e6.
    6.3 / 1e-6 = 6,300,000, exactly. -/
theorem chaos_growth :
    feq (fdiv (fq 63 10) (fq 1 1000000)) (fq 6300000 1) = true := by decide

/-- §7 run: Newton control energy conservation error 4.06e-03 (RECORDED).
    4.06e-03 = 406/100000. -/
def newtonControlErr : Frac := fq 406 100000

/- --- The TrueFlow 3-body blueprint model (`threebody/predict/sim_efmh.py`) ---
    A SEPARATE model from H67. Its parameters are its own blueprint values,
    NOT the Horus a_corr parameters: BETA = 0.5 (not 0.625), EPS = 0.5
    (not 0.0003), GAMMA = 0.35 (perpendicular drift weight), AGE_W = 0.02,
    AGE_LEN = 400, DT = 0.02, STEPS = 1200 (24 time units). Do not conflate. -/
def trueflowBeta : Frac := fq 5 10

def trueflowEps : Frac := fq 5 10

def trueflowGamma : Frac := fq 35 100

/-- TrueFlow model run (RECORDED): divergence start 0.00141, final 0.00110,
    max 0.00141; max radius 0.788 (bounded); div crosses 0.1: never.
    The final divergence is below the start — it does not grow. -/
theorem trueflow_divergence_shrinks : 110 < 141 := by decide

/-- TrueFlow model: 1200 steps × 0.02 = 24 time units. -/
theorem trueflow_run_length : feq (fmul (fq 1200 1) (fq 2 100)) (fq 24 1) = true := by
  decide

/-- TrueFlow model: max radius 0.788 < 1 — bounded. -/
theorem trueflow_bounded : 788 < 1000 := by decide
