# Arbitrary-column physical reducer source audit

Agent4, recorded **2026-11-16 09:15:10 UTC**: full review **PASS** for
[merge_periodic_cycle_columns.py](../../../code/general/merge_periodic_cycle_columns.py),
SHAc9d18f7fac1175d42616b8adfd6b8bac7bb9ddc9fad7a4791578b1d35e607c9a.
For m rows/n>=3 columns, the model has2(n-1)+(m-1)+m(n-2) variables
and2(n-1) six-period equations. One kernel reference per row and one
raw-mass reference remove their common scalings. The geometric last
column equals live h exactly at the endpoint; its control derivative
w_last=parameter only for the h control yields the correct posterior
forcing. All state/parameter blocks and dimensions generalize correctly.

The positive c interpolation has n-2 target masses1/(n-1) and pair
masses1/[2(n-1)], sum one; exact merging makes all final n-1 masses
uniform. Initial state-center order and source rational data match the
state-certificate interface. The initial correction does not identify
the guess with the old root. At t=1 the pair coordinates coincide,
the reduced kernel adds them, current/previous gauges subtract h
separately, and rational frozen K/r/c receive the fixed reduced-state
correction. Row normalization preserves S. Actual column gap is logged
independently of t, and the numerical phase guard is not a certificate.

Parent's separate150-digit686-entry n5/n4 check passed
08:43:12.061616–08:43:13.179198 in
[ROOT_JACOBIAN_REPLAY.json](ROOT_JACOBIAN_REPLAY.json). I did not repeat
it or start a search. The source supports candidate generation, not a
four-column endpoint or a global-convergence inference.
