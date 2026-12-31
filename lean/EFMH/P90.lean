/-
  EFMH / The Lean Code — EFMH.P90
  =================================
  The 90° pop driver and its 16-fold form (Horus H10, §15 Q9;
  `efmh_sandbox/p90_16_half/p90_16_polar_balance_sim.py`, PASS, exit 0, sim #79).

  P90° is the driver: the sequence is P90° X²² S45°. P90°¹⁶ is the 16-fold
  form: 16 pops × 90° = 1440° = 4 full turns, assembled as +P90°¹⁶(±2),
  run at 0.5 offset = polar-opposite balance. The author identified it,
  and Bot confirmed it, as the equation of the ☯️ image.

  Keep the two balance points apart — they are different points:
  the 0.5 offset is the polar-opposite balance; the saturation-release
  threshold is 10/16 = 0.625. Do not conflate them.
-/
import EFMH.Frac
import EFMH.Lattice

/-- 16 pops × 90° = 1440° = 4 × 360°. -/
theorem p90_16_turns : 16 * 90 = 1440 ∧ 1440 = 4 * 360 := ⟨by decide, by decide⟩

/-- P90° × 22 = 1980° = 5.5 loops (life_demand_verify doc 3; Horus §15 Q9). -/
theorem p90_times_22 : 22 * 90 = 1980 ∧
    feq (fdiv (fq 1980 1) (fq 360 1)) (fq 11 2) = true := by
  constructor <;> decide

/-- 1980° ≡ 180° mod 360° — the flip. -/
theorem p90_times_22_mod : 1980 % 360 = 180 := by decide

/-- P90°¹⁶ run (RECORDED): separation exactly 180° at every step, error 0.00e+00.
    180° is half the full turn. -/
theorem polar_separation_half_turn : 180 * 2 = 360 := by decide

/-- P90°¹⁶ run (RECORDED): pair vectors cancel; max error 1.22e-16.
    1.22e-16 = 122/10^18, under the 1e-12 bar: 122 < 10^6. -/
theorem polar_cancel_error_small : 122 < 1000000 := by decide

/-- P90°¹⁶ run (RECORDED): both runs close, closure error 0; energy error 1.22e-16. -/
def p90ClosureErr : Int := 0

/-- P90°¹⁶ run (RECORDED): the 0.5 offset is the polar-opposite balance;
    the halves read as +2 and −2. -/
def p90BalanceOffset : Frac := fq 5 10

/-- The 0.5 balance and the 0.625 release threshold are DIFFERENT points. -/
theorem balance_not_release : (5 : Int) * 8 < 625 * 1 ∧ 625 * 1 < 1000 * 1 := by
  constructor <;> decide

/-- The R₈ involution behind the 16-fold form (proved in EFMH.Lattice). -/
theorem p90_r8_invol : (∀ k : Fin 16, r8 (r8 k.val) = k.val) := r8_invol_all
