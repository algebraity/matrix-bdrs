# Weighted diagonal-dominant convergence: specialized formal report

Status: COMPLETE specialized Lean certification. All full source gates,
both independent canonical cold rebuilds and the final source/object/log
reconciliation PASS. The immutable source closure is
[`b1c25102`](LEAN_SOURCE_MANIFEST.json). This is separate from the
unchanged [analytic report](REPORT.md).

For any nonempty finite label set, positive real weights `c_i` summing
to one, `b>=0` and common original total `C>0`, the literal positive
kernel

    H_ij=c_j+b*delta_ij

converges under the original algorithm at both targets `C*c`, from
every positive original auxiliary. The same proof covers every
positive cumulative pair. The exact matrix limit and positive factors
are

    Mstar_ij=C*c_i*H_ij/(1+b),
    left_i=C*c_i/(1+b), right_j=1.

Both original margins are `C*c`. The formal top has no work, energy,
entry, velocity, inverse, future-history, scalar-limit or rank premise.
Singletons and `b=0` are included.

Exact positive row/column gauges are covered for the same prescribed
targets and every positive original auxiliary. A heterogeneous
symmetric `J+diag(beta_i)` is covered at the matching targets
proportional to `1/beta_i`. The uniform specialization covers the
literal `J+b_uniform*I` in every finite dimension with matrix limit
`C*K_ij/[N*(N+b_uniform)]`. Positive parameters have full ordinary
rank as a derived algebraic corollary.

The proof uses an exact decreasing weighted delayed trace, a complete
strict finite trace-versus-entropy inequality, and a derived positive
compact tail after two outputs. It proves whole-history convergence,
including aperiodic histories, through the unique-zero compact argument.
It uses no period bound or solver result.

Certification inputs and evidence:

* 17 new bodies / 1,915 lines; complete 28-module closure, 34 import
  edges, 41 byte-pinned files and 45 named top axiom commands.
* Full independent final body/API/source gates from Root, Agent2 and
  Agent4, plus the complete author source gate.
* Author canonical empty-cache rebuild: all 28 modules exit zero,
  all objects nonempty, all 41 main/copied pins match, 67 allowed
  distinct axiom reports and all 45 named tops exactly
  `propext`, `Classical.choice`, `Quot.sound`.
* The independent parent rebuild checks the same complete closure.
  Both actual exits are zero and consumed. Both logs and every one
  of the 28 compiled objects are byte-identical; both sets of 41
  copied source pins authenticate against the unchanged main sources.

See the [Lean audit](LEAN_AUDIT.md),
[author rebuild](AGENT3_LEAN_REBUILD.json),
[independent rebuild](ROOT_LEAN_REBUILD.json),
[complete final gates](AGENT3_FINAL_GATES.json), and
[semantic verification](../../../proofs/general/weighted_diagonal_dominant_convergence/VERIFICATION.md).
Independent arbitrary targets and unrestricted positive-kernel
convergence are not asserted. No previous frozen packet or README
has changed.
