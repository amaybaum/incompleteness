# V3 evidence closure: report (saved by the integration writer from V3's final message)

Commits on v3/evidence-20261128 (base e9d75a323dee65ce62a67562be78f2cf6bc97f9a):
- 0bae1fb33 Build the three BLOCK-KEY rename cases (postfreeze_controls.py)
- 6cd117adf Decide TT14 and RDIR-25 invariants from the gate's own checks (control_gate.py)
- 93aa3cd8c Retain the SW1 and SW2 sweep evidence and evaluate it in the gate (a1_controls.py, control_gate.py)

Runs (fixture-independent steps only; purity, a1-conformance, a1-controls need the unavailable fixture):
- base at e9d75a32: GATE_FAIL 323/114/182 (run.sh edd949e2…, gate result b6c0c006…)
- final at 93aa3cd8: GATE_FAIL 326/114/179; only BLOCK-KEY, RDIR-25, TT14 FAIL->PASS; no passing row changed;
  tool self-test PASS; gate self-test 30/30; gate rerun byte-identical (gate result 31925e7e…, rows.tsv 98feefc0…)

Per row (R6.GATE.17 classification, review information only):
- BLOCK-KEY: implementation-defect; three rename cases built via op C; FAIL->PASS; negative: removing cases -> FAIL.
- RDIR-25: implementation-defect; gate decides existing_conformance_controls_unchanged from the 18 other
  `execution --main --freeze` controls of the job being gate PASS; FAIL->PASS; negative: corrupting POSTF-1 -> FAIL.
  Limitation: a dependency whose record is deleted drops out of the set (the gate still fails on missing-id).
- TT14: implementation-defect; landing check evaluated through _landing_scope_problem with tool-base/preview,
  recorded as subject.landing_check; FAIL->PASS; negative: no tool-base/preview -> FAIL. Unattested at candidate F.
- O3-FILTER: unresolved; expectation-defect proposal for the owner (independent oracle, or prerun/declarative).
- RECON-ENUM: case 1 expectation-defect proposal (vs RC10, amended R6.RECON.15/16); five other cases unbuilt.
- RECON-OVERLAP: implementation-defect; no category-2 resolution route; 12 cases missing (task V3c).
- RECON-TRIAL: implementation-defect; reconciled-state trial unimplemented; 32 cases missing (task V3c).
- RTL2-BIND: planted case needs the trial (R6.RECON.23 (a)); waits on RECON-TRIAL (task V3c).
- FINDING-FORM/KEYS/LINEAGE, REASSESS-KEYS: 42 amendment-6 cases unbuilt (task V3b).

SW1/SW2: implementation-defect in runner and gate (R6.GATE.7/8 sweep; R6.CTRL.19, R6.EVID.4). Runner retains
base.json and per-site site-NNNN.json, case '' and restored, reports sites_swept and sites_holding; gate computes
per-site predicates and counts. Bounded synthetic check (7 sites): invariants hold, restored RESULT_EQUAL_CLEAN;
removing a site result or base -> FAIL. Open on real data: gate counts new FAIL tuples across the whole mutant
result, the runner's SW2 check only the site's own tuples (left as R6.GATE.8 states). Full sweep: 1,281 coverage
runs + 4 unmutated, about 2-4 h, CI only.

Template pin changes needed (rep/control-instance.json):
- gate/control_gate.py 48f9a00f… -> 20da8ab9…
- adapters/postfreeze_controls.py cdfb2a6e… -> ea4228ec…
- adapters/a1_controls.py 1e72032b… -> bab74093…

Reconstructed evidence of this session; not recovered original evidence.
