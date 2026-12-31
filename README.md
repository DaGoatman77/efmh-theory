# EFMH Theory

**Closed-loop energy equates infinite matter perpendicular.**

One postulate. Zero assumptions. Zero free parameters.

- **E ≡ 360°·∞²** — energy is constant motion; only invariants count.
- **E + mc² = E** — same energy, two expressions.
- Take a dot (finite), quad at 90°, merge and mirror, infinite
  (recursions allowed) — there's your bridge.
- 10/16 = 5/8 = 0.625 saturation; 315 + 45 = 360.
- +1 implied, never produced. +2 forward motion.
- Fine structure falls out of the geometry:
  **α⁻¹ = 100 + ⌊37.5⌋ + δ = 137 + δ**, δ = 0.035999177.

## What's in here (minimum functional starter)

| Folder | Contents |
|---|---|
| `papers/` | The 17 published documents, exact Zenodo V5 PDFs |
| `sims/` | Runnable Python simulations related to the papers, plus two fun starters: **time loop** and **organ growth** |
| `lean/` | AREPO Lean 4 formalization (public subset, 334 theorems/lemmas) |
| `scripts/verify.py` | One-command verification of the whole repo |
| `docs/` | Falsifiers and running instructions |

Published record: Zenodo V5, DOI
[10.5281/zenodo.25803797](https://doi.org/10.5281/zenodo.25803797)
(concept DOI 10.5281/zenodo.20764484).

This is the minimum public starter: published papers and the code that
relates to them. It is not the entire workshop.

## Quick start

```bash
python3 scripts/verify.py                 # verify everything
python3 sims/time-loop/time_loop.py       # fun starter: time is a loop
python3 sims/organ-growth/organ_growth.py # fun starter: growth from a dot
python3 sims/fine-structure-137/sim.py    # α⁻¹ = 137 + δ
```

Lean (optional, needs Lean 4 / lake):

```bash
cd lean && lake build
```

## Falsifiers

Prove it wrong with data. Named failure points are in
[`docs/FALSIFIERS.md`](docs/FALSIFIERS.md) — e.g. a measured α⁻¹ below
137 or above 138 breaks the fine-structure deduction; switch the stone
composition or fill the void solid and the balance must change, or the
stones claim fails.

## Tiers

MATH proven / SOFTWARE demonstrated / PHYSICS at the lab gate.

## License

Papers and docs: CC BY 4.0 (matches Zenodo). Code: MIT.
See `LICENSE.md`.

Copyright © 2026 Wade Stansbury (MNWADE / Tekton).

## Citation — whom to cite

If you use, quote, or build on this work, cite the author of record:

> Stansbury, Wade (alias MNWADE / Tekton). *EFMH Theory — V5: The Complete Published Corpus*. Zenodo, 2026. DOI: [10.5281/zenodo.25803797](https://doi.org/10.5281/zenodo.25803797)

Machine-readable citation metadata is in [`CITATION.cff`](CITATION.cff) — use GitHub's **Cite this repository** button (About panel) for APA/BibTeX formats. Please attribute Wade Stansbury (MNWADE / Tekton) in any derivative work, per the [LICENSE](LICENSE.md).

## Comments, questions, and discussion

- **Questions and open discussion:** use [Discussions](https://github.com/DaGoatman77/efmh-theory/discussions) — comment there.
- **Bugs, errors, or concrete corrections:** open an [Issue](https://github.com/DaGoatman77/efmh-theory/issues) and comment on it.
