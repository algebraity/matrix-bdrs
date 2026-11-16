# Simpler all-rho certificates for the two literal words

Agent2, 2026-11-16 UTC. Agent4 identified phases one and four for
the second word; Agent2 found the same pair works for the first.
This appendix preserves the separate mirror/open-region proof and
its frozen endpoint packet. No solver is used here.

For W=(1,b,c,d,e,f), the exact phase responses give

\[
E_1(k)-E_4(k)
=\frac{(1+k)(kc-\rho)(1+ke)^2
       -(1+kd)(kf-\rho)(1+kb)^2}
      {(1+kb)^2(1+ke)^2}.
\]

For W1=(1,3,10,18,6,2), direct coefficient expansion makes
the numerator exactly

\[
k\big[(8+11\rho)+(82+69\rho)k
 +(246+126\rho)k^2+36k^3\big].
\tag{1}
\]

For W2=(1,4,16,32,8,2), it is exactly

\[
k\big[(14+23\rho)+(192+192\rho)k
 +(736+448\rho)k^2\big].
\tag{2}
\]

Every displayed coefficient is positive for every rho>0, and
k and the denominator are positive. Thus E_1(k)>E_4(k) for
every positive k at either word. Their positive column-mass sums
cannot both be zero. This directly excludes both literal words
for all rho without reciprocal case splitting.

The [independent rational checker](../../../code/2xn/all_rho_six_word_exclusion/check_direct.py)
verifies both entire polynomial identities by minimal convolution,
separating the constant and linear-in-rho coefficients. It imports
no search generator or previous checker.

For the first word all nonstructural coefficient conditions are
strict, so these direct tests also contain an open all-rho excluded
neighborhood. At the second word the highest coefficient in (2)
vanishes; no open neighborhood is inferred from that zero-coefficient
test alone. The genuine open neighborhood around W2 is supplied by
the independently stated [mirror region](PROOF.md), where every
required endpoint inequality is strict. No global convergence or
all-six-word exclusion is asserted by either proof.
