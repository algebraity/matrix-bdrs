# Independent full entropy/elasticity audit

Agent4, 2026-11-16T15:02:03.157296+00:00. All four proof sections and the complete standalone checker PASS. Proof `25f202ecfab34b61d469abb6df937e0db0e5103d60709672b4ee00b2e83a4ddd`, checker `d6689cba0ae5938edae06a43dc2dd9fb88300a9300ef5d4e6649fe9bfc23ea04`. The exact75-case replay is [recorded separately](AGENT4_REPLAY.json), without modifying previous artifacts.

The Bernoulli mixture uses the actual positive scalar next state. Convexity is in the second KL argument and has strictly positive second derivative; expanding each logit gives exactly the displayed fixed-row psi and the cross term(a−p)v. The strictness and zero-variance branches are separated without dividing by mu or v. The derivative W'=(1−mu)(p−a) and both integral orientations in the static potential comparison are correct.

For the damping bound, differentiating xT'/T gives mu(1−mu)+x²T''/T. The reciprocal map is the genuine row-swap diagonal1/T(1/x), with the same column masses and inverted rho, so its concavity supplies the other sign. The logit derivative is taken only for nonconstant ratios, where0<mu<1. Its finite-interval integral gives exactly the odds bounds checked rationally as min(x/y,y/x) and max(x/y,y/x).

The source independently reconstructs the probability moments and their derivatives, checks the rational derivative and reciprocal identities, and covers constant/repeated supports, equal states and large contrasts. It does not evaluate a candidate-energy change or prove trajectory inequalities. In particular the separate plateau-energy counterexample is consistent with all of these entropy/elasticity controls. No global convergence or production solver cut follows. Specialized formal binding and independent compilation remain separate.
