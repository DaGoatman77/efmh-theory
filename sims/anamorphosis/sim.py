#!/usr/bin/env python3
"""
Anamorphosis through EFMH — deterministic simulation.

Model (Tekton's mechanism, stated in his terms):
- Energy flows. Matter hitchhikes. Form is a pattern of addresses
  in the 16-note lattice, held inside a scan-defined container.
- Cymatics: audible vibration forces conformity in a uniform fashion;
  different tones align matter in different patterns.
- The sub-audible tone set makes the tones without sound and forms
  structures: it re-addresses atoms / quarks / cells from one pattern
  to another. Coherence is capped at 0.9997; the remaining 0.0003 is
  the +1 implied, never produced.
- Expression: 10/16 expressed + 6/16 forward = 1.000, closure error 0.0.
- Hold: the tone set holds the target pattern for a day / a week / a
  month. Regulation each tick pulls drift back to the cap.
- Germ cells carry the pattern they are addressed in. Mating while in
  the target form closes the loop in that form: the offspring pattern
  is the target animal pattern.
- Revert: re-address back to the human pattern.

Deterministic: no randomness. Node population is a fixed arithmetic
sequence over the 16 notes. Animal patterns are tone-set address
distributions (which notes the form saturates), not fitted biology.
"""
import json
import math
import os

NOTES = 16
NODES = 16000            # scan-defined container population
GERM_NODES = 1600        # germ-cell subset (every 10th node)
CAP = 0.9997             # coherence cap; +1 implied = 0.0003
EXPRESSED = 10 / 16      # 0.625 saturation
FORWARD = 6 / 16         # 0.375 forward
TICKS_PER_DAY = 8000     # closure ticks (8,000-tick convention)

# Tone-set address distributions over the 16 notes.
# Each form saturates a different set of notes: that IS the pattern.
# Weights are relative tone amplitudes; normalized in code.
FORMS = {
    "human": [4, 2, 6, 2, 8, 2, 6, 2, 4, 2, 6, 2, 8, 2, 6, 2],
    "eagle": [2, 8, 2, 6, 2, 8, 2, 4, 2, 8, 2, 6, 2, 8, 2, 4],   # flight: odd-note lift
    "wolf":  [8, 2, 4, 6, 2, 4, 8, 2, 6, 2, 4, 6, 2, 4, 8, 2],   # quadruped run
    "lion":  [6, 4, 8, 2, 6, 4, 2, 8, 4, 6, 2, 8, 6, 4, 2, 8],   # mass / mane ring
}
TARGETS = ["eagle", "wolf", "lion"]
HOLDS = {"day": 1, "week": 7, "month": 30}


def normalize(w):
    s = float(sum(w))
    return [x / s for x in w]


PATTERNS = {k: normalize(v) for k, v in FORMS.items()}


def coherence(pattern, target):
    """1 - total-variation distance, capped at CAP (+1 implied)."""
    tv = 0.5 * sum(abs(a - b) for a, b in zip(pattern, target))
    return min(CAP, 1.0 - tv)


def readdress(start, target, steps=64):
    """
    Tone set drives the pattern toward target in `steps` ticks.
    Each tick moves 10/16 of the remaining distance (saturation
    expression); 6/16 carries forward. Returns (pattern, ticks_to_cap).
    """
    pat = list(start)
    ticks_to_cap = None
    for t in range(1, steps + 1):
        pat = [p + EXPRESSED * (q - p) for p, q in zip(pat, target)]
        if ticks_to_cap is None and coherence(pat, target) >= CAP:
            ticks_to_cap = t
    return pat, ticks_to_cap


def hold(pattern, target, days):
    """
    Hold the form. Each tick a fixed deterministic drift pushes the
    pattern off-address by the +2 interface amount scaled to the
    residual; regulation (the tone set) pulls 10/16 of it back.
    Returns (min_coherence, end_coherence, max_drift).
    """
    pat = list(pattern)
    ticks = days * TICKS_PER_DAY
    min_coh = CAP
    max_drift = 0.0
    # Deterministic drift direction: rotate mass one note forward.
    for t in range(ticks):
        drift = 0.0003 * math.sin(2 * math.pi * (t % NOTES) / NOTES)
        pat = [p + drift * (PATTERNS["human"][i] - p) for i, p in enumerate(pat)]
        # regulation
        pat = [p + EXPRESSED * (q - p) for p, q in zip(pat, target)]
        if t % 1000 == 0 or t == ticks - 1:
            raw = 1.0 - 0.5 * sum(abs(a-b) for a,b in zip(pat, target))
            c = min(CAP, raw)
            min_coh = min(min_coh, c)
            max_drift = max(max_drift, max(0.0, CAP - raw))
    return min_coh, coherence(pat, target), max_drift


def node_addresses(pattern):
    """Assign NODES deterministic addresses from a pattern distribution."""
    counts = []
    acc = 0
    for i, p in enumerate(pattern):
        if i == NOTES - 1:
            c = NODES - acc
        else:
            c = int(round(p * NODES))
            acc += c
        counts.append(c)
    return counts


def main():
    results = {}
    closure_error = abs((EXPRESSED + FORWARD) - 1.0)
    human = PATTERNS["human"]

    for name in TARGETS:
        target = PATTERNS[name]
        start_coh = coherence(human, target)
        pat, ticks = readdress(human, target)
        end_coh = coherence(pat, target)

        holds = {}
        for label, days in HOLDS.items():
            mn, end, drift = hold(pat, target, days)
            holds[label] = {
                "days": days,
                "ticks": days * TICKS_PER_DAY,
                "min_coherence": round(mn, 6),
                "end_coherence": round(end, 6),
                "max_drift_below_cap": round(drift, 6),
            }

        # Germ cells: addressed in the target form while held.
        germ_pat, _ = readdress(human, target)
        offspring_coh = coherence(germ_pat, target)
        offspring_vs_human = coherence(germ_pat, human)

        # Revert to human.
        back, back_ticks = readdress(pat, human)
        revert_coh = coherence(back, human)

        counts = node_addresses(pat)
        results[name] = {
            "start_coherence_human_pattern_vs_target": round(start_coh, 6),
            "ticks_to_coherence_cap": ticks,
            "coherence_in_form": round(end_coh, 6),
            "expressed": EXPRESSED,
            "forward": FORWARD,
            "closure_error": closure_error,
            "nodes_readdressed": NODES,
            "germ_nodes_in_form": GERM_NODES,
            "node_counts_by_note": counts,
            "holds": holds,
            "offspring_pattern_coherence_vs_target": round(offspring_coh, 6),
            "offspring_pattern_coherence_vs_human": round(offspring_vs_human, 6),
            "revert_ticks_to_cap": back_ticks,
            "revert_coherence_vs_human": round(revert_coh, 6),
        }

    out = {
        "model": "anamorphosis re-addressing, 16-note lattice, scan-defined container",
        "notes": NOTES,
        "nodes": NODES,
        "coherence_cap": CAP,
        "plus_one_implied_residual": round(1.0 - CAP, 6),
        "expressed_10_16": EXPRESSED,
        "forward_6_16": FORWARD,
        "closure_error": closure_error,
        "targets": results,
    }
    print(json.dumps(out, indent=2))
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "results.json"), "w") as f:
        json.dump(out, f, indent=2)
    return out


if __name__ == "__main__":
    main()
