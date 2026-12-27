# R1 · standalone proof feasibility pilot

WP-3 under #2061. [Owner approval](https://github.com/amaybaum/incompleteness/issues/2061#issuecomment-8114803062). Codex sole writer. WIP / UNVERIFIED. Synthetic controls only. No scientific execution, merge, production admission or changes to prior claims.

**Goal link (§A.47).** Determine whether new results toward #1973 M2 could be checked under finite proof and review budgets. Fail early if limits or evidence cannot be trusted. The example is an accounting lemma, not a result about physics.

## Scope

Two fresh Lean modules use one another to bound a pair of payments from reserved capacities. The second theorem must import both lemmas of the first. Inventory.lean independently checks the intended types and enumerates the two local modules. The gate rejects extra or missing declarations or proof dependencies outside the three permitted axioms. It uses the distribution's separate replay executable per module. The inputs are fixed, reviewed-by-hash synthetic data. The trusted base is the existing bridge job's Lean 4.33.0 installation with the listed pins. This tests local dependency replay, not rebuilding the whole trusted distribution.

The pilot reuses the pinned installation at the end of the existing bridge job, inside only the designated same-repository PR on its first attempt. No extra trigger or token permission. The trusted coordinator records the exact head and source bundle in the PR before each authorized event, keeps a serial ledger and checks the prior receipt hash. The host event, not a live edited body, supplies the ticket. A fresh run must start from empty outputs. This branch contains the experimental harness itself. Production would require separate protected tooling and a trusted admission record. No support for arbitrary PR code is claimed.

## Controls and limits

The local command is only the bounded worker smoke check with Python 3.11 or later, Linux x86-64 and libseccomp. Builds and replay are CI-only. The hosted step runs with an empty worker environment except for the explicit tool paths, a CPU hard limit, earlier CPU timer, independent wall limit, one pinned CPU, process-creation and socket denial, a parent-death signal and a parent timeout. Landlock must allow only the trusted runtime, inputs and fresh output. The child cannot start a grandchild process. Threads share its budget. Test denial, a forced CPU stop and cancellation before Lean. Stop on any missing guard. The cap is the sum of non-refundable worker reservations, including stop margins. No command inferred from an Issue or from a proof is executed.

* Each run reserves at most 19 Lean seconds, six control-worker seconds and three parent seconds. Charge incremental artifact handling and all local work separately. Use actual user plus system CPU for measured work and conservative debits for incomplete accounting. Charge a lost receipt in full. Stop rather than exceed the aggregate ceiling.
* Read the run, attempt, job, step and artifact identities. Require exit success and the JSON receipt. Check its event, source hashes, times, exits, inventory, proof objects, replay, control status and meter totals against the approved input. Preserve failed attempts and first and last receipts. Logs are diagnostic. A skipped step never qualifies. The negative source and import cases test admission, and the bad axiom case tests inventory rejection, without compiling extra proof payloads.
* The owner limits R1 to 60 minutes, 60 Lean and 60 other CPU seconds, two participants and two ordinary starts plus one diagnosed contingency. Require independent internal criticism and a clean run on the corrected object before recommending operational use. Keep the investigation-specific hosting time separate from shared CI. A 13-minute response is a target including queue and receipt handling. The large module case is not mandatory.

No production capability is established by this document. Preserve controls and stop if the runner cannot supply the necessary facilities. Do not spend a second start on a known host limitation.
