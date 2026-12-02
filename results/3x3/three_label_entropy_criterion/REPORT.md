# Three-label sufficient entropy inequality: inconclusive exact solver diagnostic

On 2026-11-17 UTC, one corrected exact-real solver invocation returned
**UNKNOWN: max. memory exceeded**. It provides no mathematical evidence
for or against the inequality. There was no SAT candidate, checked UNSAT,
candidate replay or convergence counterexample. No unchanged query,
timeout retry, parameter sweep or alternative backend was launched.

## Mathematical question

The question is a sufficient energy inequality for the uniform-target
family of positive matrices `J+diag(beta_i)`, `beta_i>0`, on three labels.
It is a static finite condition, without a period or history assumption.
It is not the unrestricted positive3x3 convergence question.

Let `a,zeta` be positive probability vectors and `k>max a`. Put

    b_i=k-a_i, m_i=a_i^2+b_i*zeta_i,
    W=sum_i a_i^2/m_i,
    rho_i=zeta_i*(W+b_i/m_i), sum rho=3,
    g=(rho_0*rho_1*rho_2)^(1/3),
    q=sum_i a_i*zeta_i, A2=sum_i a_i^2,
    H0=sum_i a_i*sqrt(a_i*zeta_i),
    E=(q+A2)^2-4*H0^2, D1=2*k-q+A2.

The proposed strict sufficient inequality is
`zeta!=a => 1-g>E/D1^2`. Its exact polynomial negation uses
`theta=1/k`, `a2=1-a0-a1`, `zeta2=1-zeta0-zeta1`, and

    n_i=theta*a_i^2+(1-theta*a_i)*zeta_i,
    n_i*t_i=theta*a_i^2, 0<t_i<1,
    v_i^2=a_i*zeta_i, v_i>0,
    rho_i=1+zeta_i*sum t-t_i,
    D=2-theta*(q-A2), Rnum=D^2-theta^2*E,
    F=Rnum^3-D^6*rho_0*rho_1*rho_2.

The input has eleven real variables and twenty-seven assertions:
positive simplex coordinates, `theta>0`, `theta*a_i<1`, the guarded
equations above, `sum(zeta-a)^2>0` and `F<=0`. There is no sorting,
finite contrast box or unproved dynamic lemma. Positive divisors and
thresholds give an exact cubing equivalence. The full reviewed
[mathematical route](../../../.work/root-three-label-entropy-query-route.md)
and [finite elimination](../../../.work/agent2-uniform-target-heterogeneous-trace-elimination.md)
state the sufficiency argument and its limitations.

## Actual invocations and verification boundary

| Invocation | Start/stop UTC | Exact outcome |
| --- | --- | --- |
| Initial frontend | 11:40:28.364637–11:40:28.367828 | UNKNOWN after0.0007985s: missing CNF preprocessing. Process exit0. |
| Corrected frontend | 11:51:58.548502–11:52:18.649456 | UNKNOWN after20.10055s: maximum memory exceeded. Process exit0. |

Both made exactly one `check()` call. The first was an integration
mistake before the native search contract was met. Its source and
outputs were preserved. The separately reviewed correction added
`tseitin-cnf` between `propagate-values` and the same native NLSAT
tactic; it preserved the original mathematical input byte digest
`c1776149be914f7f5a6f29f0058c358bc0ae39721df098e324ebd0a815453efd`.
Eleven/twenty-seven describe the original input; internal CNF Boolean
names and clause counts were not measured or claimed unchanged.

The installed solver was Z3 5.4.1, native NLSAT, one solving worker,
seed17, `inline_vars=False`, 2048MB native memory cap, 3GB address-space
cap, 300000ms native timeout and315s outer limit. Its arithmetic input
was exact integer polynomial expressions over real variables, with
no floating precision or period parameter. Exact failure records and
the observed terminal are [initial](INITIAL_FRONTEND_RESULT.json),
[corrected](CORRECTED_RESULT.json) and
[corrected process terminal](CORRECTED_TERMINAL.json).

All three independent full mathematical/API reviews preceded source
construction. All three full final query/replay source reviews preceded
imports and execution, for both revisions. The correction followed the
matching-tag [official converter and CNF implementation sources](../../../references/general/z3_native_cnf_preprocessing/FETCH_MANIFEST.json).
The corrected [350-line source packet](../../../.work/root-three-label-entropy-cnf-final-source-manifest.json)
and [final gates](../../../.work/root-three-label-entropy-cnf-code-final-gates.json)
record exact source and installed API pins. Both exact Sage10.10
decoder/root/equality/rejection controls passed; these were known
controls, not tests of the unknown inequality. No candidate replay ran.

Even a native UNSAT answer would remain unverified here because this
backend exports no independently checked proof in this workflow. An
accepted independent exact-AA candidate with `F<0` would refute only
the weak sufficient inequality; off-equilibrium `F=0` would refute
only its strict strengthening. Neither would establish failure of the
actual energy or convergence. Neither event occurred in these runs.

The finite three-label inequality, the unweakened convex dual and
general positive3x3/3xn/mx3 convergence remain open. Analytic work
continues. The completed two-row/column, rank-two and structured-family
convergence theorems are unaffected. README and all frozen proof
packets were preserved.
