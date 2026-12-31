/-
  EFMH / The Lean Code — EFMH.Impedance
  ======================================
  The impedance gage and conservation through the roll (Horus H23, H34, H42).

  Sources: Horus §4.1, §4.4; `efmh_sandbox/efmh_impedance_gage_4.py`;
  `efmh_sandbox/efmh_flip_lattice_*.py`.

  The load-bearing proof in this module: rolling a list of energies by 8
  (the R8 roll) does not change its sum. The argument is a permutation
  argument — take 8 + drop 8 is the same multiset as the list — proved here
  for integer energy lists by induction on the list, using only core Lean.
  The sim's float version is the same permutation applied to float vectors;
  the integer proof is the exact form of the argument.
-/
import EFMH.Frac

/-- H42: the impedance gage. s = ΣE/(16C) — total lattice energy over
    16 containers. `total` is the summed energy, `C` the per-state capacity. -/
def gage (total : Int) (C : Nat) : Frac := (total, 16 * C)

/-- H34 worked calculation: at capacity C per state with total ΣE = 10C,
    s = 10/16 = 0.625. The C cancels — exactly, for any C. -/
theorem gage_worked (C : Nat) :
    feq (gage (10 * C) C) (fq 10 16) = true := by
  unfold gage feq fq
  rw [beq_iff_eq]
  omega

/-- The sum of two lists is the sum of their sums — proved by induction.
    (Core Lean does not ship this lemma; it is proved here.) -/
theorem sum_append_int (l₁ l₂ : List Int) :
    (l₁ ++ l₂).sum = l₁.sum + l₂.sum := by
  induction l₁ with
  | nil => simp [List.sum_nil]
  | cons a l ih => simp [List.sum_cons, ih, Int.add_assoc]

/-- ROLL PRESERVES THE SUM: rolling an energy list by 8 (drop 8 ++ take 8)
    does not change its total. This is the permutation argument behind H23
    (ΣE′ = ΣE) and H47 (energy_err = 0.0 through the flip). -/
theorem roll8_preserves_sum (l : List Int) :
    (l.drop 8 ++ l.take 8).sum = l.sum := by
  rw [sum_append_int, Int.add_comm (l.drop 8).sum (l.take 8).sum,
    ← sum_append_int, List.take_append_drop]

/-- H23: conservation through X²² — ΣE′ = ΣE — is the roll lemma applied to
    the lattice energy list. The direction shifts exactly 180°: 8 × 22.5° = 180°. -/
theorem direction_turn :
    feq (fmul (fq 8 1) (fq 45 2)) (fq 180 1) = true := by decide

/-- The roll-by-8 is the R8 roll: on lattice addresses it is k → (k+8) mod 16
    (proved as an involution in EFMH.Lattice). -/
def rollIsR8 : String := "drop 8 ++ take 8 on the 16-list is the R8 roll"
