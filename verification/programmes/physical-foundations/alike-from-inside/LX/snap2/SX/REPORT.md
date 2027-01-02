# Opponent's report on SW: switching, protection, own contents (SX)

**Verdict.** *The core theorem stands.* I rebuilt it with my own statement and proof [Lean `core`]. It needs less than SW says, and it holds for any number of bodies and any decider [Lean `exposed_any`]. **Three things fall:**
1. **"Nothing is lost" and "can be undone" aren't the premise.** The premise is: *the recoil can be read from X of the decider alone*. A one-to-one law with own contents, with a switch that undoes itself and with protection in all plans exists (M1). So "own contents are out if protection is a law" doesn't follow.
2. **SW's even world "without sum rule" is not protected.** It exposes the decider (M3).
3. What exposes it is a **better argument for the sign**: no sum rule in sorted runs, no strong protection, and only records on *other* bodies (M4).

I had read SW and B3 before my first account; this isn't blind. Words as in SW. *Lean*: how far the chances of X are from even, beside a sure Z. *Exposed*: Z and X of a body both sure.

## Must change
**M1. Answer 1 and 4; §1 table, row "Lossless"; §6 "Physically needed", "Consequence for the search": readable, not lossless.**
- *First witness* [Lean `sw_undoes`, `undoable_protected`]: the decider has a further own digit h, open, which neither X nor Z shows; the switch adds Z₂∧Z₃ *and h* to X₁. Done twice, it is as if nothing had happened. Nothing is lost by the law, Z₁ decides, all three bodies are protected. This is SW's own model `bits true false` with the "unknown digit" kept in the body. So that model doesn't show that something must be lost.
- *Is that fair?* In longer plans this h is found out: use the switch also on two bodies with Z = + sure, and X₁ shows Z₂∧Z₃ [finite]. A digit that depends on the pair of partners falls too: switch, turn a partner, switch.
- *Second witness, "tape world":* every body has an endless private table of random digits and a memory of the acts done to it. An act undone at once also takes the memory back. The switch adds to X₁ the digit that belongs to the present memories of the three. The law is one-to-one, and the switch done twice is exactly nothing. **No lean at all in the 3,728 plans checked, of up to four acts out of ten, each with a switch** (two more needed more digits than the program has) [finite]. For all plans [proof, using B3's result on a lost copy]: after striking out what was undone, each switch uses a digit of its own, used once; that equals a lost copy of Z₁, and given Z₁ the switch is a plain contact. Here protection *is* law and survives every shield. The tape is supplied by hand: a counterexample, no explanation.
- *What distinguishes it from quantum theory:* switch, let a partner read a further fact, switch again, unread. In quantum theory the recoil Z₂∧Z₃ of the new, net switch is readable. So it is with every hidden digit that the reading doesn't touch [proof; finite]. In the tape world it isn't.

*Replace Answer 1 by:* "**Own contents, protection and a switch whose recoil can be read from the decider exclude one another.** A one-to-one law doesn't make the recoil readable, nor does a switch that can be undone at once: own contents can hide it for good [Lean, finite, proof]. What is enough is that undoing still works after a partner's Z was altered by a plain reading, if the reading leaves the hidden contents that cover the recoil alone." *Replace "must either lose the recoil or let bodies be exposed" by* "must either **hide** the recoil or let bodies be exposed". *Rename* `Lossless` "**Readable recoil**". *§6:* delete "So if protection is to be a *law* … **own contents are out**"; write "**If a shielded switch shows its recoil, own contents are out. Whether it does is a fact to be counted; neither reversibility nor shielding gives it.**" *Consequence for the search:* "only as long as **the recoil stays unreadable**; it may be lost, or hidden in the body by the law."

*Other ways to store the recoil.* (a) On a helper read by single questions: no escape; count decider and helper as one body, with the two questions Z₁ and "recoil" [proof]. (b) Jointly with a key kept by a partner: X₁ and the key show the recoil, nobody is exposed, *if* the key can be read only together with that partner's Z. If also with its X, somebody is exposed [finite, `key.py`]. So "on the decider" is needed.

**M2. §2: "seven numbers stay free", "Some sorted S is above 2".** Seven is the count without "chances aren't negative". With it, **four** are free [finite]. And for *every* such table S = 2 + 4·P(X₂=X₃=− | X₁=+) [finite: exact algebra]. *Replace by:* "Without strong protection four numbers stay free. Under weak protection S is above 2 in every case, and can come as near as we like to 10/3 [finite, for the range 2 to 10/3; proof]. So single questions give no quantum limit." Also say that the line in §2 runs on to l = −1, S = 8/3.

**M3. §3 "Is odd the only way out?", item "no sum rule … even and protected [proof]": false.** There XX reports (−1)^(Z₁(Z₂+Z₃)). Take a run with ZZ = −, XX = −. Then Z₁ = − for sure. But Z₂ and Z₃ differ, so X₁ = + for sure. The decider is exposed by a record on 2 and 3 [finite]. *Replace by:* "*no sum rule and no constant product:* XX = + always after a contact is still allowed; then XX·ZZ has no constant value [finite]."

**M4. §3, main argument: silent premises, and a shorter way.** Silent in SW: (i) protection also against records in which *the body itself* took part in a comparison (step 1 uses ZZ of 2,3 to fix Z₂; `Protected` speaks of other bodies only); (ii) "Z₁ decides" *for comparisons*, not only for single questions; (iii) two blanks show XX = + also after ZZ was read; (iv) the sum rule in runs sorted by X₁ *and* ZZ; (v) Z₁ is fair beside ZZ. *Replace the argument by* [Lean `not_even`, `odd`]:
> Compare ZZ and XX of 2 and 3 in one run. Let ZZ = −. Then X₁ = + for sure (readable recoil). Without contact (Z₁ = +) the blanks show XX = +. If a plain contact could give XX = − beside ZZ = −, this record would make Z₁ = − sure as well: the decider would be exposed. **So after a plain contact XX = − and ZZ = − never occur together.** In even matter they always do. If XX·ZZ is constant, it is −1.

*Needs:* (ii), (iii), silence for comparisons, weak protection of body 1, and that ZZ agrees with Z₂, Z₃ and leaves X₁ alone. *Instead of* the constant product: the sum rule once, for an unsorted pair (XX averages 0, ZZ fair) [proof]. *Not needed:* (i), (iv), strong protection. It doesn't assume own contents: it excludes **every** even world with a readable recoil.

*Is the sign hidden in the premises?* Not in the single-question tables: SW's even world has the quantum ones. It enters with protection against records made by *comparing* two others.

**M5. Known argument** (read on request: LIT, item 1). The certainties and the value 1/16 are the published Hardy argument for the state made by this switch (Gachechiladze, Budroni, Gühne 2016). *Write in §4 and "Known relatives":* "**The contradiction is known. Ours is the reading of its premises:** that (+,−,−) must occur is derived from protection and the switch, without the quantum state." Left as ours, as far as LIT found: this derivation; the "any number, any decider" form (S1); the sign from the decider (M4, not searched); the separation of undoable and readable (M1, not searched).

**M6. The toy Toffoli (Johansson, Larsson)** acts on Z bits only [from LIT; I haven't read the paper]. Used as our switch (turn 3, Toffoli, turn back) it gives X₃ = Z₁∧Z₂, but X₁ and X₂ **stay + always** [finite]. It has own contents, is one-to-one and *Fires*. It violates
- **Decides, first half:** X₂ doesn't show Z₁∧Z₃. With Z₁ = −, bodies 2 and 3 have no reciprocal contact;
- **Lossless:** no recoil reaches X₁;
- **Protected:** X₃ = − makes Z₁ and Z₂ sure while X₁ and X₂ are sure anyway.

No counterexample, but "has a reversible controlled gate" isn't the premise. *Add to §1:* "the switch must act on X too: reciprocally on 2 and 3, and readably on 1."

## Should change
**S1. State the general theorem.** [Lean `exposed_any`; n = 4: all 2,048 rules, finite] *Any number of bodies; all Z combinations possible; f any two-valued function of the Z's; X of body i is − exactly if flipping Zᵢ changes f.* If some body (or any fact of several) decides whether two others are in contact, then with own contents a record exposes one of the two. For four bodies: exposed exactly if f has degree 3 or more. So own contents, protection and readable recoil allow plain contacts only.

**S2. Use only what is used.** Three one-way certainties and "X₃ = − can happen" suffice: X₃ = − ⇒ Z₁ = Z₂ = −; X₂ = − ⇒ Z₃ = −; Z₂ = Z₃ = − ⇒ X₁ = −. M4 uses the *other* half of the recoil rule. Say so; the two results lean on different counts.

**S3. Weak protection is thin.** A lean of 0.99 passes. *Add* [proof]: with the two certainties on 2 and 3 exact, fair Z and a recoil rule that fails in a share ε of runs, own contents force a lean of at least 1 − 4√ε beside a sure Z. This is the statement an inhabitant can test; strong protection fails for every ε < 1/16.

**S4. Is `Protected` fair?** Yes. Half-known matter meets it before the switch [finite: lean 0], it uses one record for both predictions, and it is weaker than what an inhabitant means (any record at all). That helps SW.

**S5. Physics of shielding.** Two laws escape: the tape world, and one-to-one laws with endless surroundings in which each switching sends a carrier away for good [proof]. "Loss is a circumstance" holds for closed finite worlds or for observers who can catch everything.

**S6. BX's findings.** M9 (two lists of predictions) doesn't touch SW: even matter and quantum theory have the *same* three certainties and differ only in XXX. M7 does, slightly: with B3's arm the recoil goes into the arm's partner too; count the arm among the bodies whose records may expose.

## Confirmed
- `one_must_go`, `forced_case`, `how_exposed`, as stated in Lean. Every dropped-premise model does what the table says, with "lost" read as "unreadable".
- Strong protection and fair Z fix all eight tables to the quantum ones; S = 7/3 [finite, own algebra]. Fair Z is needed (five numbers free otherwise).
- `sign_forced`, `sign_constant` and the numbers, given the named premises. The ring of three contacts: right on paper, with constant products including Y and three comparisons YY read in one run; say the latter.
- Real quantum theory and pilot waves meet the premises, so no ball and no limit follows.

## The honest sentence
> *If a body can decide whether two others meet, if this kick can then be read from the decider, and if no record on others ever makes both Z and X of a body sure, then the bodies don't carry their own answers (and, once comparisons with a constant product are added, a contact leaves the odd sign); this is a condition on the switch, not a consequence of reversibility.*

**Five answers** (M1, M4). *Outside:* in the tape world the recoil exists and is covered by a digit of the body. *Inside:* X₁ looks open; ZZ and XX can be counted. *Step:* `SX.lean` for one use and for the sign; for all plans the paper proof. *Supplied:* tape, switch, blanks, comparisons. *Better equipment:* a fixed cover is found out, the tape isn't.

**Weakest points of this report:** the "all plans" proof for the tape world (no Lean); M4's premise (ii); the novelty of M1 and M4 wasn't searched.

*Reproduce:* `check.sh` (`sx_tables.py`, `plans.py`, `key.py`, `SX.lean`), log `check.log`.
