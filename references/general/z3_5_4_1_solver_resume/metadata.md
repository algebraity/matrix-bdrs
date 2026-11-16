# Official Z3 5.4.1 source for solver-check lifetime

- Project: Z3Prover/z3, the official Z3 repository.
- Installed package: z3-solver 5.4.1.0, loaded from the read-only
  verification environment.
- Official tag: `z3-5.4.1`.
- Tag commit: `145c0c51570a357cc558ce898ce77573ba9d4fbf`.
- Primary repository: <https://github.com/Z3Prover/z3/tree/z3-5.4.1>.
- Inspected 2026-11-16 UTC through the GitHub read connector. Relevant
  complete source files and API construction/check paths were reviewed.
- The installed `z3.py` is byte-identical to the official tagged source,
  Git blob `9fcc3b53a07e032e69e7888d92cf090dd9d873a4` and SHA-256
  `3c660d753a41ac5dbae8f6009fdab33c0f39a50212140294ddd5a7d62fe638e8`.
- Local package API headers separately document the from-scratch contract.
  The binary reports 5.4.1.0 and is hashed in the audit receipt. This is
  not an independent reproducible-build proof of the shared library.
- Primary complete snapshots are under [source](source); every snapshot
  is verified against the GitHub Git blob identifier in
  [fetch manifest](FETCH_MANIFEST.json).
- License: MIT. The unmodified upstream [license](source/LICENSE.txt)
  and source copyright notices are included. Copying these source files
  is permitted under that license. The much larger matching Python file
  is not duplicated here; its installed/source identities are recorded.
- This is an implementation/API contract audit, not a mathematical
  convergence theorem, solver proof or production-query result.
