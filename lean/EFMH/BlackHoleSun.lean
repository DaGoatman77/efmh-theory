/-
  EFMH.BlackHoleSun — black holes power stars/Sun via 45° slide.
  Sim arithmetic only (sim.py ALL ASSERTS PASS, verify.py PASS).
  Normalized units. Round silhouette alone does not distinguish hole
  from sphere; discriminator in-model is the power ledger.
-/
import EFMH.Frac

/-- Note angle: 360/16 = 45/2 degrees. -/
theorem bh_note : feq (fq 360 16) (fq 45 2) = true := by decide
/-- 45-degree slide = 2 notes exactly (+2 step). -/
theorem bh_slide_two : feq (fdiv (fq 45 1) (fq 45 2)) (fq 2 1) = true := by decide
/-- Forward arc + slide closes: 315 + 45 = 360. -/
theorem bh_close : 315 + 45 = 360 := by decide
/-- Expression emitted at full impedance: 10/16 = 5/8. -/
theorem bh_emitted : feq (fq 10 16) (fq 5 8) = true := by decide
/-- Ledger: emitted + forward = incoming. -/
theorem bh_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
/-- No impedance, no light: 5/8 x 0 = 0. -/
theorem bh_no_impedance : feq (fmul (fq 5 8) (fq 0 1)) (fq 0 1) = true := by decide
/-- Half impedance: 5/8 x 1/2 = 5/16 emitted. -/
theorem bh_half_impedance : feq (fmul (fq 5 8) (fq 1 2)) (fq 5 16) = true := by decide
/-- Yin-yang halves: 8/16 + 8/16 = 1. -/
theorem bh_yinyang : feq (fadd (fq 8 16) (fq 8 16)) (fq 1 1) = true := by decide
/-- Dot + field: 1/16 + 15/16 = 1, every scale. -/
theorem bh_dot_field : feq (fadd (fq 1 16) (fq 15 16)) (fq 1 1) = true := by decide
/-- 180 swap twice = 360 identity. -/
theorem bh_flip_identity : 2 * 180 = 360 := by decide
/-- Captured infinity, finite check: 1/2+1/4+1/8+1/16 = 15/16 < 1. -/
theorem bh_captured : feq (fadd (fadd (fq 1 2) (fq 1 4)) (fadd (fq 1 8) (fq 1 16))) (fq 15 16) = true := by decide
/-- Loop cap + drift = 1, +1 implied never produced. -/
theorem bh_cap : feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true := by decide
