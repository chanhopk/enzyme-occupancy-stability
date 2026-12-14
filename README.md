# Enzyme occupancy and catalytic rate variation in the linear stability of substrate cycles (Software and Verification Archive)

The two-bound stability alternative in flux coordinates. The correspondence between reactions and the flux coordinates is explained in the article. No experimental validation is claimed.

## Reproduction

Run `bash reproduce.sh` in the extracted directory. See [the supplement](README_SI.md) for the separate Lean build and the pinned dependencies. The statement-only challenges are comparison inputs. They are excluded from the proof library. The exported axiom report lists 15 declarations.

## Main results

- Theorem 1 — [`CyclicDualPhos.Build.cap_alternative`](lean/CyclicDualPhos/CapsTheorem.lean)

## Citation

[Article](https://doi.org/10.5281/zenodo.25202608) · [Verification archive](https://doi.org/10.5281/zenodo.25202616) · [Version 1.0.0](https://doi.org/10.5281/zenodo.25202617)
