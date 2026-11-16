# Agent4 full Bernoulli formal core audit

**PASS**, all five new sources and FORMAL_ROUTE read in full. The
[frozen check](AGENT4_LEAN_FROZEN_CHECK.json) pins d7a96824, all14Lean/
18files. No duplicate compiler was started.

Cell/probability bounds use the exact positive finite sums. The moment
identities and normalized variance match the actual frozen scalarMap;
p(1-p)-variance=xB>0 proves0<=mu<1 with no zero-variance division.
The degeneracy source proves variance=0 and mu=0 iff all column ratios
coincide, and handles that constant map directly, including one column.

The probability correction and mixture use positive denominators and
the correct previous/current orientation. The rational and logarithmic
momentum are bound to the actual scalarMap. The fixed Bernoulli velocity
derivative and its log-ratio substitution are correct. Probability,
logit and actual diagonal derivatives share precisely the SAME mu;
in particular logit'=1-mu and diagonal log derivative=mu.

These are exact intermediate identities. The closure does not assert
a beta-secant continuity theorem, an energy decrease, a scalar/global
convergence theorem, actual-start binding or a new period exclusion.
The frozen interval energy counterexamples are consistent with all
these statements. Independent fresh rebuild receipts are parent-owned.
