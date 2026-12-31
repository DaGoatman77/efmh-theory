"""Drain wavefield manipulation (exploratory EFMH toy model).

A drain is treated as a gravity address on a lattice: the lattice site
toward which the wavefield drains. Manipulation has two controls:

1. Tug perimeter - apply a directional tug at the perimeter of the
   wavefield (pull one side of the boundary).
2. Adjust center - the field center (and with it the drain address)
   shifts in response to the tug, so gravity is re-addressed.

Stdlib only. Run: python3 sims/drain-wavefield/drain_wavefield.py
"""
import math


class DrainWavefield:
    def __init__(self, size=21, center=(10.0, 10.0), strength=1.0):
        self.size = size
        self.center = [float(center[0]), float(center[1])]
        self.strength = strength

    @property
    def drain_address(self):
        """Lattice address (nearest site) the field currently drains to."""
        return (round(self.center[0]), round(self.center[1]))

    def amplitude(self, x, y):
        """Wave amplitude at a lattice site: rings draining to the center."""
        dx = x - self.center[0]
        dy = y - self.center[1]
        r = math.hypot(dx, dy)
        return self.strength * math.exp(-r / 6.0) * math.cos(r)

    def field_energy(self):
        return sum(
            self.amplitude(x, y) ** 2
            for x in range(self.size)
            for y in range(self.size)
        )

    def tug_perimeter(self, direction, strength=1.0):
        """Tug the perimeter in `direction` (radians); return tug vector.

        Perimeter sites on the side facing the tug pull hardest
        (cosine weighting), so the net tug points along `direction`.
        """
        tx = ty = 0.0
        mid = (self.size - 1) / 2.0
        for i in range(self.size):
            for x, y in ((i, 0), (i, self.size - 1), (0, i), (self.size - 1, i)):
                ang = math.atan2(y - mid, x - mid)
                w = max(0.0, math.cos(ang - direction)) ** 2
                tx += w * math.cos(direction)
                ty += w * math.sin(direction)
        n = math.hypot(tx, ty) or 1.0
        return (strength * tx / n, strength * ty / n)

    def adjust_center(self, tug, gain=0.35):
        """Shift the center (re-addressing the drain) along the tug."""
        old = tuple(self.center)
        lim = self.size - 1.0
        self.center[0] = min(lim, max(0.0, self.center[0] + gain * tug[0]))
        self.center[1] = min(lim, max(0.0, self.center[1] + gain * tug[1]))
        return old, tuple(self.center)


def main():
    field = DrainWavefield()
    print("Drain wavefield manipulation")
    print(f"start center={tuple(field.center)} drain_address={field.drain_address}")
    steps = [("east", 0.0, 2.0), ("north-east", math.pi / 4, 2.0), ("north", math.pi / 2, 1.0)]
    for name, direction, strength in steps:
        tug = field.tug_perimeter(direction, strength)
        old, new = field.adjust_center(tug)
        print(
            f"tug perimeter {name:10s} tug=({tug[0]:+.2f},{tug[1]:+.2f}) "
            f"center {old} -> ({new[0]:.2f},{new[1]:.2f}) "
            f"drain_address={field.drain_address} energy={field.field_energy():.3f}"
        )
    assert field.center[0] > 10.0, "center should shift east under eastward tugs"
    assert field.center[1] > 10.0, "center should shift north under northward tugs"
    assert field.drain_address != (10, 10), "drain address should be re-addressed"
    print("OK: perimeter tug re-addressed the drain; center adjusted.")


if __name__ == "__main__":
    main()
