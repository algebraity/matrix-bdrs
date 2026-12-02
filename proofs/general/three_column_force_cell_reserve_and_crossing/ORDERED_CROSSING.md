# A whole ordered half-cell can retain the old actual kinetic branch

Agent4, 2026-11-17 UTC. Complete finite mathematical derivation BEFORE
use. This removes the force-fraction guard from the separately reviewed
guarded retained-cell proof. It uses the SAME actual targets, forces and
velocity. The remaining velocity guard is explicit and is not asserted
automatic. No program, numerical experiment, formal code or earlier
frozen-source change is used. Independent full mathematical/history
gates are required before adoption.

## 1. The actual step and its observed ordered crossing

Fix any positive finite m-by-3 kernel and positive equal-total targets.
Normalize BOTH targets by their common total to probabilities r,c.
For an honest actual step n>=3 retain exactly

    f=p_next-c, h=log(p_next/c), g=Pi h,
    vplus=v-g, J=f dot h=Jeff(c,p_next),
    Delta P=f dot vplus-DP,
    DP=D_Psi(p_next,p_current)>=0.

Here v is the actual CURRENT centered log velocity. P is the same
rank-free Fenchel potential; no inverse of gradPsi is assumed.
Choose distinct labels i,j,k and tau in{+1,-1}. The old fixed branch
has center i of sign tau. Suppose the NEXT marginal obeys

    tau*f_i>0, tau*f_j>=0, tau*f_k<0.               (1)

Thus j has weakly crossed to the old center's side. Require only the
observed oriented RAW log-force order and the current velocity test

    d_w=tau*(h_i-h_j)>=0,
    t_w=tau*(v_i-v_j)>=d_w/2.                      (2)

No additional small force-fraction bound is imposed. Let

    d_s=tau*(h_i-h_k)>0, t_s=tau*(v_i-v_k),
    delta=|f_k|=|f_i|+|f_j|>0,
    F_s=delta, F_w=-|f_j|<=0.

We prove the literal old-branch inequality

    Delta[P+K_old]<=-J/2-DP-d_w^2/32,              (3)
    K_old(v)=[max(t_s,0)^2+max(t_w,0)^2]/8.

This is one of the same six fixed kinetic functions. Its use here
does not declare the signed retained tree to be a PSD physical mass.

## 2. Merging the same-sign targets bounds the FULL shared flow

Put M=c_i+c_j=1-c_k, so M,c_k>0 and M+c_k=1.
First take tau=+1. Write a_i=f_i/c_i>0 and a_j=f_j/c_j>=0.
The order d_w>=0 is equivalent to a_i>=a_j. Therefore

    a_i>=(c_i*a_i+c_j*a_j)/M=delta/M,
    h_i>=log(1+delta/M), h_k=log(1-delta/c_k).

Since p_k>0, one has 0<delta<c_k. Consequently

    d_s>=log(1+delta/M)-log(1-delta/c_k)
        =integral_(c_k-delta)^(c_k) 1/[t*(1-t)] dt
        >=4delta.                                 (4)

The interval is strictly inside(0,1), and t*(1-t)<=1/4.

For tau=-1 put a_i=|f_i|/c_i and a_j=|f_j|/c_j. Positivity gives
0<a_i<1 and 0<=a_j<1. Since -log(1-a) is increasing, d_w>=0
again says a_i>=a_j. Their weighted average is delta/M, so

    h_i=log(1-a_i)<=log(1-delta/M),
    h_k=log(1+delta/c_k), 0<delta<M.

This time the same binary estimate is

    d_s>=log(1+delta/c_k)-log(1-delta/M)
        =integral_(M-delta)^M 1/[t*(1-t)] dt
        >=4delta.                                 (5)

Thus BOTH old center signs satisfy the genuinely derived full shared
coefficient bound

    w_s=F_s/d_s=delta/d_s in(0,1/4].              (6)

This uses the combined mass M, not a false individual-endpoint flow
bound F_s<=|f_i|. In particular the total retained flow may be much
larger than the actual next-tree leaf flow |f_i|. The order test,
rather than a small force fraction, supplies the required cap.

## 3. Signed wrong-edge damping, including equal log forces

Orient both retained edges according to the OLD branch: i->k,i->j
for tau=+1 and k->i,j->i for tau=-1. Direct signed summation gives

    f dot vplus=F_s*(t_s-d_s)+F_w*(t_w-d_w),
    J=F_s*d_s+F_w*d_w.                             (7)

The negative signed contribution is retained in both identities.
Each velocity gap advances exactly by subtracting its displayed d.

Put beta=1/4, k(t)=beta*max(t,0)^2/2. For the shared edge (6)
the proved scalar identity from the force-cell theorem gives

    Delta k(t_s)=-F_s*(t_s-d_s)-F_s*d_s/2-D_s,
    D_s>=0.                                       (8)

If d_w>0 set a=|f_j|/d_w>=0. This is the negative signed weight
w_w=-a; no bound on a is used. For q_w(t)=k(t)-w*t^2/2,
its exact scalar difference at the wrong edge is

    D_w=q_(-a)(t_w)-q_(-a)(t_w-d_w).

If t_w>=d_w, it equals
`(beta+a)*(2*t_w*d_w-d_w^2)/2>=beta*d_w^2/2`.
If d_w/2<=t_w<=d_w, it equals

    beta*t_w^2/2+a*d_w*(t_w-d_w/2)
       >=beta*d_w^2/8=d_w^2/32.                   (9)

In either case the exact identity is

    Delta k(t_w)=-F_w*(t_w-d_w)-F_w*d_w/2-D_w.

The case d_w=0 requires no division by d_w. The velocity gap does
not change, so Delta k(t_w)=0. By(2), t_w>=0, hence define

    D_w=-F_w*t_w=|f_j|*t_w>=0.

The same exact identity still holds, with F_w*d_w=0, and(9)'s
required lower bound is zero. This includes nonzero crossing flow
at equal relative forces and the zero-flow case f_j=0.

Add(8) and the wrong-edge identity, then add the actual Delta P.
Both force powers cancel by(7), proving EXACTLY

    Delta[P+K_old]=-J/2-DP-D_s-D_w.

Equations(8),(9) and the equal-force case prove(3), including all
velocity zero crossings, weak force boundaries and both tau signs.

## 4. What the extension covers and leaves unpaid

The previous force-fraction test |f_j|/|f_i|<=c_j/(c_i+c_k)
implies STRICT d_w>0: it gives |f_j|/c_j<=|f_i|/(c_i+c_k)
<|f_i|/c_i. Thus its entire guarded regime is included here.
The present order condition instead permits the full range
|f_j|/|f_i|<=c_j/c_i, including equality. For uniform c it allows
|f_j|<=|f_i|, whereas the previous fraction test allowed only
|f_j|<=|f_i|/2. This is an ordered half-cell statement, not a
neighborhood in absolute force size.

Under(1),(2), this actual step may retain its OLD branch and incurs
no same-velocity branch-change charge. The original Jeff/2 and DP
are both paid, together with the displayed extra wrong-gap damping.
The admissible-tree third-target reserve is not imported here.

The velocity guard is still an observed hypothesis. Nor is the
order d_w>=0 automatic after a flip: the crossing label may overtake
the old center in raw relative force. A future complete policy must
pay such steps or prove the relevant guards. In particular this
paper does not bound the total actual S-D switching work, assume
component-generated past states, change targets, prove universal
entry/convergence, or claim a numerical or Lean certificate.
