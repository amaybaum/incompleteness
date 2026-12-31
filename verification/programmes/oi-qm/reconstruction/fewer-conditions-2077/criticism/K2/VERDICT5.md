# K2 verdict, sheet 5
OWN5.md was fixed first (sha256 0bf47ec5...), then R7/PROOF.md, R7/ADD.md. K1's OWN6/VERDICT6 not read. I tried to break 1.21 and couldn't.

| No. | Verdict | Reason / exact change | Layer | Known? (memory) |
|---|---|---|---|---|
| 1.21 | **CONFIRMED** | Independent identical proof. Key step: averaging the partner over w,w' or over r,r' gives the same centre, so T_w' = 2D_a - 1, an involution of K. Add the unwritten entries below. **It says nothing about d** | paper | formula 2(P+P')-1: Alfsen-Shultz. Its derivation from a switchable record: don't know |
| 1.22 | **CONFIRMED WITH CHANGE** | Entries below. Reversibility of g_a is indispensable: counterworld for every d | paper + cited theorems | d=3 from local tomography + reversible interaction: Masanes et al. |
| 1.23 | **CONFIRMED WITH CHANGE** | Gap closed, already by ONE reversible record contact per pair, in either role: g = local law · controlled reflection; with the turns 6 of 6 directions, chain of three cells 28 of 28 (one-sided: 4 and 7). NC0 must also cover laws effected through a fresh partner | paper + own exact ranks | don't know |
| 1.24 | see below | | paper | |

## 1.21: entries to write
Product states are linear in each factor; cell and partner can be read jointly, and reading the partner doesn't change the cell's statistics; the cell, selected by a partner result, is in a state of K. "Up to limits" isn't needed: every rotation is a finite product. R7's remark that (Q) makes K smooth isn't proved, and isn't used.

## Counterworld for 1.22 without reversibility (every d>=2)
Ball cells; pair states = mixtures of products. g_a: the partner s becomes a classical record q=+-1 with weight [1+-(s.r)(x.a)]/2, and the cell becomes
v = [(x.a)a + (s.w)x_perp +- (s.r)a] / [1+-(s.r)(x.a)], w perpendicular to r.
|v|=1 for unit x and unit s in the plane of w,r (identity checked: (f+-S)^2+(1-S^2)(1-f^2)=(1+-fS)^2), so it is a legitimate map. s=w: off; s=w': half turn; s=+-r: exact record. (Q), (Rec), local tomography and "a pair stays a pair" all hold, without any entanglement. **So records give round cells and turns in every dimension, even in an essentially classical pair; only reversibility brings in entanglement and d=3.**

## 1.22: entries to write
g_a reversible on the whole pair body; products available; connected contact graph; fresh partner cells in sharp states available, and a contact with a fresh partner counts as a law of the cell, also while it is linked (R7's last remark gives the visible action; with pair tomography that suffices); P4 at every time; only one- and two-cell laws; n>=3. Non-locality is a conclusion: x=c, partner r gives (a x b + a' x b')/2.

## 1.23
"Exactly n real or n complex" holds with: the turn effected through a fresh partner obeys NC0 too. Then its half turn squared looks like nothing, so is nothing, hence it is reversible. ADD.md's argument is right (quarter turns excluded by "off", equality forces a reflection). ADD should say that "e_a unchanged for r and r'" gives the block form for every partner state.

## 1.24: what is needed
- **Common midpoint c:** follows for the cell (fixed points of R_a are the chord; all chords pass the common fixed point). Needed only for the partner: the midpoint of w,w' lies on the segment r r'.
- **r':** needed in this proof. If the partner is already a ball and w is perpendicular to r, it follows. In general open.
- **off:** needed. Reading and re-preparing records every question for any K.
- **"statistics of e_a unchanged":** needed. A random agreeing record gives T_w' = -1, which any symmetric K has.
- **"every a":** more than needed. Finitely many questions suffice if their half turns generate a dense group (d=2: two axes at an irrational angle).
- Worlds. Only (Rec) violated: K = {sum x_i^4 <= 1}. Only (Q) violated: classical trit, also a quantum three-level system (Rec for extreme states). So (Q) is a premise about two-level systems.

## Judge: is free turning smuggled in?
Not circular: nothing in (Rec) says that one sharp state goes to another, and reversibility isn't used. But the content is there: a switchable, non-disturbing record of a algebraically CONTAINS the half turn about a, and (Rec) asks for it for a continuum of a. The continuum of questions comes from (Q). So "continuity isn't assumed" must read "no continuous law is assumed". The gain is real: a symmetry postulate is replaced by a testable statement about recording. (Q) stays strong.
Most serious objection: "off for every x, record for every x, same contact" is the control-target behaviour of a quantum gate (phase kickback) described in outcomes. It is a well-chosen operational premise, not a consequence of being an observer inside. "Observers make records" motivates "record", not "off".
Related, from memory: Alfsen-Shultz (symmetries 2(P+P')-1, spin factors); Niestegge (conditional probability); Barnum-Mueller-Ududec (spectrality, strong symmetry, no third-order interference, energy); Masanes-Mueller (transitivity as an axiom). I know no source with this derivation; a literature search is needed before "new".

## Exact wording
"Suppose a cell has only exact yes/no questions: every boundary state is the unique certain 'yes' of one question, with a unique opposite, and mixing opposites always gives the same state. Suppose each question can be recorded in a like cell without changing its statistics, by a contact that leaves the cell untouched when the partner starts in a suitable sharp state. Then the state body is a ball, and every rotation is a sequence of such contacts. Neither roundness, nor turning, nor reversibility is assumed; the dimension stays open.
If the recording contacts are also reversible, the joint readings of two cells fix their state, and a pair remains an ordinary pair whatever is read elsewhere, then three or more connected cells are exactly quantum bits. If instead of the joint-reading premise one asks only that a law which looks like nothing is nothing, and that turns have no covert effect, real or complex quantum bits remain; one finding about a single cell decides between them.
The premises are not derived from the observer being inside. The proof uses known classification theorems and isn't machine-checked."
Label: 1.21 SUFFICIENCY (cell structure); 1.22, 1.23 UNIQUENESS, conditional. ENFORCEMENT: none. No Lean for this sheet; own program k2e.py (exact).
