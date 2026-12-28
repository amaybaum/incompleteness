# Verification package

## Marks
- **Lean**: the statement is proved in Lean 4 with Mathlib, without `sorry`, with the three standard axioms only.
- **paper, 2**: a proof on paper, confirmed by a second author. In most cases the second author first derived the claim from its bare wording.
- **computed**: an exact program, confirmed by a program of another author where the text says so.
- **paper**: one author only. No headline rests on this mark alone.

No outside specialist took part. All authors, critics and readers are independent runs of an AI system that share training. Agreement between them is weaker evidence than agreement between people. The Lean kernel is the only check that doesn't depend on them, and it checks proofs, not whether a hypothesis fits nature.

## Who checked what

| Result | First author | Independent derivation | Line-by-line check | Lean |
|---|---|---|---|---|
| One question, one gradual record | K1 | A | A | full |
| Connection follows from the record | A (three numbers), F1 (any) | K1, A | A, K1 | see `LEAN.md` |
| Single-cell readings are enough (no rules) | E | K1 | K1 | full |
| Replaceability instead of "unlinked"; the hidden-hand world | E | K1 | K1 | no |
| Five conditions, complete proof | B, from all; LN in Lean | – | K2, twice; K2 also reviewed the meaning of the Lean statement | full for at most three numbers |
| The theorem survives small errors | E | – | K1 | no |
| Shared-axis worlds | F1 | K2 | K2 | no |
| What the whole must contain | C | D | D | no |
| Records that can be undone, and facts | D | A | A | no |
| Exchange of like cells; closed stock | A | K1 | K1 | exchange |
| Closed stock: what it gives, hidden signs | B | – | K2 | no |
| What can be made from known cells | K1, B (first step) | – | K2 | no |
| One cell holds one bit | E | D | D | no |
| A whole that works, with amplitudes put in | C | D | D | no |
| The quiet hidden state | F2 | K1 | K1 | no |
| Amplitudes in the whole (known theorem) | F1 | – | C | no |
| Gradual record with a quiet start | B | F1 in part | E, K1 | full |
| Decision without a trace | A | F2 (other road) | K1 | core; not the disc |
| One question, one decision (Theorem T) | A | K1 | K1 | no |
| Undoing is needed | A | – | B | m ≥ 4 |
| No separate hidden parts | F1 | B | B | finite form |
| Decisions and protection | F2 | C | C | two-cell core |
| Machine that decides, renews and restricts | C | F2, own program | F2 | no |
| Surroundings and threshold 1/2 | D | K2 | K2 | no |
| Error bounds | E, B | K2 in part | A, K2 | no |

**The final reader** had seen nothing before. They followed all eleven steps of the main proof without finding an error, and asked for 14 changes, mostly where the summary said more than the files. All were made (`CORRECTIONS.md`). They couldn't judge the Lean definitions, the proofs behind `WHOLE.md` and `REASONS.md`, or the literature.

## Rerun
- **Lean:** in `verification/lean-mathlib/`, `lake build` builds all modules. The automatic check "Mathlib bridge" does this at every commit and prints the axioms.
- **Programs:** `programs/<author>/<name>.py`, Python 3, no installation beyond NumPy where imported; each runs for under a minute. All 59 were run again from a clean copy; one had a wrong file path, now repaired.
- **Seal:** `plan/SEAL.txt` lists checksums of the first attempts, computed before anyone saw another's work. In the published copies machine paths are shortened, so some published files differ from the sealed bytes; the content is the same.
- **Checksums** of this folder: `SHA256SUMS`. Check with `sha256sum -c SHA256SUMS`.

## Not checked
- Errors for many cells and many contacts.
- Prior literature beyond a short search; claims of novelty are not made.
- Whether nature's cells meet the conditions.
