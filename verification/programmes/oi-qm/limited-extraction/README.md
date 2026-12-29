# Can observers remember everything and still not find out everything? Independent round of 29 December 2026

Research record. A draft, not for merging. The answer is in [`REPORT.md`](REPORT.md).

**Status.** AI investigators, AI critics and Lean. No human specialist has reviewed anything here. The laws are examples built by hand; none is proposed as OI's law. No premise, manuscript or status of an earlier result is changed.

## Main results

| Result | Evidence |
|-----------------------------------------------------------------|-----------------------------|
| A reversible, local, uniform law answers every late question about its records exactly, while all that its memory ever held names at most one digit per record field. With a gentle contact, or with tokens that stay, the limit is gone | Lean (`record/LEAN/LocalLaw.lean`) |
| If contacts can be done one after another and undone, some contact writes a digit into a fact, and facts are copied without reaction, then reading without any trace is possible too. Symmetries and additive conservation laws alone don't prevent it | Lean for finitely many states; paper |
| Three laws with matter, inertia, records and decisions together, each with a different price for the limit | Paper; for the third (a counter) the limit is in Lean |
| For cells that are pairs of digits mod a prime, a protected digit that decides and waste that may return exclude each other, under stated conditions | Paper, with cited classification theorems; one part in Lean |
| Chains held together by energy, with exact energy and momentum, inertia and a top speed | Paper; a simpler relative in Lean |
| All laws here are local and stay within Bell's limit. What a law underneath would have to give up, and by how much | Paper |

**In every example the decisive rule is written in by hand.** Why nature should have one is open.

## How it was run

Two investigators on copying (one building, one attacking), one on observers, three on matter and waves, one on Lean, three critics, one final reader and a coordinator. Each first report was sealed with checksums before anybody else read it. Later files answer the critics. **Where a critic and a report disagree, the critic's correction applies**; `REPORT.md` uses the corrected statements. The round used the completed programmes #2097 (at `9826036d`) and #2101 (at `7f81170a`) and the earlier rounds #2095 (at `0a5d772f`) and #2103 (at `ff995066`). #2098 was not opened.

## Contents of `record/`

| Folder or file | Content |
|---------------------|--------------------------------------------------------------------------|
| `S1`, `S2` | copying: first reports, answers to each other (`CROSS`), repairs, a no-go on principles (`S1/PRINCIPLE`), sealed laboratories and Bell (`S2/SEALED`, `SEALED-REPAIR`), both strengths impossible in a class (`S2/BOTH-NO`) |
| `O1` | observers with half-known supplies; matter and information in one law (`ONELAW`, `REPAIR`, `BOTH-YES`) |
| `M1`, `M2`, `W1` | matter rules, their repairs, thick bodies, drops |
| `LEAN` | sixteen Lean files; `REPORT.md` there says in words what is proved and what isn't |
| `K1`, `K2`, `K3` | critics; `R` final reader |
| `MAIN` | claims list, literature notes, the exact test number |
| `*.first.sha`, `FREEZE.sha256` | checksums of the first reports and of the whole round |

Files in `record/` are kept as they were at the freeze, errors included. Exceptions in this copy: local paths in `run.sh`, one administrative note in `SEAL/AMENDMENTS.md`, and compiled programs are left out. The sealed plan with the forecasts isn't included; its SHA-256 is `13267dfeea6afc8e103adc2ab65c81ba1536bcc0d2f2128af2effb12d8bd667a`. `REPORT.md` is the frozen report with two sentences on sources shortened. After the first seal, the Lean report and two checksum lists were extended.

The Lean files need Lean 4.33.0 and Mathlib v4.33.0. Continuous integration doesn't build them. Each prints its axioms: only `propext`, `Classical.choice` and `Quot.sound`.
