/-
  EFMH / The Lean Code — EFMH.FlowCollision
  ==========================================
  Flow collision: two ENERGY FLOWS colliding (Horus §15 Q3 context;
  `efmh_sandbox/flow_collision/flow_collision_sim_v3.py`, PASS;
  `sphere_impact_sim.py`; `efmh_sandbox/drainforce/drain_v_force_sim.py`).

  The author's correction, governing: the event is NOT two objects colliding
  and NOT matter flows — it is two ENERGY FLOWS going through each object
  colliding. Initial impact always at 90°, fracture always at 45°, even on a
  sideways chip shot. flow_collision v2 (flow-vs-flow) was the wrong
  measurement and is superseded by v3; v2 is EXCLUDED, listed in the index only.

  The sims are numpy float computations. Lean formalizes the discrete
  structure (the 16-angle table, the scale list, the assert thresholds) and
  records the float outputs as RECORDED data with the arithmetic between
  them proved.
-/
import EFMH.Frac

/-- v3: at every one of the 16 incoming angles the impact is 90° and the
    fracture is 45°. The table, as recorded data: 16 rows, all (90, 45). -/
def flowImpactTable : List (Nat × Nat) := List.replicate 16 (90, 45)

/-- 16 incoming angles, 16/16 at 90° impact / 45° fracture. -/
theorem flow_impact_16_of_16 : flowImpactTable.length = 16 ∧
    flowImpactTable.all (fun p => p.1 == 90 && p.2 == 45) = true := by
  constructor <;> decide

/-- The incoming angles are the 16 lattice steps: k × 22.5° for k = 0..15.
    The step count: 16 × 22.5° = 360°. -/
theorem incoming_angles_cover :
    feq (fmul (fq 16 1) (fq 45 2)) (fq 360 1) = true := by decide

/-- sphere_impact: the 90° impact / 45° fracture holds across density ratios
    1.05–2.00 and environment allowance 0–1.0 (RECORDED ranges).
    The ratio span is 0.95 wide; the environment span is 1.0 wide. -/
theorem sphere_ratio_span :
    feq (fsub (fq 200 100) (fq 105 100)) (fq 95 100) = true ∧
    feq (fsub (fq 1 1) (fq 0 1)) (fq 1 1) = true := by
  constructor <;> decide

/-- drain_v_force, Part A: 200 grains, 400 steps, no pairwise pull ever
    computed (the code contains no pull force — a structural fact, flagged in
    the source). Mean radius 0.782 → 0.017 (RECORDED). The assert threshold:
    r1 < 0.40 × r0. The recorded values clear it: 0.017 < 0.3128. -/
theorem drain_clusters : 17 * 10000 < 3128 * 1000 := by decide

/-- drain_v_force, Part B: 64-node ring, 8000 steps. Shape error 0.0497 →
    0.0004 (RECORDED). The assert threshold: err_end < 0.10 × err_pert.
    The recorded values clear it: 0.0004 < 0.00497. -/
theorem bubble_rerounds : 4 * 100000 < 497 * 10000 := by decide

/-- drain_v_force, Part B: the ring never breaks — radii in [1.000, 1.001]
    (RECORDED), inside the assert bounds (0.5, 1.5). -/
theorem ring_intact : 1000 < 1500 ∧ 500 < 1000 := by decide

/-- drain_v_force: the bubble's two fields both live WITHIN the matter of the
    film — −2 (container/drag) as neighbor tension, +2 (driver) as internal
    pressure. Recorded as the sim's stated model, not proved here. -/
def bubbleFields : String := "-2 = neighbor tension in the film; +2 = internal pressure in the film"
