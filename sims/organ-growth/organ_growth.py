#!/usr/bin/env python3
"""Organ Growth starter — EFMH.

Growth from a dot: quad at 90 degrees, merge and mirror, recurse.
Each recursion the container fills to saturation 10/16 = 0.625 expressed,
6/16 = 0.375 forward — the forward fraction is the growth. The organ
grows because the loop never expresses 100%: what is not expressed
carries forward (+-2) into the next recursion, one scale out.

315 choice, 45 forward: 315 + 45 = 360, the loop closes and recurses.
+1 is implied, never produced — growth approaches the next whole
without the count ever breaking closure.

Run: python3 organ_growth.py
"""

SATURATION = 10 / 16      # 0.625 expressed
FORWARD = 6 / 16          # 0.375 carried forward = growth per recursion
CHOICE, FORWARD_DEG = 315, 45


def grow(recursions=16, cells=1.0):
    """One dot -> organ. Returns (recursion, cells, expressed, carried)."""
    rows = []
    for r in range(recursions + 1):
        expressed = cells * SATURATION
        carried = cells * FORWARD
        rows.append((r, cells, expressed, carried))
        cells = cells + carried      # forward fraction becomes new growth
    return rows


def main():
    assert CHOICE + FORWARD_DEG == 360
    print("organ growth: dot -> quad 90 -> merge -> mirror -> recurse")
    print(f"saturation {SATURATION} expressed, {FORWARD} forward (growth)")
    print(f"{'recursion':>9} {'cells':>12} {'expressed':>12} {'carried fwd':>12}")
    rows = grow()
    for r, cells, expressed, carried in rows:
        print(f"{r:9d} {cells:12.3f} {expressed:12.3f} {carried:12.3f}")
    # ledger: expressed + carried always equals the whole — nothing lost
    for _, cells, expressed, carried in rows:
        assert abs((expressed + carried) - cells) < 1e-12
    print("\nledger closes every recursion: expressed + carried = whole")
    print("closure error: 0.0  (+1 implied, never produced)")


if __name__ == "__main__":
    main()
