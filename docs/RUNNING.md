# Running

Python 3, no dependencies for the sims and verifier.

```bash
python3 scripts/verify.py
python3 sims/time-loop/time_loop.py
python3 sims/organ-growth/organ_growth.py
python3 sims/fine-structure-137/sim.py
python3 sims/past-3-body/test_past_3_body.py
python3 sims/projector-observer-stones/sim.py
python3 sims/stones-two-tests/sim.py
python3 sims/pyramid-trueflow/sim.py
python3 sims/saturn-knob/saturn_knob.py
python3 sims/crab-tone/sim.py
python3 sims/anamorphosis/sim.py
```

Lean 4 (toolchain pinned in `lean/lean-toolchain`):

```bash
cd lean && lake build
```
