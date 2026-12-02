# Uniform complementary-history absorber and reset core

The complete analytic proof is
[UNIFORM_SYMMETRIC_HISTORY_ABSORBER.md](../../../proofs/3x3/circulant_cycle_convergence/UNIFORM_SYMMETRIC_HISTORY_ABSORBER.md),
SHA `48db093456dc0b3802164564ee039d6e959574f43db3c8870add0742a16e1d80`.
Root, Agent3 and Agent4 independently read all six sections and closed
their mathematical and semantic gates. This is paper-only work: no
specialized numerical, solver, interval, control or compiler execution
was performed for these results.

For every `a in [0,1]`, the SAME response of `K=J-aI` at uniform
targets, from every positive cumulative starting pair, eventually has
`A_n<12`, hence profile spread below `exp(13)<2^26`. Both anchored
profiles then remain in `[2^-26,2^26]^2`. The box and its positive
bare-input compactification are independent of the parameter and the
initial pair; the finite entry time need not be uniform in the pair.
The nonnegative boundary `a=1` is included. The strictly positive
part is `a<1`; the original common target total can be any `C>0`.

The proof uses exact actual response inequalities: produced median/min
ratio is at most `4/3`, and the top ratio is at most
`F(R)=R(R+2)/(2R+1)` for the bare top/median ratio `R`. A change of
the largest coordinate resets two outputs. Above `A=log 8`, every
honest tail satisfies the strict scalar acceleration bound `-1/4`.
Finite concavity then bounds every later excursion. No persistent
coordinate ordering, period bound, convergence, or global energy
decrease is assumed.

The separate five-section
[SYMMETRIC_RESET_CORE.md](../../../proofs/3x3/circulant_cycle_convergence/SYMMETRIC_RESET_CORE.md),
SHA `a8518a3fa64609ac37002e5ae85ea1e7d2fd416df45be07496afb4aad608e87a`,
sharpens finite entry. High-low-high amplitude patterns are impossible,
so a consecutive source pair with spread below `10` occurs after
finite time. Strict coordinate-pair shortening shows that an eventually
fixed largest label forces an eventually fixed projective direction.
Every other history has infinitely many label changes, each yielding
the smaller ordered entry source

    current anchored profile in [1/8,8]^2,
    previous anchored profile in [3/8,8/3]^2.

This smaller source set is not asserted invariant. Root, Agent3 and
Agent4 have independently passed the complete reset proof; all three
exact audit files are pinned in the reconciled source manifest. The
initial report and manifest are preserved in the private work archive.

The literal positive original start is covered by `Q0=1/v,Q1=ones`.
Neither result alone proves convergence from its compact source set.
The later global synchronization argument is maintained separately in
[symmetric_complement_convergence](../symmetric_complement_convergence/):
its mathematical, implementation and formal statuses must be read there.
No prior proof, Lean source, production source, runtime input, README or
public status table was edited by this component work.
