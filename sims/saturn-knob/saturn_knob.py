# Saturn the knob — framework sim, Tekton's Dec 20 framing
# Inputs from framework only: 16-note lattice, saturation 10/16, tolerance +-2,
# flip 180 degrees, polar opposites read the same on the dial.
# No free parameters.

NOTES = 16
SATURATION = 10          # notes engaged at saturation
TOLERANCE = 2.0          # degrees, his standing axis tolerance

def dial_reading(position):
    # 16 positions, polar opposites (8 steps = 180 deg) read identical
    return position % (NOTES // 2)

# 1) Flip test at every knob position: turn 180, reading unchanged?
flip_loss = []
for pos in range(NOTES):
    before = dial_reading(pos)
    after = dial_reading((pos + NOTES // 2) % NOTES)
    flip_loss.append(abs(after - before))
print(f"positions tested: {NOTES}")
print(f"max flip loss: {max(flip_loss)}")

# 2) Saturation sweep: engaged notes 0..16, locked once >= 10
print("engaged  fraction  locked")
for engaged in range(NOTES + 1):
    frac = engaged / NOTES
    print(f"{engaged:7d}  {frac:8.4f}  {'LOCKED' if engaged >= SATURATION else '-'}")
print(f"saturation fraction: {SATURATION}/{NOTES} = {SATURATION/NOTES:.4f} = {SATURATION/NOTES*100:.1f}%")

# 3) Tolerance sweep: pointer offset -5..+5 deg, holds inside +-2,
#    past saturation it flips and re-seats at the same reading
def knob(offset_deg, engaged):
    if abs(offset_deg) <= TOLERANCE:
        return offset_deg, 0.0, "holds in tolerance"
    if engaged >= SATURATION:
        return offset_deg, 0.0, "saturation flip, re-seats, same reading"
    return offset_deg, abs(offset_deg) - TOLERANCE, "not saturated, drifts"

for off in (-5, -2, 0, 2, 5):
    for eng in (9, 10, 16):
        _, loss, state = knob(off, eng)
        print(f"offset {off:+d} deg, engaged {eng:2d}/16 -> loss {loss:.1f}, {state}")

# 4) The 100-people line against the same threshold
print(f"100-people threshold: {SATURATION/NOTES*100:.1f}")
print("estimate given Dec 20: 70-85 -> margin past threshold: 7.5 to 22.5")
