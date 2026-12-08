# Three disjoint blocks of five consecutive integers: the least endpoint (PP-0015)

**Preflight candidate, not yet built.** Standalone Lean v4.36.0 package for Postprint PP-0015 v1.0, source dated 2026-12-08. No upstream acceptance or proof certification is claimed.

## Source & Attribution

- **Author:** Sven Hardy Benson (Svyable).
- **Source:** [Postprint PP-0015 v1.0](https://github.com/Svyable/postprint/tree/df78849fb9b7f605940bbf983a0ad7718ee27b60/docs/papers/three-five-blocks), immutable commit `df78849fb9b7f605940bbf983a0ad7718ee27b60`.
- **Source license:** [MIT](https://github.com/Svyable/postprint/blob/df78849fb9b7f605940bbf983a0ad7718ee27b60/LICENSE), copyright 2026 Sven Benson. Formalization package: Apache-2.0.
- **AI assistance:** ChatGPT contributed to discovery, arithmetic, exposition and the Lean candidate.
- **Registry lead:** [PALOMAR-2026-12-08-000043 v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-08-000043&version=1), supplied by the project maintainer. The public entry and data JSON could not be retrieved in this session. Its statement, source commit, proof and review must be matched before this is described as certification of PP-0015.

## Main Results

| Source result | Lean declaration (namespace `Papers.postprint_pp_0015`) |
| --- | --- |
| Definition of B(a), Section 1 | `block` |
| Three-block product | `product` |
| Theorem 1, first and second explicit solutions | `first_witness`, `second_witness` |
| Theorem 1, bounded iff classification | `classify` |
| Theorem 1, least possible largest endpoint | `endpoint_lower_bound`, `endpoint_attained` |

## Formalization Notes

The source requires positive starting indices, disjointness in increasing order, and largest endpoint at most 52 for the classification. The unbounded endpoint lower bound does not assume an upper endpoint cutoff. All definitions use natural numbers, equivalent to the source's positive integers. The proof candidate reduces the 49 possible first starts to private finite rows, using the integer square root characterization. No source manuscript is committed. The paper's implication for #930 is contextual, not a resolution of the open conjecture.

The independently rerunnable arithmetic verifier in Postprint enumerates 9,880 admissible triples and finds exactly two. The Lean candidate has no admitted proof commands or extra axiom declarations in its text; compilation, elaborated statement review and axiom checking are outstanding. The 4.36.0 package pins PaperLib and its inherited dependencies to the same revisions as the existing `other/lipics-ccc-2026-13` package. No manual status.axioms or built proof status is claimed.

## Required preflight

From this package directory:

```sh
lake exe cache get
lake build --no-ansi -q
FP_DIR=.lake/packages/PaperLib
python3 "$FP_DIR/scripts/fix_lean_lint.py" --check Papers/postprint_pp_0015
lake exe runLinter --no-build Papers.postprint_pp_0015
lake exe module-system Papers.postprint_pp_0015
lake exe axioms --root Papers
python3 "$FP_DIR/scripts/check_source_options.py" Papers/postprint_pp_0015
python3 "$FP_DIR/scripts/formalization_yaml.py" validate formalization.yaml
```

After these pass, run the non-arXiv doctor preflight for slug `postprint-pp-0015`, year 2026, category `other`, inspect exact elaborated declarations, and confirm Google CLA status before opening an upstream PR. Do not present this package as an independently verified formalization until the gates pass.
