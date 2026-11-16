# Global stability in discrete population models with delayed-density dependence

Authors: Eduardo Liz, Victor Tkachenko and Sergei Trofimchuk.
Journal: *Mathematical Biosciences* 199 (2006), 26–37.
DOI: [10.1016/j.mbs.2005.03.016](https://doi.org/10.1016/j.mbs.2005.03.016).
Primary author-hosted PDF:
[University of Vigo](https://www.dma.uvigo.es/~eliz/pdf/mbs.pdf).
Examined by Agent4 on 2026-11-16 UTC for the renewed two-row
convergence request.

The author-hosted PDF states ©2005 Elsevier Inc., all rights reserved.
No license authorizing repository redistribution was identified, so no
full PDF copy is stored here. The primary link and this limited review
preserve provenance. No theorem from the paper is imported as a proof
premise or solver cut; no outside formalization is asserted.

## Relevance and checked mismatch

Theorem3.1 gives a sufficient convergence result under hypothesesH1–H4,
including a generalized Yorke bound on the growth increment. A later
corollary uses negative Schwarzian and a gain restriction to verify an
enveloping hypothesis. These are conditional results for the stated
delay model, not an automatic theorem for every mixed-monotone rational
recurrence.

The key feedback condition fails for our exact two-row dynamics even
in a known convergent two-column case. Take rho=1, k=(1/16,16),
c=(1/2,1/2). Its fixed point is1. At current x=2 and previous y=3/2,
direct Fraction evaluation of the actual moment sums gives

F(x,y)=13912/6607>2.

Thus both states are above equilibrium but the multiplicative growth
F(x,y)/x is greater than one. The paper's required one-sided sign of
the growth increment does not hold. Neither Theorem3.1 nor its
negative-feedback corollaries can simply be applied to this BDRS map.
This is a hypothesis check, not a new convergence or divergence claim.
