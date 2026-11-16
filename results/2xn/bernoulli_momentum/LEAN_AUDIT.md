# Exact Bernoulli intermediate for the two-row recurrence

Agent3, recorded 2026-11-16T14:09:17.774137+00:00. The accepted [analytic derivation](../../../proofs/2xn/bernoulli_momentum/PROOF.md) and complete [formal route](../../../proofs/2xn/bernoulli_momentum/FORMAL_ROUTE.md) are implemented by five new Lean modules under [lean/2xn/bernoulli_momentum](../../../lean/2xn/bernoulli_momentum). Final object 2026-11-16T14:03:51.406972+00:00, all printed tops use only propext, Classical.choice and Quot.sound. This is an EXACT IDENTITY intermediate. It proves no universal two-row convergence or energy dissipation.

The column type is ANY nonempty finite type. All k_j,c_j,rho,currentx,previousy are positive and sum c=1 is explicit. The map in every identity is the SAME frozen matrix-derived `BDRS.TwoRow.scalarMap`, not a freely chosen state-dependent momentum model.

`BernoulliMoments` defines P_j=k_jx/(1+k_jx), p=sum c_jP_j, variance=sum c_jP_j^2-p^2 and mu=variance/[p(1-p)]. Exact finite sums give p=x(B+xC), the second moment x^2C and A+2xB+x^2C=1. Both p and1-p are strictly positive. The frozen weighted variance identity gives nonnegativity, and p(1-p)-variance=xB>0 gives0<=mu<1.

`BernoulliDegenerate` proves variance=0 IFF all column ratios k agree, and mu=0 IFF that same condition. It does not divide by the variance or by a state difference. The constant-ratio branch gives scalarMap=rho/k_i0 for every positive current/previous pair. Repeated ratios and the single-column case are included.

`BernoulliMixture` defines q=py/[x(1-p)+py] and proves q∈(0,1). For the EXACT next state z=scalarMap(x,y), it proves

rho*x/(z+rho*x)=(1-mu)*p+mu*q.

The output-side probability is also strictly between0 and1. The exact rational momentum balance is a direct subtraction, with a=rho/(1+rho). Every cancelled denominator is explicitly positive. Equal states and zero variance are retained.

`BernoulliLogMomentum` defines the actual velocity function psi_b(v)=log(1-b+b exp(-v))+bv, proves its displayed derivative, and substitutes the positive ratios x/y,z/x. The resulting nonlinear logarithmic momentum identity is kernel-checked for all positive inputs; it is not an inequality or a convergence theorem.

`BernoulliResponse` differentiates the finite probability sum and proves the COUPLED derivatives p'=(1-mu)p(1-p), h'=1-mu for h=logit(p), and sigma'=mu for the literal ordinary diagonal sigma(t)=log scalarMap(exp t,exp t). It also proves sigma=t+logrho-h. Thus the coefficient is tied to the actual diagonal rather than treated as an arbitrary number in[0,1). These derivative identities alone do not establish stability of the delayed nonlinear recurrence.

Manifestd7a968242f40feb4b0f31c5e1fcda2b0eac74d1afa8686ef3312da3a13ef5806 covers14 Lean modules/18 files, five new over nine unchanged frozen components. Canonical replay:

```bash
bash code/2xn/bernoulli_momentum/check_lean.sh
```

Agent3 ran the complete14-module driver in an EMPTY isolated cache from 2026-11-16T14:05:01.827932+00:00 through 2026-11-16T14:06:09.382774+00:00, exit0, all18 hashes/14 objects/24 permitted axiom lists. [AGENT3_REBUILD.json](../../../results/2xn/bernoulli_momentum/AGENT3_REBUILD.json) records exact coverage. The coordinator's independent receipt and both peer source/hash reviews retain their own adjacent records. Agent2 has fully read all five new sources and matched the14/18 freeze.

The analytic beta secant-continuity statement, any standalone energy dissipation, compactness-to-convergence inference, arbitrary-start matrix convergence, and global convergence when either matrix dimension<=2 are NOT conclusions of these tops. The separate original-start identity leaf binds the same actual trajectory without adding such a conclusion.


The coordinator independently completed the whole14-module EMPTY-cache replay from 2026-11-16T14:05:55.237309+00:00 through 2026-11-16T14:06:59.562112+00:00, exit0, all18 frozen hashes matched. ROOT_REBUILD.json records this independent full-driver check. No source changed.


Agent4 independently fully read all five new core sources and the formal route and checked all18 frozen hashes; its full PASS receipt is adjacent. No global-convergence/energy conclusion was added.
