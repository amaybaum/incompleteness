# Common brief, combined programme (issue #2086), 28 December 2026
Start 09:38 UTC, end 12:38 UTC. First attempts due 10:20 (see your task). Goal: find out why observers inside a world meet quantum mechanics, by deriving or removing conditions of the reconstruction. Truth first: a clean "no" or a counterexample counts as much as a "yes".
**Worth, in this order:** a physical mechanism that removes several conditions; a condition derived from a weaker one; a general impossibility; a complete counterexample; a working model under one law; a quantitative theorem; a test in the laboratory; a refinement.
**For every proposed principle:** exact statement; physical reason; does it follow from OI (a whole with a one-to-one law on its states, seen by an observer inside), from an extra premise, or only in a model; does it secretly assume the result; what happens when more apparatus is reachable; errors.
**Keep apart:** consistent, sufficient, realisable, reachable for an observer inside, necessary, supported by experiment, derived from OI.
## Rules
- Write only in Q6/<your name>/ (Q6 = Q6). Read only what your task names, until the coordinator allows more. No web, git, GitHub, agents or transcripts. Nothing about #2061, #2064 or the blind comparison of #2067.
- Programs only through `Q6/run.sh <name> other <seconds<=60> <command>`, Lean through `Q6/lean.sh <name> <Module> [seconds<=60]` (file Q6/lib/OIBridge/<Module>.lean; Lean 4.33 with Mathlib; existing modules OIBridge.CellsLinks, CellsDim, CellsWords, CellsCounting, CellsTwo, CellsLinksModel). Processor time is shared and short: about 200 s per person. Think first.
- Exact arithmetic for exact claims. Controls that must fail do fail.
- Report: Q6/<name>/REPORT.md, at most 1,200 words, British spelling, plain words, short sentences, formulas where they help. For each claim: exact statement with all hypotheses, proof or computation, status (proved on paper / computed exactly / Lean / guess), strongest objection. List failed attempts.
- Hand back at most 200 words.
