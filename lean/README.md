# EFMH — The Lean Code (AREPO)

Updated every time. Standing rule:

1. Every new Lean theorem goes in a module under `EFMH/` — nowhere else.
2. Import the module in `EFMH.lean` in the same change.
3. `lake build` must pass.
4. Count from source with `python3 count_theorems.py` — never a running tally.

Copies in `your_files/` are presentation copies of modules here, not extra theorems.
Consolidated 2026-12-27: StackedDeck (12) + Suits (11) folded in from
`stacked_deck/lean/` and `suits/lean/`, namespaced, originals kept.
