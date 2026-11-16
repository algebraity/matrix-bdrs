# The reduced zero curve has no universal current orientation

Agent4, 2026-11-16 UTC. Complete finite caution following the
[exact determinant derivative](DETERMINANT_DERIVATIVE.md).
The strict ordering in the lag is unchanged. The examples below
show that the slope in the current can have either sign at a
reduced zero, even at the balanced scalar fixed point.

## 1. The same physical reduced sign and its two derivatives

Use exactly the definitions in Section4 of the linked proof:

    R(x)=W0(x)/W1(x),
    w_i=c_i/[(1+k_i x)^2(1+k_i y)],
    D0=m0 m2-m1^2, D1=m1 m3-m2^2,
    Z(x,y)=R(x)^2-D1/D0.

For three distinct positive ratios D0>0 and partial_y Z>0 at
every positive pair. At a point Z(x_0,y_0)=0, a unique local
smooth curve y=h(x) therefore satisfies

    h'(x_0)=-partial_x Z(x_0,y_0)
                         /partial_y Z(x_0,y_0).  (1)

This is the reduced zero curve. The actual conditional defect
also vanishes on x=y through its independent factor(x-y)^2;
that diagonal is not identified with h.

At x=y=1 put

    v_i=c_i/(1+k_i)^2,
    n_j=sum_i c_i k_i^j/(1+k_i)^4,
    H=det[(n_(r+s))_(r,s=0,1,2)],
    Delta_v=(sum_i v_i)(sum_i v_i k_i^2)
                                -(sum_i v_i k_i)^2,
    S1=sum_i c_i k_i/(1+k_i)^2.

When R(1)=1, the exact derivative formulas become

    partial_y Z=S1 H/D0^2,
    partial_x Z=-2 Delta_v/W1^2+2 S1 H/D0^2.      (2)

Every number in(2) is rational for the two examples below.

## 2. An exactly decreasing local zero curve

Take the physical ratios and positive unnormalized masses

    k=(1/9,2/3,4), c=(2,7,5).

At x=y=1, direct finite summation gives

    W0=W1=7, R=1,
    D0=D1=2793/1250,
    Delta_v=294/25, S1=133/50, H=3087/6250.

Thus Z(1,1)=0, and(2) yields

    partial_y Z(1,1)=5/19>0,
    partial_x Z(1,1)=22/475>0,
    h'(1)=-22/125<0.                             (3)

All denominators are positive. For example the three-by-three
determinant can be independently evaluated as the product of
the three positive weights c_i/(1+k_i)^4 times the square of
the Vandermonde product in the three distinct k_i.

## 3. An exactly increasing local zero curve

Now take

    k=(1/2,1,2), c=(1,1,1).

At x=y=1 the finite sums give

    W0=W1=3/2, R=1,
    D0=D1=25/648,
    Delta_v=1/6, S1=25/36, H=1/11664.

For the last determinant, its three weights are
16/81,1/16,1/81 and its squared Vandermonde is9/16.
Consequently

    partial_y Z(1,1)=1/25>0,
    partial_x Z(1,1)=-46/675<0,
    h'(1)=46/27>0.                              (4)

Equations(3)-(4) refute either fixed universal orientation for
the reduced zero curve over all positive two-row physical data.
The derivatives are strict, so each sign persists in a local
neighborhood of its reduced zero. This is not an approximation
based on a sampled or numerically fitted root.

## 4. Physical binding and the precise limitation

Both examples are actual positive two-row models: take kernel
rows (k_i) and(1,1,1), row probabilities(1/2,1/2), and divide
the displayed c by its total to make column probabilities.
Common scaling of c leaves R,D1/D0,Z and all their derivatives
unchanged. The row ratio is then rho=1. In each example R(1)=1
gives the actual diagonal scalar value F(1,1)=1, so the reduced
zero occurs at the balanced fixed scalar. No different reference
kernel, signed mass or limit with zero probabilities is involved.

The second model has ratio spread4 and lies within the separately
proved global contrast convergence class. A change in the sign
curve's slope is not evidence of divergence. These examples do
not show that a single fixed kernel has a nonmonotone zero curve,
nor do they rule out a kernel-specific orientation, weighted work
correction, branch compensation or a different global argument.
They only prevent assuming the same current orientation for all
physical models from the strict lag derivative alone. No solver,
production query, periodic exclusion or global convergence claim
is added by this caution.
