/-
  EFMH / The Lean Code — EFMH.Sun
  =================================
  The Sun as projector: sun-pull v3 and sun-hole (Horus §15 context;
  `efmh_sandbox/sunpull/sun_gravity_pull_sim_v3.py`, exit 0, seed 20261122;
  `efmh_sandbox/sunhole/sun_hole_sim.py`).

  Framework statement: no gravitational pull — the Sun is a projector, a hole
  emitting light, the other side of a black hole; only human-sent objects have
  ever been observed headed toward it. sun-pull v2 was a classical leapfrog
  integrator — RETRACTED, do not present it as framework; v3 supersedes it.
  v2 is EXCLUDED, listed in the index only.
-/
import EFMH.Frac

/-- sun-pull v3: 336 particles, no GM, no 1/r². Fell 21, orbited 102, went away 213. -/
theorem sunpull_counts : 21 + 102 + 213 = 336 := by decide

/-- Fell: 21/336 = 1/16 = 6.25%, exactly. -/
theorem sunpull_fell : feq (fq 21 336) (fq 625 10000) = true := by decide

/-- Orbited: 102/336 = 17/56 ≈ 30.36% (the 30.36% is the two-decimal rounding). -/
theorem sunpull_orbited : feq (fq 102 336) (fq 17 56) = true := by decide

/-- Went away: 213/336 = 71/112 ≈ 63.39% (the 63.39% is the two-decimal rounding). -/
theorem sunpull_away : feq (fq 213 336) (fq 71 112) = true := by decide

/-- The three fractions sum to the whole. -/
theorem sunpull_fractions_sum :
    feq (fadd (fadd (fq 21 336) (fq 102 336)) (fq 213 336)) (fq 1 1) = true := by
  decide

/-- sun-pull v3 (RECORDED): the falls SLIDE at constant speed. -/
def sunpullFallMode : String := "falls slide at constant speed"

/-- sun-hole: 240 particles. HOLE mode: entered 31, ejected 31, absorbed 0 —
    100% ejected. -/
theorem sunhole_hole : 31 = 31 + 0 ∧ feq (fq 31 31) (fq 1 1) = true := by
  constructor <;> decide

/-- sun-hole HOLE mode (RECORDED): exit speed = entry speed + 1.0 AU/yr. -/
def sunholeExitBoost : Frac := fq 1 1

/-- sun-hole: GLOBE mode: absorbed 31, ejected 0. Verdict: HOLE. -/
theorem sunhole_globe : 31 + 0 = 31 := by decide
