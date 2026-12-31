/-
  EFMH / The Lean Code — EFMH.Drain
  ==================================
  Drain addressing: the 10,000,000-address bench and the scale arithmetic
  (Horus §8, H68–H70, §15 Q5–Q7).

  Sources: `efmh_sandbox/drainbench/drain_bench.py` (seed 20261108,
  results in `results.json`); Horus §8, §15 Q5–Q7.

  The recorded `results.json` shows P1 `allpeople_29` / `allpeople_64` as FAIL —
  that is the run's own typo in its `want` values (8.8e27 / 1.94e28; septillion
  is 1e24, not 1e27). The script was corrected and the arithmetic re-checked
  exactly here: the numbers reproduce exactly; the FAIL flags are the typo,
  not the arithmetic.
-/
import EFMH.Frac

/-- H69: 16 drain addresses per unit of matter. Frequency is the address key,
    amplitude is through, phase is around. -/
def drainAddressesPerUnit : Nat := 16

/-- P2 drain monitor: N = 10,000,000 addresses, every address exactly once,
    625,000 per state (16 states). -/
theorem drain_per_state : 10000000 / 16 = 625000 ∧ 625000 * 16 = 10000000 := by
  constructor <;> decide

/-- P2: gap 0. STATED as recorded data — 10,000,000 cases are too many for
    `decide`, and the bench run is the evidence. The arithmetic around it
    (625,000 × 16 = 10,000,000) is proved above. -/
def drainGapRecorded : Nat := 0

theorem drain_gap_zero : drainGapRecorded = 0 := rfl

/-- P3 timed hold: 120 checks over 120.00 s, all 10,000,000 held, none lost. -/
def drainHoldChecks : Nat := 120

/-- P4 legacy control: random addressing, no architecture — 6,320,037 unique of
    10,000,000, gap 3,679,963. The two parts sum to the whole. -/
theorem legacy_control_split : 6320037 + 3679963 = 10000000 := by decide

/-- Horus §14.1 prediction 5 / §15 Q7: the infall-rate difference — legacy
    63.20037% unique vs architecture 100%: 36.79963%. -/
theorem infall_difference :
    feq (fmul (fq 3679963 10000000) (fq 100 1)) (fq 3679963 100000) = true := by
  decide

/-- Q5 cross-platform persistence: three independent implementations, N = 1,000,000
    each — per-state counts identical 62,500 × 16, gap 0, R₈² = id, closure 360. -/
theorem cross_platform_per_state : 1000000 / 16 = 62500 ∧ 62500 * 16 = 1000000 := by
  constructor <;> decide

/-- H70: 1 person — 37 trillion cells; ×29 = 1,073,000,000,000,000;
    ×64 = 2,368,000,000,000,000. Exact integers. -/
theorem scale_one_person :
    37 * 10 ^ 12 * 29 = 1073000000000000 ∧
    37 * 10 ^ 12 * 64 = 2368000000000000 := by
  constructor <;> decide

/-- H70: 100 people — 3.7 quadrillion cells; ×29 = 107,300,000,000,000,000;
    ×64 = 236,800,000,000,000,000. -/
theorem scale_hundred_people :
    37 * 10 ^ 14 * 29 = 107300000000000000 ∧
    37 * 10 ^ 14 * 64 = 236800000000000000 := by
  constructor <;> decide

/-- H70: all people (~8.2 billion) — 303.4 sextillion cells;
    ×29 = 8,798,600,000,000,000,000,000,000 (8.7986e24);
    ×64 = 19,417,600,000,000,000,000,000,000 (1.94176e25). -/
theorem scale_all_people :
    8200000000 * 37000000000000 * 29 = 8798600000000000000000000 ∧
    8200000000 * 37000000000000 * 64 = 19417600000000000000000000 := by
  constructor <;> decide

/-- Q6: the addressing rule (address mod 16) is scale-free — uniform at
    N = 16, 1,600, and 1,000,000. Each divides evenly by 16. -/
theorem scale_free_rule :
    16 % 16 = 0 ∧ 1600 % 16 = 0 ∧ 1000000 % 16 = 0 := ⟨rfl, rfl, rfl⟩

/- --- Drain-address lock (`drainfilm/sim.py`) ---
    One drain at a fixed address; the inflow splits into exactly three
    channels — sink (absorbed at the drain, ends there), through (passes
    the drain address onward), around (bypass). Framework mapping
    (Horus H69): frequency = the address key, amplitude = through,
    phase = around. -/
def drainInflow (sink through around : Nat) : Nat := sink + through + around

theorem drain_inflow_sum (s t a : Nat) :
    drainInflow s t a = s + t + a := rfl

def drainChannelMap : List (String × String) :=
  [("frequency", "address key"), ("amplitude", "through"), ("phase", "around")]

theorem drain_channel_count : drainChannelMap.length = 3 := by decide
