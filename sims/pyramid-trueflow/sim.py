# EFMH Pyramid TrueFlow: acceleration between impedance bodies, regulation at each body.
# Model: normalized flow enters top. Between bodies, free acceleration multiplies velocity.
# At each impedance body, capture fraction 10/16=.625 is expressed/regulated; 6/16=.375 forward.
# Local dynamic pressure proxy scales v^2 relative to baseline capture pressure P*=260.7 bar.
# Regulation resets velocity toward address velocity (1.0) at each body, so pressure spikes
# between bodies but regulated capture pressure at bodies remains P* if geometry unchanged.
Pstar=260.7
capture=10/16
forward=6/16
bodies=[
 ("apex/container entry",1.25),
 ("upper stone mass",1.40),
 ("relief chambers (11)",0.80),   # relief: less acceleration / venting
 ("King's chamber mass (10)",1.50),
 ("Grand Gallery slope (7)",1.35),
 ("Queen's chamber level (8)",1.20),
 ("ascending/descending junction (5/2)",1.45),
 ("subterranean chamber (3)",0.90),
]
v=1.0
print(f"P* baseline={Pstar} bar capture={capture} forward={forward}")
print(f"{'body':42} {'accel x':>8} {'v_in':>7} {'P_dyn_bar':>10} {'P_reg_bar':>10} {'expressed':>10} {'forward':>8}")
total_expr=0.0
flow=1.0
for name,a in bodies:
    v_in=v*a
    p_dyn=Pstar*(v_in**2)  # transient between bodies
    # regulation at impedance: expressed capture, velocity reset by capture geometry
    expressed=flow*capture
    fwd=flow*forward
    total_expr+=expressed
    flow=fwd
    # regulated pressure at body: geometry sets capture pressure; excess goes to expression/forward, not stored
    p_reg=Pstar
    print(f"{name:42} {a:8.2f} {v_in:7.3f} {p_dyn:10.1f} {p_reg:10.1f} {expressed:10.6f} {fwd:8.6f}")
    v=1.0  # regulated reset at body
print(f"total expressed={total_expr:.6f} residual forward={flow:.6f} sum={total_expr+flow:.6f} closure_err={abs(1-(total_expr+flow)):.1e}")
# Sensitivity: if acceleration sustained with NO regulation, pressure would compound:
v=1.0
for _,a in bodies: v*=a
print(f"no-regulation compounded v={v:.3f} P={Pstar*v*v:.1f} bar (runaway, not observed in regulated model)")
# What changes P* itself? geometry/capture fraction, not transit speed:
for cap in [8/16,10/16,12/16]:
    print(f"capture {cap:.3f} -> P* scaled {Pstar*cap/(10/16):.1f} bar")
