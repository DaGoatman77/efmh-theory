/-
  EFMH.LatticeSigns — starfish, spider webs, bubbles: signs of the
  lattice and polar opposition. Sim arithmetic only (sim.py ALL
  ASSERTS PASS, verify.py PASS). Normalized units. Real arm/spoke
  counts vary; canonical 5-arm starfish, 16-spoke web address.
-/
import EFMH.Frac

/-- Note angle: 360/16 = 45/2 degrees. -/
theorem ls_note : feq (fq 360 16) (fq 45 2) = true := by decide
/-- Polar opposite is 8 notes away: 8 x 45/2 = 180 degrees. -/
theorem ls_opposite : feq (fmul (fq 8 1) (fq 45 2)) (fq 180 1) = true := by decide
/-- 16 notes make 8 opposite pairs. -/
theorem ls_pairs : feq (fq 16 2) (fq 8 1) = true := by decide
/-- Starfish arm spacing: 360/5 = 72 degrees. -/
theorem ls_arm_angle : feq (fq 360 5) (fq 72 1) = true := by decide
/-- Opposition falls between arms: 180/72 = 5/2. -/
theorem ls_opp_between : feq (fq 180 72) (fq 5 2) = true := by decide
/-- Five arms, each one fifth, make the whole. -/
theorem ls_arms_whole : feq (fmul (fq 5 1) (fq 1 5)) (fq 1 1) = true := by decide
/-- Regeneration ledger: 4/5 remaining + 1/5 regrown = 1. -/
theorem ls_regen : feq (fadd (fq 4 5) (fq 1 5)) (fq 1 1) = true := by decide
/-- Web load share: 16 spokes x 1/16 = 1. -/
theorem ls_web_load : feq (fmul (fq 16 1) (fq 1 16)) (fq 1 1) = true := by decide
/-- Bubble opposite normals cancel: 1 + (-1) = 0. -/
theorem ls_bubble_cancel : feq (fadd (fq 1 1) (fq (-1) 1)) (fq 0 1) = true := by decide
/-- Inside/outside halves: 8/16 + 8/16 = 1. -/
theorem ls_halves : feq (fadd (fq 8 16) (fq 8 16)) (fq 1 1) = true := by decide
/-- Center dot + field: 1/16 + 15/16 = 1. -/
theorem ls_dot_field : feq (fadd (fq 1 16) (fq 15 16)) (fq 1 1) = true := by decide
/-- Expression ledger: 10/16 + 6/16 = 1. -/
theorem ls_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
