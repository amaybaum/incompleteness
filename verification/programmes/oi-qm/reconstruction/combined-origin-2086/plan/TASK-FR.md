# Task: fresh final reader
You haven't seen this work. Read the finished package as its intended reader would: the owner of the programme, a careful person who isn't a specialist and who has to take decisions from it. Then read it again as a sceptical physicist.

Folder: `Q6/FR/OUT_READ/`. Start with README.md, then RESULTS.md, REASONS.md, PROOF.md, WHOLE.md, FACTS.md, MAP.md, ASSUMPTIONS.md, ROBUSTNESS.md, FORMATION.md, AUTONOMY.md, LEAN.md, VERIFY.md, CORRECTIONS.md, NEXT.md, INTEGRATION.md, HANDOVER.md.

Look for:
1. Claims that are stronger than their support: compare the README with the files, and the Lean claims with the Lean statements (`Q6/lib/OIBridge/CellsFive.lean`, `CellsConnect.lean` (structure FiveRecord), `CellsNoRules.lean`, `CellsNotLocal.lean`, `CellsUndoNeeded.lean`).
2. Contradictions between files, or statements that an older version left behind.
3. Sentences that a careful non-specialist can't follow; words used before they are explained; internal labels.
4. In PROOF.md: follow every step you can; name the first step you can't follow and why.
5. Do the seven answers in README answer the questions asked? Is anything promised that isn't there?
6. The next decision in NEXT.md: is it really the most consequential, and is its rule for success clear?

Rules. No web. Don't open anything outside this folder and the named Lean files; no git, no GitHub. Don't edit anything in OUT. Don't run Lean. Don't start other agents. British spelling, plain words.

Write `Q6/FR/READING.md`, at most 1,000 words: first a verdict in three sentences; then a table: file, exact sentence, what is wrong, exact replacement; sorted by importance; then the first hard step of the proof; then what you couldn't judge. Hand back at most 120 words.
