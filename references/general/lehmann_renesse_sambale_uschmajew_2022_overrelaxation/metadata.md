# Lehmann–von Renesse–Sambale–Uschmajew: overrelaxed Sinkhorn

Agent4, 2026-11-17 UTC. Primary-source review; no theorem adopted.

Tobias Lehmann, Max-K. von Renesse, Alexander Sambale and André Uschmajew,
*A note on overrelaxation in the Sinkhorn algorithm*, Optimization Letters
16 (2022), 2209–2220. DOI [10.1007/s11590-021-01830-0](https://doi.org/10.1007/s11590-021-01830-0).
The complete publisher HTML, all four sections and proofs/references, was
read. The [publisher PDF](https://link.springer.com/content/pdf/10.1007/s11590-021-01830-0.pdf)
has twelve pages. [paper_extracted.txt](paper_extracted.txt) retains every
indexed text line of that PDF; figures are excluded. The article is
licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with
copyright retained by its authors. The text extraction is attributed and
unmodified apart from its explicit source/format header. Network access
from the shell did not permit downloading original PDF bytes; the
retrieval record preserves that failure rather than claiming a download.

The paper studies successive multiplicative relaxation of BOTH scaling
factors, with one parameter omega. Its global theorem requires
0 < omega < 2/(1+Lambda(K)); its local theorem uses 0 < omega < 2.
These are not the fixed unit-inertia column recurrence in this project.
No unrestricted three-column work estimate follows.

The following is our direct premise check, rather than a claim from the
paper. At a balanced point, let lambda in (0,1) be an ordinary Sinkhorn
eigenvalue. Our actual pair mode has characteristic polynomial

    z^2 - 2*lambda*z + lambda.

For the paper's relaxed two-factor step, block elimination gives

    z^2 + [2*(omega-1)-omega^2*lambda]*z + (omega-1)^2.

In particular omega=2 has constant term 1, whereas our constant term is
lambda. Its endpoint cannot be substituted for our iteration, and the
paper's global relaxation interval does not include that endpoint.
Neither algorithm nor inertia is changed. There is no imported result,
formal client, numerical test, solver query or convergence claim.
