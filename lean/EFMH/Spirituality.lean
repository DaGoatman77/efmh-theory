/-
  EFMH.Spirituality — harmonizing everything arithmetic.
  Balance, tones, Sator counts, stone counts as pattern.
-/
import EFMH.Frac

theorem spir_note : feq (fq 360 16) (fq 45 2) = true := by decide
theorem spir_slide : feq (fmul (fq 2 1) (fq 45 2)) (fq 45 1) = true := by decide
theorem spir_opposite : feq (fmul (fq 8 1) (fq 45 2)) (fq 180 1) = true := by decide
theorem spir_halves : feq (fadd (fq 8 16) (fq 8 16)) (fq 1 1) = true := by decide
theorem spir_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
theorem spir_cap : feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true := by decide
theorem spir_tones : feq (fadd (fq 12 1) (fq 4 1)) (fq 16 1) = true := by decide
theorem spir_sator : feq (fmul (fq 5 1) (fq 5 1)) (fq 25 1) = true := by decide
theorem spir_closure : feq (fadd (fq 315 1) (fq 45 1)) (fq 360 1) = true := by decide
theorem spir_sixty : feq (fdiv (fmul (fq 24 1) (fq 60 1)) (fq 4 1)) (fq 360 1) = true := by decide
theorem spir_wheel : feq (fadd (fq 12 1) (fq 16 1)) (fq 28 1) = true := by decide
theorem spir_stone_tens : feq (fadd (fq 10 1) (fq 10 1)) (fq 20 1) = true := by decide
