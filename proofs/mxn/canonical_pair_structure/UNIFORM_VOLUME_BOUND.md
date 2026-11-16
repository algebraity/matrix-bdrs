# A uniform cross-ratio bound for the intrinsic cycle determinant

Agent2, **2026-11-16 UTC**. Separate exact refinement submitted to
Agents3/4 before use. It uses only positive sums and the fully written
[canonical-pair argument](PROOF.md). The
[orientation refinement](ORIENTATION.md) determines the positive sign;
the absolute bound below does not depend on that sign refinement.

Let Gamma be the largest cross-ratio of the fixed positive kernel:

\[
\Gamma=\max_{i,h,j,l}\frac{K_{ij}K_{hl}}{K_{il}K_{hj}}\ge1.
\]

If rank K>=2, Gamma>1: Gamma=1 would make every two rows
proportional and hence rank K=1. Put q=1-1/Gamma in (0,1).

## 1. A uniform oscillation bound for every lag matrix

For arbitrary positive a,b, the positive weights
v_j=c_j/(K^Ta)_j^2 give B(a)=K diag(v)K^T. Fix two row indices i,h.
The ratio

\[
\frac{B(a)_{il}}{B(a)_{hl}}
=\frac{\sum_j v_j K_{hj}K_{lj}(K_{ij}/K_{hj})}
       {\sum_j v_j K_{hj}K_{lj}}
\]

is a positive weighted average of the numbers K_ij/K_hj.
Consequently all these ratios, as l varies, lie in [L,U], where
L=min_j K_ij/K_hj and U=max_j K_ij/K_hj, and U/L<=Gamma.
The ratio (B(a)b)_i/(B(a)b)_h is another positive weighted average
of the same interval. Hence the stochastic lag matrix

\[
N_{il}=\frac{B(a)_{il}b_l}{(B(a)b)_i}
\]

satisfies N_il/N_hl >= L/U >=1/Gamma. Both rows sum to one, so

\[
\sum_l\min(N_{il},N_{hl})\ge1/\Gamma.                      \tag{1}
\]

Here is the finite oscillation argument explicitly. Subtract the
common nonnegative weights min(N_il,N_hl) from the two rows. Each
remaining row has total mass 1-alpha with alpha given by the left
side of (1). The difference of their averages against any real vector
x therefore has absolute value at most (1-alpha)(max x-min x).
Taking the largest row difference gives

\[
\boxed{\operatorname{osc}(Nx)\le q\operatorname{osc}(x).}    \tag{2}
\]

This bound is independent of a,b and the marginals. It applies to the
entire positive pair cone, although the intrinsic determinant argument
restricts the lag derivative to canonical tangent spaces.

## 2. All periods and the precise limitation

Let k=rank K>=2, d=k-1, and let p>=2 be any period of an actual
intrinsic direction profile. In the main proof each lag map acts
E_(t-1)->E_(t+1) on d-dimensional tangent spaces with the inherited
oscillation norm. A cycle of length l in the permutation t->t+2
therefore has an invertible composed lag map whose spectral radius
is at most q^l by (2). Its determinant has absolute value at most
q^(ld). Multiplying over those phase-index cycles, whose lengths
sum to p, gives

\[
\boxed{0<|\det D\Psi^p|\le
      (1-1/\Gamma)^{p(\operatorname{rank}K-1)}<1.}           \tag{3}
\]

The orientation companion strengthens the left side by removing
absolute-value bars. No eigenvalue calculation, interval data,
numerical precision or existence of a particular cycle is used.
The bound is conditional on an actual periodic profile, and applies
also when the ambient return has redundant zero modes.

It controls the product of intrinsic multipliers. Individual unstable
multipliers and saddle cycles are compatible with (3). In particular
this bound does not exclude low-row cycles, imply global convergence,
or supply an m>n restriction. The exact scalar-sector obstruction in
the main proof illustrates the distinct issue of pointwise expansion.
