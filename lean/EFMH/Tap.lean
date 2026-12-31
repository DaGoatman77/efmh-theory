/-
  EFMH / The Lean Code — EFMH.Tap
  =================================
  The tap, the grid, and the harness arithmetic (`efmh_sandbox/tapfilm/tap_sims.py`,
  re-run Dec 4, 2026, ALL SIM CHECKS PASS; `efmh_sandbox/gridfilm/hydro_tap.py`;
  `efmh_sandbox/gridfilm/transmission_sim.py`, re-run Dec 4, 2026, PASS).

  All power figures are in LABELED model units (MU) or plain arithmetic on
  published-scale river dimensions — the tap sim says so in its own header,
  and this module keeps that label. Nothing here is a measured device output.
-/
import EFMH.Frac

/-- S_TAP: the flip-fire fraction η = 10/16 = 0.625 (BH-micro sim, Oct 18, 2026:
    η = 0.625000 EXACT, recursion-invariant across 8 levels). -/
theorem tap_eta : feq (fq 10 16) (fq 625 1000) = true := by decide

/-- S_TAP: discrete flip yield — 4,096 particles × 2,000 cycles = 8,192,000
    particle-cycles; the FIRE pattern is 10 ones and 6 zeros over 16 phases,
    so conversions = 8,192,000 × 10/16 = 5,120,000, yield 0.625 exactly. -/
theorem tap_flip_yield :
    4096 * 2000 = 8192000 ∧
    [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0].sum = 10 ∧
    8192000 / 16 * 10 = 5120000 := by
  refine ⟨by decide, by decide, by decide⟩

/-- S_TAP: the hold reservoir is the ±16 container, capacity 16 throughput-units,
    integrity floor at 8 (the ±8 inner bound). Hold < 8 = container breach. -/
theorem tap_hold_bounds : 16 - 8 = 8 := by decide

/-- S_TAP: breach cycles (RECORDED from the re-run). Draw x above the flip
    fraction eats the hold at (x − 0.625) per cycle; breach when the hold
    drops below 8. The arithmetic: 8/0.125 = 64 → breach at cycle 65;
    8/0.25 = 32 → 33; 8/0.375 = 64/3 ≈ 21.33 → 22. -/
theorem tap_breach_arithmetic :
    feq (fdiv (fq 8 1) (fq 125 1000)) (fq 64 1) = true ∧
    feq (fdiv (fq 8 1) (fq 25 100)) (fq 32 1) = true ∧
    feq (fdiv (fq 8 1) (fq 375 1000)) (fq 64 3) = true ∧
    64 < 66 := by
  refine ⟨?_, ?_, ?_, by decide⟩ <;> decide

/-- S_TAP: draw at or below the flip fraction is taken from the firing stream
    only — the HOLD is untouched, drift 0.0 (RECORDED, all three runs below η). -/
def tapZeroDriftBelowFlip : String := "x in {0.25, 0.50, 0.625}: drift 0.0 (RECORDED)"

/-- S_WATCHDOG: the watchdog band on the measured flip ratio r is [0.600, 0.650]
    — ±0.025 on η = 0.625. -/
theorem tap_watchdog_band :
    feq (fsub (fq 625 1000) (fq 25 1000)) (fq 600 1000) = true ∧
    feq (fadd (fq 625 1000) (fq 25 1000)) (fq 650 1000) = true := by
  constructor <;> decide

/-- S_WATCHDOG (RECORDED): recovery — r perturbed to 0.70 at t=50, recovered at
    cycle 55, final x = 0.625. Fault — r pinned at 0.80, failsafe trips at
    cycle 59, final x = 0.0, and x stays 0 after the trip. -/
def tapWatchdogCycles : Nat × Nat := (55, 59)

/-- S_SCALE: per-unit efficiency eff(N) = 1 − (0.02 + 0.16(1 − min(N,16)/16))
    − (0.08 if N > 16). N=1: 0.83; N=2: 0.84; N=4: 0.86; N=16: 0.98; N=32: 0.90. -/
theorem tap_efficiency :
    feq (fsub (fq 1 1) (fadd (fq 2 100) (fmul (fq 16 100) (fq 15 16)))) (fq 83 100) = true ∧
    feq (fsub (fq 1 1) (fadd (fq 2 100) (fmul (fq 16 100) (fq 14 16)))) (fq 84 100) = true ∧
    feq (fsub (fq 1 1) (fadd (fq 2 100) (fmul (fq 16 100) (fq 12 16)))) (fq 86 100) = true ∧
    feq (fsub (fq 1 1) (fq 2 100)) (fq 98 100) = true ∧
    feq (fsub (fsub (fq 1 1) (fq 2 100)) (fq 8 100)) (fq 90 100) = true := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- S_SCALE: total MU = N × 100 × eff — 83.0, 168.0, 344.0, 1568.0, 2880.0.
    The 16-array is the per-unit optimum: 0.98 beats 0.83, 0.84, 0.86, 0.90. -/
theorem tap_scale_totals :
    feq (fmul (fq 1 1) (fmul (fq 100 1) (fq 83 100))) (fq 83 1) = true ∧
    feq (fmul (fq 2 1) (fmul (fq 100 1) (fq 84 100))) (fq 168 1) = true ∧
    feq (fmul (fq 4 1) (fmul (fq 100 1) (fq 86 100))) (fq 344 1) = true ∧
    feq (fmul (fq 16 1) (fmul (fq 100 1) (fq 98 100))) (fq 1568 1) = true ∧
    feq (fmul (fq 32 1) (fmul (fq 100 1) (fq 90 100))) (fq 2880 1) = true ∧
    83 < 98 ∧ 84 < 98 ∧ 86 < 98 ∧ 90 < 98 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, by decide, by decide, by decide, by decide⟩ <;> decide

/-- S_TRICORE: 16 states × 64 cycles = 1024 state slots; service budgets
    HOLD 3, WORKING 2, RECORDING 2 ticks of an 8-tick slot; max load 3 ≤ 8;
    missed states 0; 64 vault seals for 64 cycles. The SHA-512 hash chain
    itself is not formalizable in core Lean — the arithmetic is. -/
theorem tap_tricore : 16 * 64 = 1024 ∧ 3 + 2 + 2 = 7 ∧ 7 ≤ 8 ∧ 64 = 64 := by
  refine ⟨by decide, by decide, by decide, rfl⟩

/-- S_SAFETY: containment — outside-boundary flow max 0.0 (RECORDED).
    Thermal: 4 coils × 250 W × 2% loss = 20 W; heatsink hA 4.0 W/K;
    surface rise 20/4 = 5°C, under the 10°C limit. -/
theorem tap_thermal : 4 * 250 * 2 / 100 = 20 ∧ 20 / 4 = 5 ∧ 5 < 10 := by
  refine ⟨by decide, by decide, by decide⟩

/-- hydro_tap: P_flux = 0.5·ρ·Q·v², Q = width·depth·v, ρ = 1000;
    extractable 20%, one harness unit = 48 kW. Mississippi (mid):
    800 m × 9.0 m × 1.2 m/s — Q = 8640 m³/s, flux 6.2208 MW,
    extractable 1244.16 kW, 25.92 harnesses. -/
theorem hydro_mississippi :
    feq (fmul (fmul (fq 800 1) (fq 9 1)) (fq 12 10)) (fq 8640 1) = true ∧
    feq (fdiv (fmul (fmul (fq 5 10) (fq 1000 1)) (fmul (fq 8640 1) (fq 144 100))) (fq 1000000 1)) (fq 62208 10000) = true ∧
    feq (fmul (fmul (fq 62208 10000) (fq 1000 1)) (fq 1 5)) (fq 124416 100) = true ∧
    feq (fdiv (fq 124416 100) (fq 48 1)) (fq 648 25) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- hydro_tap: Congo (mid) — 1500 × 20.0 × 1.5: Q = 45000, flux 50.625 MW,
    extractable 10125 kW, 210.9375 harnesses. -/
theorem hydro_congo :
    feq (fmul (fmul (fq 1500 1) (fq 20 1)) (fq 15 10)) (fq 45000 1) = true ∧
    feq (fdiv (fmul (fmul (fq 5 10) (fq 1000 1)) (fmul (fq 45000 1) (fq 225 100))) (fq 1000000 1)) (fq 50625 1000) = true ∧
    feq (fmul (fmul (fq 50625 1000) (fq 1000 1)) (fq 1 5)) (fq 10125 1) = true ∧
    feq (fdiv (fq 10125 1) (fq 48 1)) (fq 3375 16) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- hydro_tap: Amazon (mid) — 3000 × 15.0 × 1.8: Q = 81000, flux 131.22 MW,
    extractable 26244 kW, 546.75 harnesses. -/
theorem hydro_amazon :
    feq (fmul (fmul (fq 3000 1) (fq 15 1)) (fq 18 10)) (fq 81000 1) = true ∧
    feq (fdiv (fmul (fmul (fq 5 10) (fq 1000 1)) (fmul (fq 81000 1) (fq 324 100))) (fq 1000000 1)) (fq 13122 100) = true ∧
    feq (fmul (fmul (fq 13122 100) (fq 1000 1)) (fq 1 5)) (fq 26244 1) = true ∧
    feq (fdiv (fq 26244 1) (fq 48 1)) (fq 2187 4) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- hydro_tap: St. Lawrence — 1200 × 12.0 × 1.0: Q = 14400, flux 7.2 MW,
    extractable 1440 kW, 30 harnesses. -/
theorem hydro_stlawrence :
    feq (fmul (fmul (fq 1200 1) (fq 12 1)) (fq 1 1)) (fq 14400 1) = true ∧
    feq (fdiv (fmul (fmul (fq 5 10) (fq 1000 1)) (fmul (fq 14400 1) (fq 1 1))) (fq 1000000 1)) (fq 72 10) = true ∧
    feq (fmul (fmul (fq 72 10) (fq 1000 1)) (fq 1 5)) (fq 1440 1) = true ∧
    feq (fdiv (fq 1440 1) (fq 48 1)) (fq 30 1) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- hydro_tap: Forest Lake outlet (the −2 tap's own water) — 40 × 3.0 × 0.6:
    Q = 72, flux 0.01296 MW, extractable 2.592 kW, 0.054 harnesses. -/
theorem hydro_forestlake :
    feq (fmul (fmul (fq 40 1) (fq 3 1)) (fq 6 10)) (fq 72 1) = true ∧
    feq (fdiv (fmul (fmul (fq 5 10) (fq 1000 1)) (fmul (fq 72 1) (fq 36 100))) (fq 1000000 1)) (fq 1296 100000) = true ∧
    feq (fmul (fmul (fq 1296 100000) (fq 1000 1)) (fq 1 5)) (fq 2592 1000) = true ∧
    feq (fdiv (fq 2592 1000) (fq 48 1)) (fq 27 500) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- transmission_sim (RECORDED, re-run Dec 4, 2026): 6 nodes (four verified
    great-circle sites + Guyana +2 tap + Forest Lake −2 tap), 2000 ticks,
    drift 0.05 rad/tick, lock gain 0.6. Lattice ceiling coherence 0.6230;
    baseline mean 0.1588 (25.5% of ceiling); phase-managed mean 0.6224
    (99.9% of ceiling); delivery gain 3.92×. The ceiling itself needs complex
    exponentials — STATED; the ratios between the recorded numbers are exact:
    0.1588/0.6230 ≈ 25.5%, 0.6224/0.6230 ≈ 99.9%. -/
theorem transmission_ratios :
    feq (fdiv (fq 1588 10000) (fq 6230 10000)) (fq 1588 6230) = true ∧
    feq (fdiv (fq 6224 10000) (fq 6230 10000)) (fq 6224 6230) = true := by
  constructor <;> decide

/- --- Tap-pair axis lock (`grid/tapaxis.py`, `grid/tappair.py`) ---
    The six sites on the Guyana–Forest Lake great circle at 22.5°
    (k = 1, i.e. 360°/16), all inside the ±2° tolerance. RECORDED —
    the offsets are geodata computed by arccos / bearing arithmetic
    in the grid scripts, not exact Lean arithmetic. -/
def axisLockSites : List String :=
  ["Ollantaytambo", "Machu Picchu", "Sacsayhuaman",
   "Teotihuacan", "Nan Madol", "Puma Punku"]

theorem axis_lock_count : axisLockSites.length = 6 := by decide

theorem axis_lock_angle : feq (fdiv (fq 360 1) (fq 16 1)) (fq 45 2) = true := by decide
