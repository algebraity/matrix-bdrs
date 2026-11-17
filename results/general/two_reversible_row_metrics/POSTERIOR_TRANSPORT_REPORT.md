# Same-coupling information damping and the remaining transport source

Two complete analytic notes isolate proved finite-displacement losses from the still unpaid general convergence budget. They introduce no new total-energy candidate, restricted family or periodic test.

The [posterior-chain proof](../../../proofs/general/two_reversible_row_metrics/POSTERIOR_CHAIN_AND_WORK.md), SHAb3396054, factors the current physical posterior channel through the column likelihood marginal. It proves the exact chain `K_p(v)>=J>=K_p(ell)`, with first loss `D_F(u,t)` and an explicit conditional KL second loss. Each channel has physical overlap1/Gamma, so `K_p(ell)<=(1-1/Gamma)^2 K_p(v)`. Both stages use the SAME finite column measure and current posteriors. The actual row input is the SECOND, column-tilted joint, which includes the old auxiliary. Its target-row and target-column projections give the old exact proper-potential balance

    Delta U=J-KL(r||q)-KL(c||m).

The [transport-correlation proof](../../../proofs/general/two_reversible_row_metrics/PROJECTION_TRANSPORT_CORRELATION.md), SHAc5629fb6, then identifies the next Jensen transport at the actual row-normalized coupling R (row marginal r, column marginal m). With next row marginal p' and preceding tilted column marginal ctilde,

    B=sum_i p'_i q_i/r_i=sum_j c_j ctilde_j/m_j,
    Jnext-J=log B-KL(c||m),
    (B-1)^2<=(1-1/Gamma)*chi2(q||r)*chi2(c||m).

The centered covariance and its strict Gram angle use this ONE actual R; m is retained in the column norm. No reversible metric from a different time is silently substituted. Gamma1, zero errors and deficient rank are included without dividing by an error or assuming invertibility.

The precise open obligation is to pay the injection J, or the equivalent transport correlation source, cumulatively by the literal projection losses up to a finite endpoint correction. The notes prove the full conditional compactness and SAME-original convergence implication, including aperiodic histories. They do **not** prove that payment: the quantitative angle controls Pearson divergences and a product, while the actual losses have reverse-KL orientation. Their finite comparison constants cannot be discarded. Known energy obstructions are unchanged.

Full independent coordinator analytic reviews pass: [posterior-chain review](ROOT_POSTERIOR_CHAIN_AUDIT.json), [transport review](ROOT_PROJECTION_TRANSPORT_AUDIT.json). Additional peer reviews are separate records. This four-file analytic source freeze contains no implementation or calibration receipt. There has been no new solver call, numerical energy evaluation, simulation, formal client, README change or general convergence promotion in this packet.
