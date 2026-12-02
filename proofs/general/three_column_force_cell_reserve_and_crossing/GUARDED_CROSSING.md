# A guarded actual step can retain its previous force-cell energy

Root, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This addresses a sign crossing where a previously used energy branch
is no longer next-force admissible. Its shared edge coefficient is
bounded from the SAME actual marginal. Its negative edge coefficient
is handled by a separate proved velocity guard. No unguarded retained
tree bound, future policy or global switch payment is asserted.
All independent full mathematical/history gates are required before use.
No program, numerical coefficient, solver, CAS or compiler is used.

## 1. Actual data and the weak-crossing guards

Use the exact published rank-free force-cell data for a positive
finite m-by-3 kernel with positive probability-normalized targets r,c.
At any honest n>=3 let v be the actual current centered log velocity,
and put at the NEXT actual intermediate marginal p

    f=p-c, h=log(p/c), g=Pi h, J=f dot g=Jeff(c,p),
    vplus=v-g,
    P(uplus)-P(u)=f dot vplus-DP, DP>=0.

All original targets, cumulative seeds and conditional-KL measures are
retained. Fix distinct labels i,j,k and a sign tau in{+1,-1}. The
old energy branch has center i of sign tau. Suppose the NEXT marginal
satisfies the observed weak-crossing force conditions

    tau*f_i>0, tau*f_j>=0, tau*f_k<0,
    |f_j|/|f_i|<=c_j/(c_i+c_k).                    (1)

The center i and crossing vertex j now have the same weak force sign.
The staying vertex k has the opposite sign. The force at i is nonzero.
Thus (1) compares actual finite forces, not independent component masses.

Write oriented force and velocity gaps

    d_s=tau*(h_i-h_k), t_s=tau*(v_i-v_k),
    d_w=tau*(h_i-h_j), t_w=tau*(v_i-v_j).

The additional observed velocity guard is

    t_w>=d_w/2.                                   (2)

Below we derive d_s,d_w>0. Under(1),(2) the SAME old branch pays the
FULL actual loss, even when it is not admissible for the next signs:

    Delta[P(u)+K_old(v)]<=-J/2-DP-d_w^2/32.         (3)

For uniform c, the force-fraction guard is simply
|f_j|<=|f_i|/2. No small absolute force or velocity is required.

## 2. The retained coefficients and their actual signs

First (1) implies

    |f_j|/c_j<=|f_i|/(c_i+c_k)<|f_i|/c_i.

For tau=+1, apply increasing log(1+x) to these relative forces.
For tau=-1, apply increasing -log(1-x); its arguments lie below one
because p_i,p_j>0. In either case tau*h_i>tau*h_j, giving d_w>0.
Opposite strict signs at i,k give d_s>0 directly.

The ACTUAL next-force tree has center k. On its shared oriented
edge between i,k, its flow is |f_i|. The binary pair-target estimate
proved in the third-target reserve gives

    w_true=|f_i|/d_s<=(c_i+c_k)/4.

The retained old-center tree needs the shared flow and wrong-edge flow

    F_s=|f_i|+|f_j|=|f_k|>0, F_w=-|f_j|<=0,
    w_s=F_s/d_s, w_w=F_w/d_w.

By the force-fraction guard, its shared coefficient is genuinely bounded:

    0<w_s=(1+|f_j|/|f_i|)*w_true
       <=[1+c_j/(c_i+c_k)]*(c_i+c_k)/4=1/4.         (4)

The wrong coefficient w_w is nonpositive, not silently treated as a
nonnegative physical tree weight. No bound on its magnitude is used.
At f_j=0 it is zero and no division by a zero gap occurs.

Orient each retained edge according to the OLD branch: if tau=+1
the arrows are i->k and i->j; if tau=-1 they are k->i and j->i.
Direct summation of these signed flows gives the SAME actual force f.
Consequently, by ordinary coordinate differences,

    f dot vplus=F_s*t_s,plus+F_w*t_w,plus,
    J=F_s*d_s+F_w*d_w,
    t_s,plus=t_s-d_s, t_w,plus=t_w-d_w.            (5)

The negative term in the signed expression for J is retained. These
identities do not declare the retained tree a PSD mass or an actual
binary projection process.

## 3. A signed-edge scalar estimate proves the full loss

Keep beta=1/4, k(t)=max(t,0)^2/8 and q_w(t)=k(t)-w*t^2/2,
now allowing any REAL w for this scalar identity. For tplus=t-d,
d>=0, set D_w=q_w(t)-q_w(t-d). Exact expansion gives

    k(tplus)-k(t)=-w*d*tplus-w*d^2/2-D_w.          (6)

At the shared edge, (4) and the published monotonicity of q_w give
D_s>=0 for every t_s, including all velocity signs and zero crossings.

At the wrong edge write w_w=-a with a>=0. Guard(2) gives t_w>=d_w/2.
If t_w>=d_w, both scalar arguments are nonnegative, so

    D_w=(beta+a)*(2t_w*d_w-d_w^2)/2
          >=beta*d_w^2/2.

If d_w/2<=t_w<=d_w, exact expansion instead gives

    D_w=[(beta+a)*t_w^2-a*(d_w-t_w)^2]/2
       =beta*t_w^2/2+a*d_w*(t_w-d_w/2)
       >=beta*d_w^2/8=d_w^2/32.                  (7)

Thus the wrong-edge damping is nonnegative under the proved guard,
despite its negative signed coefficient. No monotonicity of q_w for
negative w outside this guard has been used.

The fixed old kinetic is precisely K_old(v)=k(t_s)+k(t_w), one of
the SAME six published branch functions. Sum(6) over both edges and
use the exact actual relations(5) and Delta P. The force powers cancel,
leaving EXACTLY

    Delta[P+K_old]=-J/2-DP-D_s-D_w.

Equations(4),(7) prove(3). At a zero crossing force f_j=0, the
same derivation is valid; it may obtain extra damping from a zero-flow
edge's kinetic decrease. No force or entropy is counted twice.

## 4. What this permits, and what remains unproved

Under the OBSERVED next-marginal and current-velocity guards(1),(2),
the old energy branch can be retained for this actual step. It has no
branch-switch cost on that step and still pays all Jeffreys/conditional
loss, together with the explicit extra reserve in(3). All labels and
both center signs are covered by the same oriented proof.

This does not assert that every crossing satisfies the guards or that
an entire history admits a policy retaining branches whenever needed.
If a branch is changed, its genuine same-velocity switching cost must
still be included. The third-target reserve for an admissible NEXT
tree is not automatically imported to this signed retained tree; only
the separately proved shared coefficient and signed-edge damping above
are available here.

No general bound on the sum of switch charges follows. A future
global rule must either verify these guards on each retained step or
pay the actual branch change. This proof supplies no arbitrary kernel
replacement, free component target, independently generated scalar
history, unconditional all-start convergence, numerical radius,
specialized Lean certificate or frozen-source/README change.
