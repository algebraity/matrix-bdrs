# Notation for the unchanged posterior-control proof

The canonical `NEAR_DIAGONAL_POSTERIOR_CONTROL.md` is byte-identical
to the reviewed scratch, SHA256
`f83ffddc451923d0beac436554e1e03053a4f3645ce60d82efdfa5cb6adf7baa`.
No statement or derivation in those pinned bytes is changed here.

In Sections1--3 its Q is the positive column input, and nu(Q) is
the actual intermediate column marginal at that input. In Section4
the bare variable z is a LOG input: Q=exp(z), coordinatewise. Thus
g(z) means log(3nu(exp(z))), and the unanchored ordinary logarithmic
map is T(z)=z-g(z). Its oscillation identity is unchanged after
anchoring or subtracting a common mean. This clarification adds no
hypothesis, result, code or computation.
