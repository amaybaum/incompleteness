# V1 fixture recovery: checkpoint (RECONSTRUCTED evidence)

Everything in this folder is RECONSTRUCTED in this session (2026-11-28). None of it is recovered original evidence.

## Progress

1. Detached worktree `wt/` at e9d75a323dee65ce62a67562be78f2cf6bc97f9a created from the shared store.
2. Private bare repo `repo.git/` with the shared store as a read-only alternate. All new objects go there.
3. Read: workflow `suite` job, AMENDMENT-11 §2.1/§2.2, staging r2 §2/§3, rep_instance.py, a1_controls.py
   (bind_control_instance, k1_graph, execution_control_config), control_gate.py (_rep_* helpers), transition.py.
4. Synthetic T_land = the workflow's own preview merge of 9be526b6 and e9d75a32 (fixed identity and date):
   3a770da46717847eb9fe33aeab64dc595fd5fcf3, tree 2c09756d939ba814c5ffe51840edc7dff716ad30, 103 changed paths,
   all 100644 (computed in repo.git only).
5. Next: write build_fixture.py, build B, S, M_rep, run twice, then run the fixture-dependent steps.
6. build_fixture.py written; two builds in distinct private repos (repo.git, rebuild.git) gave byte-identical
   bindings.json: T_fix 3a770da4, B 8055b02c, S c6759f06, M_rep 544a7d3c.
7. Probe: suite-guard pins match (69 files + workflow); staged purity PASS 0 findings; a1_controls --only rep,k1:
   K1-GRAPH PASS, REP-BUILD PASS (fixture mode). Full suite run started (run_suite.sh, out run1/).
8. run1 (S c6759f06): gate 366 PASS/190 NOT RUN/63 FAIL; a1_controls terms group crashed: CFG pinned 0 hit-classification records. Added gr58-hit-classification-v3 to CFG records -> S 3651f8d1 (B, M_rep unchanged). Recipe now takes --main/--tool. run2 started.
9. Coordinator notes addressed: recipe takes --tool/--main. At tool 9f7a4ed9 the recipe gives T_fix 694a8fba, B af71ee84,
   S 9d9f38b5, M_rep 83ba8626 (two builds identical); CFG pins exactly the 70 tool files + workflow of 9f7a4ed9.
   Probe at 9f7a (worktree wt-9f7a): K1-GRAPH PASS, REP-BUILD PASS; staged purity FAIL 27 findings (23 register-caps in
   engine code; 2 literal 'hit-classification', 2 literal ': ' matched in the configuration). At e9d75a32 purity PASS.
   No fixture commit changes any of the five push-trigger paths (S inherits 28 files there from main unchanged).
10. run2 (S 3651f8d1): gate 366/193/60 FAIL. Engine lint: class prefixes with trailing '/' are 'not path' (R6.RECON.34). Prefixes now without slash -> e9d7: B f04374d7, S 91e2bb1a, M_rep ae844d26; 9f7a: B c462cded, S ce51eb6f, M_rep fe7c3469. run3 started at e9d7.
