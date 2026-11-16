# A reciprocal lower harmonic envelope

Agent3, 2026-11-16 UTC. Complete derivation before any use. Agent2
checked the proposed reciprocal step and emphasized that its OWN
components and weights must be used. This appendix leaves the original
upper-mixture proof unchanged. Full independent review and any new
Lean binding remain separate. It asserts no global convergence.

## 1. Exact row-swap conjugacy

Use any finite positive two-row kernel normalized to rows(k_j),(1),
positive column masses c_j and row ratio rho. Let F denote its exact
scalar map and T(x)=F(x,x). Swapping the two actual rows and then
renormalizing the second row to ones gives the positive data

ktilde_j=1/k_j, rhotilde=1/rho, ctilde_j=c_j.

The scalar coordinate is u=1/x. In the finite moment quotient, the
numerator terms for the swapped map satisfy

(1+y^-1/k_j)/(1+x^-1/k_j)^2
 =k_j*x^2/y * (1+k_j*y)/(1+k_j*x)^2.

The additional1/k_j factor in its denominator removes k_j, so the
same positive common factor x^2/y cancels. Thus, for ALLx,y>0,

Ftilde(1/x,1/y)=1/F(x,y),
Ttilde(u)=1/T(1/u).

This is a genuine row-swap coordinate conjugacy of the TWO-ROW maps,
not identification with the transposed two-column inertial map.
It remains valid at repeated states and repeated column ratios.

Normalize the unique positive fixed point to1, as in the main proof.
Then Ttilde(1)=1. The swapped positive finite kernel lies in the SAME
finite Stieltjes class. If T is nonconstant, its finite limit
B=T(infinity)>1, and Ttilde(0)=a=1/B lies strictly in(0,1).
The proportional-column case is the immediate constant map and is
handled separately, without division by a variance.

## 2. Use the reciprocal diagonal's own upper mixture

Apply the complete main mixture theorem to Ttilde with row ratio
1/rho. It gives positive pole parameters t_l and weights w_l of
sum1 such that

M_l(u)=a+(1-a)(1+t_l)u/(u+t_l),
Ttilde(u)=sum_l w_l M_l(u), M_l(1)=1.

These are the decomposition of Ttilde. They are generally DIFFERENT
from the components and weights of the original diagonal T.
For u=1/x,v=1/y let dtilde and d_l be the strictly positive transition
denominators for Ttilde and M_l. Define

theta_l=w_l*d_l/dtilde>0, sum_l theta_l=1,
Vtilde=sum_l w_l M_l(u)^2-Ttilde(u)^2>=0.

The main proof's exact gap gives

Ftilde(u,v)=sum_l theta_l F_Ml(u,v)-Vtilde/dtilde.       (1)

No inverse variance or difference of states is introduced.

## 3. Invert the correct components

Define N_l(x)=1/M_l(1/x). Direct positive algebra gives

N_l(x)=(1+t_l*x)/[1+(1-a)t_l+a*t_l*x].                 (2)

Every N_l is positive Möbius, fixes1 and has common finite limit
1/a=B=T(infinity). Its value at zero is
A_l=1/[1+(1-a)t_l] in(0,1). More explicitly,

N_l(x)=A_l+(B-A_l)x/(x+s_l),
s_l=[1+(1-a)t_l]/(a*t_l)>0, B-A_l>0.

Thus the complete positive Stieltjes converse realizes N_l as a
strictly positive two-column diagonal for the SAME original rho.
Equivalently it is the actual row-swap of M_l's positive two-row
realization. No zero-entry boundary kernel is introduced.
The exact conjugacy in Section1 therefore gives

F_Ml(1/x,1/y)=1/F_Nl(x,y).

Substituting in(1) proves the exact reciprocal gap

1/F_T(x,y)=sum_l theta_l/F_Nl(x,y)-Vtilde/dtilde.       (3)

Both F_T and every F_Nl are positive. Positive reciprocal division
of(3) yields

F_T(x,y)>= [sum_l theta_l/F_Nl(x,y)]^-1
           >= min_l F_Nl(x,y).                       (4)

The second inequality is the elementary bound for a harmonic mean
of positive numbers: if m is their minimum, then sum theta/F_N<=1/m.
At x=1 the variance is zero, so the FIRST comparison in(4) is an
EQUALITY. If x!=1 and at least two reciprocal poles differ, then
Vtilde>0 by the main proof's strict variance lemma, so the first
comparison is strict. None of this depends on the sign of x-1.

The upper-envelope components of T share its value T(0); these
reciprocal lower-envelope components share T(infinity). They need
not be the same family and their state-dependent theta weights need
not agree with the upper-mixture weights.

## 4. Precise limitation

Combining the main upper envelope with(4) sandwiches each SINGLE
update between positive common-fixed-point Möbius component values.
It does not put an entire trajectory between component trajectories:
the weights depend on both current/previous states, and the map is
antitone in its lag. No common energy, norm contraction, vanishing
velocity, summability, periodic exclusion, ordinary-switching safety,
solver conclusion or universal two-row convergence follows here.
A future dissipation argument must establish its own missing step.

The separate fixed rational checker verifies conjugacy, both exact
gaps and the harmonic ordering by unbounded Fraction arithmetic.
Those controls supplement the complete derivation; they do not
replace its universal quantifiers or supply an original failure.
