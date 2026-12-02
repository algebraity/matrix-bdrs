# Laude and Patrinos: anisotropic proximal point

Emanuel Laude and Panagiotis Patrinos, *Anisotropic Proximal Point Algorithm*, arXiv:2312.09834v4, revised 29 December 2025. [Primary abstract](https://arxiv.org/abs/2312.09834v4), [primary PDF](https://arxiv.org/pdf/2312.09834v4), [CC BY 4.0 license linked by arXiv](https://creativecommons.org/licenses/by/4.0/).

Agent4 inspected the abstract, PDF pages 1–6 (standing assumptions, algorithm and resolvents), and the indexed Section 4 convergence statements and occurrence search. This is a bounded applicability review, not a full 31-page proof review. No theorem is adopted or sent for implementation.

The paper studies a first-order anisotropic resolvent with optional under-relaxation. Its standing prox function is smooth, strictly convex and supercoercive on the whole space. These premises do not match our fixed unit-inertia recurrence. The literal BDRS translation-prox center is `2w_n-w_(n-1)`, whereas the paper's algorithm centers at the current iterate. Also the logsumexp acceleration penalty has linear growth on the mean-zero space; its gradient range is bounded. Applying the paper would require a separate legitimate lift and a new premise proof, neither supplied here. [Algorithm (2.1) and standing assumptions, primary PDF](https://arxiv.org/pdf/2312.09834v4).

A permitted PDF copy was attempted; local network name resolution failed. The exact retrieval record is [retrieval.json](retrieval.json). No local PDF or full-text review is fabricated. Earlier broad search output was truncated and was not read or used.
