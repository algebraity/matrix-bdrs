# Independent audit of both 18-row stable graphs and exact-model refinement

Agent4. Complete source/model audit and four independent directed
interval replays passed **2026-11-16 03:46:10–03:46:11 UTC**.
Both 18-row models have five stable and five unstable linear modes,
with stable tangent projection onto current coordinates equal to
the identity. The nonlinear actual-matrix persistence application
and full Lean stability certification are separate obligations.

## Frozen sources and certificates

Main checker `code/18x6/nondegenerate_cycle/check.py`:
SHA256 `d2e425cab0cc83247217b54036de5bf006dd7e416fbd53d2c769af2c087afdec`.

Shared stable tools `code/24x6/nondegenerate_cycle/check_stable_graph.py`:
SHA256 `feb793a3eae93615df579fd29e115c1a646a61f44e131611905a93965f4c5ff8`.

Shared Jacobian core `code/24x6/nondegenerate_cycle/check.py`:
SHA256 `ee5bbc3016fba6ef19022dde7872d568347acf9fa5d461a1a5274e3077f80ce3`.

| Model | File | SHA256 |
| --- | --- | --- |
| Original interval18 | stable_graph_certificate.json | `6fdd5cd3fc1bae3a534284395e027763efc5554dfbe959a332353226448ee871` |
| Original interval18 | parameter_certificate.json | `bcd32b6bbeb50ac51d18450876d79f3edf87acac5b99f7ec2895284caffe7f06` |
| Rounded rational18 | stable_graph_certificate.json | `5a6e2213203a728b36eb3c4aab21bc44bbe423b550415cd7211cff4f47748250` |
| Rounded rational18 | parameter_certificate.json | `b065ec177ec712c0913c5051c1adae9dfbd8dba8526bc2e81b61d9c2c6363b0c` |

The first pair is in this directory; the second is in
[rational_model_stability](../rational_model_stability).
Both source parameter certificates remain separate. Arithmetic:
Python3.14.8, mpmath1.4.1, **250 decimal directed-interval digits**.
No SMT solver or solver proof is involved.

## Recentered boxes define the same roots

The guidance Newton iteration only chooses rational centers.
Every fixed q coordinate, uncontrolled seed entry and uncontrolled
mass is unchanged. Each free physical seed or mass center is
multiplied by a rational center multiplier a_h; the new normalized
control v_h represents exactly the old control a_h*v_h. The
checker verifies the entire new radius10^-100 cube lies inside
the old unique-root cube, using exact Fraction inequalities.

The subsequent raw quotient-rule directed interval calculation,
not the guidance residual, proves a root in the tight box.
The old rational preconditioner is unchanged; strict contraction
and interior inclusion are recomputed. Old uniqueness therefore
identifies this root with the original source model's exact root.
The two sources are not identified with each other.

A separate Fraction comparison additionally verified every fixed
datum, controlled physical rescaling and containment inequality
in the stored refined certificates. Both stored tight boxes were
also independently replayed through the standalone raw root checker,
which checks preconditioner nonsingularity, all reconstruction data
and all153 nonproportional row pairs.

## Actual quotient Jacobian and the stable graph

For each phase the core constructs the exact positive row
denominators and

`T_jh=z_h/D_j * sum_i(r_i K_ij K_ih/(Kz)_i^2)`.

This is the derivative of logS with respect to logz. Fixing the
last input coordinate and subtracting the last output log gives
`J_jh=T_jh-T_5h`. The inertial state order is explicitly
**(current,previous)**, with phase derivative
`[[2J,-J],[I,0]]`. Products are multiplied in actual chronological
order from the phase with current R^-1q and previous R^-2q.
At the exact parameter root the prescribed phases are the actual
orbit, so the interval product encloses its true monodromy.

For the block monodromy A, the invariant graph `previous=H*current`
satisfies

`F(H)=A21+A22H-H(A11+A12H)=0`.

Writing `G=A11+A12H`, `U=A22-H A12`, its derivative is
`DF(H)[Delta]=U Delta-Delta G`. The row-major25-variable
implementation has exactly these coefficients. The radius10^-70
graph cube is certified by strict preconditioned selfmap and
contraction. Closeness of C*DF to identity also proves the
Riccati preconditioner is nonsingular; its zero is a true F zero.
All interval bounds are uniform in the possible true monodromy
within the tight parameter enclosure.

The graph action obeys `||G||_infinity<1/20`, so all five graph
modes contract. In graph coordinates the remaining block is U.
The checked residual `||I-U Cu||<1/2` yields an inverse enclosure
centered at Cu with error bound
`||Cu||*eta/(1-eta)`. Interval multiplication then proves
`||U^-13||_infinity<1/2`. Thus all five quotient modes expand;
none of the ten multipliers lies on the unit circle. The graph's
current coordinate is x itself, so its current projection is the
identity, with no eigenvector approximation used as a premise.
Numerical eigenvectors in write mode only choose rational H0.

## Independent replay intervals

| Check | Start UTC | Stop UTC |
| --- | --- | --- |
| Original interval18 stable graph |03:46:10.790998|03:46:11.136607|
| Rounded rational18 stable graph |03:46:10.790824|03:46:11.148665|
| Original refined root, raw checker |03:46:10.796426|03:46:10.862253|
| Rounded refined root, raw checker |03:46:10.795755|03:46:10.852734|

All four pass. Reproduction commands are the main checker with
default source, and with
`--source results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json --out results/18x6/rational_model_stability`,
plus the raw root checker on each stored parameter_certificate.json
at `--dps 250`.

The result is linear hyperbolicity and stable-slice transversality.
It does not prove attracting failure, an open set of bad starts,
or nonlinear persistence by itself. The previously audited analytic
cycle-persistence/transversality theorem supplies that separate
bridge when its concrete hypotheses are bound to these models.
