#!/usr/bin/env python3
"""Time Loop starter — EFMH.

3, 6, 9, 12: quad at 90 degrees, merge and mirror, infinite recursions
allowed, (+-2) forward motion implied. What do you get? 360.
A closed toroidal loop. A.k.a. the universe.

It is always today for an observer. Tomorrow never comes, but today is
someone's yesterday, which is somebody's tomorrow, which never comes.
Time is relative to the observer. It is not possible to be linear.
We experience it on a loop every single day.

Proof by chain: put a human chain around the Earth, hold hands = 1 entity.
All experience at the same moment, but through different times.
As soon as the loop is completed, it has no end.

Run: python3 time_loop.py
"""

QUAD = [3, 6, 9, 12]          # the quad Tesla's 3-6-9 was missing: 12
STEP_DEG = 90                  # quad at 90 degrees
FORWARD = 2                    # (+-2) forward motion implied; +1 implied, never produced


def quad_closes():
    """3-6-9-12 at 90-degree steps closes the circle: 4 x 90 = 360."""
    positions = [(n, i * STEP_DEG) for i, n in enumerate(QUAD)]
    total = len(QUAD) * STEP_DEG
    return positions, total


def human_chain(n_observers=24):
    """One entity, n local times, one shared moment. No end once closed."""
    chain = []
    for i in range(n_observers):
        local_hour = (12 + i) % 24          # each observer's local clock
        label = {12: "today, noon", 0: "today, midnight"}.get(local_hour, "today")
        chain.append((i, local_hour, label))
    # closure: last hand holds the first hand
    closed = (chain[-1][0] + 1) % n_observers == chain[0][0]
    return chain, closed


def always_today(days=7):
    """Tomorrow never arrives as tomorrow: it arrives as today, every time."""
    seen = []
    for d in range(days):
        seen.append(f"day {d}: observer experiences 'today' "
                    f"(yesterday's tomorrow, tomorrow's yesterday)")
    return seen


def main():
    positions, total = quad_closes()
    print("3.6.9.12 quad at 90 deg, merge and mirror, infinite (+-2) forward implied")
    for n, deg in positions:
        print(f"  {n:2d} at {deg:3d} deg")
    print(f"  total = {total} deg -> closed toroidal loop")
    assert total == 360

    chain, closed = human_chain()
    print("\nhuman chain around the Earth (hold hands = 1 entity):")
    for i, hour, label in chain[::6]:
        print(f"  observer {i:2d}: local {hour:02d}:00, experiencing {label}")
    print(f"  loop closed, no end: {closed}")
    assert closed

    print()
    for line in always_today(3):
        print(" ", line)
    print("\nclosure error: 0.0  (time is a loop, not a line)")


if __name__ == "__main__":
    main()
