# Is the contact rule forced?

WIP / UNVERIFIED. Research draft, not for merging. Investigators and critics are AI participants; no human specialist has reviewed this. Issue: #2104. Builds on #2120.

- [`REPORT.md`](REPORT.md): result, objections, evidence, recommendation
- [`PLAN.md`](PLAN.md): question, class, the two extra conditions, stop rule, published before the first returns
- `SEALED-NOTE.sha`: checksum of the coordinator's sealed forecasts; the note is `record/MAIN/NOTE.md`
- `record/`: first returns, later cards, programs and Lean files of each participant

| Folder | Task |
|---|---|
| `LAW` | classification of the possible contacts; the theorem for all linear contacts |
| `ALT` | competing laws; give and take and the limit; independent check of the classification proof |
| `OPP` | independent opponent, circularity audit, final reader |
| `FIT` | comparison with OI's papers |
| `LEAN` | proofs: `Mutual.lean` (the limit), `Classify.lean`, `Three.lean` and `Control.lean` (the classification, from two premises that are proved on paper, and their control) |
| `MAIN` | coordinator's forecasts, own program, hand checks and re-runs |

**Corrections.** First returns are kept as they were written. Later cards replace parts of them. `LAW/REPORT-2.md` replaces theorem 4(b) of `LAW/REPORT.md` and settles 4(c); `ALT/REPORT-2.md` closes two small gaps in it and corrects its remark on the law with halves. `OPP/REPORT-2.md` narrows the count of ordinary contacts in `OPP/REPORT.md` and names #2115 where #2118 is meant. The search for continuous contacts in `OPP/REPORT.md` failed its control and counts for nothing. `LEAN/Signed.lean` didn't get through the proof checker in time and proves nothing. `MAIN/contacts2.py` was cut off; its list is incomplete.
