# Lean verification of the attracting 5×4 example

`attracting_five_by_four_counterexample` uses the rational kernel and probability
marginals of the attracting state certificate. Starting the original BDRS
iteration at the constructed positive input and start gives six distinct
matrix phases and least tail period six from iteration one.
[Counterexample theorem](AttractingFiveFourCounterexample.lean) ·
[State certificate](../../../results/5x4/attracting_six_cycle/interval_certificate.json)

`attracting_six_cycle` identifies the derivative of the normalized six-step
BDRS return at the certified orbit in relative current and previous coordinates.
The proof computes each step derivative, bounds its distance to a dyadic
matrix, and transports the errors through the product and three squarings.
The resulting real row-sum norm bound is `0.7563` for the eighth power.
The same norm bound holds over the complex numbers and implies spectral radius
strictly below `483/500 = 0.966`.
[Derivative](AttractingFiveFourReturn.lean) ·
[Matrix bounds](AttractingFiveFourReturnBounds.lean) ·
[Stability theorem](AttractingFiveFourStability.lean)

The stability theorem also proves that the 48-step map on an invariant closed
ball around the orbit is `4/5`-Lipschitz in these coordinates. Its iterates
converge to the fixed phase. Continuity of the seven intervening return
iterates yields attraction under the six-step return.
[Stability theorem](AttractingFiveFourStability.lean)

Run the Lean build or the independent directed-interval replay from the
repository root.

```sh
bash code/5x4/check_lean.sh
python3 code/5x4/attracting_six_cycle/check_spectral_bound.py
```
