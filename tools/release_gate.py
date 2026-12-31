#!/usr/bin/env python3
"""release_gate.py - one entry point for every pre-release check.

The checks accumulated over the correction rounds, none of which subsumes
another. Each exists because a real defect shipped past the others:

  toolchain_check      build.sh went missing and the duplicate unicode-fix
                       headers came back. All six other checks passed green on
                       a tree that could not be rebuilt at all.
  staleness_check      a .md was edited and its .tex/.pdf were not rebuilt.
                       bundle_check, mirror and citation audits all passed.
  mirror_check         a book CHAPTER was edited; chapters have no individual
                       .tex, so staleness_check stays green.
  baseline_label_check one handover doc named a superseded baseline archive
                       while its sibling was current. Strict --label pins the
                       expected number, since a tree where EVERY doc names the
                       same stale baseline passes the relative test.
  voice_check          correction rounds reintroduced revision narration that
                       AGENTS.md forbids, faster than review removed it.
  claims_check         a withdrawn result stayed asserted in a later sentence;
                       a file-level scope note does not rescue it.
  claims-controls      tools/claims_check_r4.py, the redesigned withdrawn-claim
  claims-r4-report     checker, runs beside claims_check: its controls block, its
                       scan reports without blocking (Issue #1565).
  duplicate_check      a scope note pasted at the head of every file put 16
                       identical copies inside the assembled book, and an
                       entire 8.6 section was duplicated in one paper.
  lean_axiom_check     a round shipped six results carrying sorryAx while a grep
                       over the build output reported the file clean: lake prints
                       the severity before the filename, so a pattern anchored on
                       FILE:LINE:COL matched nothing and silence read as success.
                       This check reads `#print axioms` -- the kernel's own report
                       -- and fails on the literal token sorryAx regardless of how
                       the surrounding diagnostics are laid out.
  archive_records_check
                       releases went out without research records that the papers
                       cite: the list in .gitattributes is written by hand, and
                       nothing compared it with the citations.
  coverage_check       theorems accumulated in the papers with no executable or
                       kernel coverage and nothing noticed, because every other
                       check compares artifacts to sources and none of them asks
                       whether a source statement is checked at all.
  legacy-records       the records of the rounds landed before V3, from round
                       V3-14: every record listed in
                       verification/infrastructure/legacy-records.json keeps its
                       blob, and no file is added under a closed namespace. The
                       manifest itself changes only as the governed work of a
                       native round whose receipt holds. Native rounds' own
                       records are kept by v3-receipts, not here.
  v3-self-test         tools/v3_verifier.py --self-test and --corpus, as
  v3-corpus            separate steps: regression evidence for the verifier's
                       implementation, which gates the build without being the
                       verdict itself.
  v3-receipts          the V3 verdict, from round V3-11: every receipt in the
                       tree, verified by tools/v3_verifier.py --receipts from
                       the commit that last wrote it, and, from round V3-14, the
                       round's record directory and seal record unchanged since
                       that commit. A receipt is data no other check reads, so
                       this step is where a native round whose receipt does not
                       hold, or whose records were rewritten after it held, can
                       reject a build.
  citation-roles       a research record cited commits reachable only from an
                       unmerged branch as the support of its checkpoint rows,
                       and no step read reachability (Issue #915). A record that
                       carries CITATIONS.json declares each full object id it
                       cites as support, provenance or external; a support id
                       must be a commit reachable from the commit under check.
                       Each support entry of main is a claim record; one the
                       commit no longer has needs a downgrade record matching
                       it, and its claim may not stand verbatim in the tree,
                       or, in its record's directory, reformatted or without a
                       reference that a support record claims on its own line.

Post-packaging, verify the DECLARED checksum against the shipped archive:
    python3 tools/baseline_label_check.py --verify-archive PATH --root TRANSFER

Usage:
    python3 tools/release_gate.py [--label bNNN] [--transfer DIR]

Exit 1 if any check fails. Run from the repository root.
"""
import os, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

def run(name, argv, cwd=ROOT):
    try:
        r = subprocess.run(argv, cwd=cwd, capture_output=True, text=True,
                           timeout=1800)
    except Exception as e:                     # noqa: BLE001
        return name, False, f"could not run: {e}", ""
    tail = [l for l in (r.stdout + r.stderr).strip().splitlines() if l.strip()]
    return name, r.returncode == 0, (tail[-1] if tail else ""), r.stdout + r.stderr

# Steps whose whole output is printed after the summary line: report-only steps, whose findings are
# the point of running them and would otherwise be reduced to their last line.
REPORT_STEPS = ("claims-r4-report",)
# Where the report-only withdrawn-claim step writes its structured report. CI does not set the
# variable, so there the JSON goes to the temp directory and the findings are visible in the job log;
# keeping the file as a CI artifact would need a change to .github/workflows/verify.yml.
CLAIMS_R4_REPORT = os.environ.get("CLAIMS_R4_REPORT") or os.path.join(tempfile.gettempdir(), "claims-r4-report.json")

def main():
    label = None
    if '--label' in sys.argv:
        label = sys.argv[sys.argv.index('--label') + 1]
    # the commit under check, located here because tools/v3_verifier.py reads no ref: the gate
    # names the commit, and a failed lookup leaves an empty argument, which the verifier refuses
    head = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True,
                          text=True).stdout.strip()
    checks = [
        # toolchain FIRST: every other check compares artifacts to sources, so
        # they all pass on a tree that has lost its build entry point and can
        # no longer be regenerated at all.
        ("toolchain", [sys.executable, "tools/toolchain_check.py"]),
        ("staleness", [sys.executable, "tools/staleness_check.py"]),
        ("voice",     [sys.executable, "tools/voice_check.py"]),
        # Controls on the gate itself. voice-scope keeps voice_check pointed at
        # the manuscript and only the manuscript; ci-gate-presence keeps this
        # gate wired into CI. Both are mutation-tested: each fails if the thing
        # it guards is removed.
        ("voice-scope", [sys.executable, "tools/voice_scope_test.py"]),
        ("ci-gate-presence", [sys.executable, "tools/ci_gate_presence_test.py"]),
        # artifact-placement: new audits and preregistrations stay out of the
        # verification/ root. One-directional against the migration manifest as
        # a grandfather list, so it survives the mechanical migration unchanged.
        ("artifact-placement",
                      [sys.executable, "tools/artifact_placement_check.py"]),
        # manifest-drift: the two forms of the migration manifest are rendered
        # from one mapping, and --check re-renders and compares rather than
        # trusting that nobody hand-edited a generated file. Needs no
        # particular layout, so it holds across the migration too.
        ("manifest-drift",
                      [sys.executable, "tools/build_migration_manifest.py", "--check"]),
        # archive-records: every research record the manuscripts cite is in the archive that
        # `git archive` writes. Fails when a citation is added without its .gitattributes line.
        ("archive-records",
                      [sys.executable, "tools/archive_records_check.py"]),
        ("claims",    [sys.executable, "tools/claims_check.py"]),
        # claims-controls and claims-r4-report: the redesigned withdrawn-claim checker,
        # tools/claims_check_r4.py (Issue #1565, DESIGN-r3 as amended by DESIGN-r4), beside the
        # blocking step above (owner decision, amaybaum, 2026-11-26T04:39:58Z, #1169 comment
        # 7182798225). Its controls block. Its scan is report-only: findings never fail the step, its
        # own failures (self-test, invalid or stale record, crash) do; the report's three sections
        # (findings in the current corpus, generated test cases covering the old checker's patterns,
        # known coverage gaps) are printed and written to CLAIMS_R4_REPORT. Making it blocking is a
        # separate reviewed change with the owner's approval.
        ("claims-controls", [sys.executable, "tools/claims_check_r4_test.py"]),
        ("claims-r4-report", [sys.executable, "tools/claims_check_r4_test.py", "report",
                              "--json", CLAIMS_R4_REPORT]),
        ("duplicate", [sys.executable, "tools/duplicate_check.py"]),
        ("mirror",    [sys.executable, "papers/oi_lattice_code/mirror_check.py"]),
        ("citation",  [sys.executable, "papers/oi_lattice_code/citation_check.py"]),
        ("architecture",
                      [sys.executable, "papers/oi_lattice_code/architecture_check.py"]),
        # dependency-label guard: a "(derived)"/Tier-label paragraph that cites
        # a section carrying a named condition. Strict: any hit fails the gate
        # (the check also runs its own self-test every time).
        ("dependency-label",
                      [sys.executable, "tools/dependency_label_check.py", "--strict"]),
        # coverage: every canonical theorem/lemma has a ledger entry, every entry's
        # fingerprint still matches the manuscript statement it certifies, every
        # named checker exists, and no level claims more than its checkers deliver.
        # This is the check against a proof that ships without ever being wired to
        # anything -- which no other check here can see.
        ("coverage",  [sys.executable, "tools/coverage_check.py"]),
        # lean-axioms: proof health read from `#print axioms`, the kernel's own
        # report, plus a hard fail on the literal token `sorryAx` anywhere in the
        # captured build output. This exists because a grep anchored on Lean's
        # diagnostic layout reported a file clean while six of its results
        # carried sorryAx -- lake prints the severity BEFORE the filename, so the
        # pattern matched nothing and silence read as success. Diagnostic
        # formatting is not a contract; the axiom report is.
        # --require-lake: without it a missing toolchain prints SKIPPED and exits 0,
        # which this runner would score as PASS. The gate must not report a
        # kernel-health check it never ran.
        ("lean-axioms",
                      [sys.executable, "tools/lean_axiom_check.py", "--require-lake"]),
        # lean-manuscript: the manuscripts against the whole kernel. Every cited
        # identifier resolves, no paragraph cites a superseded theorem without its
        # successor, every OIBridge module has a registry disposition, and every
        # anchor a current family names is present. This is the check against a
        # kernel strengthening that reaches the verification notes and guards and
        # never reaches the papers -- which no other check here can see.
        ("lean-manuscript",
                      [sys.executable, "tools/lean_manuscript_census.py"]),
        # legacy-records: the records of the rounds landed before V3 (round V3-14). Every record the
        # manifest lists keeps its blob and no file is added under a closed namespace; a changed
        # manifest is admitted only as the governed work of a native round whose receipt holds.
        ("legacy-records",
                      [sys.executable, "tools/legacy_records_check.py", head]),
        # v3-self-test and v3-corpus: the verifier's own regression evidence (round V3-14), kept
        # apart from the verdict so a defect of the implementation is named as such.
        ("v3-self-test",
                      [sys.executable, "tools/v3_verifier.py", "--self-test"]),
        ("v3-corpus", [sys.executable, "tools/v3_verifier.py", "--corpus"]),
        # v3-receipts: the V3 verdict (round V3-11). Every receipt under verification/receipts/,
        # verified from the commit that last wrote it, with the round's record directory and seal
        # record unchanged since then (round V3-14); a receipt that does not hold, or a
        # repository too shallow to decide, fails the gate. It and legacy-records need full
        # history, so the workflow's Mathlib bridge job checks out with fetch-depth: 0.
        ("v3-receipts",
                      [sys.executable, "tools/v3_verifier.py", "--receipts", head]),
        # citation-roles: AGENTS §A.42 items 2-3 for records that carry CITATIONS.json. A support id
        # is a commit reachable from the commit under check; a claim record of main the commit no
        # longer has needs a matching downgrade record, its claim no longer standing; and a
        # provenance id names an object when it lands.
        # Reachability needs full history, as v3-receipts does.
        ("citation-roles",
                      [sys.executable, "tools/citation_roles_check.py", head]),
    ]
    # baselines are named in the TRANSFER's docs, not the manuscript tree, so
    # point the label check there when a transfer path is supplied
    lab = [sys.executable, os.path.join(HERE, "baseline_label_check.py")]
    if '--transfer' in sys.argv:
        lab += ["--root", sys.argv[sys.argv.index('--transfer') + 1]]
    if label:
        lab += ["--label", label]
    checks.insert(2, ("baseline-label", lab))

    print("release gate")
    print("=" * 68)
    failed = []
    for name, argv in checks:
        n, ok, tail, out = run(name, argv)
        print(f"  {'PASS' if ok else 'FAIL'}  {n:16s} {tail[:60]}")
        if n in REPORT_STEPS:
            print("\n".join("        | " + l for l in out.rstrip().splitlines()))
        if not ok:
            failed.append(n)
    print("=" * 68)
    if failed:
        print("release gate: FAILED -> " + ", ".join(failed))
        print("(rerun the individual check for file/line detail)")
        return 1
    if not label:
        print("release gate: PASS  (note: --label bNNN not given, so the "
              "baseline check ran in relative mode only)")
    else:
        print("release gate: PASS")
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
