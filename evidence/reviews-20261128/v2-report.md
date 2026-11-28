# V2 runners for the 23 rows with no runner: report (saved by the integration writer from V2's final message)

Branch v2/runners-20261128 (base e9d75a32), head f05f350ab9c024fcd20e675cc392b87cdfabad34; preserved on GitHub as
tools/a1-v2-runners-20261128. Files: new adapters/r6_row_controls.py; conformance_controls.py (4 lines);
engine_controls.py (18 lines). Gate (no --tool-preview, same arguments both runs): 323/114/182 -> 327/114/178;
no previously passing or non-target row changed. Gate result sha256 f6c7b181….

PASS (4): CTX-INDICATOR (R6.CTX.8), HP-SEMCLASS (R6.HP.5), HP-RECORDS (R6.HP.14), REPRO-PYVER (R6.CTRL.12,
R6.REPRO.3; needs a second CPython minor version in CI). Each with a negative check that makes the gate FAIL.
Runner present, FAIL because the tool lacks the measured property (15): VD3-COUNT, VD3-CONTEXT (VD-3 defect),
VD2-HP-SEARCH (VD-2 defect), OUT-ADAPTERS (adapter input hashes), OUT-EXPLAIN (explanations and schema),
CONFIG-REFS (executed_suffixes, R6.RECON.33 checks), LC-7 (configured derived set), DELEG-RECDIR (execution/
enumeration), HIT-REPLACEMENT (op C review terms on replacement images), RECON-FIELDS (cases 5-8 unbuilt),
REVIEW-SCHEMA (R6.RECON.31 verdict/method), RECON-SCHEMA (R6.RECON.29-34 key tables), SUPERSEDES-RESOLVE
(R6.REC.17 first-parent resolution), RT-SHIFT, RT-M (need the A1 world at F and T1'; hooks in a1_controls.py).
No runner (4): DELEG-REGEN (no regeneration classes in the engine), RESOLUTION-SCHEMA (no resolution fixture),
PROF-PARAMS-LINT (needs F's rule file), PROF-LANDING-LIST (needs a landing record the tool writes none of).
Hooks: template pins for conformance_controls.py e0925731…, engine_controls.py cd2f3411…, new
r6_row_controls.py 4bf7a60e… (else TR52); a1_controls.py calls rt_shift/rt_m; gate: RT-SHIFT file-set site
selector, multi-run cases ("X, or Y"; 950-mutant id list).
Reconstructed evidence of this session; not recovered original evidence.
