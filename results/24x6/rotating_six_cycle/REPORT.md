# Positive 24x6 BDRS six-cycle

Status: exact rational SAT, interval certificate, and full original-algorithm
Lean nonconvergence theorem verified. This reduces the row count of Ma's 36x6 example
using a new block-exchange construction. No claim of literature priority.

The search started **2026-11-16 01:00:58.626834 UTC** and found this
candidate at **01:00:58.785008 UTC**. Independent reconstruction and
certification ran **01:02:05.690361–01:02:05.869587 UTC**.

The exact seed exponent blocks, whose lengths divide six, are

```text
[0, 6, 7]
[0, 21, 24, 26, 29, 16]
[0, 6]
[0, 0, 1, 21, 34, 10]
[3, 10, 0, 20, 26, 32]
[0]
```

They have 24 rows in total. Define
`K[(l,i),j] = 2^seeds[l][(j-i) mod len(seeds[l])]`, and use the
unchanged full-period direction `q=(256,8192,32768,2048,1,4)`.
The exact definitions of `z`, `alpha`, `B`, `p`, the positive masses
`w=B^-1 p`, the marginals, and the actual BDRS input are in
[witness.json](witness.json). The input is a strictly positive integer
matrix `M=K diag(8192,32768,2048,1,4,256)`. The strictly positive
initial auxiliary vector is `(1/4,16,2048,1/4,1/64,1/32)`.

The linear query fixes all these seed and orbit parameters and asks for
six positive block masses. Z3 **5.4.1.0**, logic **QF_LRA**, returned
**SAT** on **6 variables and 18 assertions** (six equalities and twelve
strict interval bounds), at **01:02:05.819565–01:02:05.869444 UTC**.
The solver's model agrees exactly with independent rational Gaussian
elimination. See [the check summary](exact_check.json).

Every certificate calculation uses unbounded exact rational arithmetic,
including rational intervals. No numerical floating-point approximation
supports the conclusion. The [Krawczyk certificate](interval_certificate.json)
uses `C=B^-1`, `F(w)=0`, and `CB=I`, so its image is the singleton `w`
strictly inside the recorded positive box of width `10^-18` per coordinate.
This certifies the reduced mass system with fixed directions; it does not
assert isolation in the unconstrained nonlinear orbit variables.

The verifier checks eight steps of the original matrix algorithm, six
pairwise distinct phase matrices, every column marginal, a common strictly
positive row error, and the exact return `X^7=X^1`, `v^6=alpha^6 v^0`.
The scaling invariance of the original algorithm extends this finite return
forever. Thus the initialization is explicitly reachable. See
[the analytic proof](../../../proofs/24x6/rotating_six_cycle/PROOF.md)
and [exact event timestamps](VERIFICATION_EVENTS.md).

Reproduce the original construction/check with:

```sh
python code/general/reduce_cycle.py --output .work/rotating/row-reduction314.jsonl --range 18 --trials 1
python code/general/certify_cycle.py .work/rotating/row-reduction314.jsonl --rows 24 --out .work/recheck24
```

The Z3 package path can be passed explicitly using `--z3-path`.
The scripts are [the exact block search](../../../code/general/reduce_cycle.py)
and [the independent original-algorithm/interval verifier](../../../code/general/certify_cycle.py).
The [Lean semantic verification](../../../lean/24x6/rotating_six_cycle/VERIFICATION.md)
and [audit](LEAN_AUDIT.md) cover the all-time original algorithm and real
matrix nonconvergence. The first successful complete theorem check stopped
at **01:03:35 UTC**; the coordinator's independent five-module canonical
rebuild also returned exit zero. Only `propext`, `Classical.choice`, and
`Quot.sound` occur in the final axiom report. The source and witness
[fingerprints](lean_source_fingerprints.json) identify the frozen data.
Run `bash code/24x6/rotating_six_cycle/check_lean.sh` for the formal replay.
The general basis-exchange argument is
[proved separately](../../../proofs/general/positive_block_exchange/PROOF.md).

Three-, four-, and five-column universal convergence remain open. This
24x6 witness supplies an upper bound, not the minimum number of failing rows.
