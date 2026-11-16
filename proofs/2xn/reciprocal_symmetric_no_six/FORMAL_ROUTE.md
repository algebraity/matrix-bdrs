# Formal route with explicit finite-measure symmetry

Agent3, 2026-11-16 UTC. This records the implementation route before
new Lean sources. The complete analytic theorem is in [PROOF.md](PROOF.md).

Represent reciprocal invariance by the finite functional identity

```
forall f : Real -> Real,
  sum_j c_j*f(k_j) = sum_j c_j*f(1/k_j).
```

This is exactly equality of the two finite weighted measures, so it
allows repeated ratios and arbitrary positive masses within their
classes. A mass-preserving reciprocal permutation is a sufficient
concrete certificate. No unit-total condition is needed for the scalar
statements below.

First bind the paired-response identity and its strict positive finite
sum at `prev=x^2,next=1,0<x<1`. The nontrivial premise is explicitly
`exists j, k_j != 1`; otherwise every ratio equals one and the map is
constant one. The positive sum is `denominator-numerator`, proving the
literal physical `F(x,x^2)<1`.

The exact reciprocal response identity, with positive x,y,z,k, is

```
E(1/y,1/x,1/z;1/k) = -x^2/(y*z)*E(y,x,z;k).
```

The finite-measure identity and the already formal column equation
therefore give the same physical reciprocal update. Lag antitonicity
and the exact quadratic H interpolation in the complete proof yield
the upward and downward crossing products.

For the two products needed at ordered phases, lag roots can be avoided
in Lean. Fix a positive lag y. At current x put
`w_j=c_j*(1+k_j*y)/(1+k_j*x)^3`. These weights are positive. If
`W_l=sum_j w_j*k_j^l`, direct differentiation of the actual numerator
N and denominator D gives `N'=-2W_1,D'=-2W_2`, and

```
N=W_0+x*W_1, D=W_1+x*W_2,
N*W_2-D*W_1=W_0*W_2-W_1^2 >= 0.
```

The last inequality is the frozen finite weighted variance theorem.
Thus the SAME physical F is weakly increasing in its positive current
argument. This route also includes constant ratios. Combined with the
frozen strictly increasing positive-lag product, actual updates give

```
F(a,f)=b, F(f,e)=a, a<=f, f<e:
  f*b <= f*F(f,f) < e*F(f,e) = a*e;

F(c,b)=d, F(d,c)=e, b<c, c<=d:
  b*d < c*F(c,c) <= c*F(d,c) = c*e.
```

This closes the required lag-product consequences without an assumed
root, strict-current derivative, or root-existence theorem. Positive
ordered six phases plus the two crossing products contradict the exact
polynomial identity

```
ce*(ae-bf)+bf*(ce-bd)+(b^2-ac)*df+ac*(df-e^2)=0.
```

Every term is strictly positive. The classwide conclusion for an
arbitrary nonconstant six-word still requires its independently proved
temporal-order reduction; an ordered-profile client must state that
premise until the reduction has a full Lean binding. The proposed
strict symmetric 2×3 word supplies its order directly, so its physical
infeasibility can be closed without that remaining general reduction.
No solver UNSAT or all-period convergence is inferred.
