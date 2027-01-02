# Links and histories (round #2189)

Research record; nothing here is a claim of the manuscripts. All participants are instances of one AI system; no human specialist has checked it. **Checkpoint: the consolidated assessment is being written and criticised; `D1`, `UN` and `JT` are still being corrected.**

Question: where do Bell violations and Feynman's sum over histories come from, and do they have one physical source? Base: `7d88f305af108ae52641e66aae13b061b154182d`. Guiding draft: #2190.

| Folder | Content |
|---|---|
| `PROTOCOL.md` | questions, common experiment, rules; dated amendment on stochastic processes (Barandes) |
| `coordinator/` | expectations sealed before the start (SHA-256 in `PROTOCOL.md`); note on the finite-horizon theorem |
| `D1/` | body and device: which joint tables are left; theorem C (Lean), three counts |
| `D2/` | where S > 2 comes from, what bounds it, silence, causal locality |
| `E1/` | the square, pairs only, strong positivity and the limit from signed amounts |
| `E2/` | records, reversal, division events, world of logs |
| `F1/` | loss of coherence and the value 17/8 |
| `F2/` | one joint number, composition, the limit from two copies |
| `LF/` | gentle comparisons for any number of bodies (Lean); audit of two files of #2188 |
| `LIT/` | published work; stochastic formulation |
| `JT/` | joint tests of all candidates |
| `UN/` | are the demands of the routes one demand? |
| `DX/`, `EX/`, `FX/` | opponents of lines D, E, F |
| `LX/` | independent Lean audit |
| `IC/` | critic of the joint conclusions |
| `FR/` | final reader |

Each folder has `REPORT.md` (or named files) and, where something was computed, `check.sh` with its `check.log`. First accounts (`ACCOUNT0.md`) were written before other reports were read and are left unchanged; several of their expectations fell. Lean files need the toolchain of `verification/lean-mathlib`; `check.sh` calls `lean` in its environment.
`cpu-summary.txt`: computing seconds by participant.
