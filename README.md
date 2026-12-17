# Applied Hodge-Jacobi Computational Physics Special Series Vol. III - Lean 4.36.0 Formal Verification Archive

**Mathlib-free Lean 4.36.0 / Lake 5.0 (`AppliedHodgeVol3` + `AppliedHodgeVol3Audit` + `verify_applied_hodge_vol3.py`)**
100% standalone formal + numerical verification archive for *Applied Hodge--Jacobi Computational Physics Special Series --- Volume III: Symanzik Partitioned Symplectic Integrators, Doran--Morgan Special Geometry, BCOV Holomorphic Anomaly Equations, and K3 Hodge-Lattice Structures* (`v2.0-Quad-Final`):

- **Preprint DOI (Live):** https://doi.org/10.5281/zenodo.25235344
- **Companion Software DOI (Live):** https://doi.org/10.5281/zenodo.25295693
- **Lean 4.36.0 Archive DOI (Live):** *(insert Zenodo Archive DOI once minted)*
- **Upstream Live Lean Anchors:** Applied Hodge Vol. II https://doi.org/10.5281/zenodo.25244653 (76/76, Preprint `10.5281/zenodo.25195497`, SW `10.5281/zenodo.25234955`) | Applied Hodge Vol. I https://doi.org/10.5281/zenodo.25195064 (63/63, Preprint `10.5281/zenodo.25158842`, SW `10.5281/zenodo.25190363`) | Hodge Vol. IV https://doi.org/10.5281/zenodo.25158601 (74/74) | Hodge Vol. III https://doi.org/10.5281/zenodo.25123807 (157/157) | Hodge Vol. II https://doi.org/10.5281/zenodo.25094684 (84/84) | Hodge Vol. I https://doi.org/10.5281/zenodo.25046523 (50/50) | TriBody Vol. IV https://doi.org/10.5281/zenodo.25009624 (66/66; Vols. I--IV: 249/249) | Foundry Anchor (`QdVol7Core`) https://doi.org/10.5281/zenodo.24883898 (95/95; Core + QD Vols. I--VII: 562/562) | Applied Vol. VIII https://doi.org/10.5281/zenodo.24626629
- **Archive Role:** 100% standalone single-file Lean 4.36.0 verification repository (zero Mathlib, zero cross-volume imports, zero theorem overlap with `QdVol7Core`, `TriBodyVol1..4`, `HodgeVol1..4`, or `AppliedHodgeVol1..2`), bundled with `verify_applied_hodge_vol3.py` under `BDS-POLICY-NO-LEAN-OR-RAW-PYTHON-IN-PAPERS-2026-12-15`
- **Kernel Audit:** Audited via `lake exe applied_hodge_vol3_audit` (**89/89 `KERNEL_ONLY`** theorems in `generated/proof-manifest.json`, `0 sorry`, `0 Classical.choice`, `0 SAT_LRAT_CERT`, `0 native_decide`, replayed clean via `lake env leanchecker -v AppliedHodgeVol3`)

## Core Paper Contracts (Appendix A Blueprint & Monograph Gates)

- `IVV-APPHODGE-V3-01` — Symanzik partitioned symplectic composition, order conditions, & energy/invariant conservation gates
- `IVV-APPHODGE-V3-02` — Doran--Morgan Picard--Fuchs differential operator & special-geometry period identities
- `IVV-APPHODGE-V3-03` — BCOV holomorphic anomaly recursion & genus-expansion algebraic consistency
- `IVV-APPHODGE-V3-04` — K3 Hodge-lattice intersection pairing, discriminant, & exact integer invariants
- `AppliedHodgeVol3.applied_hodge_v3_quad_final_closure` (Master Quad-Final Closure Gate, 89/89 theorems)

## Formalized Architecture (`AppliedHodgeVol3.lean` + `AppliedHodgeVol3Audit` + `verify_applied_hodge_vol3.py`)

1. **Symanzik Partitioned Symplectic Integrators (`IVV-APPHODGE-V3-01`):** Exact algebraic verification of symplectic stage maps, composition symmetry, and discrete structural invariants across the `v2.0-Quad-Final` blueprint.
2. **Doran--Morgan Special Geometry (`IVV-APPHODGE-V3-02`):** Exact polynomial/rational identities for Picard--Fuchs operators, monodromy matrices, and period-vector relations with zero floating-point drift.
3. **BCOV Holomorphic Anomaly Equations (`IVV-APPHODGE-V3-03`):** Kernel-verified algebraic recursion relations governing propagator-level holomorphic anomaly closure.
4. **K3 Surface & Hodge-Lattice Structures (`IVV-APPHODGE-V3-04`):** Exact integer lattice pairings, unimodular/determinant witnesses, and combinatorial invariants for K3-type structures.
5. **Standalone Pure-Python IV&V Verifier (`verify_applied_hodge_vol3.py`):** Zero-dependency Python 3 verifier confirming all `4/4` `IVV-APPHODGE-V3-01..04` gates (`v2.0-Quad-Final`) and parity with the Lean 4.36.0 kernel proofs.

## Formal Scope (Strict Scope Boundary & Governance)

- **Governance (`ZERO_PRIZE_OR_CLAY_INSTITUTE_AFFILIATION`):** Strictly finite-lattice algebraic, polynomial, differential-operator, and exact integer lattice identities; zero Millennium Problem or Clay Mathematics Institute claims.
- **Proven in Mathlib-Free Lean 4.36.0 (`KERNEL_ONLY`):** All 89 audited theorems recorded in `generated/proof-manifest.json` (`0 sorry`, `0 Classical.choice`, `0 native_decide`).
- **Outside Lean Scope (Verified Numerically):** Floating-point integration trajectories, continuous ODE/period evaluations, and numerical tolerance checks verified independently in `verify_applied_hodge_vol3.py`.
- **Unified Foundry Baseline:** Advances the Unified Purist Foundry from 1,315 verified theorems (25 live archives) by +89 verified theorems to **1,404 `KERNEL_ONLY` theorems across 26 live archives**.
- **Policy Allocation (`BDS-POLICY-NO-LEAN-OR-RAW-PYTHON-IN-PAPERS-2026-12-15`):** LaTeX preprints exclude embedded Lean files and raw Python code; all formal proofs and IV&V scripts are archived standalone here.

## Build & Verify

```bash
sha256sum -c SHA256SUMS
lake build && lake exe applied_hodge_vol3_audit && lake env leanchecker -v AppliedHodgeVol3
python3 verify_applied_hodge_vol3.py --run-lean
```# APPLIED-HODGE-VOL-III-SYMANZIK-DORAN-MORGAN-BCOV-K3-Lean_Formalization
