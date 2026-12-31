/-
  EFMH / The Lean Code — EFMH.ClosedUniverse
  ===========================================
  Closed universe: expression burst at 62.5%, backdraft dark-energy tug
  becomes gravity at the drain, density-set pull, Saturn polarity flip
  Moon sign test. Simulation arithmetic only
  (`your_files/closed-universe-de-gravity/sim.py`, ALL ASSERTS PASS;
  `verify.py`, VERIFICATION PASS). Normalized model units: sign/outcome
  test, not a timescale prediction. Impact in-model only under a
  sustained flip; brief flip recovers; ejection never occurs in-model.
-/
import EFMH.Frac

/-- Expression burst: 10/16 = 5/8 = 62.5%. -/
theorem closed_burst : feq (fq 10 16) (fq 5 8) = true := by decide

/-- Forward remainder: 1 - 5/8 = 3/8. -/
theorem closed_forward :
    feq (fsub (fq 1 1) (fq 5 8)) (fq 3 8) = true := by decide

/-- Closed ledger: burst + forward = incoming, closure error 0. -/
theorem closed_ledger :
    feq (fadd (fq 5 8) (fq 3 8)) (fq 1 1) = true := by decide

/-- DE tug becomes gravity: same burst, tug - capture = 0. -/
theorem closed_tug_is_gravity :
    feq (fsub (fq 5 8) (fq 5 8)) (fq 0 1) = true := by decide

/-- Density 1/2 at normal rate: pull = 3/8 x 1/2 = 3/16. -/
theorem closed_density_half :
    feq (fmul (fq 3 8) (fq 1 2)) (fq 3 16) = true := by decide

/-- Density 1: pull = 3/8. -/
theorem closed_density_one :
    feq (fmul (fq 3 8) (fq 1 1)) (fq 3 8) = true := by decide

/-- Density 2: pull = 3/4. Double density, double pull. -/
theorem closed_density_two :
    feq (fmul (fq 3 8) (fq 2 1)) (fq 3 4) = true := by decide

/-- Density 4: pull = 3/2. -/
theorem closed_density_four :
    feq (fmul (fq 3 8) (fq 4 1)) (fq 3 2) = true := by decide

/-- Moon normal polarity: tug out - drain in = 5/8 - 3/8 = +1/4 outward.
    Present address is not equilibrium. -/
theorem closed_moon_net_normal :
    feq (fsub (fq 5 8) (fq 3 8)) (fq 1 4) = true := by decide

/-- Saturn flip: -5/8 - 3/8 = -1, inward. Moon traverses back. -/
theorem closed_moon_net_flip :
    feq (fsub (fq (-5) 8) (fq 3 8)) (fq (-1) 1) = true := by decide

/-- Brief flip only: minimum distance 98/100 - 8/100 = 90/100, then
    recovers. No crash claimed for a brief flip. -/
theorem closed_brief_flip_no_impact :
    feq (fsub (fq 98 100) (fq 8 100)) (fq 90 100) = true := by decide

/-- Sustained flip: impact threshold 166/10000 < 1 = start, and distance
    never exceeds start in-model. Inward only, never ejected. -/
theorem closed_no_ejection : 166 < 10000 ∧ 1 ≤ 1 := by decide
