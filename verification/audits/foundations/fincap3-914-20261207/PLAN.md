# Unit plan FINCAP-3: finite-horizon representation without a globally finite observer

Planning only. Base: FINCAP-2, branch `research/fincap2-914-20261207` at `cbd4a0232cd090bac6bbfe9292bcc37ec294ed31` (containing FINCAP-MIN at `c3181af1cf145ac374a03f1ac131d28785b0b46d`). This plan changes nothing. No premise change is proposed or made (§A.50 item 6); posit (xv) stays unchanged in the posit ledger of `papers/Main.md`.

## 1. Goal link (§A.47)

Serves #914 under the owner direction at #914 comment 7479733543 (`amaybaum`, 2026-12-07): "The next Lean investigation should address N2 and N4, particularly whether the central finite-horizon representation results survive without globally finite observers. Do not replace observer finiteness with hidden-sector finiteness prematurely." The unit decides at kernel level which observer-side finiteness the representation equivalence, the intervention dilation and the readback lemma need in place of a finite visible carrier, and tests one observer-side condition weaker than (xv) for the stochastic-inverse step. It does not decide whether (xv) is kept.

## 2. Observer-side conditions, fixed in advance

Visible carrier `V` of any cardinality, horizon `K`, hidden carrier `H`. Every hypothesis of a sufficiency target is observer-side, and none assumes finiteness of `H`. Finiteness of `H` appears only as a property of a realization exhibited (R1 ⇒, N4a), or as the class against which a necessity is proved (R1 ⇐, R1n, N4b, N4c): the kernel equivalence's and Main's own class, not a condition put in place of (xv).

- **WF (window finiteness, FC1 on a window):** the law of `(X_0, …, X_K)` has finite support.
- **FCR (finite forward closure per root):** every state lies in a finite set closed under the support of the one-step map.
- **FC3e (entropic):** `sup H(X_t) < ∞`.

Each is a named theorem condition, not a posit (§A.29): mathematically consistent; physically, WF rests on finitely many outcomes per run, FCR on no stated route; empirically, per-occurrence finiteness at most.

## 3. §A.19 search and literature

Corpus: `finite_horizon_equivalence` (`Fintype V`); FINCAP-MIN's `t4_restrict` (classes on the window alphabet `W`, not on `V × H`), `t4_fails_fc3e`, `geom_law`; FINCAP-2's `disjoint_rows`, `n1c_fin`, `n5`, `g0_alph`, `cmiG`. Main's intervention dilation (§3.4) and readback lemma (§2.3) have no kernel identifier.

Literature: Pinsker's inequality with the sharp constant (Csiszár 1967; Kullback 1967; Kemperman 1969; refinements in Fedotov, Harremoës and Topsøe 2003), absent from the pinned Mathlib; combs (Chiribella, D'Ariano and Perinotti 2009); infinite stochastic matrices (Birkhoff's problem 111).

## 4. Lean targets, in execution order

| Id | Statement | Form |
|---|---|---|
| R1 (T4) | On arbitrary `V`, any `K`, `P : Traj V K → ℝ`: `P` is a WF law ⇔ the visible law of a bijection of `V × H`, `H` finite, with finitely supported initial law ⇔ the fixed-basis Born law of a finite unitary system read into `V`. ⇒: the kernel equivalence on `W`, extended by the identity. ⇐: finite images. | NS, one witness per direction (§A.34) |
| R1n | WF cannot be weakened to FC3e within finite-H realizations. At `K = 0` the geometric law (S4) is not a finite-unitary law (`t4_fails_fc3e`, reused). At `K = 1` (`X_0 = 0`, `X_1` geometric) it is not the law of any bijection of `V × H` with finite `H`, whatever the initial law (pigeonhole: at most `|H|` trajectories from one visible root). Countercontrol: with `H = ℕ`, the coordinate swap under `δ_0 ⊗ geom` realizes it, so necessity is relative to finite `H`. | Insufficient (FC3e), within finite H |
| N4a (T5) | One-step intervention dilation on arbitrary `V`: a finite action alphabet and a WF initial law `P_0` with WF one-step conditionals has a realization by a bijection `φ` and bijections `I_a` of `V × H`, `H` finite, with initial law `P_0 ⊗ μ_H` for one fixed `μ_H` (Main's form), one realization serving every action. Response table on the window, completed by `exists_perm_extending`, extended by the identity. | Free (of (xv)) |
| N4b | WF necessary within finite-H realizations: S4 with one action has no such realization (R1n, reused). | Necessary |
| N4c | A realization on a finite carrier supports only finitely many distinct one-step action-indexed laws (Main's Proposition, no uniform finite realization). Countermodel: action alphabet `ℕ` with infinitely many distinct laws. Control: on `ℕ` with all laws equal, `I_a = I_0` serves. | Necessary (finitely many distinct laws, not a finite alphabet) |
| N2 (T2) | Readback on a finite sample space with arbitrary alphabets (`cmiG`): a gap `δ` between two histories of weight `≥ p₀` with a common present gives `cmiG ≥ p₀δ²` (nats, the kernel's unit; `p₀δ²/ln 2` in bits, Main's statement). Fallback N2q: `δ > 0 ⇒ cmiG > 0`. | Free, or Weakened |
| W (T1) | For row-stochastic `A`, `B` on any carrier with `AB = I`: FCR for `A` makes `A` a permutation matrix. FCR is strictly weaker than finite `V` (identity on `ℕ`). Corollary for rooted maps under any hidden prior. | Sufficient; not necessary (`ℤ` translation); per-power finite row support insufficient (shift) |
| E1 | On `Bool × ℤ`, `φ(x,h) = (x ⊕ b(h), h+1)` under prior `δ_0`, `b`'s prefix parity marking the perfect squares, has rooted maps not eventually periodic. | Insufficient (finite V for eventual periodicity), within `GRoot` |

R1's third class is the kernel's `Q_fb`, whose Born dictionary is part of the class's definition. R1 is a representation result and derives no quantum statistics. RESULT states this beside the verdict. G0 is not targeted.

## 5. Results preserved (controls)

- C0–C2: build exit 0; no `sorry`, `admit` or `native_decide`; axioms within `propext`, `Classical.choice`, `Quot.sound`.
- C3 specializations: R1 at `Fintype V` gives the kernel's three classes; N2 meets `cmi` through `g0_alph`; W at `Finite V` agrees with `n1c_fin`; E1 is consistent with `n5`.
- C4: FINCAP-2's and FINCAP-MIN's files build clean.
- Countercontrols: S4 fails WF and both realizability classes; the shift has `AB = I` and finite row supports, fails FCR and is not a permutation; the `ℤ` translation is a permutation failing FCR; two histories of weight ½ with a common present and next-step laws Bern(0.6) and Bern(0.4) satisfy `cmiG < p₀δ²/ln 2` (the bits bound fails in nats); a `sorry` inserted in one proof voids every verdict.

## 6. Decision rule (preregistered)

`comp/verdicts.py` generates verdicts from exit statuses and `#print axioms` lines only, over green C0–C4 (§A.44). Invariant→checkpoint (§A.41): C0–C4 as above; each verdict → its §4 witness; nothing else is asserted.

- **NS.** A named witness per direction: "X holds exactly when <condition>."
- **Free.** No finiteness of `V` or `H` assumed: "X does not read (xv); it reads <observer condition>."
- **Sufficient.** "<condition> suffices for X in <setting>."
- **Necessary.** Kernel countermodel: "<condition> is necessary for X within <class>" (not that X holds only under it).
- **Insufficient.** Countermodel to a weaker condition: "<condition> does not suffice for X within <class>" (nothing about what is necessary).
- **Weakened.** Only N2q: "X's qualitative form does not read (xv); its quantitative form is undecided."
- **Undecided.** None of these.
- **Interpretation line**, by a fixed map: R1, N4a, N2 → observer-side, window (WF); R1n, N4b → observer-side, window (WF), relative to finite-H realizations; N4c → observer-side, number of distinct action-indexed laws; W → observer-side, per root (FCR); E1 → total-substratum, no hidden-side condition inferred.
- **Productivity (§A.31).** Productive iff N4a (Main's form) or N2 (quantitative, or N2q) is kernel-checked, or an Insufficient or Necessary verdict exposes a condition Main does not state. R1 alone is ELABORATING: it lifts `t4_restrict` by an identity extension. Otherwise confirming.

## 7. Method (Lean-first, §A.47 item 5), first check, stops

**First check:** R1's ⇒ direction. If the identity extension fails to preserve the law, R1 narrows to `t4_restrict`'s reading and N4a is stated on the window alphabet.

**Line budget:** at most 800 total lines (`wc -l`) in the record's Lean file(s), fixed now. Allocation, in order, each a cap: R1 with R1n 150; N4a–c 200; N2 250, including the CMI mixture-divergence identity (Pinsker at most 150, then N2q); W 50; E1 50; reserve 100 for the header, the C3 bridging lemmas, the countercontrols and the `#print axioms` block. A capped target is recorded at its strongest proved form; the reserve is not spent on targets. Unreached targets are Undecided; order fixed.

**Stops:** a failed control; a contradiction with a FINCAP-MIN or FINCAP-2 verdict or with Main (recorded, not fitted); the line budget; an axiom outside the three; `sorry`, `admit` or `native_decide`; any step outside the authorization.

## 8. Scope, dependencies and authority

Exact laws, finite horizons. Main is not edited. Off-`main` references (§A.42 item 8): FINCAP-2 and FINCAP-MIN are support off `main` for C4 and reused identifiers, a gap closed only by landing with or after them; #914 comments are provenance.

Record: `verification/audits/foundations/fincap3-914-20261207/` (`PLAN.md`, `RESULT.md`, `lean/`, `comp/verdicts.py`) on branch `research/fincap3-914-20261207` from `cbd4a023`. One independent non-author result review; no merge; accountable Issue #914.

Authority: planning only; execution needs a recorded owner decision. Any proposal to restate or weaken (xv) goes to the owner under §A.50 items 2 and 6 and §A.29's Layer-0 test; this unit makes none.

## 9. Resources and risks

One writer; one independent reviewer; ordinary CI only; no workflow dispatch. Risks: N4a has no kernel predecessor; Pinsker may exceed its cap, leaving N2 Weakened.
