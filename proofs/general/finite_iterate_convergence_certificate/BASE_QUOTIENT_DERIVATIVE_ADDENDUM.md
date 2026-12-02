# Exact positive multiplier for the literal base quotient

Agent3, 2026-11-17 UTC. Complete finite derivation BEFORE using this
shorter expression in the new analytic-entry Lean layer. The frozen
8cb4c667 formal route and d15103ed analytic source are unchanged.
This is an implementation simplification of their literal base derivatives;
there is no new physical or monotonicity hypothesis.

## 1. Actual quotient and the finite cleared identities

Retain the ACTUAL base quotient X(a,b)=N(a,b)/D(a,b), where

    N=120a^2+564ab+888a+363b^2+888b+444,
    D=444a^2+888ab+888a+363b^2+564b+120.

The actual row-mass/common-denominator proof required by8cb remains
mandatory. This note cannot replace that physical binding. Define

    R=444a^2+726ab+363b^2+564a+726b+444.

The literal polynomial partial derivatives are

    Na=240a+564b+888, Nb=564a+726b+888,
    Da=888a+888b+888, Db=888a+726b+564.

Finite real polynomial expansion proves the TWO exact identities

    Na*D-N*Da=-324*(b+2)*R,
    Nb*D-N*Db= 324*(a-1)*R.                       (1)

A small hand reduction is also available. Put
Q=(1-a)*(1+a+b), so N=D+324Q. Then

    Qa=-2a-b, Qb=1-a,
    D-(1+a+b)*Db=-R,
    Qa*D-Q*Da=-(b+2)*R.

These equations derive(1) directly. They will be proved with finite
Lean ring identities, without any external symbolic result as a premise.

For a,b>=0, all terms of D and R are nonnegative and their constants
are respectively120 and444; in particular D>0 and R>0. The quotient
rule at every such point therefore gives, with L=324*R/D^2>0,

    partial_a X=-(b+2)*L,
    partial_b X=(a-1)*L.                          (2)

This L need not be identified with the separately written row-pair
cofactor sum: the derivative and strict positivity statements needed
by the route follow from(1), quotient differentiation and positivity.
No equality of unproved derivative surrogates is assumed.

## 2. Actual scalar chain rule and both global signs

For x,y>0 let s0=(x+1)/2, a=y/x^2,
b=2*(y+1)/(x+1)^2=(y+1)/(2*s0^2), and F(x,y)=X(a,b).
The actual bare input of the signed map at(x,0,y,0) is(a,b,1),
so the required physical quotient binding identifies this F with the
same base signed response, not a different iteration.

The four elementary derivatives are

    a_x=-2a/x, b_x=-b/s0,
    a_y=1/x^2, b_y=1/(2*s0^2).

Combining these with(2), and then only exact rational algebra, gives

    F_x=L*[a*b*(2/x-1/s0)+4a/x+b/s0],
    F_y=-L*[1/(2*s0^2*x^2)+2/x^2+1/(2*s0^2)].    (3)

Because2/x-1/s0=1/(x*s0)>0 and all other displayed factors
are positive, F_x>0 and F_y<0 throughout the positive quadrant.
These are precisely the two signs used by8cb to bound the entire
base rectangle through Phi(U). The scalar MVT has its positive
segment and differentiability hypotheses derived from x,y>0.

This note supplies no perturbed-map monotonicity, interval acceptance,
entry theorem or all-start original convergence by itself. All actual
physical quotient, residual/parameter allowance, envelope, original
completion and final source/cold gates remain required as in8cb.
