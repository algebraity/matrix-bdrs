# Two-row periodic Stieltjes searches

These are exploratory exact-real searches for nonconstant positive periodic scalar profiles. No certified periodic counterexample, checked UNSAT result or universal two-row convergence theorem is claimed. The [complete before-use query proof](../../../proofs/2xn/stieltjes_periodic_search/PROOF.md) and [finite-completeness companion](../../../proofs/2xn/stieltjes_periodic_search/FINITE_COMPLETENESS.md) state the analytic scope. Physical matrix/root/original-start certification and the specialized combined Lean binding remain separate.

The initial source-audit gate opened at **2026-11-16T14:08:19.873666+00:00**; all five solver checks began between14:08:20.261433 and14:08:20.630937UTC. Initial configurations and exact query hashes are preserved in [CAMPAIGN_MANIFEST.json](CAMPAIGN_MANIFEST.json). Solver: Z3 **5.4.1.0**, QF_NRA, one thread,2048MB core memory/3072MB process address-space limit, fifteen-minute check slices and four-hour per-query budget. Timeout checks use the same solver object. Coefficients are exact rationals; there is no floating-point or interval decision about these general queries. SAT exports exact expressions plus260-digit guidance, then requires independent certification. UNSAT without a separately checked proof remains unverified; solver proofs are not stored.

Each query uses T(x)=a+sum b_h*x/(x+t_h) with positive unbounded parameters, sorted poles allowing repetitions, free positive rho, and a finite scalar word. The minimum phase is fixed to1 and all other phases are at least1 by the documented gauge. Only a constant word is excluded; phase values need not all differ. There are no finite parameter boxes, marginal floors or unproved period-order cuts. All polynomials have degree at most three.

| Period | Terms | Constructive matrix width | Variables | Assertions | Initial outcome |
| --- | --- | --- | --- | --- | --- |
|6|6|at most7|85|168|Unknown, memory limit at14:40:22UTC|
|6|2|at most3|49|100|Unknown, memory limit|
|6|3|at most4|58|117|Unknown, memory limit|
|7|2|at most3|56|115|Unknown, memory limit|
|7|3|at most4|66|134|Unknown, memory limit|

The N=6,p=6 formulation is analytically complete for every finite-column two-row nonconstant six-word: positive mass support compression gives at most p+1 columns, the finite Stieltjes representation has at most p poles, and splitting a positive coefficient pads the count to exactlyp. This adds no constraint to the running query and supplies no global trajectory conclusion. A checked solver result would still need its own exact scope and formal binding.

Root exact75-case physical-transition/gauge checks and constant-fixture checks passed in [ROOT_PRELAUNCH_CHECK.json](ROOT_PRELAUNCH_CHECK.json). Full Agent2 source/math review and Agent4 five-configuration source/fixture review passed before solving. Two additional seed-only retries of the N3 queries also reached memory limits and terminated; no live query was restarted.

A controlled comparison then used identical immutable p6/N3 input and seed17. Its default solver reached the memory limit after3.56seconds; disabling equality elimination and using explicit native NLSAT remained active for materially longer. The p7/N3 native query is also active. [ROOT_BACKEND_PRELAUNCH.json](ROOT_BACKEND_PRELAUNCH.json), [AGENT4_BACKEND_PRELAUNCH.json](AGENT4_BACKEND_PRELAUNCH.json) and [BACKEND_LAUNCH_GATE.json](BACKEND_LAUNCH_GATE.json) preserve all exact input hashes,12 finite fixtures and unchanged assertion forwarding. Those runtime differences support a backend experiment, with no mathematical exclusion or existence inference. Fresh handle/status observations are recorded in the universal ledger and root inventory.

The original complete p6/N6 default-engine query ended with an explicit memory-limit UNKNOWN at **14:40:22.176219UTC**. Two backend comparisons began **14:47:31UTC**, using the exact same immutable 85-variable,168-assertion input and original seed21116: equality elimination disabled and native NLSAT with CNF preprocessing. Both remained active at the14:53UTC observation. [ROOT_COMPLETE_BACKEND_PRELAUNCH.json](ROOT_COMPLETE_BACKEND_PRELAUNCH.json), [AGENT4_COMPLETE_BACKEND_PRELAUNCH.json](AGENT4_COMPLETE_BACKEND_PRELAUNCH.json) and [COMPLETE_BACKEND_LAUNCH_GATE.json](COMPLETE_BACKEND_LAUNCH_GATE.json) preserve the input and source gates. The complete period-six problem has no certified answer yet.
