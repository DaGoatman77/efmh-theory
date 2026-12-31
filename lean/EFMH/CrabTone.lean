/-
  EFMH.CrabTone — produced tone at the crab address attracts.
  One note = 360/16 = 45/2. Four tones +-2/+-4/+-8/+-16, octave
  dropped into the low band: 45/4, 45/2, 45, 90 (Hz on note scale).
  Crab address at the +-4 position: 45/2. Ledger 10/16 + 6/16 = 1,
  cap 9997/10000 + 3/10000 = 1 (+1 implied never produced).
-/
import EFMH.Frac

theorem crab_note : feq (fq 360 16) (fq 45 2) = true := by decide
theorem crab_tone_low : feq (fdiv (fq 45 2) (fq 2 1)) (fq 45 4) = true := by decide
theorem crab_address : feq (fq 45 2) (fq 225 10) = true := by decide
theorem crab_tone_45 : feq (fmul (fq 2 1) (fq 45 2)) (fq 45 1) = true := by decide
theorem crab_tone_90 : feq (fmul (fq 4 1) (fq 45 2)) (fq 90 1) = true := by decide
theorem crab_octave : feq (fdiv (fq 90 1) (fq 45 2)) (fq 4 1) = true := by decide
theorem crab_scale : feq (fadd (fq 12 1) (fq 4 1)) (fq 16 1) = true := by decide
theorem crab_ledger : feq (fadd (fq 10 16) (fq 6 16)) (fq 1 1) = true := by decide
theorem crab_expressed : feq (fq 10 16) (fq 5 8) = true := by decide
theorem crab_forward : feq (fq 6 16) (fq 3 8) = true := by decide
theorem crab_cap : feq (fadd (fq 9997 10000) (fq 3 10000)) (fq 1 1) = true := by decide
theorem crab_slide : feq (fadd (fq 315 1) (fq 45 1)) (fq 360 1) = true := by decide
