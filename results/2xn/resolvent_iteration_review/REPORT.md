# Bounded primary review of the shifted-quotient route

Agent4, 2026-11-16 UTC. Literature review only; no new solver, numerical
campaign, convergence theorem or imported result. The active question is
global convergence for every positive two-row input, which remains open.

The exact physical reduction has positive diagonal A with entries s_j,
v_j=sqrt(c_j), and f(x)=(A+xI)^-1 v. Its next scalar state is the quotient

    F(x,y)/rho = <A(A+yI)f(x),f(x)> / <(A+yI)f(x),f(x)>.

The operators commute, but f is rebuilt from the same v at each step and
the metric depends on the previous state y. These two facts must survive
any proposed equivalence with a published eigenvalue iteration. Sharing
a resolvent or Rayleigh-quotient formula is not an algorithmic identity.

[Li's primary secular-equation report](../../../references/2xn/li_1993_1994_secular_equations/metadata.md)
was checked for rational-interpolation updates. Sections 2.2–3.1 use fitted
secular rational functions and selected spectral poles. No equality with
the displayed lag-dependent update has been established. Its iteration
results therefore are not transferred to BDRS.

[Huang, Bai and Su's primary paper](../../../references/2xn/huang_bai_su_2010_rank_one/metadata.md)
was checked at its problem definition and three algorithms. Its SLAM
forms and solves a new generalized eigenproblem; its nonlinear Rayleigh
algorithm updates an eigenvector and includes a spectral safeguard.
The global SLAM theorem is for that algorithm with its own assumptions.
It is not a global theorem for the displayed BDRS scalar recurrence.

An exact rank-one secular reformulation of the target fixed point was
sent to Agent2 as an algebraic lead for the separately owned operator
analysis. It has not been used to identify the actual recurrence with
ordinary inverse iteration or any paper's algorithm. No literature
result is accepted as a substitute for that missing step.

The preceding bounded topology check also found no usable discrete
Poincaré–Bendixson bridge. The
[cyclic-feedback delay source](../../../references/2xn/monotone_cyclic_feedback_delay_1996/metadata.md)
concerns continuous-time differential equations; the
[twist-map source](../../../references/2xn/van_den_berg_vandervorst_wojcik_2007_twist/metadata.md)
was checked only for its stated orientation and definitions. No flow
embedding, discrete trapping theorem or absence of nonperiodic limit
sets follows from those sources here.

Each inspected source has dedicated primary URLs, read-scope and licensing
notes. No full paper was copied without an identified permission. A future
applicable external theorem would still require its full in-repository
proof and formal verification before any production use. These bounded
comparisons do not claim an exhaustive literature search or a proof that
no applicable theorem exists.

The later [Rommes–Sleijpen primary comparison](../../../references/2xn/rommes_sleijpen_2008_dominant_pole/metadata.md)
checks a more relevant fixed-right-hand-side algorithm. Its two resolvent
solves and fixed-pencil quotient define a one-current-shift update. The
target `F(x,y)` genuinely depends on its lag `y` whenever the physical
column ratios are nonconstant. Its displayed lag-dependent metric has
not been removed or matched to that fixed pencil. Section 3 and the
start of Section 4 were read; no local theorem or basin conclusion is
transferred. The article is not reproduced. This closes that particular
algorithmic shortcut while leaving other equivalences or global arguments
unresolved.

A separate [primary delayed-recurrence comparison](../../../references/2xn/garab_jimenezlopez_liz_2019_pielou/metadata.md)
inspected the Gamma-Pielou parameter range and finite-block dominance
method. The displayed global result's current-log coefficient is at most
one; a valid target two-column model has current-log derivative81/50.
Its theorem therefore supplies no direct universal two-row conclusion.
The weaker idea of comparison only at newly attained finite-block extrema
remains a possible method, with its target hypotheses unproved. This
was a bounded applicability check, not a review of the full global proof.

The later [Inoue–Takahashi–Matsukidaira QRT comparison](../../../references/2xn/inoue_takahashi_matsukidaira_2006_qrt/metadata.md)
checks a more relevant fractional-linear lag dependence. Its deformed
map requires a fixed biquadratic invariant and a sign-controlled
state-dependent coefficient; neither has been matched to the target
common positive Stieltjes measure. A positive-class sufficient-condition
proof is omitted in the inspected manuscript, so that statement cannot
be adopted without a new proof even if a matching reduction were found.
No Lyapunov or global theorem is imported from this structural lead.
