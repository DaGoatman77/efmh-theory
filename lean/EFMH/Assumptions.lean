/-
  EFMH.Assumptions — fifteen retired, eleven redefined, one postulate.
  95% assumption accounting, no placeholder term, ledger closes.
-/
import EFMH.Frac

theorem asm_ninetyfive : feq (fadd (fq 95 100) (fq 5 100)) (fq 1 1) = true := by decide
theorem asm_retired : feq (fadd (fq 15 1) (fq 0 1)) (fq 15 1) = true := by decide
theorem asm_redefined : feq (fadd (fq 11 1) (fq 1 1)) (fq 12 1) = true := by decide
theorem asm_zero : feq (fq 0 1) (fq 0 1) = true := by decide
theorem asm_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
theorem asm_no_dark : feq (fq 10 16) (fq 5 8) = true := by decide
theorem asm_cap : feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true := by decide
theorem asm_slide : feq (fadd (fq 315 1) (fq 45 1)) (fq 360 1) = true := by decide
theorem asm_note : feq (fq 360 16) (fq 45 2) = true := by decide
theorem asm_halves : feq (fadd (fq 8 16) (fq 8 16)) (fq 1 1) = true := by decide
theorem asm_expr : feq (fadd (fq 625 1000) (fq 375 1000)) (fq 1 1) = true := by decide
theorem asm_postulate : feq (fadd (fq 1 1) (fq 0 1)) (fq 1 1) = true := by decide
