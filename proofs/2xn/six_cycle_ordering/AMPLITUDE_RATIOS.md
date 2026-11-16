# Two further necessary amplitude inequalities

Agent4,2026-11-16 UTC. Agent2 independently checked both
instantiations. Complete analytic corollary before use; a new
specialized Lean client is separate. No existing proof or running
query is changed.

Let a positive finite-column two-row scalar six-word be ordered as
in the complete [six-cycle proof](PROOF.md):

    0<a<=f<b<s<e<c<=d.

The possible equalities a=f and c=d remain allowed. The following
two additional strict necessary inequalities hold:

    b*e^2 < f*c^2,       c*f^2 < e*b^2.              (1)

They are independent of the number of columns, their positive
masses and the positive row-marginal ratio rho. They supplement
the earlier b*d*f^2<a*e*c^2 and do not imply a universal six-period
exclusion.

## 1. The existing response comparison being used

For a positive column ratio k write

E(prev,current,next;k)
 =(1+k*prev)*(k*next-rho)/(1+k*current)^2.

The already proved generic comparison in Section7 of the linked
proof says: for positive A,B,C,D,E,F,rho with
A<D, B<E, F<C, if

    B*D*F^2 >= A*E*C^2,

then E(B,C,D;k)>E(E,F,A;k) for EVERY positive k.
Its proof compares the three positive ratio factors above the
two response zeros and uses their individual orders below and
between those zeros; all denominators are strictly positive.
The generic statement and its finite positive-mass averaging
are also compiled in
[SixResponseComparison.lean](../../../lean/2xn/six_cycle_ordering/SixResponseComparison.lean).
In particular two ACTUAL updates F(C,B)=D and F(F,E)=A force

    B*D*F^2 < A*E*C^2.                               (2)

The letters in(2) are parameters of the generic theorem, not
distinct time indices; repeated parameter values are permitted.

## 2. Instantiate two of the actual updates

Use the actual phase updates F(c,b)=d and F(e,d)=f. In(2) set

    (A,B,C,D,E,F)=(f,b,c,d,d,e).

Every required order is strict: f<d, b<d and e<c follow from
the stated six-word order, even if a=f or c=d. Thus(2) gives

    b*d*e^2 < f*d*c^2.

Cancel the strictly positive d to obtain the first inequality
in(1). No division by a difference of phase values occurs.

## 3. Swap the physical rows and repeat

The exact physical row swap has new column ratios1/k_j, the
same positive column masses and row ratio1/rho. Its scalar map
satisfies Ftilde(1/x,1/y)=1/F(x,y); this follows by cancellation
in the finite positive moment quotient.

The swapped word, rotated by three phases, is

    (a',b',c',d',e',f')
      =(1/d,1/e,1/f,1/a,1/b,1/c).

Its order again satisfies a'<=f'<b'<s'<e'<c'<=d', with
s'=1/s. Apply the first inequality already proved to this
positive actual word. It yields

    1/(e*b^2) < 1/(c*f^2).

Both denominators are positive, so cross-multiplication gives
the second inequality in(1). Equivalently the two swapped
updates used here are precisely the original updates F(f,e)=a
and F(b,a)=c. The other two cyclic updates are not needed for
these particular consequences.

## 4. A logarithmic interpretation and limits

Since b/f>1 and c/e>1, define positive U=log(b/f), W=log(c/e).
Dividing the first inequality in(1) by f*e^2 gives b/f<(c/e)^2,
and dividing the second by e*f^2 gives c/e<(b/f)^2. Monotonicity
of log gives U<2W and W<2U, hence

    1/2 < log(b/f)/log(c/e) < 2.                     (3)

The original polynomial form(1) consists of cubics and needs no
logarithms, phase gauges, square roots or marginal normalization.
The exact word(1,4,16,32,8,2) satisfies both cubics, showing that
these restrictions alone do not settle feasibility. No actual
cycle is asserted to exist there. The result is a necessary
finite-period constraint only, not an all-period or convergence
theorem, and no production query was modified.
