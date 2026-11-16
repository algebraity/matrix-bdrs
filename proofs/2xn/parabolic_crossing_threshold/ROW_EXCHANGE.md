# Row exchange preserves the threshold exclusion class

Agent4, 2026-11-16 UTC. This explicit normalization bridge supplements
Section4 of [the complete threshold proof](PROOF.md). Agent3 requested
the bridge during independent review. The initial proof and four-file
manifest715a183e remain byte unchanged; this companion is part of the
final complete source closure.

For fixed-point-normalized data (k,c,rho), exchanging the two rows
replaces k_j by 1/k_j, rho by 1/rho and every scalar x by 1/x.
Direct finite summation gives

    F_dual(1/x,1/y)=1/F(x,y).

In particular F_dual(1,1)=1. For the same J as in the threshold proof,
each summand gives, with x>0,

    (1/k)*(1/k-1/rho)/[(1+1/k)*(1+(1/k)/x)²]
       = -(x²/rho)*k*(k-rho)/[(1+k)*(1+k*x)²].

Thus

    J_dual(1/x)=-(x²/rho)*J(x),
    tau_dual=1/tau,
    J_dual(1)=-J(1)/rho.                         (1)

The threshold equality and zero-moment exclusion class therefore
survive a row exchange. Rotation changes only phase indexing and not
the physical model. Starting with any actual six-word in the J(1)=0
class, the temporal-order theorem may first exchange rows and rotate
the phases; the resulting model still has fixed point one and tau=1.
Section4's strict crossing/lag-product contradiction applies to that
oriented word. This supplies the explicit invariant-class step needed
for the no-six corollary at arbitrary rho.

If the actual fixed point was s before normalization, first replace
k_j by s*k_j and scalar x by x/s as in Section1 of the main proof.
The unnormalized condition stated there becomes exactly J(1)=0 for
the normalized data. Both coordinate changes preserve exact phase
equations and periods. No change of column masses, per-phase kernel,
or reversal of temporal order is involved.

The same calculation shows that a threshold below the central
crossing interval transforms to a threshold above the inverted
interval. Neither side of the necessary disjunction is discarded.
No new universal no-six or global convergence claim follows merely
from choosing which row is first.
