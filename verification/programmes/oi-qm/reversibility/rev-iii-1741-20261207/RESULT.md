# REV-III: formal reassessment of posit-ledger item (iii) (#1741)

**Standing.** A research record on branch `research/rev-iii-1741-20261207`, not merged; WIP /
UNVERIFIED. It executes `PLAN.md` (#1741 comment 7479986709). The execution stopped at a disk-space
stop and resumed under the owner decision at #914 comment 7482199278 (`amaybaum`,
2026-12-07T12:35:32Z): "Each unit first commits and pushes its preserved work, then continues under
its plan." It produces a recommendation only. No manuscript, posit-ledger entry, `OIBridge` file,
census registry or `AGENTS.md` text is changed. The independent non-author review that the plan
requires is pending; until it is recorded, the results below are the writer's.

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a posit is kept only where observation
forces it or a stated result needs it. It decides which recommendation §6's rule returns for item
(iii).

## 1. Recipe

From the Lean environment of `CENSUS.md` §1 (base kernel, predecessor oleans on `$OUT`):

```
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean lean/RevIII.lean"
python3 -I comp/rev3_enum.py
python3 -I comp/rev3_decide.py
```

Expected: exit status 0 for each, and output equal to `lean/RevIII.out` (local path prefix
stripped), `comp/rev3_enum.out` and `comp/rev3_decide.out`. The enumeration took 24 s.

SHA-256:

```
667a289ac2745152e90a09d5ca0c6ed0c923fc03f58f4d911d6a4c95d1baac8a  PLAN.md
1dacb6dd02ad582ff2488282c52c1c78a90b3c8398a549692171d3c563156fe8  lean/RevIII.lean
71cbfe03005aab517b7f49a110654dd0bf1eecda7dc66603fc6732cb20dfa617  lean/RevIII.out
1e7659836bf61cd29d2d682808fd19dd6dd067bee93f8fbe71e199512c7bbca6  lean/Census.lean
f89b761f7a986e0f7f62b54fbf6ac75ed7cbcfff6bb95145f80228e7e7edf19d  lean/Census.out
61ec28f105bad733b0fd8b49bac1db96d3e9e9196e85dc811d4ee735772970ba  comp/rev3_enum.py
d52ad40be138fdc17b8940cd0e260ec2863afaddbd3d08b246aa0ec11d821207  comp/rev3_enum.out
9d74dc85e44e4e17bdbf1e268128ea18d32a875526178ec5f9529f4fa4aaa037  comp/rev3_decide.py
54e09734a4854ded7bcbd63da82b83adcd79ddfc3ee0ac0850a6eca10de1a201  comp/rev3_decide.out
```

**Outcome.** `RevIII.lean`, 552 lines: exit status 0, no error. Three warnings, all of them `push_neg`
deprecations. There is no `sorry`, `admit`, `native_decide` or `axiom` declaration. The 22
`#print axioms` lines all read `[propext, Classical.choice, Quot.sound]`. New Lean lines in the unit:
808 (`Census.lean` 256, `RevIII.lean` 552).

## 2. Kernel results (finite carriers)

| Target | Statement | Kernel theorem |
|-|-|-|
| K1 | For `f : X → X` on a finite nonempty `X`, every invariant probability vanishes off `E = ⋂ₙ f^n(X)`; `f` is a bijection of `E`; the uniform law on `E` is an invariant probability and has the largest entropy among invariant probabilities | `k1_eventual_image` (`k1_support`, `evImg_bijOn`, `k1_unif_invariant`, `k1_entropy_le`, `k1_entropy_unif`, `evImg_nonempty`) |
| K1, specialization | for a surjective `f`, `E` is the whole type, so the law is Lemma 3's counting measure | `evImg_of_surjective`, `k1_specialization` |
| K3 | `P_k` doubly stochastic for every `k` ⟺ uniform visible marginal for every `k` (both directions in one theorem; any prior) | `k3` (with `ds_step`) |
| K3, E1 | uniform visible marginal for every `k` ⟺ every `Γ_t` doubly stochastic (REV-OBS's E1) | `unif_iff_E1` |
| K3, specialization | a bijection with the uniform prior has every `P_k` doubly stochastic | `k3_specialization` |
| K3, countermodel | `F(v,h) = (h,0)` on `Fin 2 × Fin 2`, uniform prior: `P_0` doubly stochastic, `P_1` not, step-2 marginal `δ_0` | `k3_countermodel` |
| K3, sharpness | REV-OBS's six-state map and the hidden merge are not injective and have every `P_k` doubly stochastic | `k3_sharpness` |
| K0, Nat-1 | W2s does not give bijectivity (REV-FR's C3) | `k0_nat1_w2s_not_sufficient` |
| K0, Nat-2 and S ⇔ D ⇔ Q_fb | forward deterministic realizations (no injectivity) have exactly the stochastic laws, hence those of (D) and (Q_fb) | `k0_fwd_equivalence`, `k0_fwd_specialization` |
| K0, Lemma 3 literal clause | the hidden merge satisfies FI∞ and W4, and the counting measure on `Fin 2 × Fin 2` is not invariant under it | `k0_lemma3_literal_countermodel` |
| K0, doubly stochastic marginal | `ds4` on `Fin 2 × Fin 2`, uniform prior: FI∞, W4, step-1 marginal `(3/4, 1/4)`, some `P_k` not doubly stochastic | `k0_ds_countermodel` |
| K0, CP-indivisibility | under FI∞, `Γ_n = 1` and `Γ_s` not a permutation (`s < n`): the trace-out family is trace preserving at every positive time, P-indivisible within `n`, and has no positive trace-preserving divisor at some pair `0 < t₁ < t₂ ≤ n` | `k0_cp_indivisible` |
| K0, CP countermodel | REV-MIN's `m2` satisfies W4 and the family is not trace preserving at some time | `k0_cp_countermodel` |
| K2, K4 | cited: REV-MIN's `tb_return_countermodel`; `a2_every_substratum`, `ruleDynamics` | (not re-proved) |

## 3. Controls

- Specialization: `k1_specialization`, `k3_specialization`, `k0_fwd_specialization` hold.
- Census self-test: pass. REV-MIN's T-A, T-B and C5 classes are reproduced (`CENSUS.md` §3; that
  comparison rule was written after the census output had been read).
- Exact enumeration (`comp/rev3_enum.py`): 327,364 members, `|V| = 2`, `|H| ≤ 3`, every nonempty
  support. Controls E-C1 to E-C7 green: K3's equivalence holds on every member, and its countermodel
  checks out. The FR-3 shadow and the specialization hold. REV-OBS's tally replays from an independent
  implementation of `StatCond` and `Red`: 642 (Red, G), 1,482 (not Red, not G), 104 (not Red, G), and
  0 (Red, not G). The first full-support member with FI∞ ∧ W4 and a non-uniform marginal is `ds4`,
  which the kernel then proves.

The controls are green.

## 4. Decision rule (generated by `comp/rev3_decide.py`)

The script checks the controls above, checks that each kernel witness named in its `need` table
appears with a permitted axiom line in its output file, and applies §6's rule. The `need` values
and the choice of witnesses are entries the writer made from §2. The script confirms that the
witnesses exist and are axiom-clean, not that each one proves its row; that check is the
reviewer's. Output (`comp/rev3_decide.out`):

```
CONTROLS green
NEED Nat     G     Nat-1 Main §4.5 falsifiability statement: the hidden sector is a deterministic bijection
NEED Nat     none  Nat-2 physical identification of §3.4's characterization theorem (law level)
NEED Nat     none  Nat-3 item (iv) applied to nature: max-entropy invariant law on the finite representative
NEED control none  control S <=> D <=> Q_fb and the characterization theorem (forward realizations)
NEED control none  control Lemma 3 measure selection, eventual-image representative
NEED control G     control Lemma 3 literal clause: counting measure on the whole carrier invariant
NEED control G     control doubly stochastic marginal of §3.2 (uniform prior; W2s = G there by REV-FR FR-3)
NEED control FIW4  control CP-indivisibility of §3.2 as a channel family, with P-indivisible input
NEED control FIW4  control recurrence-scale P-indivisibility of §2.3 (return within the horizon)
NEED control G     control C5: the permutation matrix of the update is unitary
OBS forces at most: FIW4
OUTCOME: keep (need(r) = G for Nat-1 Main §4.5 falsifiability statement: the hidden sector is a deterministic bijection)
GLOB (keep G as a local hypothesis): control Lemma 3 literal clause: counting measure on the whole carrier invariant | control doubly stochastic marginal of §3.2 (uniform prior; W2s = G there by REV-FR FR-3) | control C5: the permutation matrix of the update is unitary
LAYER-0 TEST: not applicable (it governs non-keep outcomes only)
```

**Verdict.** The preregistered rule returns **keep**. The only row with `need = G` is Nat-1, whose
content, "a deterministic bijection on a set", is item (iii)'s own assertion about nature. Nat-2
and Nat-3 need no condition from the chain. Observation forces at most FI∞ ∧ W4 (REV-OBS, REV-RED),
and no new proof here shows that it forces G. The rule therefore returns keep through Nat-1 for any
values of the other rows: within §6 as frozen, keep is fixed by the choice of `Nat`, not by the
mathematics of the other rows. That is a property of the plan, recorded for the owner, and the
verdict is not reinterpreted because of it (§A.39). The Layer-0 test applies only to non-keep
outcomes and was not evaluated.

**Results that keep G as a local hypothesis** (on the chain, finite carriers): Lemma 3's clause that
the counting measure on the whole carrier is invariant; the doubly stochastic marginal of §3.2 under
the uniform full-support prior, where W2s equals G; and C5, unitarity of the update's permutation
matrix. Each has a weaker local route: K1, the eventual-image representative, with no condition; K3,
a uniform marginal at every step, or (IP); and C5 has none on the menu.

**Results that do not need G** (finite carriers): the law-level equivalence S ⇔ D ⇔ Q_fb with
forward realizations (none); the measure selection on the eventual-image representative (none);
CP-indivisibility as a channel family and recurrence-scale P-indivisibility (FI∞ ∧ W4).

A kernel theorem certifies the stated implication, not the physical standing of FI∞, W4, W2s or
(IP).

## 5. Classification (§A.31)

**ELABORATING.** K3 is new: double stochasticity of the one-step kernel at every step is
equivalent to a uniform visible marginal at every step, under any prior. It is not implied by
double stochasticity at one step, and it does not imply injectivity. Pressure test of the favourable
reading that most results do not need G: the doubly stochastic marginal of §3.2, under its own
uniform prior, does need G on the chain (`ds4`). The weaker routes change the representative (K1)
or add a hypothesis on the law (K3, IP). They do not leave the uniform-prior statement unchanged.

## 6. Discrepancies with the plan

1. The census comparison rule (`CENSUS.md` §3) was not written to a file before the census output
   was read; it is recorded after the fact.
2. C1 hand adjudication covers the 35 cited, typed, hypothesis-position rows that use an
   inverse-dependent constant. It was made from hit kinds and modules; eight of them are left not
   adjudicated. The other typed rows keep the mechanical classification.
3. C2 traces Main's load-bearing passages to proof sites. Other files are counted mechanically and
   not traced.
4. K0 rows were produced for the three `Nat` results and seven controls. The cone of §3.3, §4.6, the
   continuous path, the readback and stochastic-inverse lemmas of §2.3, and the predecessor verdicts
   have no K0 row; the keep outcome does not read them. K5 adds nothing beyond REV-MIN's re-typed
   forms. K6 was not attempted. K2 and K4 are cited.
5. The `need` table is entered by the writer. The decision script checks witnesses and axiom lines,
   not the content of each row (§4).
6. Under the uniform full-support prior of §3.2, W2s and G coincide (REV-FR FR-3), so the chain has
   no separate W2s step for the doubly stochastic marginal.
7. The census and `RevIII.lean` were built against a Lean environment whose `OIBridge` sources come
   from `4a2c1d9b`. They are byte-identical to the base's (`CENSUS.md` §1).
8. The plan's 1,500-line stop was not reached (808 new lines).

## 7. §A.42 item 8 trace

| Reference | Claim | Class |
|-|-|-|
| REV-FR `c3_support_return_not_bijective`, `fr3_full_support` (branch `research/rev-fr-1741-20261206`) | Nat-1 countermodel; W2s = G at full support | support off `main` (gap) |
| REV-MIN `ForwardChannel`, `ForwardOrder` (`research/rev-min-1741-20261206`) | CP-indivisibility and P-indivisibility rows, `m2`, `m3_facts`, C5 | support off `main` (gap) |
| REV-OBS `InterventionNecessity` (`research/rev-obs-1741-20261206`) | `E1`, `six`, `hidMerge`, `uniformReal`; observation forces at most FI∞ ∧ W4 | support off `main` (gap) |
| REV-RED (`research/rev-red-1741-20261207`) | observation forces at most FI∞ ∧ W4 under Red | support off `main` (gap) |
| #914 comment 7482199278, #1741 comment 7479986709 | resumption authority; the plan | provenance |

This record lands no earlier than the four predecessor records (plan §8).
