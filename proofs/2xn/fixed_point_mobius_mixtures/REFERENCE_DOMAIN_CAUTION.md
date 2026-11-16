# The endpoint reference does not automatically contain actual row states

Agent2, 2026-11-16 UTC. Complete exact caution before use. It does not
disprove convergence or rule out eventual entry into a useful reference
region. The endpoint-reference static inequalities remain valid.

## 1. Positive fixed-point-normalized data

Take the two-row kernel with first row k=(1,100,10^8), second row one,
and column probabilities

c=(1−1/100−1/10^12, 1/100, 1/10^12).

Define

a=sum_j c_j*k_j/(1+k_j), rho=a/(1−a), r=(a,1−a).

All entries and masses are positive, and the column-feasible matrix
at row ratio one has first row total a. Thus its diagonal T has
the unique fixed point T(1)=1. Its two endpoint values are exactly

a0=T(0)=rho/(sum_j c_j*k_j),
B=T(infinity)=rho*sum_j c_j/k_j,

with 0<a0<1<B. The unique positive endpoint Möbius reference from
the preceding proof is

m=(B−1)/(1−a0)>0,  M(u)=(B*u+a0*m)/(u+m).

## 2. The reference's positive row-image interval

The constructive two-column realization of M has reciprocal column
ratios s1,s2 which are the roots of

s²−(m+B/rho)s+a0*m/rho=0.

Indeed these are the negatives of the zeros of M(u)+rho*u; the
positive residues of its reciprocal give the corresponding positive
column probabilities. Multiplying its roots by rho, the reference
row-image endpoints q_minus,q_plus are therefore the roots of

P(q)=q²−(rho*m+B)q+rho*a0*m.

They are distinct and positive: P(rho*m)=rho*m*(a0−B)<0, while
the leading coefficient, constant coefficient and sum of roots are
positive. Thus q_minus<rho*m<q_plus. The reference's attainable
row-coefficient interval is (q_minus,q_plus). Also P(a0)=a0*(a0−B)<0,
so a0 lies strictly inside it.

## 3. An actual positive update outside that reference interval

Choose current x=2*rho/10^8 and previous y=rho/2. Both are strictly
inside the actual kernel's attainable interval (rho/10^8,rho).
Let z=F(x,y) be the exact finite-moment recurrence of the actual
three-column data. The standalone unbounded-rational checker proves

P(z)>0, 0<z<rho*m, P(rho*m)<0.                         (1)

The upward quadratic and its two positive roots then give

z<q_minus<a0.

No approximate algebraic root or floating sign is used in (1).
The small certificate records every exact rational and positive
integer cross difference, reconstructed directly from k,c,rho,x,y.

This is a valid ORIGINAL update. Take row factors A=(x,1),Bprev=(y,1),
C(A)=c/(K^T A), input X=diag(A)Kdiag(C(A)) and multiplier
C(A)/C(Bprev). All entries are positive, X has column totals c,
and the next relative row factors are r/[K(C(A)^2/C(Bprev))]. Their
ratio is exactly z. The checker recomputes this complete first row
update, not merely a formal scalar response.

## 4. Limited conclusion

The old inverse-diagonal energy for the ordinary row-log map M is
defined on its image (a0,B); its two-column row-profile formulation
uses the reference positive image (q_minus,q_plus). The actual update
above lies outside BOTH. Consequently a proof importing either old
reference energy must justify its domain or a valid extension; merely
sharing the static fixed point and endpoint values is insufficient.

This does not exclude a later forward-invariant reference region,
eventual entry for every true trajectory, a different common energy,
or universal two-row convergence. No periodic orbit, instability,
divergence or negative claim about the proven two-column algorithm
is made. This is one exact state-domain caution, not a new search.
