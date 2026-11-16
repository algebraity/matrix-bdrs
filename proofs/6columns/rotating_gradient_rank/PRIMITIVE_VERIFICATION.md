# Primitive six-component obstruction: full formal coverage

Agent3, **2026-11-16 07:54:35 UTC**. Final [PrimitiveComponent6](../../../lean/6columns/rotating_gradient_rank/PrimitiveComponent6.lean) object **2026-11-16 07:49:06.336881 UTC**, with scalar/finite helpers in [PrimitiveAlgebra6](../../../lean/6columns/rotating_gradient_rank/PrimitiveAlgebra6.lean).

**Complete formal result:** let h=1/q>0 on six columns and assume only half-turn equality c_j=c_(j+3) of positive column masses. For any strictly positive actual kernel and positive row masses, the two opposite actual equations S(z)=lambda q and S(R³z)=mu R³q, with independently positive gauges and z_j=h_(j+2)/h_(j+1)², force R³q=q whenever h0−h3=h4−h1=h2−h5. No covariance, equal-total, uniform masses, rank, row-orbit or other-four-phase hypothesis is needed. The reciprocal and original-q formulations are both explicit in the source.

Consequently a profile with six distinct literal rotations and all six ACTUAL phase equations must satisfy E²+F²>0, where E=2h0+h1−h2−2h3−h4+h5 and F=h1+h2−h4−h5. Positivity makes distinct literal rotations equivalent to distinct projective rotations by invariance of their positive coordinate sum; the formal top states literal rotation injectivity explicitly. The theorem uses no Fourier result. It is a necessary condition for this prescribed rotating mechanism, not for unrestricted non-permutation six-cycles.

The formal proof follows the fully written [three-pair identity](PAIR_IDENTITY.md). Gradient antimonotonicity is the exact negative sum of positive-weight squared row-denominator differences. Opposite columns pair into c_j(1/lambda+1/mu)(h_j−h_(j+3))(z_j−z_(j+3)). The scalar identity epsilon(z/v²−w/u²)=epsilon²(v²+z(v+u))/(v²u²), under u−v=z−w=epsilon and positive u,v,z, gives each required term nonnegative and the first strict if the proper contrast is nonzero. No equality of gauges or Euler premise is assumed. The original recurrence input is proved exactly to be the square of the previous rotated q divided by the direction two phases earlier; right rotations and the half-turn are finite-kernel checked.

A concrete top excludes q=(1/7,1/2,1/4,1/5,1/4,1/2) for every positive row count and every positive half-turn-invariant marginal, already from the two opposite equations. The separate external rank-four computation of its reciprocal circulant is not a Lean rank assertion in this source.

**Coverage limits:** this is the complete proper-component/half-turn obstruction and its six-phase and literal consequences. It does not certify the newer full opposite-order cone, quadratic alternating-component bound, arbitrary-profile periodicity, the rank≥3 refinement or the optional universal-no-three reduction from a remaining period-three profile to a constant. Those retain separate statuses.

Lean4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; one thread per module. Final axiom lists are exactly propext, Classical.choice and Quot.sound. No sorry, custom axiom or native_decide in the completed sources. These are universally quantified real finite theorems, with exact symbolic/rational arithmetic and no SMT, floating-point, interval or numerical-rank premise. Parent independent fresh rebuild is separate. Sources and drivers are frozen. Objects/logs remain under .work; UTC start/exit events are recorded in Agent3 provenance.

Replay:

```sh
bash code/6columns/rotating_gradient_rank/check_primitive_lean.sh
```

[Manifest](../../../results/6columns/rotating_gradient_rank/LEAN_PRIMITIVE_SOURCE_MANIFEST.json):6 local Lean modules,8 files, SHA256 `7fac10dd72a0c335a97adcbdc4e3a49f6df0a90bd1190b59924d73ccf9f473ed`. Full analytic/rational-example audits and the later independent source audits are adjacent to this result.

## Parent independent fresh rebuild

Recorded **2026-11-16 08:14:09 UTC**. The complete isolated fresh replay passed from **2026-11-16T08:02:50.294439+00:00** to **2026-11-16T08:03:16.680355+00:00**; all8 frozen file hashes matched. Final axiom lists remained standard3axioms. [Replay record](../../../results/6columns/rotating_gradient_rank/ROOT_PRIMITIVE_REBUILD.json). No frozen source, packet or manifest changed.
