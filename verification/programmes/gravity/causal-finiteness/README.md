# Causal finiteness: record

Start with `REPORT.md`. It states the corrected results. The first reports in `record/` are unchanged and contain claims that were refuted later; `REPORT.md` section 8 lists them.

| Path | What it is |
|---|---|
| `PLAN.md` | the question and the brief |
| `record/H1/` | horizon and recurrence: `Terrace.lean`, `Horizon.lean`, `check.py` |
| `record/H2/` | lifetime supply of information: `Budget.lean`, `check.py`, `lp_own.py` |
| `record/H3/` | boundary information and gravity: `Volume.lean`, `Renewal.lean`, `check.py` |
| `record/OPP/` | the opponent: `REPORT.md` with `Opp.lean`, `check.py`; `SECOND.md` with `Opp2.lean`, `check2.py` |
| `record/MAIN/` | the coordinator's part on new cells: `Expand.lean`, `check.py`; `REPORT-first.md` is the version the opponent attacked |

`Terrace.lean` needs core Lean 4.37.1 only. The other files use Lean 4.33.0 with Mathlib. No file contains `sorry` or `native_decide`; the axioms are propext, Classical.choice and Quot.sound. Each `check.py` runs in seconds and ends "all as expected". The files are not part of the automatic checks.

References such as "N28/A1", "N28/B1" and "N28/C1" in the first reports are working names for notes on the rounded rule. The results used from them are stated in the SM and Main text of the 3.2.5 draft (#2138) or are marked there as measured only.

The two programs `record/H1/check.py` and `record/H3/check.py` differ from the first versions by spaces around one matrix product each, because the repository's text scan reads the unspaced form as an e-mail address.
