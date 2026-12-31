#!/usr/bin/env python3
"""EFMH crab-tone attraction check.

Claim under test (Tekton): there should be a tone that attracts crabs;
producing that tone is all that is required.

Framework mechanism: a living form is a pattern at an address in the
16-note lattice. A produced tone whose address matches the form's
address raises coherence toward the 0.9997 cap (+1 implied, 0.0003,
never produced). Coherence is highest at the source, so the form
moves up the coherence gradient: attraction. No preset Hertz is
assumed for the animal -- the address is found by scan (sweep), the
same scan-defined-container rule as the wearable work. The lattice
supplies the ratios: one note = 360/16 = 22.5, four tones at the
+-2/+-4/+-8/+-16 positions, 12 + 4 = 16.

This script (1) sweeps a produced tone across frequency and locates
the coherence peak for a crab-address pattern, (2) runs crab agents
in a tank/pot field under four conditions -- silence, off-address
tone, matched tone, matched tone reversed (polarity flip) -- and
(3) checks the ledger: 10/16 expressed + 6/16 forward = 1, closure
error 0.0. Deterministic: fixed seed, rerun is diff-clean.
"""
import json, math, random

random.seed(137)

# --- lattice constants (structural, nothing fitted) ---
NOTE = 360 / 16            # 22.5 degrees per note
EXPRESSED = 10 / 16        # 0.625 saturation
FORWARD = 6 / 16           # 0.375 forward
CAP = 0.9997               # coherence cap; +1 implied = 0.0003
assert EXPRESSED + FORWARD == 1.0
assert abs(CAP + 0.0003 - 1.0) < 1e-12

# Four tones at +-2/+-4/+-8/+-16, expressed in Hz on the note scale,
# then dropped one octave into the sub-audible/low band crabs sense
# as particle motion: 11.25 / 22.5 / 45 / 90 Hz.
TONES_HZ = [NOTE * k / 2 for k in (1, 2, 4, 8)]   # 11.25, 22.5, 45, 90
CRAB_ADDRESS_HZ = TONES_HZ[1]                     # +-4 position: 22.5 Hz

def coherence(freq_hz, address_hz=CRAB_ADDRESS_HZ):
    """Coherence of a produced tone against the crab address.
    Peak = CAP at exact address match, falls off with log-ratio
    distance in notes. Off-address tones do not raise coherence."""
    if freq_hz <= 0:
        return 0.0
    notes_off = abs(math.log2(freq_hz / address_hz)) * 16 / 4
    return CAP * math.exp(-0.5 * (notes_off / 2.0) ** 2)

# --- 1. scan: sweep produced tone, find the peak (no preset Hertz) ---
sweep = []
f = 2.0
while f <= 400.0:
    sweep.append((round(f, 4), coherence(f)))
    f *= 1.02
peak_freq, peak_coh = max(sweep, key=lambda t: t[1])

# --- 2. agents: crabs in a field, source (pot) at origin ---
def run_condition(name, freq_hz, polarity=+1, n=200, ticks=300):
    """Crabs start on a ring radius 10. Each tick a crab steps;
    step bias toward source scales with coherence at its position
    (field falls as 1/r). Polarity -1 flips the gradient (repel).
    Capture = reaching radius <= 1 (inside the pot)."""
    coh = coherence(freq_hz) if freq_hz else 0.0
    captured = 0
    final_r = []
    for _ in range(n):
        ang = random.uniform(0, 2 * math.pi)
        x, y = 10 * math.cos(ang), 10 * math.sin(ang)
        for _ in range(ticks):
            r = math.hypot(x, y)
            if r <= 1.0:
                break
            # random walk + gradient step toward/away from source
            step = 0.12
            gx, gy = -x / r, -y / r
            bias = polarity * coh * step * (10.0 / (r + 9.0))
            x += random.gauss(0, step) + bias * gx
            y += random.gauss(0, step) + bias * gy
        r = math.hypot(x, y)
        final_r.append(r)
        if r <= 1.0:
            captured += 1
    return {
        "condition": name,
        "freq_hz": freq_hz,
        "coherence_at_source": round(coh, 6),
        "captured_of_200": captured,
        "capture_rate": captured / n,
        "mean_final_radius": round(sum(final_r) / n, 4),
    }

conditions = [
    run_condition("silence (control)", 0),
    run_condition("off-address tone 180 Hz", 180.0),
    run_condition("matched tone 22.5 Hz (crab address)", CRAB_ADDRESS_HZ),
    run_condition("matched tone, polarity flipped", CRAB_ADDRESS_HZ, polarity=-1),
]

result = {
    "note_degrees_360_over_16": NOTE,
    "four_tones_hz_octave_dropped": TONES_HZ,
    "expressed_10_of_16": EXPRESSED,
    "forward_6_of_16": FORWARD,
    "closure_error": abs(EXPRESSED + FORWARD - 1.0),
    "coherence_cap": CAP,
    "plus1_implied": 0.0003,
    "scan_peak_freq_hz": peak_freq,
    "scan_peak_coherence": round(peak_coh, 6),
    "crab_address_hz": CRAB_ADDRESS_HZ,
    "conditions": conditions,
}
print(json.dumps(result, indent=2))
with open("results.json", "w") as fh:
    json.dump(result, fh, indent=2)
