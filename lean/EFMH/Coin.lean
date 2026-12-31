/-
  EFMH / The Lean Code — EFMH.Coin
  =================================
  The coin paradox: 120° from one coin rounding another (Dec 3, 2026).

  Source: `~/workspace/proactivity/coin-120/coin_paradox_sim.py`.

  The author's observation: "120° is achieved when 1 coin rounds another.
  Takes 2 flips to make it around same surface area. 120° triangle."
  The check: a coin rolling around an identical coin makes exactly 2 full
  rotations per circuit (the center traces a circle of radius 2r, path 4πr,
  coin circumference 2πr, ratio 2). Three equal coins around a central coin
  sit 120° apart as seen from the center — H12's three spokes at 120°.
  Six coins around a central coin sit 60° apart — H13's hexagon. The 2 flips:
  two full rotations to close one 360° circuit — the ±2, the flip-flop
  closing the loop. Exact significance left open for the author's call.
-/
import EFMH.Frac
import EFMH.Lattice

/-- One coin around an identical coin: 2 full rotations per circuit.
    Center path 4πr over coin circumference 2πr — the ratio is 2
    (π cancels; the coefficient ratio 4/2 = 2). -/
theorem coin_turns : 4 / 2 = 2 := by decide

/-- Three equal coins around a central coin sit 120° apart — H12. -/
theorem coin_triangle : 360 / 3 = 120 := by decide

/-- Six coins around a central coin sit 60° apart — H13. -/
theorem coin_hexagon : 360 / 6 = 60 := by decide

/-- 3 × 120° = 360°; 6 × 60° = 360° — both close the circle. -/
theorem coin_closes : 3 * 120 = 360 ∧ 6 * 60 = 360 := ⟨by decide, by decide⟩

/-- The two flips close one 360° circuit — the ±2 closing the loop. -/
theorem coin_two_flips : 2 * 180 = 360 := by decide
