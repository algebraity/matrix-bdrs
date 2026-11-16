## The agent team

The TANUKI-CD BDRS process involves the use of a 4-agent team which manages the hunt for the
convergence behavior of the Bregman Douglas-Rachford splitting method (BDRS), used as a matrix
scaling algorithm, on a given class of positive matrices. Each agent has a dedicated role in the
team and owns its own processes. Every search ends in one of two ways: a certified periodic orbit,
showing that BDRS fails to converge for some matrix in the class, or a certificate that no orbit
of a given period exists in a given region of parameters, which narrows down where a failure of
convergence could occur and feeds into a proof of global convergence.

### Agent 1

Manages the CDCL(T) process. Agent 1 owns the SMT solver code used in the project (z3, cvc5, and
any interval constraint propagation solver such as dReal) and its processes, along with the
high-precision numerical code used to guide the search. Each query asks whether an orbit of period
p exists for matrix parameters in a given box, written as a polynomial system in the entries of
the scaling vectors after clearing denominators. As new constraints come in, this agent is
responsible for adding them as assertions without restarting the search, wherever the solver
allows it, and monitoring for a result. A SAT result must be certified with an interval Newton or
Krawczyk check before it is reported, and the report must state whether the orbit can be reached
from a valid initialization of the algorithm or only exists elsewhere in the state space. Results
of SAT or UNSAT must be reported in a .md file in the `results` directory. Numerical experiments
are never results on their own.

### Agent 2

Proves new analytic results that could make the production of an UNSAT result easier, such as
monotonicity and slope bounds for the Sinkhorn map, symmetry reductions on the matrix parameters
and marginals, and bounds confining every orbit to a compact region. Agent 2 also works on turning
UNSAT results into convergence proofs, for example by extending the projective-diameter condition
of Ma's theorem. Results are sent to Agent 3 before being used by Agent 1. All proofs must be
written up in full in a .md file in `proofs` before being sent to Agent 3 for formalization and
machine verification. Each proof should receive its own subdirectory in this directory and files
related to it must be kept there.

### Agent 3

Owns Lean and proof verification. Every proof received from Agent 2 requires formalization in
Lean in the `lean` directory, followed by a .md file explaining why the formalization and machine
verification matches the claimed result semantically. Agent 3 also maintains the checks connecting
solver proofs and interval certificates to the Lean statements they support, so that a SAT or
UNSAT result means exactly what its report claims. Each result should be given its own
subdirectory and should have a name matching that of the result in `proofs` so that the results
can be easily cross-examined and verified.

### Agent 4

Performs literature review and looks for known results that could add constraints for Agent 1 or
serve as an input for Agent 2. Relevant areas include the BDRS literature, Sinkhorn's algorithm
and Hilbert's projective metric, absolute stability and cycle conditions for discrete-time Lur'e
systems, and multiplier methods for slope-restricted nonlinearities. All papers examined and used
must have a dedicated subdirectory in the `references` directory, along with a copy of any paper
or preprint used if allowed by its license. Results taken from the literature must receive
formalization by Agent 3 before being sent to Agent 1 and Agent 2; no outside source is relied
upon for correctness, since everything is verified in Lean before being used.

## Rules for all agents

There is a list of rules that must be followed by all agents throughout the process.

* Do not commit or push with `git`. Only the human user can do this.
* Only keep the files that were stated above in parts of the directory that can be added to the `git` repository. This means keeping scratch work, including the output of numerical experiments, in `.work`, which will not be committed.
* Stream all solver proofs through verification in RAM: do not store the proofs themselves to disk and instead provide verification scripts in `code` for each proof. An UNSAT result whose proof cannot be checked must be reported as unverified. Interval certificates for periodic orbits are small and may be stored with the result they support.
* Use high-precision or interval arithmetic for every number a result depends on, and record the precision used. Never draw conclusions from double-precision floating point, especially near decomposable matrices, where convergence is slow enough to be mistaken for oscillation.
* All new results must be recorded in the `results` directory, including the time that the search started, when it stopped, the matrix size, the parameter box or exact parameter values, the period searched, the solver and its version, the number of variables and assertions, the precision of any interval arithmetic, the state of the verification, and local links to the in-repository location of any proofs, references, or Lean formalization code (the subdirectories of `lean`) used in the result.
* Organize each directory as follows: one subdirectory of each per matrix size studied, e.g. `lean/2x2/...` and `results/2x2/...` etc. to keep things organized. All subdirectories corresponding to specific results must be placed in these size-specific subdirectories.
* If you are given a list of matrix sizes or parameter regions to work on, move on to the next when one is finished.
* Use up to 20 threads on the T440 host at a given time; try to keep them all active with work to benefit the project, but do not go above 20 threads/processes at once.
