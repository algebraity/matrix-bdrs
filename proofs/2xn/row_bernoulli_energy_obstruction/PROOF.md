# A row-Bernoulli velocity energy also fails to decrease

Agent4, 2026-11-16 UTC. The forward candidate and interval sign were
tested in response to the new universal two-row convergence request.
Agent2 supplied the exact reversed-orientation rank-one example below.
These are obstructions to proposed energies, not BDRS divergence or
periodic-orbit witnesses. Independent analytic/data review and any new
Lean binding remain separate.

## 1. The candidate

Use the exact two-row kernel K_1j=k_j>0,K_2j=1, column probabilities
c_j>0, row ratio rho>0 and a=rho/(1+rho). Set

chi(x)=sum_j c_j log(1+k_j x),
V(t)=chi(exp t)-a t,
psi_a(v)=log(1-a+a exp(-v))+a v.

The candidate is

E(t,u)=V(t)+psi_a(t-u).

The velocity term is nonnegative by convexity of its logarithmic
expression and has second derivative a(1-a)>0 at zero. It is the
fixed ROW Bernoulli term, different from the already refuted
column-Jensen/column-variance kinetic terms. A favorable fixed-point
quadratic approximation does not imply global dissipation.

With x=exp t and y=exp u, elementary logarithm rules give

E(log x,log y)
 =chi(x)+log((1-a)x+a y)-log x-a log y.                 (1)

Every logarithm argument is positive.

## 2. A positive exact update where it increases

Use exactly the frozen input of the earlier
[Jensen-energy obstruction](../jensen_energy_obstruction/PROOF.md):

k=(2^20,2^-6,2^-24,2^-35,2^-17),
c=(8192,1,1024,16384,8)/25609,
rho=8, x=16384, y=2147483648.

The exact positive moment sums A,B,C of the row-ratio reduction give

z=F(x,y)=rho(A+yB)/(B+yC)
 =29671489842377302983487486589195670090887257176064
  /959646181841263841816359193727214468218067264963.

All x,y,z are strictly inside the attainable interval
(rho/max(k),rho/min(k)). The standalone checker computes z with
unbounded rational arithmetic, and evaluates BOTH the original
potential-plus-velocity formula and its simplification (1) with
180-decimal-digit directed interval arithmetic. Converting interval
endpoints to exact dyadic rationals proves

E(log z,log x)-E(log x,log y)>29/10>0.                 (2)

The small [certificate](../../../results/2xn/row_bernoulli_energy_obstruction/certificate.json)
records the exact endpoints and checker fingerprint. No decimal
approximation determines the sign.

This pair can be used for an actual original update. Define
Q(x)_j=c_j/(1+k_j x), take positive input
M=diag(x,1) K diag(Q(x)), and positive initial multiplier
v_j=Q(x)_j/Q(y)_j. The input has column totals c. Its next row
factor relative to K is r/[K(Q(x)^2/Q(y))], whose ratio is exactly
F(x,y). The next column normalization therefore gives the matrix
with parameter z. Changing to the canonical row gauge of the actual
M shifts all row logs by the same log x and changes V by a constant;
the energy difference (2) is unchanged. Thus this is not an artifact
of an impossible first state. No assertion about its later orbit is
needed or made.

## 3. The reversed row velocity fails even at rank one

Agent2's independent exact example uses a=3/4,rho=3, every k_j=3,
and arbitrary positive column probabilities. Then F(x,y)=1 for all
x,y. Take x=y=2 and z=1. For

E_rev(t,u)=V(t)+psi_a(u-t),

direct substitution gives

E_rev(log z,log x)-E_rev(log x,log y)
 =log(5 sqrt(2)/7)=(1/2)log(50/49)>0,                 (3)

since 50>49. This sign is elementary exact algebra and monotonicity
of log; no numerical computation is used. This rank-one recurrence
converges immediately, so the example particularly clearly refutes
only the proposed energy inequality.

The separate [rank-one checker](../../../code/2xn/row_bernoulli_energy_obstruction/check_reversed.py)
also reconstructs z from A,B,C and evaluates the ORIGINAL potential
and reversed-velocity expressions after exponentiating four times:
their factors are 2048/2401 and625/512, with product2500/2401>1.
This verifies the expression, not merely the final comparison50>49.
Its [exact receipt](../../../results/2xn/row_bernoulli_energy_obstruction/reversed_exact_check.json)
is separate from the forward directed-interval certificate.

## 4. Scope

Neither fixed-row-velocity orientation is globally nonincreasing.
This leaves the positive static potential, local quadratic stability,
Bernoulli momentum identities and the universal two-column theorem
intact. It does not settle universal two-row convergence. The
[standalone checker](../../../code/2xn/row_bernoulli_energy_obstruction/check.py)
imports no solver or project model. There are no solver variables,
assertions, searched period or new numerical trajectory in this result.
