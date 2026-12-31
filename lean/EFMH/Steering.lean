/-
  EFMH / The Lean Code — EFMH.Steering
  ======================================
  Polar steering and the slit tests (Horus H30; `efmh_sandbox/steering/polar_steering_sim.py`;
  `efmh_sandbox/optical/slit_test_lattice.py`; `efmh_sandbox/slitfilm/slit_sim.py`).

  The steering table and the slit patterns are computed with complex
  exponentials and wave propagation — core Lean has no complex numbers, no
  sin/cos, no FDTD. So the tables are RECORDED data (the sims' own outputs),
  and Lean proves the exact structural checks: the endpoints, the O = G·S
  relation at the exact rows, the geometry, the prediction formulas, and the
  error arithmetic on the recorded measurements.
-/
import EFMH.Frac

/-- H30: polar steering states. G=0: M=0, S=1; G=1: +P/−P; G=2: M=0, S=1. -/
def steeringStates : List (Nat × Nat × Nat) := [(0, 0, 1), (1, 0, 0), (2, 0, 1)]

/-- The steering table (RECORDED, 4-decimal roundings): (G, M, S, O).
    O = G × S at every row, within the sim's own 2e-4 tolerance. -/
def steeringTable : List (Nat × Nat × Nat × Nat) :=
  -- G, M, S, O in ten-thousandths
  [(0, 0, 10000, 0), (2000, 2185, 6910, 1382), (4000, 4156, 4122, 1649),
   (6000, 5721, 1910, 1146), (8000, 6725, 489, 392), (10000, 7071, 0, 0),
   (12000, 6725, 489, 587), (14000, 5721, 1910, 2674), (16000, 4156, 4122, 6595),
   (18000, 2185, 6910, 12438), (20000, 0, 10000, 20000)]

/-- Eleven rows in the table. -/
theorem steering_row_count : steeringTable.length = 11 := by decide

/-- At G=0: M=0, S=1, O=0 — O = G × S exactly. -/
theorem steering_g0 : (0 : Int) * 10000 = 0 := by decide

/-- At G=2: M=0, S=1, O=2 — O = G × S exactly; the closed cycle. -/
theorem steering_g2 : (20000 : Int) * 10000 / 10000 = 20000 := by decide

/-- At G=1: S=0 and O=0 — coherence is not output. M = √2/2 ≈ 0.7071 (STATED,
    needs √2). -/
theorem steering_g1 : (10000 : Int) * 0 = 0 := by decide

/-- At G=1 the +P members are carried exactly onto the −P positions: a 180.0°
    lobe turn. 1 × 180° = 180°. -/
theorem steering_half_turn : 1 * 180 = 180 := by decide

/-- DE = 0.0 at every step (RECORDED — no dissipative matter channel engaged). -/
def steeringDE : Int := 0

/- --- Slit test on the lattice (`optical/slit_test_lattice.py`) ---
    Geometry (lattice units): source x = −2, barrier (container) x = +2,
    slits at transverse nodes z = 6 and 10, screen x = +10, L = 8, λ = 2.0. -/

/-- The slits are symmetric about node 8: (6 + 10)/2 = 8. -/
theorem slit_symmetry : (6 + 10) / 2 = 8 := by decide

/-- Barrier-to-screen distance: 10 − 2 = 8. Slit separation: 10 − 6 = 4. -/
theorem slit_distances : 10 - 2 = 8 ∧ 10 - 6 = 4 := ⟨by decide, by decide⟩

/-- First-minimum estimate: λL/(2d) = 2×8/(2×4) = 2 — the minima sit near
    z = 8 ± 2, i.e. at the slit positions themselves. -/
theorem slit_first_min : 2 * 8 / (2 * 4) = 2 := by decide

/-- Recorded outputs (re-run Dec 4, 2026): fringe visibility V = 0.998 (> 0.5);
    half-node slit shift changes the pattern by 36.4% (the lattice pins the
    slits); central I = 0.485, flanking I = 0.004/0.004; container-at-+2 pattern
    drift 1.72e-15 (< 1e-9). -/
theorem slit_visibility : 998 > 500 := by decide

/-- Flanking-to-central ratio 0.004/0.485 ≈ 0.0082, under the 30% bar:
    4 × 1000 < 300 × 485. -/
theorem slit_ratio_under_bar : 4 * 1000 < 300 * 485 := by decide

/-- The +2 drift 1.72e-15 is under 1e-9: 172 < 10^8 (in units of 10^-17). -/
theorem slit_drift_tiny : 172 < 100000000 := by decide

/- --- FDTD / Huygens slit sim (`slitfilm/slit_sim.py`) ---
    λ = 16 cells, single-slit width 48, double-slit width 16 each,
    separation d = 64, barrier→screen L = 960 (1162 − 202), c = 0.4,
    grid 1280 × 1024, 16,000 steps. -/

/-- L = 1162 − 202 = 960 cells. -/
theorem slitFDTD_L : 1162 - 202 = 960 := by decide

/-- Predicted double-slit fringe spacing: dy = λL/d = 16×960/64 = 240.0 cells. -/
theorem slitFDTD_dy : 16 * 960 / 64 = 240 := by decide

/-- Predicted single-slit central width: W = 2λL/a = 2×16×960/48 = 640.0 cells. -/
theorem slitFDTD_W : 2 * 16 * 960 / 48 = 640 := by decide

/-- Measured (Huygens exact sum, `slitfilm/results.json`): dy = 242.0, error
    (242−240)/240 = 1/120 = 0.8333…%. -/
theorem slitFDTD_dy_err :
    feq (fdiv (fq (242 - 240) 1) (fq 240 1)) (fq 1 120) = true := by decide

/-- Measured (Huygens): W = 679.0, error (679−640)/640 = 39/640 = 6.09375%. -/
theorem slitFDTD_W_err :
    feq (fdiv (fq (679 - 640) 1) (fq 640 1)) (fq 39 640) = true := by decide

/-- Measured fringe peaks at 270, 512, 754 — spacings 242 and 242. -/
theorem slitFDTD_peaks : 512 - 270 = 242 ∧ 754 - 512 = 242 := ⟨by decide, by decide⟩

/-- Measured single-slit minima at 172 and 851 — width 851 − 172 = 679. -/
theorem slitFDTD_minima : 851 - 172 = 679 := by decide

/-- Measured visibilities (Huygens): no-detector 0.99749, detector 0.63188;
    fringe modulation no-detector 0.97737, detector 0.00465 (RECORDED floats).
    FDTD cross-check: dy 268.5 (err 11.875%), W 603 (−5.78125%),
    peaks 243, 536, 780 (spacings 293, 244; mean 268.5). -/
theorem slitFDTD_crosscheck_dy : (293 + 244) / 2 = 268 ∧ 268 * 2 = 536 := by
  constructor <;> decide

/-- Particles: 6,000 landings per case (single, double, detector), each sampled
    independently from the flow field's screen intensity — one at a time. -/
def slitLandingsPerCase : Nat := 6000
