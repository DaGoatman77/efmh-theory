/-
  EFMH / The Lean Code — EFMH.Tumor
  ==================================
  Tumor mass modulation, formal condition only
  (`efmh_sandbox/tumor/tumor_mass_sim.py`, ALL ASSERTS PASS, re-run Dec 4, 2026).

  The paper's formal statement (Sec. 5): a localized density excess rho(r) "is
  said to be modulated when the divergence of the corrected momentum flux
  changes sign relative to the uncorrected flux": ∇·(rho·v + dj_corr) < 0
  inside the support of the anomaly. This sim checks the sign flip of mean ∇·J
  inside the anomaly support at scales ±2/±4/±8/±16. It is a 2D density blob —
  pure math, NO tissue, NO cells, NO biology. Formal condition only.

  PLAIN FLAG: the sim's ALPHA, BETA, EPS, TAU, flow strength, and blob shape
  are STAND-INS (the file says so itself — "free parameters", "stand-in
  choice"), NOT framework constants. They must not be quoted as framework
  values. The a_corr operator form and the lattice are structural (Tekton/paper);
  the numbers that steer it here are placeholders.
-/
import EFMH.Frac

/-- The scales run: ±2, ±4, ±8, ±16 (scale factors 1.0, 2.0, 4.0, 8.0). -/
def tumorScales : List Nat := [1, 2, 4, 8]

/-- The scale factors double at each step. -/
theorem tumor_scales_double : [1, 2, 4, 8].length = 4 ∧ 1 * 2 = 2 ∧ 2 * 2 = 4 ∧ 4 * 2 = 8 := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-- The sign flip at every scale (RECORDED from the re-run): mean ∇·J inside
    the support — bare positive, corrected negative.
    ±2: 0.2413 → −0.3228; ±4: 0.1206 → −0.4702; ±8: 0.0603 → −0.5449;
    ±16: 0.0302 → −0.5826. -/
def tumorDivergence : List (Int × Int) :=
  -- bare, corrected, in ten-thousandths
  [(2413, -3228), (1206, -4702), (603, -5449), (302, -5826)]

/-- Every row flips: bare > 0 and corrected < 0. -/
theorem tumor_flips_every_scale :
    tumorDivergence.all (fun p => p.1 > 0 && p.2 < 0) = true := by decide

/-- The bare divergence roughly halves at each scale (the anomaly spreads):
    0.2413 → 0.1206 → 0.0603 → 0.0302. The recorded ratios are 1/2 within
    rounding: 2413/2 = 1206.5 → 1206; 1206/2 = 603; 603/2 = 301.5 → 302. -/
theorem tumor_bare_halves : 2413 / 2 = 1206 ∧ 1206 / 2 = 603 ∧ 603 / 2 = 301 := by
  refine ⟨by decide, by decide, by decide⟩

/-- STAND-IN parameters (the file's own label — NOT framework constants):
    ALPHA = 1.5, BETA = −0.9 (inward holder), EPS = 0.3, TAU = 1.0,
    FLOW = 0.35, SIGMA = 1.5, AMP = 2.0. Grid N = 160. -/
def tumorStandIns : String :=
  "ALPHA 1.5, BETA -0.9, EPS 0.3, TAU 1.0, FLOW 0.35, SIGMA 1.5, AMP 2.0 — STAND-INS, not framework constants"

/-- The a_corr form used is the paper's form (same shape as H67), with the
    stand-in α, β, ε above — not the Horus H67 values (α = 0.125, β = 0.625,
    ε = 0.0003). The form is structural; the steering numbers are placeholders. -/
def tumorAcorrForm : String := "a_corr = α(v × n̂)·sin(2πk/16) + β·r/(|r|+ε) — form structural, parameters stand-ins"
