# K2 verdict, sheet 3
OWN3.md was fixed first (sha256 07728063...), then R5/PROOF.md. No Lean exists for this sheet; everything is on paper, one exact check (k2c.py).

| No. | Verdict | Reason / exact change |
|---|---|---|
| 2.15a | **CONFIRMED** | p(F,R)=p(R)F(s_R), F affine on pair states. My gap in 2.9 is closed by P4 + P2 |
| 2.15b | **CONFIRMED WITH CHANGE** | Add "all laws are one-cell laws and pair laws". With a genuine contact of three it fails: D's three-label world has exact pairs and obeys P4 for all pair laws, yet has 63 further numbers |
| 2.15c | **CONFIRMED** | (rho,nu): against (b). GHZ witness: allowed before any law; after CNOT23, given result 0 on cell 3, pair 12 has the weight **-1/6** (own exact check). So P4 must say "at every time" in its own text (R5 only says it in a bracket) |
| 2.16 | **CONFIRMED WITH CHANGE** | Theorem right, with the five entries below. Nothing of my list 2.13 is lost: its items 5 and 6 are P4 + frame |
| 2.17 | answered below | |

## 2.16: entries to add
1. P1: one-cell laws act beside **and linked to** other cells, on that cell only. P4 speaks only of pair laws.
2. Frame or P3: every interaction is a contact of two cells.
3. P3: N steps of a contact = its N-fold action while no other contact touches the pair; otherwise the other cells are a memory for it.
4. "Trace rule": for product readings after laws (all rank-one projectors, up to limits) and their mixtures and sums. Not shown for every conceivable reading. State after a reading: not included.
5. n>=3. At n=2 the contact may be antiunitary. For n>=3: contact = U.K, U is a limit of available laws, so K on two cells would act on a Bell state with the third: -1/2.
"Four principles" is a count of bundles. The frame carries content too: affine probabilities, finite dimension, products, no influence. P3 contains reversibility of the contact in equivalent form; P2 is local tomography; P4 is not free.

## Each P needed: one world with the other three
P1: classical bits with CNOT (this shows "not a segment"); classical trits with controlled permutations (this shows the rest). P2: n real bits. P3: qubit cells without contact, body = mixtures of products (then also any d). P4: the (rho,nu) world. The GHZ body isn't a clean witness: with its laws it leaves the frame, since probabilities turn negative.

## 2.17
**More than complete positivity?** Yes. That notion presupposes the composite and the rule "g x 1". P4 has four parts: (1) a pair selected by results elsewhere is in an allowed state; (2) the law is the same in every context; (3) it does nothing elsewhere; (4) at every time. (2)+(3) give "g x 1", (1)+(4) give positivity.
**Additional assumption?** Logically yes: (rho,nu) satisfies all the rest. But it can be merged. Let "state of a pair" mean: the statistics of all its readings after all its laws in **every** situation, also selected by results elsewhere. If P2 and P3 are demanded in this sense, P4 follows with "no influence elsewhere": conditional pairs are states by definition, a law merely shifts these statistics, and P2 makes them affine in the joint local readings. (rho,nu) then breaks P2, and the GHZ body breaks the pair classification. So P4 = "P2 and P3 hold in every context". This changes the packaging, not the content: the physical claim is that a pair and its law don't depend on what else exists.
**Testable from inside:** sort runs by a result elsewhere, do pair tomography on each selection, let the contact act, compare with the unselected pair; check that frequencies elsewhere don't change. One stable deviation refutes it. It's never confirmed for all contexts, all contacts or cells that nobody reads, and records must be brought together.

## Wording for the main summary (12 lines)
1. Frame: finitely many numbers fix a state; probabilities are affine; like cells can stand side by side; all interaction is between two cells;
2. what is done to some cells doesn't change the statistics of the others.
3. P1. Every sharp state of a cell can be carried to every other by a reversible one-cell law, also while linked; each has an outcome certain only there; a cell isn't a classical bit.
4. P2. Joint local readings fix the state of a pair.
5. P3. Contacts connect all cells, recur without end, aren't made of turns, reflections and exchange, and never spoil joint sharpness.
6. P4. At every time, whatever is read elsewhere, a pair is an ordinary pair, and its law acts on it in the ordinary way.
7. Then three or more cells are exactly n quantum bits: density matrices, trace rule for the available readings, all unitary laws up to limits.
8. Not assumed: three dimensions, continuity of contacts, complex numbers, local tomography beyond pairs, one common orientation.
9. But P2 is local tomography for pairs, P3 is equivalent to reversible contacts, and P4 is context independence; none is derived from the observer being inside.
10. Dropping any one admits another world: classical bits, real quantum bits, no entanglement, or hidden three-cell numbers.
11. The proof uses known theorems (Masanes et al. 2014; Wigner/Kadison; two-cell laws generate all) and is not machine-checked as a whole.
12. Status: conditional uniqueness theorem; no law is shown to enforce the principles.

## Most serious objection
P2 + P4 together are the locally tomographic tensor-product rule, spelled out for pairs. Known reconstructions (Hardy; Dakic-Brukner; Masanes-Mueller; de la Torre et al.) use local tomography and reversible continuous dynamics to the same end. New, as far as I remember: one discrete recurring contact suffices, and tomography is demanded for pairs only. R5's list of consequences (energy, no third-order interference, Bell bound) is ordinary n-qubit theory, not extra results.
