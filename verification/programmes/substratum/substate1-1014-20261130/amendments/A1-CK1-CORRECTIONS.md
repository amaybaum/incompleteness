# SUBSTATE-1 (#1014): amendment A1, two corrections recorded after CK-2

## 0. Standing

- **What this is.** A record of two corrections the owner approved after CK-2:
  - the reading of one CK-2 detector control;
  - a correction to the T-MOD witness schemas of CK-1.

  Neither changes PLAN.md, EVIDENCE.md, CK-1 or CK-2. They stay as committed at `3c1cc1be`, `f293f325` and
  `3c31f9a0`. The identifier "A1" in this file's name numbers the amendment; it is unrelated to the retired posit A1.
- **Writer.** Claude, as designated with the execution approval relayed by the coordinating session.
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.

## 1. Owner decision

`amaybaum`, #1014 c.7286914189 (2026-11-30T17:50:02Z), quoted:

> SUBSTATE-1: Approve the proposed interpretation and typo-level correction, provided neither changes the
> substantive scientific criteria.
>
> Preserve the original failures, document the corrections and obtain targeted independent confirmation where
> required. No full review repetition is necessary.

The record of that decision names the two corrections:
- "C-A1d item 3 ("a deep law on finitely many configurations") is read as a deep law invariant under the deep map,
  as H-DEC requires."
- "The CK-1 witness schemas W-R and W-p are corrected from one-sided sequences with the left shift (not a bijection)
  to two-sided sequences with the two-sided shift. The correction goes in a separate record; CK-1 at `f293f325` is
  unchanged."

**Rules cited.**
- §A.50 item 5: an amendment to a frozen plan needs the owner's approval, which the decision above records.
- §A.41: the correction is checked by a targeted independent confirmation of these two items only, not by repeating
  the full review, as the owner directs.

## 2. Correction 1: the reading of C-A1d item 3

**Object, as frozen (PLAN §8).** "a deep law on finitely many configurations", with known answer A1-RESTORE (e).

**Reading adopted.** A deep law invariant under the deep map, as H-DEC requires. PLAN §4 states: "a ν-preserving
measurable bijection of the deep sector".

**Proof that (e) matches under this reading.**
- Let ν be a probability on the deep sector, invariant under a bijection χ, with finite support.
- For an atom x, invariance gives ν({χⁿx}) = ν({x}) > 0 for every n ∈ ℤ.
- Only finitely many points have positive mass, so the orbit of x is finite.
- Hence the support lies in a union of finite χ-invariant sets. Under H-DEC's product dynamics φ acts on the deep
  sector as χ, so these are finite φ-invariant sets beyond V ∪ B, which is A1-RESTORE (e).

**The other reading, kept on record (CK-2 §3).** If the law is not required to be invariant, its support can lie on
infinite orbits, for example a point mass on a non-periodic sequence under the shift. Then (e) does not match, and no
other clause does. Under that reading the control fails and the unit is VOID under PLAN §7.

**Why no substantive criterion changes.**
- The wording of A1-RESTORE (e), the rest of the detector (PLAN §5, CK-1 §5) and the control's known answer are all
  unchanged.
- The reading states only the role in which this plan's deep laws occur. Every candidate law in the deep sector is
  H-DEC's ν, which H-DEC's definition requires to be invariant.
- A non-invariant law is therefore outside H-DEC as frozen. It cannot be selected in the deep-law role of any scored
  candidate, so its escaping (e) leaves no candidate unguarded.
- Limit of the detector under this reading: it does not catch a non-invariant deep law with finite support. This is
  harmless in this unit, since no candidate admits such a law; it matters only if the detector is reused elsewhere.

## 3. Correction 2: witness schemas W-R and W-p (CK-1 §3)

**Original text, verbatim (CK-1 at `f293f325`, lines 89–95).** Unchanged in CK-1:

> **Witness schemas for T-MOD** (fixed now; checked at CK-3):
> - **W-R (Σ-C(R)).**
>   - V∪B carrier: (R/Z)^{2L}, L ≥ 3, with the wave matrix F of the README (integer, det ±1).
>   - Deep sector: (R/Z)^ℕ with product Haar ν and the left shift χ.
>   - φ = F × χ.
>   - |S| is uncountable (M).
> - **W-p (Σ-C(p)).** As W-R with Z_p in place of R/Z. F ∈ GL(2L, Z_p).

**Defect (CK-2 §5).** On one-sided sequences the left shift is not injective: sequences differing only at coordinate
0 have the same image. So χ is not the ν-preserving measurable bijection that H-DEC requires.

**Corrected schemas** (they govern at CK-3):
- **W-R (Σ-C(R)).**
  - V∪B carrier: (R/Z)^{2L}, L ≥ 3, with the wave matrix F of the README (integer, det ±1).
  - Deep sector: (R/Z)^ℤ, with product Haar ν and the two-sided shift χ, (χd)_i = d_{i+1}.
  - φ = F × χ.
  - |S| is uncountable (M).
- **W-p (Σ-C(p)).** As W-R, with Z_p in place of R/Z, the deep sector Z_p^ℤ with the two-sided shift, and
  F ∈ GL(2L, Z_p).

**Properties used.**
- The two-sided shift is a bijection, with inverse (χ⁻¹d)_i = d_{i−1}, and both χ and χ⁻¹ are measurable.
- χ preserves product Haar measure, because it permutes coordinates.
- F × χ is then a measurable bijection that preserves Haar ⊗ ν on the V∪B factor and the deep factor separately.

**Why no substantive criterion changes.**
- H-DEC's statement, its rejection clauses, the T-MOD outcomes and the detector are unchanged.
- The correction only makes the witness satisfy H-DEC as already frozen, as a bijective, Haar-preserving deep map.
- The cardinality fact the witness supplies (|S| uncountable) holds for both the original and the corrected schemas.

## 4. Preserved failures and what follows

- The defect in CK-1 §3 and the alternative reading in CK-2 §3 stay on record in those files, as committed.
- A targeted independent confirmation of §2 and §3 precedes CK-3.
