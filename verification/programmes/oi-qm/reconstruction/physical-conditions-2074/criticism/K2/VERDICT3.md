# VERDICT3 K2 (own proofs OWN3.md; checks chk4.py; Core.lean and H3.lean recompiled, clean)
| No. | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K2.21 | CONFIRMED | Reproved independently. a1,a2 must be EXTREME. "Z equally likely" is automatic for a ball only if x is perpendicular to z. B ideal: sharp z reading (one-point face) and affine readings in between. | paper; direction inequality Lean | formula yes (Horodecki, for qubits); derivation don't know |
| K2.22 | CONFIRMED | Reproved: tr gives V<=t(g1+g2), turns give g1+g2 t<=1. Upper value 2sqrt2 from norm <=1. sqrt5 is the best the turnless argument gives; the authors' map with t=1/2, V=1 checked. "Turns" = pair set closed under independent SO(3) on both sides AND R defined there. | paper | don't know |
| K2.23 | CONFIRMED | Went through every error term; recomputed thresholds 0.00294 / 0.00239 / 0.00074. Not sharp. | paper + numeric | don't know |
| K2.24 | CONFIRMED WITH CHANGE | "Beats a coin" is enough only for t=1. In general the reading must have **g_z + t g_w > 1** (so the reports' PROOFS). For t=1/2 the reading 0.6z+-0.6w beats the coin, yet all CHSH values are <=1.9: correlations local. | contradiction Lean; worlds paper | parts yes; toy bits known |
| K2.25 | CONFIRMED | Two proofs (orbit; block scalars). Theirs doesn't even need local tomography. The follow-up to quantum pair space rests on a remembered theorem. | paper | yes in type |
| K2.26 | CONFIRMED WITH CHANGE | Finite hidden space: only if the contact is **one-to-one**. A deterministic many-to-one contact on an isolated finite pair can't be undone. Accessible set: affine, onto, finite dimension. | paper; cell Lean | yes (recurrence) |
| K2.27 | CONFIRMED | Reproved incl. the rim. The mixing matrices must be invertible as listed. "Clicks as port detectors" for all beams = parallelogram law: representation, not explanation. | paper; 8-point step Lean | local quadratic functions yes |
| K2.28 | CONFIRMED | Total s^4+1-(1-t^2)^2=1; 36/81=4/9 exact. | exact, Lean identity | don't know |
| K2.29 | CONFIRMED WITH CHANGE | Meaning: |a|,|b|<=N **each**, click probability normalised to total 1 at the corner, no dark clicks. (With a^2+b^2<=N^2 it is 2/N^2.) | paper + exact | don't know |
| K2.30 | **REFUTED AS LISTED; CONFIRMED after one added premise** | See below. | paper + computed counterexample | - |

## K2.30: a premise is missing
**Counterexample with all seven premises, S=4.** Effects (1+-F_y)/2, F0,F1=(Z+-X)/sqrt2 (both mix the ports). x=0: beam = random eigenvector of Z; x=1: of X. Bob's click at given beam is fixed by detector noise u uniform on [0,1), with exactly the quadratic probability. Choose the labelling so that b0=b1 on Z beams, b0=-b1 on X beams. Alice knows u and outputs a=b0. Unit beams, one click per run, total 1, every quadratic reading (all products) silent, no signal either way, yet S=4. x,a do not act on Bob except through the beam; u is a common cause.
**Missing premise (6'):** "Given the arriving beam, Bob's click is statistically independent of Alice's setting AND outcome (fresh detector noise, unknown to anything Alice's outcome uses)." F4's proof uses it silently: p(ab|xy)=sum over beams of p(a,psi|x) psi^T E psi.
The same gap is in C2's B3 and hence in **K2.16 and K2.17**: "reach Bob only through the field" must be read as this independence. My VERDICT2 confirmed 2.16 and 2.17 with that reading unstated; they need the same added words. K2.5 is safe: there the state is already conditioned on Alice's outcome.
Weight: in a deterministic world Bob's click IS a function of beam and hidden noise. 6' says that no hidden variable besides the beam is shared. It is a completeness assumption, not a harmless one, and exactly where the hidden-variable worlds of C live.

**Too narrow.** Premise 2 in the field form (each outcome sees a d-dimensional field, so does the rest) forces every effect to be a projection of rank d in 2d dimensions: Q_g+Q_h=1 with both ranks <=d. So exactly TWO outcomes, sharp; with three outcomes the premises contradict each other. "sum_b" over more outcomes needs the source form F3, still only sharp effects. A setting that reads one port directly is excluded as well.
**Double.** Premises 1, 3, 5 overlap harmlessly (P<=1). 3 against 7: "T = correlation of two successive records" needs two records in one run, while 3 allows one click. Then T must be read as the click statistics of another junction, which must exist. That is extra.
**Circular?** Not formally. In content: 2+4 is nearly the quadratic law, 6'+7 nearly the no-signalling algebra from which quantum correlations are known to follow. The attenuated beams in 4 never occur in the Bell runs (5): that the same law governs both is an assumption.

## Which premises already contain the result (part one)?
- Ball: strong. It holds the in-between readings, the one-point faces, and for 3-balls the value 2sqrt2. Upper bound 2sqrt2 is all ball; the violation needs only g_z+t g_w>1.
- Visibility: t>0 is the entanglement in the xw plane, in other words. Local tomography gives it from undoing, by assumption.
- Undoing: real content; V->t is the genuine inference and the best result of this sheet.
- Even mixtures equal (two decompositions): the nonclassical input; without it nothing starts.
- Turns: moderate, but they carry sqrt5 -> 2sqrt2.
Not circular: no pair space or correlation is assumed. The record law itself (CNOT-like) is assumed.

## Most serious objection
The two halves still aren't joined: B2 derives violation from a ball and undoing, H3/C2 derive the bound from fields and silence. Neither derives the ball, the lossless mixing, 6' or 7 from an observer's incompleteness. 6' in particular is what a hidden-variable world would have to break.
## Labels
K2.21-2.23: sufficiency (forced violation). K2.24: necessity (incompatibility). K2.25, 2.26: sufficiency. K2.27: representation. K2.28, 2.29: counterexample / sharp limit. K2.30 corrected: sufficiency. Enforcement and uniqueness: none shown.
