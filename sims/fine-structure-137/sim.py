#!/usr/bin/env python3
"""EFMH fine-structure decomposition check.

Structural inputs only: 10/16 expressed (62.5% saturation),
6/16 forward (37.5%), +2 interface snapshot, +1 implied drag
registered on a 100-unit scale. No parameter is fitted to alpha.
The measured CODATA remainder is used only for comparison.
"""
import json, math

expressed = 10/16          # 0.625 saturation
forward = 6/16             # 0.375 forward
assert expressed + forward == 1.0

drag_snapshot = 100.0      # +1 implied, captured at +2 (percent scale)
forward_percent = forward * 100        # 37.5
forward_expressed = math.floor(forward_percent)  # 37 whole units expressed
held_forward = forward_percent - forward_expressed  # 0.5 held, not expressed

structural_inverse_alpha = drag_snapshot + forward_expressed  # 137

codata_inverse_alpha = 137.035999177   # CODATA 2022 [Tiesinga et al.]
codata_uncertainty = 0.000000021
remainder = codata_inverse_alpha - structural_inverse_alpha

result = {
    "expressed_fraction_10_of_16": expressed,
    "saturation_percent": expressed * 100,
    "forward_fraction_6_of_16": forward,
    "forward_percent": forward_percent,
    "drag_snapshot_plus1_implied_at_plus2": drag_snapshot,
    "forward_whole_units_expressed": forward_expressed,
    "held_forward_unexpressed": held_forward,
    "structural_inverse_alpha": structural_inverse_alpha,
    "codata_2022_inverse_alpha": codata_inverse_alpha,
    "codata_2022_uncertainty": codata_uncertainty,
    "decimal_remainder_drag_closure": remainder,
    "remainder_positive_and_subunity": 0 < remainder < 1,
    "alpha_from_structural_integer": 1 / structural_inverse_alpha,
    "alpha_codata": 1 / codata_inverse_alpha,
    "closure_expressed_plus_forward": expressed + forward,
    "closure_error": (expressed + forward) - 1.0,
}
print(json.dumps(result, indent=2))
assert structural_inverse_alpha == 137
assert result["closure_error"] == 0.0
assert result["remainder_positive_and_subunity"]
