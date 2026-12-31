/-
  EFMH.MusicTheoryX — four tones, locations, collagen harmonizing.
  ±2 ±4 ±8 ±16 nested containers, 12+4=16, ledger closes.
-/
import EFMH.Frac

theorem mtx_note : feq (fq 360 16) (fq 45 2) = true := by decide
theorem mtx_tone2 : feq (fmul (fq 2 1) (fq 45 2)) (fq 45 1) = true := by decide
theorem mtx_tone4 : feq (fmul (fq 4 1) (fq 45 2)) (fq 90 1) = true := by decide
theorem mtx_tone8 : feq (fmul (fq 8 1) (fq 45 2)) (fq 180 1) = true := by decide
theorem mtx_tone16 : feq (fmul (fq 16 1) (fq 45 2)) (fq 360 1) = true := by decide
theorem mtx_scale : feq (fadd (fq 12 1) (fq 4 1)) (fq 16 1) = true := by decide
theorem mtx_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
theorem mtx_cap : feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true := by decide
theorem mtx_halves : feq (fadd (fq 8 16) (fq 8 16)) (fq 1 1) = true := by decide
theorem mtx_slide : feq (fadd (fq 315 1) (fq 45 1)) (fq 360 1) = true := by decide
theorem mtx_expr : feq (fq 10 16) (fq 5 8) = true := by decide
theorem mtx_tone_frac : feq (fadd (fq 2 16) (fq 4 16)) (fq 6 16) = true := by decide
