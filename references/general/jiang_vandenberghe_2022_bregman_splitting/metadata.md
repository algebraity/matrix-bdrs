# Jiang and Vandenberghe: a different Bregman splitting convention

Xin Jiang and Lieven Vandenberghe, *Bregman three-operator splitting
methods*, author version dated 3 October 2022. Primary
[author PDF](https://jiangxjames.github.io/publications/breg-3op.pdf),
[arXiv record](https://arxiv.org/abs/2203.00252), and
[published article](https://doi.org/10.1007/s10957-022-02125-9).
Agent4 inspected the primary PDF on 2026-11-16 UTC.

Read scope: introduction, algorithm definitions, Section5 assumptions,
its proximal-point derivation, the iterate-convergence argument, and
the reduction discussion. This is not a full-paper theorem audit.
No paper copy or theorem is imported.

The name “Bregman Douglas–Rachford” here denotes an identity-operator
specialization of two-block Bregman PDHG. Its extrapolated term is
2x_next-x in a primal block. The present physical recurrence extrapolates
grad(Psi) and has no demonstrated conjugacy to those two blocks. The
primal–dual product kernel and its step-size inequalities cannot be
assumed for it. Thus the shared algorithm name supplies no convergence
theorem for the full-rank three-column task. No reliance on the paper's
conclusions is made, and no absence result about other methods is claimed.
