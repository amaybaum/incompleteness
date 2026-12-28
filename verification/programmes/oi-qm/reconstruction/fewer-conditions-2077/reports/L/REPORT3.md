# L, third stage: R7 and Theorem R against the literature
4 of 4 searches, no programs. Read at the named places only. "Not found" isn't "new". Alfsen-Shultz's books and Iochum-Shultz: from memory or citations.

## 1. Records => ball and all turns (R7)
- **The map 2D-1 is known.** Niestegge 0912.0203, Sec. 5: S_e = 2U_e + 2U_e' - 1, with S_e S_e' = 1. "If it were positive, it would be an automorphism ... but this is not true in general". He studies positivity as a property (bounds on interference, eqs. 4-7) and gives no reason for it. R7 step 2 is that map on states; R7's gain is a **reason for positivity**: the switchable contact, S = E_r + E_r' - E_w.
- Alfsen-Shultz (memory): symmetries 2(P+P')-1 from compressions, and ellipticity (faces of two pure states are balls) as a route to Jordan algebras. Same geometry; positivity follows there from the algebra or from further axioms.
- **Premise (Q) alone doesn't give a ball. This is known exactly:** Niestegge 2208.07135, Secs. 5-7, Thm 9.1: "generalized qubits" with a unique opposite and exact outcomes are the smooth, strictly convex unit balls of any norm (e.g. l_p). They are Hilbert balls iff transition probabilities are symmetric (Thms 7.1, 9.1 iv). So Rec does real work, and l_p bodies are the right countercontrol for R7: they meet (Q) and must fail Rec.
- Harremoës 1707.03222, Thms 10, 19: rank 2 + spectral => centrally symmetric; + symmetric transition probabilities => spin factor. **Different premise**: symmetry is assumed.
- van de Wetering 1803.11139, Thm 1: a continuous sequential product (Gudder-Greechie) => Euclidean Jordan algebra. Closest **measurement-based** route to balls; it needs rules for all unsharp questions in sequence, no partner, no off position.
- Kleinmann 1402.3583, Chiribella-Yuan 1404.3348, Chiribella et al. 1901.11412: ideal/sharp measurements (Lüders rule, repeatability). Abstracts only; no ball theorem seen.
- Lee-Selby 1510.04699, Thms 2, 3: controlled laws and phases, but strong symmetry (interchangeability of pure states) is **put in**; R7 gets it out for a cell. Chiribella-Scandolo 1506.00380, 1608.04459: purification-based axioms; keyword search showed no counterpart of the off position.
- **Verdict:** ingredients known (map, geometry, class Q); "off position => 2D-1 is positive => ball with all turns" **not found**. Confidence medium. The last step (half turns about all lines => ball) is elementary.

## 2. Conditional pair states => n real bits (Theorem R)
- **The premise is standard for one cell:** 1206.0630, Def. 11, eq. (A3) requires the conditional state after a result elsewhere to be a valid state. P4 is the same demand for a **pair**, plus "a pair law acts in the ordinary way". It is a consistency rule of composition, not a new kind of principle.
- Hardy-Wootters 1005.4870, Sec. 4: real quantum theory is bilocally tomographic. **Different direction**: they count parameters under assumed bilocal tomography; they don't derive the theory from pairs. Theorem R should be compared with it: visible pair data + pair laws fix the rest.
- Höhn 1412.8323, Secs. 5.3.6-5.3.9, 5.5.2 (contents list), Thm 5.9 (two rebits): builds N rebits from rules on information for the whole system. **Different premises**, same end point.
- 1110.5482, Thm 2: the complex analogue; it assumes local tomography for all n.
- PLT ("a pure pair state is fixed by its joint local statistics") as an axiom selecting real and complex: **not found**, one search. The lemma is easy linear algebra about y⊗y, and may well be folklore.
- Generation of so(2^n) by pair laws is standard in control theory (memory).

## 3. Corrections to REPORT2
1. Table row D3/D4: "local tomography beyond pairs derived" is now too narrow. PLT + P4 suffice, for real and complex pairs alike; the real case adds n real bits.
2. Private imaginary units at d=2 need complex or quaternionic pairs read in a disc. They violate PLT; with real pairs in contact Theorem R leaves no such freedom.
3. E's third stage changes no literature verdict. Its first-order normal form is the counterpart of the constraints in 1110.5482 and 1804.05736; the gain is the Lean proof, and further numbers under C*. (The files E3/E4.lean are not the results "E3/E4" of REPORT2.)
