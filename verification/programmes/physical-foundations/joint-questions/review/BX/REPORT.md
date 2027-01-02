# Opponent's report on line B1 (BX)

**Verdict.** The mathematics holds: both theorems rebuilt before opening B1 (`REBUILD.md`), `check.sh` reproduces its log, every Lean statement is true and uses standard axioms at most. Four sentences say too much or too little. The most serious one is about waves: exclusion fails **without any amplifier**, so B1's "missing condition" is the wrong one.

## Confirmed
- **Overlap theorem** (§4). Lean matches. It is even exact in a better form: for joint laws P_i of both contents, the smallest possible total error of an odd contact *equals* Ω = Σ min(P_X, P_Y, P_Z) [proof; finite control]. ω·ω′ ≤ Ω.
- **Two cases for reflections** (§2), Lean `dichotomy`. Reals suffice.
- **Amplification is available in the wave law.** A strong C of both ways can be built by mixing two strong, crossed pairs of waves; then a grows as cosh, whatever its direction [proof]. Strong waves and an empty partner are supplied.
- Kicks cancel; linear contacts protect, also when records are used from outside [proof: each outcome leaves known quantities with bracket 0].
- "I found no complete mechanism": correct as written. It is *none found*, not *none possible*.

## Corrected
**1. Waves: half a contact is enough** [proof; numerical `split.py`]. Let a body b meet an ordinary helper (1,0) of energy 1 and stop when half has passed. Exactly b/√2 stays behind and b/√2 sits in C. Catch the first for X, the second for Z. An X+ body always says X = +, a Z+ body always Z = +, both answers in every run. B1's catcher works for any energy, so it does this. A catcher that demands a full unit stops this trick, but then only amplification remains. Replace in §2, "The exclusion therefore came from …", and §5:
> "Two catchers on two halves of one body already answer X and Z together, each correctly for bodies prepared that way; no strong wave is needed. The exclusion came from using one catcher on the whole body, not from the law."

Replace in §6, "missing is a reason why …":
> "Missing are two things: why a divided body answers in one place only, and why it can't be amplified without noise."

**2. Odd sign and the mark.** The headline holds only for *like* bodies. Unlike ordinary bodies (xyz = +1 and xyz = −1) give the odd sign in every run, no errors, and one of them keeps ω = 1/2 [finite]. Replace in the Answer, "If the sign is odd, …":
> "If two independently prepared bodies of the same make show the odd sign without error, each body's contents rule out at least one of the three questions as the one it was prepared by. Contents may still be common to any two preparations. For unlike bodies this holds for at least one of them."

So ignorance can still hide X against Z; only the triple overlap must vanish. Value of the mark: a full look names the preparing question with chance ≥ 1/2 instead of 1/3 [proof].

**3. Shared pasts.** "Aren't covered" is too weak: the product form is *false* there. One random digit r in the common past, contents r+i and r−i: each body alone looks the same for every preparation, yet an odd contact makes no error [Lean `shared_past`]. Add to Scope:
> "With a common past only the overlap of the joint contents is bounded; each body alone may show nothing. A contact's own hidden state does no harm if it is independent of the preparations and contents; otherwise it counts as contents."

**4. Reciprocity and devices.** Partly right.
- *Right:* if an inner record decides *whether to read* or *whether to turn*, the contact can't be linear (r·q, degree 2) [proof]. Deciding whether to read *is* B1's contact `condi`. In all 16 + 16 variants of the kick on the record (functions of the two bits involved), the best guess rises above 1/2; to 1 in 30 of them [finite; one search capped].
- *Too strong:* a record that only *shifts* a later result needs linear contacts only. And all breaks found use the record as ordinary matter. If each record's own p is renewed at random and never used again, record-controlled contacts keep the protection: for each record value the contact is linear [proof].

Replace in §3, "A device that acts …":
> "A device whose inner record chooses the next question needs a conditional contact. If records are ordinary matter that can be turned and read back, this ends the protection. It survives if the record's own p is lost for good; this loss would have to be supplied."

This is the more promising reading: protection would rest on lasting records, not on a banned contact.

**5. "One fact" in §2.** The odd sign also needs a single question Y = i·SF, with the same i on both bodies; Lean assumes this. With opposite handedness the sign is even, with real amplitudes there is no single Y. Exclusion of the singles (no common settled state) is a one-line remark, not in Lean. Add: "for like bodies and a third question read as i·SF".

## Is T1 new? [memory, no search made]
It is close to known work. X+X+, Y+Y+, Z+Z+ are three product preparations of which the joint contact always rules out one. That is the Pusey–Barrett–Rudolph argument with a Bell-type contact, and "conclusive exclusion" in the literature. Preparation contextuality follows *from* it: the even mixtures of X±, Y±, Z± differ in contents although answers don't show it; it starts from independence, not from equal mixtures. What it adds: no quantum premise, only "never three times equal", an exact error bound. What it doesn't give: that contents fix the whole preparation, as Pusey–Barrett–Rudolph conclude; any two may overlap.
*For a deterministic world:* it excludes no such world. The world must carry a trace of the preparing question in one body, or in a common past. Nothing says an inhabitant can read it.

## Combining T1
- **With far answers (new here)** [proof; Lean `like_instructions_fail`]. Two independent like pairs; the far answers are settled by instructions; choices are free; the near odd contact doesn't touch the far bodies. Then at least one of three comparisons disagrees with the far answers whenever both instructions have the same product; total error ≥ q² + (1−q)² ≥ 1/2. So with far correlation v for X, Y and Z and the sum rule against far answers, v² ≤ 2/3. *Odd sign, sum rule and v near 1 exclude mere instructions without any Bell value.* Unlike pairs escape (control). Relative of bilocality [memory].
- **World Z:** it has no joint contact, so T1 says nothing about Z itself. If one added an odd one on bodies with Y = q+p, the three errors would sum to at least 1/4 (common content with chance 1/4).
- **Law M:** only two questions, so T1 doesn't apply. Its contents (directions) show the preparation completely; this is its stated access ban.
- **Ball:** T1 doesn't give it. The ball concerns averages, T1 contents. Together: if the sum rule held for every single *content*, each content would lie in the ball, X+ contents would have y = z = 0, and even pairs of preparations couldn't overlap [proof].

## Missed in the broad search
(a) A wave that steers one indivisible lump: it answers in one place only, locally, and so repairs correction 1 for one body; amplification and pairs stay open. (b) Lumps protected by shape (vortices, knots). (c) Tethered bodies, where a full turn isn't the same as none: a mechanical source for the half-step. (d) Records whose kick is lost for good (correction 4). These are candidates, not results. Next I would try (a) with (d).

*Reproduce:* `check.sh` (`overlap.py`, `split.py`, `device.py`, `BX.lean`), log `check.log`.

# Recheck and stage 2

**Recheck.** All five corrections are entered correctly. One line of §5 (waste, waves) now needs: "merge into C if the contact runs to its end; otherwise halves remain".

**Stage 2, confirmed.** Rebuilt first (`REBUILD2.md`): Ω² ≤ 6ε, with Ω from *random-sign* contents and ε the mean of the three comparisons; sharp for every Ω. The message bound 3δ/2 is right for B1's δ (excess over guessing in naming an *unused* question); (1−Ω)/2 is also sharp. Lean fits these statements; all numbers reproduced.

**Refuted: "the mark must be on the spot", and "a background doesn't evade the bound".** One fair bit c, fixed before the preparations. Body A holds settled x, y, z with product c, body B with product −c. Each alone has the same law, so they are of one make. All 36 pairs of preparations get the exact odd chances, and bit plus both bodies together show **nothing** about the questions [finite, `paired.py`]. Lean `background` assumes the bound for each bit value, hence like bodies *given the bit*. `joint_mark` needs fixed signs; it isn't about a mark of the question. Replace both bullets:
> "A background evades the bound if it makes the two bodies opposite partners: then the odd sign is exact and no mark exists anywhere. The bound holds if the bodies are alike for each value of the background. Prearranged partners are needed: in a stock of n unmarked bodies, any two of which may be compared, the three errors sum on average to at least 1/3 for n = 3, rising towards 1/2 [proof; finite to 12]."

So *free choice of partner* can do much of the work of independence. An inhabitant can test it.

**Silence.** Right as a theorem, if its reader is named. Replace "So silence forbids the reading":
> "If a far act can prepare these bodies in all three ways, silence forbids every contact in the near reader's reach that names an unused question better than guessing. (1−√(6ε))/2 is for a reader with full access to all contents the comparison uses; no inhabitant need have it."

**`silent_iff_linear`.** True for one body, six contents, random sign. Under "Who carries the mark" only the harmless direction is used. Replace there: "… has a chance linear in (x, y, z), so bodies with equal averages can't be told apart." This also covers other directions.

**Pilot waves.** Not "one kind is known": any table of chances becomes deterministic if its wave or label is kept and a hidden digit draws the answer; the six-content law does too. For two unlinked bodies the wave factorises, the hypotheses hold, and the odd sign is exact. For linked bodies there are no contents of each body: after a far act the near wave is fixed by the pair wave and the far lump. Replace point 3:
> "Pilot waves are the best-known deterministic example, not the only kind. Their wave law, on all bodies together, is the quantum one, put in whole. What they add is a reason for unread marks: linearity and evenly spread lumps. For linked bodies the mark belongs to the pair wave and the far lump, not to the near body, and the theorem for separate bodies doesn't apply."

**Symmetry, reversibility, kick.** One example refutes "this principle alone forbids it", for the six-content law. It says nothing of combinations; linear reciprocity does forbid reading in reciprocal bits. The kick sentence is an argument, not a count. Replace: "In this law neither the 48 relabellings nor reversibility alone forbids it; a kick after the reading comes too late. Combinations, and reciprocity between paired quantities, weren't tested."
Also: "The smallest change that stops …" → "A simple change that stops …"; nothing shows it is smallest.

**Missed reason.** Heat: telling overlapping preparations apart better than linear chances allow is known to permit work from one bath, *if* entropy is counted from those chances (Peres) [memory]. Together with mixing towards an even spread (Valentini) [memory], this is the physical candidate to test: does equilibrium, not a ban, keep marks unread?
