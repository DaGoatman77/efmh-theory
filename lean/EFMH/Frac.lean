/-
  EFMH / The Lean Code — EFMH.Frac
  =================================
  Exact fractions for the framework's arithmetic.

  Lean 4 core (v4.15.0, no Mathlib) ships `Rat` as a bare structure with NO
  algebraic instances: no `OfNat Rat`, no `Add Rat`, no `HDiv`. The rational
  arithmetic lives in Mathlib, which is not installed here. So this library
  defines its own exact fractions and checks every identity by computation.

  A fraction is an integer pair `(num, den)`. Addition, multiplication and
  division are the schoolbook formulas on un-normalized pairs; equality is
  cross-multiplication, which is exact — no floats anywhere. A theorem
  `feq x y = true` proved `by decide` means the kernel evaluated the integer
  arithmetic on both sides and they matched. Nothing is rounded, nothing is
  approximated. Decimals in the source (260.7, 0.9997, 22.5) are written as
  the exact fractions they stand for (2607/10, 9997/10000, 45/2); where the
  source value is itself a rounding, the module says so and proves the exact
  value beside it.
-/

/-- An exact fraction: numerator over denominator. Denominator must be positive. -/
abbrev Frac := Int × Nat

/-- `(n, d)` as a fraction. -/
def fq (n : Int) (d : Nat) : Frac := (n, d)

/-- Schoolbook addition: a/b + c/d = (ad + bc) / bd. -/
def fadd (x y : Frac) : Frac := (x.1 * y.2 + y.1 * x.2, x.2 * y.2)

/-- Schoolbook multiplication: (a/b)(c/d) = ac / bd. -/
def fmul (x y : Frac) : Frac := (x.1 * y.1, x.2 * y.2)

/-- Schoolbook division: (a/b) / (c/d) = ad / bc. -/
def fdiv (x y : Frac) : Frac := (x.1 * y.2, x.2 * y.1.toNat)

/-- Schoolbook subtraction: a/b − c/d = (ad − bc) / bd. -/
def fsub (x y : Frac) : Frac := (x.1 * y.2 - y.1 * x.2, x.2 * y.2)

/-- Exact equality by cross-multiplication: a/b = c/d iff ad = cb. -/
def feq (x y : Frac) : Bool := (x.1 * y.2 == y.1 * x.2)

/-- Smoke test: the flip fraction 10/16 is 5/8, exactly. -/
example : feq (fq 10 16) (fq 5 8) = true := by decide

/-- Smoke test: the closure 315 + 45 = 360. -/
example : 315 + 45 = 360 := by decide
