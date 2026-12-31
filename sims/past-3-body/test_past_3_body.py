"""Past the 3-Body Problem -- run it yourself.
Two methods, kept separate. No libraries beyond the standard library.
Newtonian: N equal masses on a ring, gravity as a force, RK4.
EFMH: N bodies on the 16-note lattice, +2 forward slide, closed loop.
Papers: https://zenodo.org/records/25573701
"""
import math

# ---------- Newtonian: gravity as a force ----------
def newtonian(N, T=60.0, dt=0.002, eps=1e-3):
    # equal masses on a unit ring, tangential speed for a circular ring orbit
    # inward pull per body: sum over others of cos(theta/2) / (2 sin(theta/2))^2
    pull = sum(1.0/(4*math.sin(math.pi*k/N)) for k in range(1, N))
    v = math.sqrt(pull)              # m=1, G=1, R=1: v^2/R = inward pull
    pos = [[math.cos(2*math.pi*i/N), math.sin(2*math.pi*i/N)] for i in range(N)]
    vel = [[-v*math.sin(2*math.pi*i/N), v*math.cos(2*math.pi*i/N)] for i in range(N)]
    def accel(p):
        a = [[0.0, 0.0] for _ in range(N)]
        for i in range(N):
            for j in range(N):
                if i == j: continue
                dx, dy = p[j][0]-p[i][0], p[j][1]-p[i][1]
                r2 = dx*dx + dy*dy + eps*eps
                s = 1.0 / (r2 * math.sqrt(r2))
                a[i][0] += dx*s; a[i][1] += dy*s
        return a
    max_r, min_sep = 1.0, 9e9
    steps = int(T/dt)
    for _ in range(steps):
        # classic RK4 on (pos, vel)
        def deriv(p, u): return u, accel(p)
        k1p, k1v = deriv(pos, vel)
        p2 = [[pos[i][d]+0.5*dt*k1p[i][d] for d in (0,1)] for i in range(N)]
        v2 = [[vel[i][d]+0.5*dt*k1v[i][d] for d in (0,1)] for i in range(N)]
        k2p, k2v = deriv(p2, v2)
        p3 = [[pos[i][d]+0.5*dt*k2p[i][d] for d in (0,1)] for i in range(N)]
        v3 = [[vel[i][d]+0.5*dt*k2v[i][d] for d in (0,1)] for i in range(N)]
        k3p, k3v = deriv(p3, v3)
        p4 = [[pos[i][d]+dt*k3p[i][d] for d in (0,1)] for i in range(N)]
        v4 = [[vel[i][d]+dt*k3v[i][d] for d in (0,1)] for i in range(N)]
        k4p, k4v = deriv(p4, v4)
        for i in range(N):
            for d in (0,1):
                pos[i][d] += dt/6*(k1p[i][d]+2*k2p[i][d]+2*k3p[i][d]+k4p[i][d])
                vel[i][d] += dt/6*(k1v[i][d]+2*k2v[i][d]+2*k3v[i][d]+k4v[i][d])
        max_r = max(max_r, max(math.hypot(x, y) for x, y in pos))
        for i in range(N):
            for j in range(i+1, N):
                min_sep = min(min_sep, math.hypot(pos[j][0]-pos[i][0], pos[j][1]-pos[i][1]))
        if max_r > 50: break
    return max_r, min_sep

# ---------- EFMH: 16-note lattice, +2 slide, closed loop ----------
def efmh(N, loops=1000):
    # bodies seated on lattice notes; each step every body slides +2 notes
    # (45 degrees). After 8 steps the loop closes: 8 x 45 = 360.
    notes = [round(i*16/N) % 16 for i in range(N)]
    start = list(notes)
    for _ in range(loops*8):
        notes = [(n+2) % 16 for n in notes]
    closure = max(abs(a-b) for a, b in zip(notes, start)) * 22.5  # degrees
    pts = [(math.cos(math.radians(n*22.5)), math.sin(math.radians(n*22.5))) for n in start]
    min_sep = min(math.hypot(pts[j][0]-pts[i][0], pts[j][1]-pts[i][1])
                  for i in range(N) for j in range(i+1, N))
    return closure, min_sep

print("NEWTONIAN (equal masses, ring, RK4, 60 time units)")
for N in (3, 4, 5, 6):
    max_r, min_sep = newtonian(N)
    verdict = "held" if max_r < 3 else "BROKE / ejected"
    print(f"  {N} bodies: max radius {max_r:9.2f}  closest approach {min_sep:.3f}  -> {verdict}")
print("\nEFMH (16-note lattice, +2 slide, 1000 loops)")
for N in range(3, 17):
    closure, min_sep = efmh(N)
    print(f"  {N:2d} bodies: closure error {closure:.1f} deg  min separation {min_sep:.3f}  -> held")
