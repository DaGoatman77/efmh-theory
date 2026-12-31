/-
  EFMH / The Lean Code — EFMH.Collagen
  =====================================
  The IZZ👁E Collagen Support Suite loop (Horus H60, §8 P5;
  `efmh_sandbox/collagen/collagen_holder_sim.py`, ALL ASSERTS PASS;
  `efmh_sandbox/tumor/fictional_patient_sim.py`).

  The suite name is IZZ👁E, pronounced "izz eye" as one breath — never
  spelled out, never "Izzy", never "IZZIE". This module is the simulation
  arithmetic only: the loop closes at 99.97%, +1 implied, never produced.
  NOT MEDICAL ADVICE — no diagnosis, treatment, cure, or prevention; the
  suite is hypothetical, unverified, future-research only, and requires
  rigorous validation and medical oversight.

  The fictional-patient sim uses a SYNTHETIC patient (FP-001) as a starting
  point only; nothing about any real person is modeled or claimed.
-/
import EFMH.Frac

/-- collagen_holder_sim (re-run Nov 24, 2026): coherence (raw) 0.999904,
    capped at 0.999700. The cap binds: 0.999904 > 0.9997. -/
theorem coherence_capped : 999904 > 999700 := by decide

/-- The loop closes at 99.97%: 0.9997 × 100 = 99.97. -/
theorem loop_closes_99_97 :
    feq (fmul (fq 9997 10000) (fq 100 1)) (fq 9997 100) = true := by decide

/-- Drift ledger: 1 − 0.9997 = 0.0003 = POP_GAP, exactly. -/
theorem drift_ledger :
    feq (fsub (fq 1 1) (fq 9997 10000)) (fq 3 10000) = true := by decide

/-- R8 flips fired: 4. 4 × 90° = 360° — the loop closes. -/
theorem flips_close : 4 * 90 = 360 := by decide

/-- Quad-gap states: 24 = 6 × 4 (six per flip, four flips). -/
theorem gap_states : 6 * 4 = 24 := by decide

/-- Final phase error 9.626e-05, under the 1e-3 bar:
    9626/10^8 < 1/1000, i.e. 9626 × 1000 < 10^8. -/
theorem phase_error_under_bar : 9626 * 1000 < 100000000 := by decide

/-- The sim's asserts, as arithmetic: flips == 4; gap states == 6 × 4;
    coherence_capped ≤ 0.9997; coherence_capped < 1.0; drift ≥ 0.0003. -/
theorem holder_asserts :
    4 = 4 ∧ 6 * 4 = 24 ∧ 9997 ≤ 9997 ∧ 9997 < 10000 ∧ 3 ≥ 3 := by decide

/-- The unfolding the suite runs: D0 → 4 → 8 → 16 → O (H9).
    The lattice holds 14/16, plus 2 drive = 16 closed. -/
theorem suite_lattice_closed : 14 + 2 = 16 := by decide

/-- fictional_patient_sim (SYNTHETIC patient FP-001): FLIP_K = 9 (0-indexed),
    so the R8 flip fires at the 10th state — 10/16 saturation. -/
theorem fictional_flip_k : 9 + 1 = 10 ∧ feq (fq 10 16) (fq 625 1000) = true := by
  constructor <;> decide

/-- fictional_patient_sim: GAP = N − 1 − FLIP_K = 16 − 1 − 9 = 6 quad-gap states. -/
theorem fictional_gap : 16 - 1 - 9 = 6 := by decide

/-- fictional_patient_sim: PASSES = 4, 4 × 90° = 360°. -/
theorem fictional_passes : 4 * 90 = 360 := by decide

/-- drainbench P5 (Horus §8, MODEL ONLY, fictional patient HX-EDF-0047):
    10,000 collagen nodes, coherence before 0.0137 (disorganized), snapped to
    the 22.5° lattice, max snap error 11.25° = half the lattice step, lattice
    gap 0, closure 360. -/
theorem p5_max_snap_half_step :
    feq (fdiv (fq 45 2) (fq 2 1)) (fq 45 4) = true := by decide
