# REV-DEP (#1741): result of the reversibility dependency audit

**Standing.** Execution record of the accepted plan `PLAN.md` in this directory (SHA-256
`96f80a68e9a2d35bff4dc3620019d4b673704bfa0c44d4e6746f101d1e781d1f`; review `PLAN-REVIEW.md`,
SHA-256 `2dc3503a3620a582efbae9448b43981cfb76a0fd15dceffc10301cb9c5410ebc`), executed on branch
`research/reversibility-dependency-1741-20261203` from commit
`831851314ac1477577bf14eac38da76fabae2f53`. Paper-only. Every output is a proposal: no premise,
manuscript, Lean module, identifier, registry or posit-ledger change is made, and nothing here
retires, weakens or adopts reversibility (§A.50 items 2 and 6). The plan is not revised; where
execution departed from its letter, the departure is recorded in §9.

**Accountable Issue.** #1741.

**Authorization.** Owner `amaybaum`, #914 comment 7369522074 (2026-12-03), as quoted in the plan:

> "Reversibility dependency audit. Find which OI results are independent of fundamental
> reversibility, which require it, and which hold under weaker conditions. Distinguish mathematical
> necessity, physical necessity and representational sufficiency, and examine finite-horizon versus
> all-time observational equivalence. … Reuse existing results and avoid unnecessary computation.
> The sourcing audit keeps its priority, and #1735 and #1736 stay on hold. No posit-ledger changes,
> retirement of reversibility, manuscript changes or merges."

**Goal link (§A.47).** Unchanged from the plan: #1741, serving §A.29's rule that every substratum
posit, reversibility included, is kept only where observation forces it or a stated result needs
it. This record decides, per result, which condition its strongest proof needs and of which kind
that need is, and whether the all-time obstruction is stated and scoped consistently with Main
§3.4. It does not decide whether reversibility is kept.

**Base.** D = `0907679d79ab0dea95e8c17fb87e4632b206ce94`. `papers/`, `book/` and
`verification/lean-mathlib/` are unchanged from D to the execution commit (the only commits after D
add the plan files), so line references `Main:NN`, `Sub:NN`, `GR:NN`, `SM:NN`, `Str:NN` hold at
both.

***

## 1. Controls

### 1.1 Menu relations (plan §4, checked before classification)

| Wi | Bijectivity, finite carrier | (REV) | Check |
|---|---|---|---|
| W1 | implied | implied | a bijection is injective on every subset |
| W2 | implied | implied | for a bijection `E` is the whole carrier |
| W3 | incomparable | incomparable | swap of `{0,1}` with prior `δ₀` (bijective, prior not preserved); `φ(0)=1, φ(1)=1` with `δ₁` (preserved, not injective) |
| W4 | implied | incomparable | finite: `φ^N = id`; (REV): the plan's `V × ℤ` example; collapse `φ(v,h) = (v,h₀)` has `Γ_t = I` |
| W5 | incomparable | incomparable | a bijection may move a record into a never-read register; `φ(r,j) = (r,a)` erases `j` and keeps `r` |
| W6 | implied | implied | as W1 |
| W7 | equivalent | implied | finite pigeonhole; on `ℕ`, `n ↦ n − 1` (with `0 ↦ 0`) is surjective and not injective |

All seven relations hold as the plan states.

### 1.2 Classification controls (plan §7)

| Control | Required | Obtained | Status |
|---|---|---|---|
| H11, return of every state of a finite carrier | (b) | (b): return of every state makes `φ` injective, hence bijective on the finite carrier; `φ(0)=1, φ(1)=1` refutes the statement without bijectivity | green |
| H11′, every state of the initial support returns | (c) under W2 | (c) under W2 (W1 also suffices); `φ(0)=1, φ(1)=1` with support `{0}` fails | green |
| H11″, every state of `E` returns | (a) | (a): `φ` permutes `E` for every finite map | green |
| H2, S ⇒ D | (a), representational sufficiency | (a), kernel `S_imp_D`; the bijection appears only in the conclusion | green |
| (c′) synthetic, W3 ⇒ stationary visible law | (c′) | (c′): no implied Wi gives it (swap with `δ₀`); W3 gives it; holds for `φ(0)=1, φ(1)=1` with `δ₁` | green |
| (e) synthetic, `Θ M_i = M_i` ⇒ `N_ij = N_ji` | (e), C = coarse-compatible time reversal | (e): under C, `x ↦ Θφ(x)` maps `i→j` transitions bijectively to `j→i` transitions; 3-cycle `1→2→3→1` with singleton cells has `N_12 = 1`, `N_21 = 0`, and its conjugating involutions are transpositions, none fixing the cells | green |

All four plan controls (counting the H11 pair as one) are green. Verdicts below are rendered over
them.

### 1.3 Named computation C1 (plan §7)

**Scope.** The nine modules of `verification/lean-mathlib/OIBridge/` cited in plan §3, by file or
through an identifier it names: `CausalReadback`, `HiddenMemory`, `Equivalence`,
`RecurrenceHorizon`, `RootedRecurrenceBridge`, `RootedClassification` (`rootedMap_periodic`,
`pper_of_finiteRootedRealizable`), `RootedClassificationAllTime` (`pper_has_responseRealization`,
`finiteRootedRealizable_iff_pper`), `SecondOrderCircuit` (`leapEquiv`), `SubstratumInterfaceAudit`
(`a2_every_substratum`).

**Recipe.** From `verification/lean-mathlib/OIBridge/` at the execution commit, with the script
below saved as `c1_scan.py` outside the repository:

```
python3 -I /path/to/c1_scan.py CausalReadback.lean HiddenMemory.lean Equivalence.lean \
  RecurrenceHorizon.lean RootedRecurrenceBridge.lean RootedClassification.lean \
  RootedClassificationAllTime.lean SecondOrderCircuit.lean SubstratumInterfaceAudit.lean
```

Script (SHA-256 `da92f8dbba4794c63dbc2b0176d84919b6451963b0204fa20ed40bf19274d882` with a trailing
newline):

```python
import re, sys, json
FILES = sys.argv[1:]
PATS = {
    'symm': r'\.symm\b',
    'Equiv': r'\bEquiv\.[A-Za-z_][\w.]*',
    'Perm': r'\bPerm\.[A-Za-z_][\w.]*|\bpow_card_eq_one\b',
    'invFun': r'\binvFun\b',
    'bijective': r'\.bijective\b',
    'injective': r'\.injective\b',
    'surjective': r'\.surjective\b',
    'Function.Injective': r'\bFunction\.Injective\b',
    'reindex': r'\bFinset\.sum_bij\b|\bFinset\.sum_nbij\b|\bFintype\.sum_equiv\b|\bEquiv\.sum_comp\b|\bFinset\.sum_map\b',
}
CTX = re.compile(r'≃|\bRootedRealization\b|\bRealization\b|\bRevReal\b')
LIT = re.compile(r'≃')
DECL = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|nonrec|partial)\s+)*(theorem|lemma|def|instance|abbrev|structure|example)\b\s*([^\s:({\[]*)')
CMD = re.compile(r'^(namespace|section|noncomputable section|end|variable|open|universe|set_option|attribute|#)\b')

def strip(lines):
    out, depth = [], 0
    for ln in lines:
        s, i, buf = ln, 0, ''
        while i < len(s):
            if depth > 0:
                if s.startswith('-/', i): depth -= 1; i += 2
                elif s.startswith('/-', i): depth += 1; i += 2
                else: i += 1
            else:
                if s.startswith('/-', i): depth += 1; i += 2
                elif s.startswith('--', i): break
                else: buf += s[i]; i += 1
        out.append(buf)
    return out

res = []
for f in FILES:
    raw = open(f, encoding='utf-8').read().split('\n')
    L = strip(raw)
    scopes = [[]]  # stack of variable-line lists
    decls, cur = [], None
    for n, s in enumerate(L, 1):
        m = DECL.match(s)
        c = CMD.match(s)
        if m or c:
            if cur: decls.append(cur); cur = None
        if m:
            cur = {'file': f.split('/')[-1], 'line': n, 'kind': m.group(1), 'name': m.group(2),
                   'vars': [v for fr in scopes for v in fr], 'text': [s]}
            continue
        if c:
            k = c.group(1)
            if k in ('namespace', 'section', 'noncomputable section'): scopes.append([])
            elif k == 'end':
                if len(scopes) > 1: scopes.pop()
            elif k == 'variable': scopes[-1].append(s)
            continue
        if cur is not None: cur['text'].append(s)
    if cur: decls.append(cur)
    for d in decls:
        body = '\n'.join(d['text'])
        hits = {k: len(re.findall(p, body)) for k, p in PATS.items()}
        hits = {k: v for k, v in hits.items() if v}
        vtxt = '\n'.join(d['vars'])
        lit = bool(LIT.search(body) or LIT.search(vtxt))
        ctx = bool(CTX.search(body) or CTX.search(vtxt))
        nsimp = len(re.findall(r'\bsimp\w*\b', body))
        flag = bool(hits) or (ctx and nsimp > 0)
        res.append({'file': d['file'], 'line': d['line'], 'kind': d['kind'], 'name': d['name'],
                    'hits': hits, 'ctx_equiv_literal': lit, 'ctx_equiv_struct': ctx,
                    'simp': nsimp, 'flag': flag})
json.dump(res, sys.stdout, ensure_ascii=False, indent=0)
```

Expected deterministic output: 355 declarations, 47 flagged; the JSON output has SHA-256
`2cb14d04c0b5735f1c7dfe7292ce5e4b5e8adc0c204647aa04459cac1677c810`.

**Context interpretation.** "A theorem whose context contains `≃`" is read two ways and both are
reported: literally (`≃` in the declaration or in an in-scope `variable` line), and structurally
(also a mention of `RootedRealization`, `Realization` or `RevReal`, the three structures plan §3
names as carrying `step : _ ≃ _`). The `simp` flag uses the structural reading, the wider one.

**Scan controls, run before the output was used.**

| Control | Required | Obtained | Status |
|---|---|---|---|
| positive, `rootedMap_periodic` (`RootedClassification.lean:135`) | flagged | flagged: `Equiv.` 3, `Perm.`/`pow_card_eq_one` 3 | green |
| positive, `D_imp_Qfb` (`Equivalence.lean:294`) | flagged | flagged: `.symm` 3, `Equiv.` 3, `Perm.` 2; 9 `simp` in `≃` context | green |
| negative, `tv_eq_one_sub_sum_min` (`RecurrenceHorizon.lean:48`) | not flagged | not flagged; no `≃` under either reading, no hit | green |

C1 controls green; its output is used below as triage only.

**Triage of the 47 flagged declarations.** The full list is in Appendix A. Reading each against
its proof:

- Uses of the dynamics' inverse or of bijectivity of the dynamics: `D_imp_Qfb` (permutation unitary
  from `R.step.symm`), `rootedMap_periodic` (`pow_card_eq_one` on `Equiv.Perm`), `a2_every_substratum`
  (`.bijective` of `φ := leapEquiv R.F`), `RevReal.states_iff`, `exists_perm_extending` (constructs
  the bijection of S ⇒ D: conclusion side), the `RootedClassification` response-table declarations
  `cyclePerm`, `responseStep`, `responseStep_cycle`, `cycleState_injective` (construction of the
  realizing bijection: conclusion side of R15←), and the `SecondOrderCircuit` declarations
  (`shearEquiv`, `swapEquiv`, `leapEquiv_symm_apply`, `permMat_*`: construction and algebra of the
  second-order bijection, R18).
- Not uses of the dynamics' invertibility: `Eq.symm`/`Ne.symm` rewrites (`tv_pos_of_ne`,
  `one_rows_ne`, `tv_one_rows`, `responseRealization_agrees_all`, `pdFamily_not_periodicFamily`,
  `peFamily_not_periodicFamily`, `scaled_one_aux`, `obs_dynamics_inv_avail`, the `.symm` of
  `no_stochastic_divisor_of_return_nonperm`); `Equiv.Perm V` naming visible permutation matrices
  in a statement (`no_stochastic_divisor_of_return_nonperm`, `pIndivisible_of_return_nonperm`,
  `pIndivisible_at_order_of_nonperm`, the `SubstratumInterfaceAudit` operational-carrier
  declarations); reindexing over `Fin.snocEquiv` of history tuples (`sum_chain`, `iterate_emb`);
  structural-context `simp` calls that unfold definitions and apply the forward map only
  (`rootedMap_isRowStochastic`, `pushforward_identity`, `tv_marg_le`, `capacity_floor_of_fun`,
  `S_imp_D`, `rootedMap_zero`, `rootedMap_eq_one_of_iterate_return`).
- Missed by the scan and found by reading: `iterate_return_at_order`, `rootedMap_at_order`,
  `rootedMap_add_order` and `exists_positive_rooted_period` (`RootedRecurrenceBridge.lean:47–75`)
  use bijectivity through `orderOf R.step` and `pow_orderOf_eq_one`, which are not in C1's
  preregistered pattern list (plan §3's Lean search terms include `orderOf`, its §7 list does
  not). Recorded in §9; C1's controls are unaffected.

***

## 2. Classified census

Columns: object (Sub = substratum dynamics; Real = constructed realization; Rep = reversible
representative of Main:62); class per plan §4; the Wi used or the counterexample; layer (weakest
link); role tag (MN = mathematical necessity, PN = physical necessity, RS = representational
sufficiency, — = none); flag = statement stronger than its proof (§4 of this record). For (c) and
(c′), "fails without Wi" names the counterexample showing the statement fails when no Wi holds.

| ID | Result (strongest site) | Obj. | Class | Condition / counterexample | Layer | Role | Flag |
|---|---|---|---|---|---|---|---|
| H1 | Observational incompleteness, `V ⊊ S` (Main:14, :22–28) | Sub | (a) | definitional | paper derivation | — | — |
| H2 | S ⇒ D (Main:530, :560, `S_imp_D`) | Real | (a) | bijection only in conclusion | kernel-checked | RS | — |
| H3a | D ⇒ Q_fb, law level (`D_imp_Qfb`) | Real | (a) | any deterministic map's visible law is in S (pushforward), then S ⇒ D ⇒ Q_fb; the kernel route uses `R.step.symm` only because class D is defined bijective | paper derivation (weakest; first step), kernel (rest) | RS | — |
| H3b | Q_fb ⇒ S (`Qfb_imp_S`) | Real | (a) | uses unitarity of `U` (unit columns), not `φ` | kernel-checked | — | — |
| H4 | Existence of a unitary representation of the law (Main:272) | Real | (a) | via H2/H3a | kernel-checked | RS | — |
| H5 | History-dependent statistics from readback; readback lemma (iii)⇒(ii) (Main:175, :644) | Sub | (a) | proof uses the forward map only | paper derivation (Main:644: not formalized) | — | — |
| H6 | Unavoidable hidden predictive memory (a)–(c) (Main:618, :626–628, `unavoidable_hidden_predictive_memory`) | Sub | (a) | `Realization` carries `step : ≃`, proofs apply `R.step (x,h)` forward only; no inverse, injectivity or reindexing by the dynamics | paper derivation (kernel covers the bijective subclass) | — | — |
| H7 | Capacity bound `m ≥ 2^{I*}` (Main:518, :526, :630; `c3_necessity`, `capacity_floor`) | Sub | (a) | determinism only: the readout is a function of `(X_t, H_t)`; `capacity_floor_of_fun` is general in the readout `d`, and its `Realization` carries `step : ≃`, unused | paper derivation | — | — |
| H8 | Operational information persistence (question row; no corpus statement found) | Sub | (c′) | W5 with re-encoding allowed; fails without W5: erase map `φ(r,j) = (r,a)` loses `j`; bijectivity neither necessary (that map keeps `r`) nor sufficient (a bijection can move a record to a never-read register) | paper derivation | MN (of W5) | — |
| H9 | Recovery of the complete past from the present (Main:66, :99) | Sub | (c) | W1 (W2 also); fails without Wi: `φ(0)=1, φ(1)=1` with both initial states | paper derivation | MN, RS | — |
| H10 | Global information preservation (Main:66) | Sub | (b) | finite carrier: injective ⟺ bijective; on infinite carriers injectivity is implied by (REV), not equivalent | paper derivation | MN, RS | — |
| H11 | Return of every finite state (Main:123, :141) | Sub | (b) | control, §1.2 | paper derivation | MN | — |
| H11′ | Return of every state of the initial support | Sub | (c) | W2 (W1); control | paper derivation | MN | — |
| H11″ | Return of every state of `E` | Sub | (a) | control | paper derivation | — | — |
| H12-1 | One-step recurrence theorem (Main:115) | Sub | (c) | W4 (kernel matrix-level overlap-and-return); non-injective model with W4: coin-die on `H = {1..6}` with extra state `7`, `F(v,7) = (v⊕1, 1)`; fails without Wi: `V={0,1}, H={a,b}`, `φ(v,a)=(0,a)`, `φ(v,b)=(1,a)` gives `Γ_1 = J/2`, `Γ_t` rows `δ₀` for `t ≥ 2`, P-divisible | paper derivation (weakest; application), kernel (matrix level) | MN | SM:44 |
| H12-2 | Readback plus recurrence (Main:139) | Sub | (c) | sub-step gap ⇒ non-permutation `Γ_s`: (a); P-indivisibility: W4; the bound `s ≤ L−1` needs periodicity (W1/W2) | paper derivation | MN | — |
| H12-3 | Overlap-and-return (Main:145; `pIndivisible_of_identity_return_of_overlap`, `c4r_of_rooted…`, `pIndivisible_of_rooted…`) | Sub | (c) | W4; the kernel docstring states bijectivity is not used; microscopic-return variants in `RootedRecurrenceBridge` assume return of states, stronger than W4 | kernel (matrix level), paper (row-stochastic application) | MN | — |
| H12-4 | (NR) corollary and continuous-time form (Main:133, :159, :226) | Sub | (c′) | measurable carrier: W4 incomparable with (REV); fails under (REV) alone: plan's `V × ℤ` example (C−1 of A1-10) | paper derivation | MN | — |
| H12-5 | Routed readback (Main:149; `routed*`, `not_implies*`) | Sub | (c) | instances of H12-3 | kernel (matrix level) | MN | — |
| H12-6 | CP-indivisibility, finite carrier (Main:292, :330, :334, :338; `isDiag_Phi`) | Sub | (c) | inherits H12-3 (W4) | paper derivation (weakest; composition), kernel (diagonal) | MN | — |
| H12-6m | CP-indivisibility, measurable carrier (Main:338) | Sub | (c′) | W4 via (NR), together with fibrewise injectivity, a stated hypothesis of Main:338 and a W1-type condition (ρ-a.e.); the conjunction is incomparable with (REV) | paper derivation | MN | — |
| H13 | Direct permutation unitary of the actual `φ` (Main:272, :334) | Sub | (b) | `U_φ` unitary ⟺ `φ` injective ⟺ bijective on a finite carrier | kernel (`permMatrix_mem_unitaryGroup`, one direction), paper (converse) | MN | — |
| H13′ | Fixed-`Ĥ` form `U = e^{-iĤτ}` with `U = U_φ` (Main:544) | Sub | (b) | as H13 | paper derivation | MN, RS | — |
| H13′-fh | Fixed-`Ĥ` form, law level, finite horizon | Real | (a) | via S ⇒ D | kernel-checked | RS | — |
| H13′-at | Fixed-`Ĥ` form, law level, all integer times | Sub | (c) | W2; fails without Wi: `φ(0)=1, φ(1)=1` gives law `0,1,1,…`, not almost periodic (Main:656) | paper derivation | MN | — |
| R14 | C2-structural retention by reversibility (Main:18, :76, :82, :184) | Rep | (c) | bijectivity gives disjoint posteriors (information-level retention), a consequence of W1 (W2); fails without Wi: `φ(v,h) = (h,0)`; bijectivity does not give W5 local persistence | paper derivation | MN, RS | — |
| R15→ | All-time periodicity, forward (Main:654, `rootedMap_periodic`, `pper_of_finiteRootedRealizable`) | Real | (c) | W1 or W2 (periodicity of the orbit from the support); kernel uses bijectivity; fails without Wi: `φ(0)=1, φ(1)=1`, `Γ_0 = I` never recurs | paper derivation (weakest; weakening), kernel (bijective form) | MN | — |
| R15← | All-time realization of PPer families (`pper_has_responseRealization`) | Real | (a) | bijection only in conclusion | kernel-checked | RS | — |
| R16a | Invariant measures of a finite bijection: uniform on each cycle (Main:56) | Rep | (a) | statement about a given bijection | paper derivation | — | — |
| R16b | Counting measure invariant (Lemma 3) | Rep | (b) | counting measure invariant ⟺ bijective | paper derivation | MN, RS | — |
| R16c | Uniform-prior visible marginal doubly stochastic (Main:62, :212, :278) | Rep | (d1) | fails for `φ(0)=φ(1)=0`; off-menu exact condition: the fibre counts `#φ^{-1}({x} × C_H) = #C_H` (Main's (IP)); non-bijective model doubly stochastic at every step: `φ(0,a)=φ(0,b)=(0,a)`, `(1,·)` fixed | paper derivation | RS | — |
| R16d | Reverse lemma, doubly stochastic ⇒ bijective realization (Main:278) | Real | (a) | bijection only in conclusion | paper derivation | RS | — |
| R17 | Thermal rate ratio from microreversibility (GR:68–70) | Sub | (e) | C = coarse-compatible time reversal; control | paper derivation | MN | — |
| R18 | Bijectivity of every second-order update (Main:740 (xiii), `leapEquiv`, `a2_every_substratum`) | Sub | (a) | source row: `Substratum.φ := leapEquiv R.F` (`SubstratumInterfaceAudit.lean:81`), so A2 is a theorem for the second-order class, not a typing assumption | kernel-checked | — | — |
| R19a | Observer-selection theorem (Main:760–762) | Rep | (a) | paper sketch; its effective-mixing hypothesis (IL) is W3-type | paper derivation (sketch) | — | — |
| R19b | Koopman operator a permutation unitary; exact recurrence (Main:762) | Rep | (b) | as H13; "cannot mix exponentially" holds for every finite map | paper derivation | MN | — |
| R20a | Injectivity recovery, registered prong (Main:36, :62, ledger (iii)) | Sub | (c′) | W5 at registered scope over finite intervals (O3) | paper derivation | PN (O3, finite intervals) | — |
| R20b | Injectivity recovery, empirical prong (Main:62) | Sub | (a) | statistical hypothesis; a merge places target and orphan in different visible fibres and changes a step-one column sum | paper derivation | PN (E1, given ledger item (iv)) | — |
| R20c | Injectivity recovery, eventual-image prong (Main:62) | Sub | (a) | every finite map is bijective on `E`; delivers W2 | paper derivation | — | — |
| R21 | Stage 1 of the substratum reconstruction (Sub:123, :129) | Sub | (a) | via H6 | paper derivation | — | — |
| R22 | Bell-type corollary (Main:424) | Sub | (a) | no use of injectivity | paper derivation | — | — |
| R23 | Structure §6 class membership (Str:256–282) | Real | (a) | definitional | paper derivation | — | Str §6.2 |
| R24-RIGID | A1-REMAINDER M11, RIGID | Sub | (d2) | bijective proof; no counterexample | paper derivation | — | — |
| R24-HIST | A1-REMAINDER M11, HIST forward bound | Sub | (c′) | W3: `verification/audits/foundations/a1-p8-history-bridge-20261119/RESULT.md` line 51 ("The forward calculation uses only a measure-preserving measurable update") | paper derivation | — | — |
| R24-GLUE | A1-REMAINDER M11, GLUE | Real | (a) | bijection only in construction | paper derivation | RS | — |
| R25 | GR App. A.8/A.9 cycle averages (GR:603–609, :791–867) | Sub | (d2) | under full support W1/W2 coincide with bijectivity; GR states no instance | paper derivation | — | — |
| R26 | Operational completion and reversible control (iv) (Main:82(4), :218, :360, :364, :576, :596–606, :790) | Real | (d2) | (iv) is operational reversibility of the carrier, not bijectivity of `φ` | paper derivation | — | — |
| R27 | Intervention dilation, gluing, uniform continuum; no uniform finite realization (Main:368, :494–500, :578–610, :698) | Real | (a) | | paper derivation | RS | — |
| R28a | Non-permutation witness lemma, hidden-to-visible influence (Main:449–451) | Rep | (d1) | uses double stochasticity; fails for a collapse; W4 does not suffice without the uniform prior: the swap `φ(v,h) = (h,v)` with prior `δ₀` has `Γ_2 = I` and a deterministic non-permutation `Γ_1` with no hidden influence | paper derivation | — | — |
| R28b | Non-permutation witness lemma, P-indivisibility by the return (Main:449–451) | Rep | (c) | W4, as H12-1; fails without Wi: H12-1's counterexample | paper derivation | MN | — |
| R29 | One-step coherence theorem, linear lattice (Main:296–328) | Sub | (d2) | bijectivity supplied by (xiii) | paper derivation | — | — |
| R30 | Physical-memory theorem (C2) (Main:467) | Sub | (a) | | paper derivation | — | — |
| R31 | Canonical predictive quotient (Main:636) | Sub | (a) | the ledger extension is representational | paper derivation | RS | — |
| R32 | Genericity of non-permutation maps (Main:151–155) | Rep | (a) | the count is relative to the uniform measure on bijections | paper derivation | — | — |

**Summary.** 54 rows: (a) 25, (c) 11, (c′) 5, (b) 6, (e) 1, (d1) 2, (d2) 4. Role tags (a row may
carry several): mathematical necessity 21, physical necessity 2, representational sufficiency 15,
none 21. Layer: no row depends on a numerical or exhaustive-finite link; every
weakening proposed here is a paper derivation, unreviewed.

**What the classes imply for ledger item (iii) and for A2 in Sub:94 (proposal only).** Replacing
bijectivity by W2 (bijectivity on the eventual image, initial support in `E`) would preserve every
(a) and (c) row; R20c shows every finite map supplies W2's bijectivity on `E`, so the remaining
content of the condition is that the initial support lies in `E`. W4 alone carries the H12 family on
finite carriers. The (b) rows (H10, H11, H13, H13′, R16b, R19b) are statements about the
microscopic map or its direct permutation operator and would hold only on `E`. R17 needs more than
bijectivity. R16c and R28a need the off-menu fibre-count condition or double stochasticity. Any change
is an owner decision (§A.50 items 2 and 6).

***

## 3. Recovery notes (plan §5)

- **H10, H11, H13, H13′, R16b, R19b (b).** Each statement concerns the full carrier (every state,
  the counting measure, or the operator on `ℓ²(X)`), and each implies injectivity on that carrier;
  bijectivity is then necessary by rule (b)'s first prong. The recovered weaker forms are the
  separate variant rows restricted to `E` or to the support (H11′, H11″) or lifted to the law level
  (H13′-fh, H13′-at). No gap.
- **R17 (e).** Strongest result GR:68–70 under coarse-compatible time reversal. Attempted repair
  from bijectivity: refuted by the 3-cycle. Remaining gap: none for the class; the physical
  sourcing of `Θ M_i = M_{θi}` is outside this audit.
- **R16c (d1).** Strongest existing result: bijectivity with uniform prior gives doubly stochastic
  marginals. Attempted from W1/W2: under a uniform full-support prior both coincide with
  bijectivity on a finite carrier, so they give no weakening; from W3: W3 instantiated at the
  uniform measure is equivalent to bijectivity on a finite carrier (§9 item 4). Check: the
  off-menu fibre-count condition is necessary and sufficient for one step, by counting. Gap: no
  menu condition strictly weaker than bijectivity suffices; recorded, not reclassified.
- **R28a (d1).** Strongest result: Main:449–451 from double stochasticity. W4 does not suffice
  without the uniform prior (reviewer's observation, checked by hand): the swap `φ(v,h) = (h,v)`
  on `{0,1}²` with prior `δ₀` has `Γ_1` with both rows `δ₀`, a deterministic non-permutation
  matrix with no hidden influence, and `Γ_2 = I`. Gap: the minimal condition beyond double
  stochasticity is open. No computation was run (plan §5). R28b is (c) under W4, as H12-1.
- **R24-RIGID, R25, R26, R29 (d2).** Each proof assumes bijectivity, which is supplied by a
  ledger item or by full support, and no counterexample to dropping it was constructed within the
  bounded scope. R26's (iv) is a different object (operational reversibility). Gaps open.
- **H6 kernel.** The reading shows the `step : ≃` field of `Realization` unused beyond forward
  application. A generalization of `Realization` from `≃` to a function would carry H6 at kernel
  level; per plan §10.4 this is an observation, and any Lean change is a separate unit needing its
  own owner authorization.

***

## 4. Statements stronger than their proofs

| Site | Statement | Proof it rests on | Proposal |
|---|---|---|---|
| SM:44 | the P-indivisibility result "requires a bijection on a finite set" | H12-1/H12-3: W4 suffices (kernel matrix level), and SM:44's next sentence names (NR) as a weaker sufficient condition | restate as "uses recurrence, which a bijection on a finite set supplies; (NR) is a weaker sufficient condition" |
| SM:44 | a continuous Hamiltonian system "is also deterministic and bijective (by Liouville's theorem)" | invertibility of the flow follows from uniqueness of solutions; Liouville gives volume preservation (W3-type) | attribute bijectivity to the flow, measure preservation to Liouville |
| SM:44 | "Determinism is the core of the framework and cannot be weakened"; "there would be nothing to derive" | Main:82 (1): a stochastic finite-horizon law has a deterministic bijective realization; re-finds POSIT-MIN F1 | add SM:44 to F1's sites |
| Sub:217 | A2 is "the key ontological commitment" | Main:62, :66 (representation choice; reversibility not adopted); POSIT-MIN F1 | already F1; re-found |
| Str §6.2 (Str:274–282) | a stochastic substratum "breaks the framework's identification of substratum bijection with observable QM unitarity" | POSIT-MIN F5 | already F5; re-found |
| Main:734 | the framework's structural claim is that the hidden sector is "a deterministic bijection on a set whose cardinality is left open" | Main:62, :66 state the bijective substratum as a representation choice and do not adopt reversibility of nature's dynamics; ledger item (iii) (Main:740) grounds injectivity of the representative by the record-preservation and eventual-image arguments of Lemma 3 | consistency finding within Main; propose stating the falsifiable claim as determinism with the bijective representative, per Main:62 |
| book ch19:212, :216 (FULL mirror) | "deterministic bijectivity on a set of unspecified cardinality" as the framework's minimal axiom | as Main:734 | mirror of the Main:734 finding |
| book ch02:36 (FULL mirror) | `φ` "is reversible by Lemma 3 of Chapter 1" | Lemma 3 makes bijectivity a representation choice with a two-pronged recovery of injectivity (R20) | restate as "is taken reversible (Lemma 3)" |

Checked and not flagged: Main:628 "every deterministic completion" (supported by the paper proof
at Main:626; kernel covers the bijective subclass); Main:630; Main:654 (attributes the obstruction
to finiteness and bijectivity together); GR:68 (states the coarse-compatibility hypothesis);
book appendix-c:92, Sub:129, :137, :373 (consistent with R14); book appendix-b Lemma B.7.3 (uses
bijectivity as a sufficient condition and states it); book appendix-b Lemma B.2.2 (the restriction
is stated for bijections); book ch19:72 (information conservation stated as following from the
bijectivity premise of the models).

***

## 5. Finite horizon versus all time (plan §6)

**Items 1–3 verified.**

1. Finite `X`, `φ` bijective: `φ^L = id`, every multi-time law from a fixed prior is exactly
   `L`-shift periodic; `0, 1, 1, …` has no exact all-time realization and every finite horizon of
   it has one (H2). Holds; cited from Main:654 and, at the rooted level, `rootedMap_periodic` and
   `pper_of_finiteRootedRealizable` (not re-proved).
2. Finite `X`, `φ` arbitrary: `φ^{a+L} = φ^a`; every law is eventually `L`-shift periodic.
   `φ(0)=1, φ(1)=1` on `X = V` realizes `0, 1, 1, …`. Holds by direct check.
3. Infinite `X`, `φ` bijective: the shift on `ℤ` with visible value `a(x)` for `x ≥ 0` realizes
   every deterministic sequence. Holds. Stochastic rooted targets on infinite bijective carriers are
   treated in A1-10 (C−1, C−2) and A1-REMAINDER M10 (GLUE), cited, not re-derived here.

So, for this target, the obstruction needs finiteness and bijectivity together. In general,
finiteness alone excludes targets that are not eventually periodic; bijectivity, or W2, tightens
this to exact periodicity.

**Eventually-periodic analogue (proposal, paper sketch, unreviewed).** A family `(Γ_t)` is realized
by one finite map and one shared prior iff `Γ_0 = I`, every `Γ_t` is row-stochastic, and
`Γ_{t+L} = Γ_t` for all `t ≥ a`, some `a ≥ 0`, `L ≥ 1`. Forward: item 2. Converse: hidden states
`(⊥, u, 0)` and `(r, u, c)` with `u` a response table `u_t(r) ∼ Γ_t(r, ·)` for `t = 1..a+L−1` and a
rho-shaped clock `c` with `next(a+L−1) = a`; `φ(v, (⊥,u,0)) = (u_1(v), (v,u,1))`,
`φ(v, (r,u,c)) = (u_{next(c)}(r), (r,u,next(c)))`. This mirrors `pper_has_responseRealization`.

**(i)** Main:654, `rootedMap_periodic` and `pper_of_finiteRootedRealizable` state item 1. R15→ is
(c) under W1/W2, R15← is (a).

**(ii)** Searched before any absence claim (§A.19): `eventually periodic`, `eventual periodic`,
`ultimately periodic`, `preperiod`, `rho-shaped` over `papers/`, `book/`, `verification/**/*.md`
and `verification/lean*/**/*.lean`: no hit. Item 3 is stated at rooted level by A1-10 (C−1, C−2,
finding 6) and A1-REMAINDER M10 (GLUE/RIGID aperiodic on infinite carriers); Main:62 states the
eventual-image restriction. Item 2, the eventually-periodic analogue and the explicit
finiteness-and-bijectivity dependence are not stated in the corpus.

**(iii)** No site attributes the all-time obstruction to finiteness alone or to reversibility
alone. Main:654 attributes the forward direction to "finiteness and bijectivity"; the docstring of
`finiteRootedRealizable_iff_pper` attributes it to finiteness of `V × H` and reversibility, and adds
that `Fintype V` "is doing work": the finite order uses finiteness of `V × H`, with `Fintype H`
supplied by `RootedRealization`. Minor active-material note; not a flag.

**(iv)** Each of items 1–3 realizes every finite-horizon law (item 1 by S ⇒ D, kernel; item 2 since
it contains item 1; item 3 by the decoupled enlargement of Main:62), so no finite-window record
separates them. This is consistent with Main §3.4's per-horizon scope, with POSIT-MIN A2.5
("observationally idle") and with A1-10 finding 6.

**(v)** H12 needs W4 and R15→ needs W1/W2; both hold for finite bijections and both fail for
infinite (REV) carriers (C−1). Main:654's open question (b), approximation on windows `t ≪ t_R`
before recurrence, concerns the pre-recurrence regime, which neither H12's recurrence-scale verdict
nor R15's periodicity addresses. The two rows are consistent. Main:654's open questions (a) and (b)
are recorded here, not classified.

***

## 6. Findings for other threads

- **Sourcing audit (#914), R14.** Bijectivity gives information-level retention (joint
  recoverability of the past from `(X_t, H_t)`), which follows from W1. It does not give
  persistence of a specified record to readback (W5): a bijection may move or re-encode a record.
  The uses at Main:18, :76, :82, :184 need no more than information-level retention, but R14 cannot
  source local record persistence. Reported for that audit's thread; not acted on here.
- **H8.** Under the owner's definition, operational persistence is a W5-type property with
  re-encoding allowed. Bijectivity is neither necessary nor sufficient for it; O3's registered
  persistence (R20a) is the corpus's direct statement of the relevant property.
- **R18.** A2 is a theorem for the second-order class via `leapEquiv`, so A2's kernel status is that
  of the update form, not of a separate typing posit.

***

## 7. Completeness check (plan §3)

- **(i) Main paragraphs.** Every paragraph of Main with a search-term hit is assigned to a row
  above or marked as non-use. Non-uses: Main:34 (domain), :36 (Axiom 2 "recurs"), :58, :105, :224
  (Liouville comparison), :157, :344 (literature on invertible maps), :372 (identification
  bijection), :514 (mention), :574 (SIC), :656 (almost-periodic unitary dynamics), :686 (Lorentz),
  :722, :726 (comparisons); hits of `period` in the senses of lattice period, boundary condition
  and oscillation period are non-uses.
- **(ii) Kernel identifiers in `lean-manuscript-census.json`.** `S_imp_D`,
  `finite_horizon_equivalence` → H2/H3; `unavoidable_hidden_predictive_memory` → H6;
  `c3_necessity` → H7; `c4r_of_rooted…`, `pIndivisible_of_rooted…`,
  `pIndivisible_of_identity_return_of_overlap` → H12-3; `isDiag_Phi` → H12-6, H3;
  `permMatrix_mem_unitaryGroup` → H13, H4; `pper_*`, `finiteRootedRealizable_iff_pper` → R15;
  `routed*` (4) and `not_implies*` (2) → H12-5. The supersession identifiers `hControl_perm`,
  `phaseFree_*`, `derivedOI_*` take a permutation of the operational carrier, not of the dynamics,
  and do not qualify.
- **(iii) POSIT-MIN §4.1 consumers and A1-10 premises.** All mapped: A2.1–A2.5 consumers to H2–H13,
  R14–R20, R26, R29; A1-10 premises F1–F17 to H11, H12-1–H12-6m, R15, R24, with F17 → R25. No miss.
- **(iv) Companion papers and book.** Checked as mirrors only; findings in §4. Book files checked:
  `appendix-a`, `appendix-b`, `appendix-c`, `ch02-substratum`, `ch19-open-problems` and the FULL
  mirror (the two flagged book phrases occur once each in FULL).

***

## 8. Propagation proposals

All are proposals for the owner; none is applied.

1. SM:44: the three rows of §4.
2. Main:734 and its book mirrors (ch19:212, :216 and FULL): align the falsifiable structural claim
   with Main:62, :66.
3. Book ch02:36 and FULL: "reversible by Lemma 3" → taken reversible under Lemma 3.
4. POSIT-MIN F1: add SM:44 to its sites (record correction belongs to that audit's owner).
5. Optional additions, not corrections: state item 2 and the eventually-periodic analogue beside
   Main:654.
6. Lean (separate unit, owner authorization needed): generalize `Realization` from `≃` to a
   function for H6/H7, and state the overlap-and-return results for `RootedRealization` without
   `≃`.

***

## 9. Discrepancies and interpretations

1. **C1 module set.** Plan §7 says "the kernel modules cited in §3"; §3 cites five modules by file
   and four through identifiers. All nine were scanned. `C3Necessity.lean` (H7) is not cited in §3
   and was read by hand.
2. **C1 context.** Two readings of "context contains `≃`" (§1.3); controls green under both.
3. **C1 pattern list.** `orderOf`/`pow_orderOf_eq_one` are in plan §3's Lean search terms but not
   in §7's C1 list; four `RootedRecurrenceBridge` declarations using bijectivity through them were
   found by reading (§1.3). The scan was run as preregistered and not extended.
4. **W3 instance.** For R16c, W3 is read as preservation of the uniform prior or joint measure,
   which on a finite carrier is equivalent to bijectivity; with a non-uniform prior it is not.
5. **Off-menu conditions and (d1).** Plan §4 says an off-menu sufficient condition is "recorded as a
   finding within (d2)". R16c has a counterexample to dropping bijectivity, so it is (d1) by the
   rule's order; its off-menu condition is recorded as a finding without reclassifying.
6. **Row identifiers.** Rows added by the census (H11′, H11″, H12-1–H12-6m, H13′, H13′-fh, H13′-at,
   R16a–d, R19a–b, R20a–R32) split or extend seed rows; no seed row is dropped. The three H11 rows
   and the two synthetic controls double as rows and controls.
7. **H12 split.** The seed row H12 is split by form (one-step, readback, overlap-and-return, (NR),
   routed, CP); each form takes its own class.
8. **Conjunctions.** Conjunctions of menu conditions (H12-2, H12-6m) are classed by the
   conjunction's relation to bijectivity on R's carrier; the plan's rule is written for a single Wi.
9. **PN basis.** The PN tag for R20a/R20b rests on the observation (O3; E1 with (iv)) supplying the
   condition directly, not on a forced clause implying it.
10. **R28 split.** The census row R28 is split into R28a (hidden influence from double
    stochasticity) and R28b (P-indivisibility by the return).

***

## 10. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| #914 comment 7369522074 | authorization, quoted from the plan | provenance (authority record) |
| #914 comment 7368655666 | H8 definition, quoted in the plan §10.2 (`amaybaum`, 2026-12-03T05:21:41Z) | support off `main`, quoted with author and time in the plan on this branch |
| #1741 | accountable Issue | provenance |
| #1735, #1736 | named in the authority quote | provenance; not used |
| Sourcing audit thread (#914) | addressee of the R14 finding | provenance; the finding rests on Main lines only |

The plan, its review and this record are on the research branch, not on `main`; nothing here is
offered as established (§A.46 item 1).

***

## 11. Open items

- R28a: whether a condition weaker than double stochasticity, such as W4 under the uniform prior,
  suffices for the hidden-influence clause.
- H12-6m: whether W4 via (NR) alone suffices without the fibrewise-injectivity hypothesis of
  Main:338 (a measure-and-prepare family is a candidate; sketch, unreviewed).
- R24-RIGID, R25, R26, R29: (d2), no counterexample attempted to completion within scope.
- The eventually-periodic analogue (§5): paper sketch, unreviewed.
- Every weakening in §2 classified (a), (c) or (c′) on reading is a paper derivation and needs
  independent review before any use; kernel statements remain bijective.
- Main:654 open questions (a) and (b), recorded, not classified.

***

## Appendix A. C1 flagged declarations

Columns: module; line; declaration; pattern hits; `≃` context (yes = literal, struct = structural
only, no); number of `simp` calls.

| Module | Line | Declaration | Hits | `≃` ctx | simp |
|---|---|---|---|---|---|
| CausalReadback | 91 | `tv_pos_of_ne` | symm 1 | no | 0 |
| CausalReadback | 196 | `rootedMap_isRowStochastic` | — | struct | 1 |
| CausalReadback | 247 | `one_rows_ne` | symm 1 | no | 0 |
| HiddenMemory | 83 | `pushforward_identity` | — | struct | 1 |
| HiddenMemory | 97 | `tv_marg_le` | — | struct | 1 |
| HiddenMemory | 150 | `capacity_floor_of_fun` | — | struct | 1 |
| Equivalence | 60 | `exists_perm_extending` | Equiv 3, injective 1, Function.Injective 1 | yes | 11 |
| Equivalence | 99 | `sum_chain` | Equiv 2, reindex 2 | no | 3 |
| Equivalence | 266 | `RevReal.states_iff` | symm 1 | struct | 2 |
| Equivalence | 294 | `D_imp_Qfb` | symm 3, Equiv 3, Perm 2 | struct | 9 |
| Equivalence | 399 | `iterate_emb` | Equiv 1 | no | 1 |
| Equivalence | 422 | `S_imp_D` | — | struct | 2 |
| RecurrenceHorizon | 87 | `tv_one_rows` | symm 1 | no | 1 |
| RootedRecurrenceBridge | 25 | `rootedMap_eq_one_of_iterate_return` | — | struct | 2 |
| RootedRecurrenceBridge | 78 | `no_stochastic_divisor_of_return_nonperm` | symm 1, Equiv 1 | struct | 0 |
| RootedRecurrenceBridge | 93 | `pIndivisible_of_return_nonperm` | Equiv 1 | struct | 0 |
| RootedRecurrenceBridge | 104 | `pIndivisible_at_order_of_nonperm` | Equiv 1 | struct | 0 |
| RootedClassification | 123 | `rootedMap_zero` | — | struct | 2 |
| RootedClassification | 135 | `rootedMap_periodic` | Equiv 3, Perm 3 | struct | 1 |
| RootedClassification | 214 | `cycleState_injective` | symm 1, Function.Injective 1 | no | 5 |
| RootedClassification | 257 | `cyclePerm` | Equiv 5 | no | 0 |
| RootedClassification | 266 | `responseStep` | Equiv 1 | no | 0 |
| RootedClassification | 271 | `responseStep_cycle` | Equiv 1, Perm 1 | no | 2 |
| RootedClassificationAllTime | 136 | `responseRealization_agrees_all` | symm 1 | no | 0 |
| RootedClassificationAllTime | 220 | `pdFamily_not_periodicFamily` | symm 1 | no | 1 |
| RootedClassificationAllTime | 228 | `peFamily_not_periodicFamily` | symm 1 | no | 1 |
| SecondOrderCircuit | 99 | `shearEquiv` | invFun 1 | yes | 0 |
| SecondOrderCircuit | 106 | `swapEquiv` | invFun 1 | yes | 0 |
| SecondOrderCircuit | 121 | `leapEquiv_symm_apply` | symm 1 | no | 1 |
| SecondOrderCircuit | 587 | `flowList_flow_comm` | symm 1 | no | 0 |
| SecondOrderCircuit | 720 | `permMat_refl` | symm 1, Equiv 2 | no | 3 |
| SecondOrderCircuit | 728 | `permMat_mul` | symm 1, Equiv 1 | yes | 1 |
| SecondOrderCircuit | 741 | `permMat_conjTranspose` | symm 3, Equiv 1 | yes | 1 |
| SecondOrderCircuit | 750 | `permMat_involutive` | symm 2, Equiv 3 | yes | 0 |
| SubstratumInterfaceAudit | 98 | `A4` | Equiv 1 | no | 0 |
| SubstratumInterfaceAudit | 106 | `a2_every_substratum` | bijective 1 | no | 0 |
| SubstratumInterfaceAudit | 118 | `a4_of_exact` | Equiv 1, Perm 1 | no | 0 |
| SubstratumInterfaceAudit | 242 | `scaledPartialPerm_iff` | Equiv 1 | no | 2 |
| SubstratumInterfaceAudit | 274 | `scaled_one_aux` | symm 2 | no | 0 |
| SubstratumInterfaceAudit | 406 | `permClass_permMatrix` | Equiv 1 | no | 0 |
| SubstratumInterfaceAudit | 422 | `flipOn` | Equiv 1, invFun 1 | no | 4 |
| SubstratumInterfaceAudit | 440 | `ancBlock_flipOn` | symm 1 | no | 6 |
| SubstratumInterfaceAudit | 464 | `permClass_le_of_exchanges` | Equiv 3, Perm 1 | no | 1 |
| SubstratumInterfaceAudit | 642 | `exchanges_of_readWrite` | Equiv 1 | no | 1 |
| SubstratumInterfaceAudit | 660 | `permTheory_sourcedOI` | Equiv 1 | no | 0 |
| SubstratumInterfaceAudit | 730 | `permTheory_relabel` | Equiv 1 | no | 0 |
| SubstratumInterfaceAudit | 795 | `obs_dynamics_inv_avail` | symm 1 | no | 0 |
