# Agent2 full amplitude corollary audit

**PASS all four sections and both generic-lemma instantiations.**
See [own source receipt](AGENT2_AMPLITUDE_CHECK.json).
No compiler or solver was run.

The generic response comparison accepts repeated parameter values.
For the first new inequality, the assignment
(A,B,C,D,E,F)=(f,b,c,d,d,e) satisfies all three required strict
orders even when a=f or c=d. Its actual updates are exactly
F(c,b)=d and F(e,d)=f. Cancellation of positive d gives the
first cubic. The reciprocal row exchange, rotated by three phases,
preserves the stated order and supplies the second cubic with the
correct direction after positive cross-multiplication. The log-ratio
interpretation only divides by strictly positive logarithms.

The result remains conditional on the temporal order. The generic
response implication is already formal; the complete temporal
normalization remains analytic and a specialized new Lean client
is separate. No all-period or universal six-cycle exclusion is
inferred, and the displayed abstract word is not an actual orbit.
