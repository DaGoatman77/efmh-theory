/-
  EFMH.Wormholes — wormhole slide arithmetic, micro/macro/growth.
-/
import EFMH.Frac

theorem worm_note : feq (fq 360 16) (fq 45 2) = true := by decide
theorem worm_slide : feq (fmul (fq 2 1) (fq 45 2)) (fq 45 1) = true := by decide
theorem worm_close : feq (fadd (fq 315 1) (fq 45 1)) (fq 360 1) = true := by decide
theorem worm_expression : feq (fq 10 16) (fq 5 8) = true := by decide
theorem worm_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
theorem worm_opposite : feq (fmul (fq 8 1) (fq 45 2)) (fq 180 1) = true := by decide
theorem worm_two_flips : feq (fadd (fq 180 1) (fq 180 1)) (fq 360 1) = true := by decide
theorem worm_halves : feq (fadd (fq 8 16) (fq 8 16)) (fq 1 1) = true := by decide
theorem worm_cap : feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true := by decide
theorem worm_throughput : feq (fadd (fq 6250000 1) (fq 3750000 1)) (fq 10000000 1) = true := by decide
theorem worm_scale : feq (fq 160 256) (fq 5 8) = true := by decide
theorem worm_drag : feq (fadd (fq (-1) 5) (fq 11 5)) (fq 2 1) = true := by decide
