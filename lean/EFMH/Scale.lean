/-
  EFMH / The Lean Code — EFMH.Scale
  ==================================
  The 16-note harmonic scale (Horus H50, H14; `efmh_sandbox/proofs/scale_verify.py`).

  The scale is f = 432·2^(k/16), k = 0..16. The endpoints are exact in Lean;
  the middle note f(8) = 432·√2 needs √2, which core Lean does not provide —
  its value is STATED as the recorded decimal 610.9402589…. The audio
  generation in scale_verify.py (16 sine tones written to a .wav) is not
  translatable; the checkable arithmetic is.
-/
import EFMH.Frac

/-- H50: f(0) = 432 Hz — 432 × 2^0. -/
theorem scale_f0 : 432 * 2 ^ 0 = 432 := by decide

/-- H50: f(16) = 864 Hz — 432 × 2^1, the octave. -/
theorem scale_f16 : 432 * 2 ^ 1 = 864 := by decide

/-- H50: f(8) = 432·2^(8/16) = 610.9402589… Hz — STATED (needs √2).
    The recorded value is the one on file in Horus §16. -/
def scaleF8 : String := "610.9402589… Hz (STATED, needs sqrt 2)"

/-- H50: eight-phase quark states = 16 notes ÷ (S45° + P90°) pairs — 16/2 = 8. -/
theorem quark_phases : 16 / 2 = 8 := by decide

/-- scale_verify: 360 / 22.5 = 16 exact (proved in EFMH.Lattice as lattice_step).
    1200 / 16 = 75 cents per step. -/
theorem cents_per_step : 1200 / 16 = 75 := by decide

/-- scale_verify: octave closure — S0 = 55 Hz → S16 = 110 Hz, exactly double. -/
theorem octave_closure : 55 * 2 = 110 := by decide

/-- scale_verify: the four named new notes, as (n, cents, nearest chromatic, off-grid).
    n=1 C> 25c; n=3 C#fl 25c; n=14 G#fl 50c (a full quarter-tone — the POP note);
    n=15 A> 25c. Cents = n × 75; off-grid = |cents − nearest|. -/
def newNotes : List (Nat × Nat × Nat × Nat) :=
  [(1, 75, 100, 25), (3, 225, 200, 25), (14, 1050, 1000, 50), (15, 1125, 1100, 25)]

/-- The four new-note rows check out: cents = n × 75 and off-grid as listed. -/
theorem new_notes_check :
    newNotes.all (fun ⟨n, cents, nearest, off⟩ =>
      cents == n * 75 && (if cents > nearest then cents - nearest else nearest - cents) == off) = true := by
  decide

/-- scale_verify: POP_GAP = 1 − 0.9997 = 0.0003 (proved in EFMH.Flip). -/
theorem scale_pop_gap :
    feq (fsub (fq 1 1) (fq 9997 10000)) (fq 3 10000) = true := by decide

/-- H14: φ (pentagon diagonal/side) = 1.6180339887… — STATED (needs √5).
    The recorded decimal is the value on file in Horus §16. -/
def phiValue : String := "1.6180339887… (STATED, needs sqrt 5)"
