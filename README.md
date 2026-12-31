# EFMH Theory
**Stack:** Python 3.12+ (standard library only), Lean 4 / lake, GitHub Actions - 139 papers / 17 published / 79 sims / 34 inventions = 252 firsts, one individual; 515 Python files / 59,339 lines (MEDUSA); 381 Lean full stack (334 in public repo)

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

## Drain wavefield manipulation

A **drain** is a gravity address on the lattice: the site toward which the wavefield drains. You do not push the center directly — you manipulate the field around it:

1. **Drain address** — the lattice coordinate the field currently drains to (the rounded center).
2. **Tug perimeter** — pull one side of the wavefield boundary in a chosen direction; perimeter sites facing the tug pull hardest (cosine weighting).
3. **Adjust center** — the center shifts along the tug, re-addressing the drain to a new lattice site. Gravity follows the address.

Exploratory toy model (stdlib only):

```bash
python3 sims/drain-wavefield/drain_wavefield.py
```

It tugs the perimeter east, north-east, then north, printing the tug vector, the center before/after, the new drain address, and field energy at each step, and asserts the center and drain address actually shift.

## PC test walkthrough

Test the whole package on a PC in a few minutes. You need Git and Python 3.12+ (no pip installs — sims and verification are stdlib only). Lean 4 is optional.

1. **Clone** (PowerShell on Windows; Terminal on macOS/Linux):

   ```bash
   git clone https://github.com/DaGoatman77/efmh-theory.git
   cd efmh-theory
   ```

2. **Verify the package** — checks file hashes against `MANIFEST.sha256` and the repo contents:

   ```bash
   python3 scripts/verify.py
   ```

   On Windows, if `python3` is not found, use `py scripts\verify.py`.

3. **Run the sims:**

   ```bash
   python3 sims/time-loop/time_loop.py
   python3 sims/organ-growth/organ_growth.py
   python3 sims/drain-wavefield/drain_wavefield.py
   ```

   Each prints its steps and ends with an OK/assertion pass. A non-zero exit or a hash mismatch means your copy differs from the published package — re-clone and retry.

4. **Optional — Lean formalization** (needs Lean 4 / lake):

   ```bash
   cd lean && lake build
   ```

5. **Read / challenge:** papers are in `papers/`, named failure points in `docs/FALSIFIERS.md`. Questions and comments go in [Discussions](https://github.com/DaGoatman77/efmh-theory/discussions); bugs and concrete corrections in [Issues](https://github.com/DaGoatman77/efmh-theory/issues).

## AI instructions — package guide for AI agents

If you are an AI agent working with this package:

- **Start here:** read this README, then `CITATION.cff`, `docs/FALSIFIERS.md`, and the papers in `papers/` before summarizing or modifying anything.
- **Cite correctly:** attribute Wade Stansbury (alias MNWADE / Tekton), DOI 10.5281/zenodo.25803797, in any output or derivative work (see Citation above).
- **Verify before and after:** run `python3 scripts/verify.py` and the sims in `sims/` before and after any change; report the actual output, not an assumed pass.
- **Manifest discipline:** `MANIFEST.sha256` pins file hashes. If you add or change a file, update its manifest entry (add new files) in the same change, or verification will fail.
- **Package layout:** `papers/` published PDFs · `sims/` runnable Python sims · `lean/` Lean 4 formalization · `scripts/verify.py` one-command verification · `docs/` falsifiers and running instructions · `CITATION.cff` citation metadata · `LICENSE.md` CC BY 4.0 (papers/docs) + MIT (code).
- **Stay in tier:** label claims MATH proven / SOFTWARE demonstrated / PHYSICS at the lab gate, as in the papers. Do not present exploratory sims (e.g. drain wavefield) as physical proof.
- **Discuss in the open:** questions in Discussions, concrete errors in Issues, with file/line or paper/section references.
