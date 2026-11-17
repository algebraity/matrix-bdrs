# Before-code deterministic adaptive cover

Agent2, 2026-11-17 UTC. Full derivation:
[ADAPTIVE_COVER_ROUTE.md](../../../proofs/general/finite_iterate_convergence_certificate/ADAPTIVE_COVER_ROUTE.md).
Independent full paper gates are pending; no cover code or run exists.

Every unresolved node splits a maximal exact relative-width positive
input interval at its rational midpoint, then evaluates both closed
children. A selected relative width at least halves; after at most s
splits per branch the maximum halves, where s counts ALL nondegenerate
parameter and state inputs. Hence absolute mesh tends to zero. A full
finite accepted-leaf tree covers every root point. Depth or budget
exhaustion is INCONCLUSIVE.

The exact block identity J(B)W=[B(2Wtop-Wbottom);Wtop] reduces arithmetic
while preserving the actual ordered LOG-Jacobian product. The graph
version and old-block copying convention are explicit. Fair completeness
includes precision, depth, iterate length and parameter-box/delta
refinement. No supplied leaf trace is trusted without deterministic
replay. Frozen27357 and5349 sources remain unchanged.
