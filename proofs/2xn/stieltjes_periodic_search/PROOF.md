# Exploratory finite Stieltjes-family periodic query

Coordinator, 2026-11-16 UTC. This before-use derivation specifies an
exploratory exact query. No SAT/UNSAT answer or universal two-row
convergence theorem is claimed. The finite Stieltjes representation
and its converse are proved analytically in the
[existing complete structure proof](../stieltjes_diagonal_structure/PROOF.md).
Their specialized Lean binding is separate.

Fix a positive row-mass ratio rho and positive real parameters

    T(x)=a+sum_(h=1)^N b_h*x/(x+t_h),
    a,b_h,t_h>0.

The existing converse constructs a positive two-row matrix with at
most N+1 columns and this exact diagonal T: the negative zeros of
T(x)+rho*x determine reciprocal column ratios, and its reciprocal's
positive residues give the column probabilities. Repeated t_h may
be merged, so they do not invalidate that construction. This query
searches this scalar family; a SAT model remains unverified until
an actual physical matrix and original-start orbit are independently
constructed and certified.

## Exact polynomial transitions

For positive current x, previous y and following w, set D=T'(x).
The actual two-row transition is equivalent to

    (x-y)*(rho*x+w)*D=(w-T(x))*(T(x)+rho*y).           (1)

No inequality selecting temporal order is used. The coefficient
of w after rearrangement is

    T(x)-x*D+y*(D+rho)>0,

because

    T(x)-x*T'(x)=a+sum_h b_h*x^2/(x+t_h)^2>0.

Solving (1) therefore gives exactly

    w=[T(x)^2+rho*x^2*D+rho*y*(T(x)-x*D)]
      /[T(x)-x*D+y*(D+rho)],

the previously derived two-row map. This equivalence includes x=y;
no division by a phase difference is performed.

Introduce positive variables inv_(i,h), product_h, V_i,D_i,U_i,W_i
with equations

    inv_(i,h)*(x_i+t_h)=1,
    product_h=b_h*t_h,
    V_i=a+sum_h b_h*x_i*inv_(i,h),
    D_i=sum_h product_h*inv_(i,h)^2,
    U_i=rho*x_i+x_(i+1),
    W_i=V_i+rho*x_(i-1),
    (x_i-x_(i-1))*U_i*D_i=(x_(i+1)-V_i)*W_i.

All indices are modulo the period p. Every equality has polynomial
degree at most three. Positive denominators identify inv,V,D exactly,
so these auxiliary variables introduce no spurious positive transition.
At least one x_i differs from x_0. Individual phase values need not
all differ, and the query does not assert that p is the least period.

## Phase and pole normalizations

A finite positive nonconstant cycle has a minimum phase. Rotate its
indices to put that phase first, let m=x_0>0, and define

    x'_i=x_i/m, T_new(u)=T(m*u)/m,
    a_new=a/m, b_new,h=b_h/m, t_new,h=t_h/m.

Direct substitution in (1), or in the displayed rational transition,
shows that the new states satisfy the same recurrence with the same
rho. Also T_new'(u)=T'(m*u). Thus x'_0=1 and every x'_i>=1
are valid scalar-family gauges. Sorting the poles only relabels the
finite sum; equal poles remain permitted. No further phase ordering,
finite parameter box or mass floor is imposed.

## Scope and verification

The initial query uses p=6,N=6. Its constructive family has at most
seven columns. The older [column compression proof](../column_compression/PROOF.md)
also explains why period-six two-row questions can be reduced
analytically to at most seven columns; its specialized formal scope
is not silently supplied by this search. A checked result for a
restricted scalar family would still need its precise mathematical
and original-matrix binding before any broader exclusion.

The solver works with exact real polynomial constraints, one thread,
explicit memory limits and fifteen-minute check slices. A timeout
continues on the same solver object. SAT is a candidate requiring
independent physical-kernel/root/original-start certification. UNSAT
without an independently checked proof is unverified. No solver proof
is stored. This is an adversarial test of a possible periodic failure,
not a substitute for the user's requested all-start convergence proof.
