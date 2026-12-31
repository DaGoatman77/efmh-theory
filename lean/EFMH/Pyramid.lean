/-
  EFMH / The Lean Code — EFMH.Pyramid
  =====================================
  Great Pyramid coherence (`efmh_sandbox/pyramidfilm/pyramid_coherence_sim.py`,
  seed 20261118; results in `pyramid_coherence_sim_results.json`).

  THE VERDICT, stated first because it is the point: the exact-100% coherence
  claim FAILS as written. 10 of 14 checks are EXACT; 3 are NEAR; 1 is PARTIAL
  (1 of 4 shafts at 45°). coherence_exact = 10/14 ≈ 0.714, coherence_scored
  ≈ 0.904. The lattice-internal invariants PASS exactly (R₈² = id, closure
  315 + 45 = 360, gap 0, energy_err = 0.0). The correct form, per the
  abandoned-runs record, is the ±2-container wording — not exact 100%.
  This module proves the count and the scores, and does NOT claim 100%.
-/
import EFMH.Frac

/-- The 14 checks, as (name, score in hundredths, status). From the results file. -/
def pyramidChecks : List (String × Nat × String) :=
  [("quad base: 4 sides", 100, "EXACT"),
   ("8 faces: concave 4 -> 8", 100, "EXACT"),
   ("16 steps: 360/16", 100, "EXACT"),
   ("closure 315+45", 100, "EXACT"),
   ("diamond tetrahedral angle", 100, "EXACT"),
   ("diamond cubic frame", 100, "EXACT"),
   ("Grand Gallery corbel courses + floor", 100, "EXACT"),
   ("Grand Gallery slots per side", 100, "EXACT"),
   ("Grand Gallery angle vs 1:2", 80, "NEAR"),
   ("height/base vs flip 0.625", 80, "NEAR"),
   ("shafts at 45 deg", 25, "PARTIAL"),
   ("loop closure height 280.11 vs 280 cubits", 100, "EXACT"),
   ("face slope 51.854 vs 51.8428 deg", 100, "EXACT"),
   ("perimeter/height 6.30 vs 6.2857", 80, "NEAR")]

/-- 14 checks. -/
theorem pyramid_check_count : pyramidChecks.length = 14 := by decide

/-- 10 EXACT, 3 NEAR, 1 PARTIAL. -/
theorem pyramid_status_counts :
    (pyramidChecks.filter fun c => c.2.2 == "EXACT").length = 10 ∧
    (pyramidChecks.filter fun c => c.2.2 == "NEAR").length = 3 ∧
    (pyramidChecks.filter fun c => c.2.2 == "PARTIAL").length = 1 := by
  refine ⟨by decide, by decide, by decide⟩

/-- The scores sum to 12.65 (in hundredths: 10×100 + 3×80 + 25 = 1265). -/
theorem pyramid_score_sum :
    (pyramidChecks.map fun c => c.2.1).sum = 1265 := by decide

/-- coherence_exact = 10/14 = 5/7 ≈ 0.714 — NOT 1.0. The exact-100% claim
    FAILS as written. -/
theorem pyramid_exact_coherence :
    feq (fq 10 14) (fq 5 7) = true ∧ 10 ≠ 14 := by
  constructor <;> decide

/-- coherence_scored = 12.65/14 = 253/280 ≈ 0.9036. -/
theorem pyramid_scored_coherence :
    feq (fdiv (fq 1265 100) (fq 14 1)) (fq 253 280) = true := by decide

/-- Lattice-internal invariants PASS exactly: R₈² = id (proved in EFMH.Lattice),
    closure 315 + 45 = 360, gap 0, energy_err 0.0 (RECORDED). -/
theorem pyramid_lattice_ok : 315 + 45 = 360 := by decide

/-- Grand Gallery: 8 states (floor 0 + 7 corbel courses) mirrored to 16. -/
theorem pyramid_gallery_states : 7 + 1 = 8 ∧ 8 * 2 = 16 := by
  constructor <;> decide

/-- Slots: 27 per side, 54 total. -/
theorem pyramid_slots : 2 * 27 = 54 := by decide

/-- Shafts: 1 of 4 at 45° (KC south 45d00' exact; KC north 32.6, QC south 39.6,
    QC north 39.1). 1/4 = 0.25. -/
theorem pyramid_shafts : feq (fq 1 4) (fq 25 100) = true := by decide

/-- Height/base: 146.6/230.33 = 14660/23033 ≈ 0.636478 vs the flip 0.625 — NEAR,
    +1.84%, not exact. The ratio as an exact fraction. -/
theorem pyramid_height_base :
    feq (fdiv (fq 1466 10) (fq 23033 100)) (fq 14660 23033) = true := by decide

/-- Loop closure height: 280.11 vs 280 cubits — the difference is 0.11/280
    = 11/28000 ≈ 0.039%. -/
theorem pyramid_loop_height :
    feq (fdiv (fq 11 100) (fq 280 1)) (fq 11 28000) = true := by decide

/-- Face slope: 51.854 vs 51.8428 — the difference is 0.0112°. -/
theorem pyramid_face_slope :
    feq (fsub (fq 51854 1000) (fq 518428 10000)) (fq 112 10000) = true := by decide

/-- Perimeter/height: 6.30 vs 6.2857 — the difference is 0.0143. -/
theorem pyramid_perimeter_height :
    feq (fsub (fq 63 10) (fq 62857 10000)) (fq 143 10000) = true := by decide

/-- Diamond tetrahedral angle acos(−1/3) = 109.4712206…° vs 109.5 quoted, and
    Grand Gallery angle atan(0.5) = 26.565051…° vs measured 26.2833° (26d17′)
    — STATED (need acos/atan). Tan measured 0.4937 vs 0.5 (RECORDED). -/
def pyramidTrig : String := "tetra 109.4712206…°, gallery atan(0.5) = 26.565051…° — STATED (need acos/atan)"
