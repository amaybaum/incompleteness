# BELL-PHYS under #1060: checkpoint CK-6 (milestone 5: weakening or elimination)

## Standing

- **What this is.** CK-6 of PLAN §9 (PLAN at `55e3593f982d32201ea69435db61ceeb677b31db`): the reduction of PLAN §4.3, conjunct by conjunct, for the candidates with TB-SELECTS, EQ-Γ, EQ-CORR, SOUND-SURPLUS or PR-EXCLUDED-ONLY. Those are IC (TB-SELECTS), IC-ENT (TB-SELECTS) and REP-ML (TB-SELECTS, EQ-CORR, SOUND-SURPLUS), from CK-4 (`c54a3683`) and CK-5 (`be824200`). The conjuncts are those fixed at CK-3 (`a4b22754`). It changes no CK-2 to CK-5 label. It does not re-score physical support (§4.3). It prints no headline; that is CK-7.
- **Authorization.** #1060 c.7289372840 (owner `amaybaum`, 2026-11-30T19:25:38Z). Lane 5.
- **Exact checks.** `ck6_checks.py` (command `python3 -I -B ck6_checks.py`; expected output `ck6_checks.out`, 6 PASS lines and `ck6_checks: ALL PASS`, exit 0; identical under `-O`). Mutation check run by the writer: making the update local (φ flips b iff rB = 1, not reading rA) makes M5-2, M5-4 and M5-5 fail. So those checks detect exactly the non-local read.
- **Reading of DERIVABLE (as instructed).** DERIVABLE is read against a named OI class: OI_screen, OI_resp, or an OI_C specified on `main`. No OI_C is specified on `main`, so every OI_C cell is OPEN. Each cell carries H-K2 where it uses joint tests, and AW-BP-1 for the protocol-level principles.
- **Evidence level.** Model-written. Nothing here is established on `main`.

## 1. The source step that the reduction turns on

Pawłowski et al. (text) prove "IC-ENT ⇒ IC" as follows: "the chain rule for mutual information yields I(a : x, B) = I(a : B) + I(a : x|B). Second, I(a : B) = 0 because without the message Alice's data and Bob's quantum state are independent (expressing the no-signaling condition). … Finally, the latter can be upper bounded … invoking data processing." Here B is Bob's system, and Bob's guess is obtained from (message, B) by a permissible local map (property (2), "Acting on one of the parts locally").

On the K-OIPR realization of OI_resp (`ck6_checks.py`):
- **M5-1.** Bob's local pre-update state is independent of Alice's data, so I(a : B) = 0 holds for it.
- **M5-3.** Bob's outcome alone is independent of Alice's data for each input. That is operational no-signalling.
- **M5-2.** Bob's outcome is not a function of his own pre-update state and input: the update φ reads Alice's register. Bob's processing is not a local map on his part.
- **M5-4.** Bob's response-complete family (b_0, b_1), his outcomes for both inputs at one microstate, carries Alice's input exactly: I(x : (b_0, b_1)) = 1 bit.
- **M5-5.** van Dam's protocol on this realization gives the IC sum 2 > m = 1.
- **Shannon mutual information** of the classical substratum variables satisfies properties (1)–(3) of the source. (1) holds by definition; (2) and (3) hold as standard theorems of classical information theory for local maps. Layer: E-PUB (standard).

So OI_resp satisfies the three information properties at the substratum level and still violates IC. The source's map needs a further premise that its statement leaves implicit: **ENT-0, locality of the information-bearing party's processing.** Bob's output must come from his own system and the message by a local map. Equivalently, his response-complete variable must not depend on Alice's input; this is ontic parameter independence. Main:420 adopts option (a), "one wing's response depends on the remote setting", and that gives ENT-0 up by construction.

## 2. Reduction table (PLAN §4.3, first match, per named class)

### IC (single conjunct IC-1)

| Class | Rule reached | Cell |
|---|---|---|
| OI_screen | **DERIVABLE** (trivial) | OI_screen ⊆ L (Main:372, :422, paper, conditional on (xiv)) and L satisfies IC (source, E-PUB). The derivation uses no joint test, so H-K2 is not engaged (CK-3, OBS-LOC). AW-BP-1 is met inside the screened window, since no influence crosses the cone (Main:372). §A.31: the class realizes no CHSH > 2 (CK-3 §1.2), so the derivation has no rung I or rung II content. It carries the label only vacuously (OI_screen is TB-TOO-STRONG and REJECTED-EMPIRICAL at CK-4). |
| OI_resp | not DERIVABLE (IC fails there: K-PR with K-OIPR; M5-5); not ELIMINABLE; not WEAKENABLE (see below); **NECESSARY-RELATIVE** | IC-1 is the only conjunct. Without it P_Γ2 = NS_Γ2, which contains the PR box (exact), so TB-SELECTS fails. The countermodel is the PR box, relative to the no-signalling class; trivial for a single conjunct |
| OI_C | **OPEN** | no OI_C on `main`; AW-BP-1: no sector states what counts as communication; H-K2 |

**Weakening checked, not established.** The source's T1 proof uses only m = 1 ("It will be sufficient to consider the situation where Alice communicates only one bit"). So IC with m = 1 for all N suffices for T1. A separating witness is not located: no box is known that satisfies the m = 1 form while violating IC for some m > 1. WEAKENABLE needs one, so it does not apply. SEL-DISC-1's IC₂ (N = 2, one use) is a further weakening; whether it gives T1 is not decided within the bound. Both are recorded as open weakenings.

### IC-ENT (conjuncts ENT-1 consistency, ENT-2 data processing, ENT-3 chain rule)

| Class | Conjunct | Rule reached | Cell |
|---|---|---|---|
| OI_screen | ENT-1, ENT-2, ENT-3 | **DERIVABLE** (trivial) | Shannon mutual information of the classical records; OI_screen ⊆ L. Same vacuity note as IC |
| OI_resp | ENT-1, ENT-2, ENT-3 | **DERIVABLE** at the substratum level | Shannon mutual information of the classical substratum variables satisfies (1)–(3) (E-PUB, standard). Yet the label fails in OI_resp: IC is violated (M5-5). The conjuncts as fixed at CK-3 are therefore not sufficient for the map to IC in this class. The missing premise is ENT-0 (§1), which OI_resp violates (M5-2, M5-4). Layer: exhaustive finite computation (M5-1 to M5-5) and E-PUB |
| OI_C | all | **OPEN** | AW-BP-1 and ENT-0: an OI_C placement must state whether its processing is local in the sense of ENT-0. Main's adopted option (a) gives ENT-0 up. H-K2 |

ELIMINABLE, WEAKENABLE and NECESSARY-RELATIVE for each ENT conjunct taken alone, relative to the theory class of the source:
- Without ENT-2 (data processing) or ENT-3 (chain rule), the source's proof does not run. No countermodel from a published source or exact algebra was located showing that the label fails without exactly one of them. → **OPEN** for each.
- ENT-1 (consistency) fixes classical values only. → **OPEN**.

### REP-ML (single conjunct ML-1)

| Class | Rule reached | Cell |
|---|---|---|
| OI_screen | **DERIVABLE** (trivial) | L ⊆ Q ⊆ Q^1 (E-PUB). Same vacuity note |
| OI_resp | not DERIVABLE; **NECESSARY-RELATIVE** | PR ∉ Q^1 (K-PR-ML) and OI_resp realizes PR (K-OIPR); without ML-1, P_Γ2 = NS_Γ2 and every M3/M4 label of REP-ML is lost. The countermodel is the PR box, relative to the no-signalling class; trivial for a single conjunct |
| OI_C | **OPEN**, with H-K2 | see below |

**The CK-3 hook for ML is refuted for OI_resp.** CK-3 recorded the hook "OI's visible-sector records are classical configurations". M5-6: two independent copies of the realization form a bijection with classical configuration records. Many copies of a PR-realizing OI_resp construction therefore produce coarse-grained records that are classical configurations, while PR ∉ Q^1 = ML (E-PUB). Classical records do not give ML. A derivation of ML for an OI_C needs locality of the dynamics that generate the coarse-grained intensities, not only classical records. The cell stays OPEN.

## 3. §A.31 pressure tests on the favourable results

- **The DERIVABLE cells for OI_screen.** They are favourable in form only. OI_screen ⊆ L, so the derivation carries no rung I, rung II or rung III content and cannot support a selecting headline about OI. PLAN §4.4 requires NATIVE-K, NATIVE-P or NATIVE-COND for a class in which the principle does the selecting work. They are printed with the vacuity note.
- **The ENT-1 to ENT-3 DERIVABLE cells for OI_resp.** They are favourable to the conjuncts and unfavourable to the map. Under maximum skepticism the reading is checked from both sides:
  - Is M5-2's non-locality an artifact of the instance? The mutation that makes φ read only Bob's register removes M5-2, M5-4 and M5-5 together. The IC violation thus rests exactly on the non-local read, which is the content of Main's option (a).
  - Is ENT-0 already in the source? The source's "I(a : B) = 0 … (expressing the no-signaling condition)" and its local data-processing step presuppose it for quantum systems, where it holds automatically. In a theory with hidden non-local dynamics it is an independent premise. M5-1 and M5-3 show that operational no-signalling and pre-update independence both hold in OI_resp, while ENT-0 fails.
- **PT-1 (imports).** No K item enters any cell: Shannon quantities of classical variables only. No new flag.
- **Scope of the negatives.** The negatives are stated for the classes tested: OI_resp, and the single realization of K-OIPR, with its general construction at the paper layer. None is a general impossibility for an OI_C.

## 4. Findings, classified (§A.31)

- **F-M5-1 (ENT-0): ELABORATING, with a constraint on OI.**
  - IC-ENT's derivation of IC needs locality of the information-bearing party's processing, that is, ontic parameter independence of the response-complete variable.
  - The finite OI response-construction class satisfies the three information properties at the substratum level and violates IC (exact).
  - Under Main's adopted Bell option (a), an information-accountability principle therefore cannot deliver IC without a further locality premise that option (a) denies.
  - Classified ELABORATING, not NEW. It sharpens SEL-DISC-1's recorded caveat on `main` ("does not bound ontic information transfer through the globally coupled PR update") by naming the exact step of the source's proof and showing that the information properties themselves hold. It is passed to #868, BRIDGE-2 and #1143 as an assumption-watch marker, **AW-BP-4**.
- **F-M5-2 (ML hook): CONFIRMING with a constraint.** Classical visible records do not give macroscopic locality in OI_resp. Any ML route for an OI sector needs local generation of coarse-grained intensities.
- **F-M5-3.** IC and ML are DERIVABLE only in OI_screen, which is classical. Everywhere else in OI they are NOT-SUPPLIED (OI_resp) or OPEN (OI_C).

## 5. The three levels after M5 (unchanged, reported separately)

- **Level 1 (sound partial explanation):** IC in Γ2 and Γ3 (cl Q); IC-ENT in Γ2 and Γ4 (cl Q); REP-ML in Γ2 and Γ3 (cl Q and Q^c). Results about principles, literature-known. M5 adds no OI supply, so they stay CONFIRMING under the productivity test.
- **Level 2 (empirically compatible candidate, not quantum reconstruction):** none.
- **Level 3 (complete selection at the correlation level):** none.

## 6. Next

CK-7: REPORT.md with the rung lines, the overall headline line by PLAN §4.4 (first match), the productivity classification, the §A.42 item 8 trace rerun, and the rule that fired with the cells it used. PLAN §9 places CK-7 directly after CK-6, so the unit stops here for this commit.
