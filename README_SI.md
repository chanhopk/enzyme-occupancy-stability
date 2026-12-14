# Online Resource 1

Enzyme occupancy and catalytic rate variation in the linear stability of substrate cycles

Journal of Mathematical Biology

Author and corresponding author: Chan Ho Park

Department of Chemistry, Sejong University, Seoul 05006, Republic of Korea

chanho@sju.ac.kr

## Contents

The archive contains the Lean proof of the flux criterion in Theorem 1,
independent kernel comparison records and exact arithmetic checks for the
two examples. The integrity manifest lists all archive entries except itself.
The axiom report covers 15 declarations.

The declaration CyclicDualPhos.Build.cap_alternative in
lean/CyclicDualPhos/CapsTheorem.lean states the two alternatives of
Theorem 1 in flux coordinates. The article explains the reaction labels
and reconstruction of the state perturbation.

## Integrity

From the extracted directory, run the following command before rebuilding.

    shasum -a 256 -c SHA256SUMS

On systems using GNU coreutils, use sha256sum -c SHA256SUMS instead.
The manifest covers every other file in the archive.

## Exact values

Run `bash reproduce.sh` from the extracted top directory with Python 3.11 or later. There are no third-party Python dependencies. The script regenerates the manuscript macros, compares the certificates with the stored results and fails on any discrepancy. The input grid in verification/signs.json contains signs from polynomial division and root counts. The independent replay uses rational arithmetic and Bernstein subdivision. A positive certificate lists subintervals and the minimum Bernstein coefficient on each. A negative certificate gives an exact point in the unit interval. The additional physical calculation concerns the open three-site response, not a full simulated cycle.

## Formal proof

In lean/, use the toolchain in lean-toolchain and the pinned Mathlib revision in lake-manifest.json. Run `lake exe cache get` if the dependency cache is not yet available, then `lake build` and `lake env lean AuditAxioms.lean`. Compare the declarations with AXIOMS_REPORT.json. The entry point is CyclicDualPhos/CapsTheorem.lean, which imports the two branches of the proof. The build does not import the statement-only challenge files in ComparatorChallenges/. Those are separate inputs to the Lean Comparator, with independent kernel logs in audit/. The ordinary Lake build does not rerun the containerized Comparator.

The result uses a finite permutation of site fluxes for exclusion and finite paths of physical reaction factors for construction. The per-site mass-action elimination is checked by mass_action_port. The passage from the labelled reaction list to these coordinates, including the ordering of the path labels, is explained in the article. No global state Jacobian is generated. The proof checks the existence of finite choices and does not output the minimal number of stages or an explicit closed rate vector.
