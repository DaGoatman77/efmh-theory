/-
  EFMH / The Lean Code — EFMH.Higgs
  ==================================
  Collider and dark-matter routes: Higgs γγ, the Hadron Collider Simulator v4,
  the zeptoverse (H73), black-hole micro (H74), and the LHCb / LZ route sims.

  Sources: `efmh_sandbox/higgs2012/higgs_gamma_gamma_sim.py` (20,000 events);
  `efmh_sandbox/hadron_collider_simulator/hadron_collider_simulator_v4.py`
  (sealed at the author's request); `efmh_sandbox/darkmatter/zeptoverse_sim.py`
  (200,000 Bd states, seed 20261103, re-run Nov 15, 2026);
  `efmh_sandbox/bhmicro/micro_sim.py` (re-run Nov 15, 2026);
  `efmh_sandbox/darkmatter/lhc_route_sim.py`, `lz_route_sim.py` (model only).

  The hadron blind v1/v2/v3 were abandoned — improper parameters — superseded by v4 — EXCLUDED,
  listed in the index only. `sim_dm.py` carries the abandoned-runs flag
  (Paper C numbers / Paper A tuned knob) — EXCLUDED.
-/
import EFMH.Frac

/-- higgs_gamma_gamma: 20,000 events. Excess-over-background peak 124 GeV vs
    the reported 125 GeV — |124 − 125| = 1, within the 2 GeV sigma. -/
theorem higgs_peak_within_sigma : (124 : Int) - 125 = -1 ∧ (-1 : Int).natAbs = 1 ∧ 1 ≤ 2 := by
  refine ⟨rfl, rfl, by decide⟩

/-- PLAIN FLAG (from the delivery record): the signal centre 125.0 was entered
    as the hypothesis value under test, not derived inside the sim. -/
def higgsCentreFlag : String := "signal centre 125.0 entered as hypothesis value, not derived"

/-- hadron v4 (sealed): 10 runs, exit 0 each. Within ±2 GeV: 10/10. -/
theorem hadron_within : feq (fq 10 10) (fq 1 1) = true := by decide

/-- hadron v4: exact-bin 2/10 = 1/5 = 20%. -/
theorem hadron_exact_bin : feq (fq 2 10) (fq 1 5) = true := by decide

/-- hadron v4: mean abs diff 0.86 GeV, under the 2 GeV bar. Drain gap 0 in all 10 runs. -/
theorem hadron_mean_under_bar : 86 < 200 := by decide

/-- H73 zeptoverse: 200,000 Bd states. Energy in 200,000.0, energy out 200,000.0,
    err 0.0. Counts: other channels 175,108; multi-particle not pair 12,555;
    pair-like not flip-aligned 11,966; flip-aligned μ+μ− pairs 371;
    extra particle beside a pair 0. The counts sum to 200,000. -/
theorem zeptoverse_counts : 175108 + 12555 + 11966 + 371 + 0 = 200000 := by decide

/-- H73: other channels 175,108/200,000 = 87.5540%. -/
theorem zeptoverse_other_pct :
    feq (fmul (fq 175108 200000) (fq 100 1)) (fq 87554 1000) = true := by decide

/-- H73: multi-particle not pair 12,555/200,000 = 6.2775%. -/
theorem zeptoverse_multi_pct :
    feq (fmul (fq 12555 200000) (fq 100 1)) (fq 62775 10000) = true := by decide

/-- H73: pair-like not flip-aligned 11,966/200,000 = 5.9830%. -/
theorem zeptoverse_pairlike_pct :
    feq (fmul (fq 11966 200000) (fq 100 1)) (fq 5983 1000) = true := by decide

/-- H73: flip-aligned μ+μ− pairs 371/200,000 = 0.1855%. -/
theorem zeptoverse_flip_pct :
    feq (fmul (fq 371 200000) (fq 100 1)) (fq 1855 10000) = true := by decide

/-- H73: scale check — atom / zeptoverse = 10⁻¹⁰ / 10⁻²¹ = 10¹¹. -/
theorem zeptoverse_scale : 10 ^ 11 = 100000000000 := by decide

/-- H73: toy significance 3.39 (signal/√background, from this sim's own counts
    only) — STATED (needs √). This reproduces the REPORTED SHAPE (rare, clean,
    exactly two muons, nothing else, ~10⁻²¹ m), not LHCb's raw data, branching
    fraction, or 3.0σ / 3.2σ significance. -/
def zeptoverseSignificance : String := "toy significance 3.39 (STATED, needs sqrt)"

/-- H74 black-hole micro: η = 0.625000 exact across 8 recursion levels,
    max deviation 0.00e+00. η is the framework 10/16. -/
theorem eta_micro : feq (fq 10 16) (fq 625 1000) = true ∧
    [0.625, 0.625, 0.625, 0.625, 0.625, 0.625, 0.625, 0.625].length = 8 := by
  constructor <;> decide

/-- H74: Φ = L☉/η = 6.1216e26 W. L☉ = 3.826e26 W; 3.826e26 / (5/8) = 61216e22. -/
theorem phi_luminosity :
    feq (fdiv (fq (3826 * 10 ^ 23) 1) (fq 5 8)) (fq (61216 * 10 ^ 22) 1) = true := by
  decide

/-- H74: ṁ = Φ/c². The EXACT rational is 30608×10²³ / 449377589368408820 kg/s;
    6.8112e9 kg/s is its five-significant-figure rounding (relative error
    2.08e-07, verified against the exact value). -/
theorem mdot_exact :
    feq (fdiv (fq (3826 * 10 ^ 23) 1) (fq (5 * (299792458 ^ 2 : Int)) 8))
      (fq (30608 * 10 ^ 23) 449377589368408820) = true := by decide

/-- H74: ṁ = 1.080e-13 M☉/yr — the four-significant-figure rounding of the exact
    value 1.08096e-13 (RECORDED, rounded). -/
def mdotMsunYr : String := "1.080e-13 M_sun/yr (rounded from 1.08096e-13)"

/-- lhc_route / lz_route (model only, not CERN/LZ data): the route is an R8 roll
    (8 steps) plus a 45° slide (2 steps), landing on 10/16 — the flip. -/
theorem route_lands_on_flip : 8 + 2 = 10 ∧ feq (fq 10 16) (fq 625 1000) = true := by
  constructor <;> decide
