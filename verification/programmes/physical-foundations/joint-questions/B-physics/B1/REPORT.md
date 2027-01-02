# Which contact compares two bodies and keeps the singles apart? (B1)

**Answer.** I found two natural partial mechanisms, and no complete one.
- *Waves that mix* give XX, YY and ZZ in one run, the odd sign, the half-step and the limit x² + y² + z² ≤ 1. No rule names them. But nothing in the law protects the single questions: a body can be divided and then answers in two places, and a strong wave copies it without noise.
- *Reciprocity* (each reading kicks back) gives the best reason why comparisons fit: the two kicks cancel. It protects the singles, but the sign is even, and one conditional contact ends the protection if records are ordinary matter. So does a look at a record without kick, if the record is used again.
- *A theorem says why they don't simply merge.* If two independently prepared bodies of the same make show the odd sign without error, each body's contents rule out at least one of the three questions as the one it was prepared by. Contents may still be common to any two preparations. (For unlike bodies this holds for at least one of them.) So with an odd sign the contents can't look alike for all three preparations. Something must ban or destroy the reading of this mark.

Neither mechanism has S > 2. Both are local; I found no far link and supplied none.

Tags: [Lean] kernel-checked, standard axioms at most; [finite] complete count; [numerical]; [proof] on paper; [source]; [memory].

## 1. Broad search
| Mechanism | Verdict |
|---|---|
| Contact that answers only to differences | Comparisons yes. Singles exclude each other only while no body with known x and z exists. Such a body serves as reference, and two comparisons with it read both singles [Lean `reference`] |
| No absolute reference | Same. Without a reference a single question has no answer; with a large one both have. That is hiding, not exclusion |
| Conserved totals | Good: a contact inside the pair leaves the total p alone while it reads q₁ − q₂. This is reciprocity, section 3. For spinning bodies the totals along x and z do exclude each other [proof] |
| Exchange of identical bodies | One contact that treats all directions alike gives one number only, "how alike". XX and ZZ separately aren't obtained from it in one run |
| Classical waves | The best source of sign and ball, section 2 |
| Local collisions, collective modes | Two equal bodies: relative place and total motion. Again reciprocity |
| Device of the same matter | It is a reference body. It reads both singles as sharply as its own x and z are known. No exclusion of its own |
| Rounded cell rule | One contact **never** tells "equal or not" of two neighbours, whatever the other four hold [Lean]. Two contacts on one target do [Lean]. And it reads without kick: of the 1,024 surroundings of a bond, 440 let exactly one end notice the other [finite]. So its contacts supply no general kick that could exclude singles |

## 2. Waves that mix
**Law.** A body is a wave that can swing in two ways, with amplitudes a = (a₁, a₂) and energy 1. Two waves a, b feed a third with four ways, C: dC/dt = a bᵀ, da/dt = −C b̄, db/dt = −Cᵀ ā. This is ordinary three-wave mixing. It conserves energy and treats all directions of swinging alike. From an empty C the two waves pass completely into C ∝ a bᵀ, as tanh t [proof, numerical]. A symmetric splitter then sorts C by its behaviour under two reflections of both bodies: S (exchange the two ways) and F (reverse the second). A catcher takes the whole energy in one channel.

**Why the sign** [Lean `dichotomy`, `exclusive_gives_odd`, `commuting_gives_even`]. *Suppose* amplitudes add linearly, a pair is the product of two waves, and questions sort by reflections, each of which done twice does nothing. *If* XX and ZZ fit together, *then* on each body either SF = FS or SF = −FS. There is no third case, and both bodies, even of different make, are of the same kind.
- SF = FS: the singles fit too, and the sign is even. These are ordinary bits.
- SF = −FS: the singles exclude each other, the quarter-turn SF done twice reverses the amplitude (the half-step), and the third comparison is minus the product of the other two.

So, for like bodies and a third question read as i·SF on both, comparisons that fit, excluding singles, half-step and odd sign are here **one fact**: a reversal on each body cancels in the pair, (−1)(−1) = 1. With opposite handedness the sign is even; with real amplitudes there is no single Y. That the singles then have no common settled state is a remark on paper, not in Lean. The reversal isn't added by hand; a swing turned by half a turn points the other way.

**Ball and chances** [Lean `ball`, `share_same`, `share_diff`]. With x, y, z read from the energies, x² + y² + z² = energy² for a pure swing, less for mixtures. The four shares of energy are (1 + s·xx′ + t·zz′ − st·yy′)/4. They become chances if channels exchange energy lumps in a fair game until one has all [finite: 84 divisions]; such a game is known from the 1970s [memory: Pearle].

**Honest status.** Under rule 4 the law doesn't name table, sign or ball. But linear amplitude, product wave and share-as-chance are the quantum rules for one place in classical clothing. Light waves show this, as is well known [memory]. Fair game, energy 1 and the catcher are supplied.

**Where it fails.**
- *Half a contact is enough* (found by the opponent BX) [proof, numerical]. Let a body meet an ordinary helper and stop half-way. One half stays, the other sits in C. Two catchers on the two halves answer X and Z together, each correctly for bodies prepared that way. No strong wave is needed.
- *Amplifying.* In the same law, a strong prepared C makes a weak body grow and puts a mirrored copy on the partner. At 745-fold energy the direction is unchanged up to rounding [numerical; proof: cosh]. Then parts can be asked X, Y and Z. 

The exclusion came from using one catcher on the whole body, **not from the law**.

## 3. Reciprocity
**Law.** Each body has q and p. Reading a quantity shifts the body along that quantity by an amount only the reader's own p fixes. Linear contacts.
- A second quantity is untouched for every kick exactly when their bracket is 0 [Lean `untouched_iff`]. For q₁ + s·q₂ and p₁ + t·p₂ the bracket is 1 + st [Lean `pair_bracket`].
- So the *difference* of q fits with the *sum* of p. For continuous q and p, "equal in q" and "equal in p" exclude each other. Only for two-valued bodies, where plus and minus are the same, do both agreements fit.
- If all matter starts half-known (q known, p unknown), no finite plan of these contacts makes q and p of one body known, with any number of references, waste and helpers, provided each look at a record renews its p or uses it up [Lean `knowledge_stays` for the algebra; finite for 2 and 3 bodies: best guess stays ½].
- *It breaks* when the law has a conditional reciprocal contact: q₃ gains q₁q₂, with the matching kicks. Five contacts then give q and p of one body with certainty [Lean `conditional_contact_breaks`]. A device whose inner record chooses the next question needs a conditional contact; a record that only shifts a later result doesn't. If records are ordinary matter that can be turned and read back, this ends the protection. It survives if the record's own p is lost for good [proof, BX]; this loss would have to be supplied. (Looking at a record from outside does no harm if the look renews the record's p, or if that record never takes part again. A look without kick, and reuse of the record, give q and p after two readings [finite, BX].)

## 4. Theorem: odd sign against ignorance
*Hypotheses.* A body has contents. Two bodies are prepared independently. The contact's chances depend only on both contents. In each run the three comparisons multiply to −1. ω is the overlap of the contents after X-, Y- and Z-preparation (signs fixed), ω′ that of the second body. Comparisons of equally prepared bodies err by ε_X, ε_Y, ε_Z.

**ω·ω′ ≤ ε_X + ε_Y + ε_Z** [Lean `odd_against_overlap`]. Without errors no content can follow all three preparations [Lean `odd_no_common_content`]. *Reason:* for a common content all three comparisons must say "equal", but −1 needs at least one "different".

- *Excluded class:* an exact odd sign in any law whose contents look alike after X-, Y- and Z-preparation: reciprocal bits, ordinary bits, and waves with a steady random background. Background waves of half an energy unit per way give ω ≈ 0.38, hence an average error of at least 0.048 [sample]. (Lean treats finitely many contents; with integrals the proof is the same.)
- *Control:* with the even sign the theorem fails, as it must: reciprocal bits make no errors at overlap ½ [finite].
- *Sharp:* a law whose bodies hold two of three settled letters gives all 36 pairs of preparations their right odd chances, while X+ and Z+ share contents (overlap ¼) [finite]. Its sign is written in; it serves only as a limit to the theorem.
- *Outside:* for bodies under these hypotheses a complete look always finds a question that wasn't used. *Inside:* whoever could read this mark would beat what the answers allow. If a far act prepared the body by X, Y or Z, they would learn about the far setting [Lean, `stage2`].
- *Scope:* three questions, independent contents. Bodies of the same make for the version without errors. If a common past makes the bodies opposite partners, the odd sign can be exact with no mark anywhere [finite, BX]; free choice among three or more unmarked bodies brings errors back (sum of the three ≥ 1/3 on average for three bodies, rising towards 1/2) [proof, BX]. With a common past only the overlap of the joint contents is bounded, and the product form is false; each body alone may show nothing [Lean, BX]. A contact's own hidden state does no harm if it is independent of preparations and contents. Close relatives: the Pusey–Barrett–Rudolph theorem and preparation contextuality [memory]. I claim no novelty.

## 5. The fixed questions
| | Waves | Reciprocal bits |
|---|---|---|
| single X; single Z | yes; yes | yes; yes |
| both together | no with one catch; **yes after dividing or amplifying** | no; **yes with a conditional contact and ordinary records** |
| XX alone, ZZ alone, both in one run | yes | yes |
| YY; sign | in the same run; **odd** | in the same run; **even** |
| sum rule, separate preparations | exact | exact |
| against far answers (shared instructions only) | exact; S ≤ 2 | exact; S ≤ 2 |
| limit on x, y, z | ball | \|x\| + \|y\| + \|z\| ≤ 1 [proof] |
| extra references, carriers | fails: divided body, strong wave | survives linear contacts, if looks renew or use up the record |
| repeated contact | same answers [proof] | same answers |
| reading the waste | bodies merge into C if the contact runs to its end; otherwise halves remain | the reader's p holds no readable fact about the kick |
| cooperating observers | fails | survives linear contacts, same condition |
| destroyed or exported | other channels lose their energy; both bodies merge | p of the pair is blurred, never lost |
| record, later use | channel energy; use not built | copies onto blanks; choosing by a record breaks exclusion unless its p is lost |
| exclusion from | apparatus | law **and** start state |

Operations are shown as contacts of each law, not as a built device.

## 6. What remains
The earliest obstruction: a natural law with odd sign in which *every* contact leaves the mark of section 4 unread. Waves give sign and ball; missing are two things: why a divided body answers in one place only, and why it can't be amplified without noise, although a steady random background spoils the exact sign. I expected the two pulls; I didn't expect one contact to destroy reciprocity so quickly, nor the wave alternative to have exactly two cases.

*Reproduce:* `check.sh` (`rounded.py`, `reciprocal.py`, `models.py`, `Small.lean`, `Joint.lean`), log in `check.log`.
