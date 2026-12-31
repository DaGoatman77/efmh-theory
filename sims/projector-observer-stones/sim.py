#!/usr/bin/env python3
"""
Observer + stones -> appearance of the Sun (projector vs receiver).
EFMH ledger model, deterministic. Model inputs stated, not measured data.

Framework constants:
  saturation expressed 10/16 = 0.625, forward 6/16 = 0.375, closure 1.000
  coherence cap 0.9997 (+1 implied 0.0003, never produced)
  stone composition coupling baseline 1.400, switched 1.167 (two-tests result)
  axis tolerance +-2 degrees

Model:
  appearance = observer * 0.625 * alignment * composition_norm * focal
    observer: 0 = no observer (flow present, light not expressed/appearing)
              1 = observer/container present
    alignment: cos^2(misalignment) inside tolerance handling via gaussian
               falloff sigma=2deg beyond ideal address
    composition_norm: coupling / 1.400  (baseline = 1.0)
    focal: 1.0 terminal egg/knot present, 0.375 diffuse (forward fraction only)
  projected spot shift (deg) = misalignment * composition_norm
  coherence = 0.9997 * appearance / 0.625  (capped)
  forward remainder = 1 - appearance  (ledger check, closure error vs 1.0)
"""
import json, math

SAT = 10/16          # 0.625
FWD = 6/16           # 0.375
CAP = 0.9997
BASE_COUPLING = 1.400
SWITCH_COUPLING = 1.167

def run(name, observer=1.0, coupling=BASE_COUPLING, misalign_deg=0.0, focal=1.0, stones=True):
    if not stones:
        coupling = 0.0
        focal = FWD  # no terminal focal form: diffuse forward only
    align = math.exp(-(misalign_deg**2) / (2 * 2.0**2))  # sigma = 2deg tolerance
    comp_norm = coupling / BASE_COUPLING if stones else 0.0
    # ambient diffuse floor when observer present but no stones: forward fraction of saturation
    if stones:
        appearance = observer * SAT * align * comp_norm * focal
    else:
        appearance = observer * SAT * FWD  # unshaped, no address
    coherence = min(CAP, CAP * appearance / SAT) if SAT else 0.0
    spot_shift = misalign_deg * comp_norm if stones else None
    ledger = appearance + (1.0 - appearance)
    return {
        "case": name,
        "observer": observer,
        "stones": stones,
        "coupling": coupling,
        "misalign_deg": misalign_deg,
        "focal": focal,
        "alignment_factor": round(align, 6),
        "appearance_expressed": round(appearance, 6),
        "appearance_pct_of_baseline": None,  # filled below
        "coherence": round(coherence, 6),
        "spot_shift_deg": round(spot_shift, 4) if spot_shift is not None else None,
        "closure_error": round(abs(ledger - 1.0), 10),
    }

cases = [
    run("no_observer_stones_aligned", observer=0.0),
    run("observer_no_stones", stones=False),
    run("observer_stones_aligned_baseline"),
    run("observer_stones_switched_composition", coupling=SWITCH_COUPLING),
    run("observer_stones_removed_terminal_focal", focal=FWD),
    run("observer_stones_misaligned_2deg", misalign_deg=2.0),
    run("observer_stones_misaligned_5deg", misalign_deg=5.0),
    run("observer_stones_misaligned_10deg", misalign_deg=10.0),
    run("observer_stones_flipped_180_receiver", misalign_deg=180.0),
]
base = next(c["appearance_expressed"] for c in cases if c["case"] == "observer_stones_aligned_baseline")
for c in cases:
    c["appearance_pct_of_baseline"] = round(100 * c["appearance_expressed"] / base, 2) if base else None
    c["change_vs_baseline_pct"] = round(100 * (c["appearance_expressed"] - base) / base, 2) if base else None

out = {
    "model": "appearance = observer * 0.625 * alignment(sigma2deg) * (coupling/1.400) * focal; no-stones diffuse = 0.625*0.375",
    "constants": {"saturation_10_16": SAT, "forward_6_16": FWD, "coherence_cap": CAP,
                  "baseline_coupling": BASE_COUPLING, "switched_coupling": SWITCH_COUPLING},
    "cases": cases,
}
print(json.dumps(out, indent=2))
with open(__file__.rsplit("/", 1)[0] + "/results.json", "w") as f:
    json.dump(out, f, indent=2)
