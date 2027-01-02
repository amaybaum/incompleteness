# S2, fourth task: which escape fits a sealed laboratory?
Marks: [P] proved for every law in the stated class; [E] shown by example; [Q] comparison with observed facts (textbook quantum numbers), never a premise about the law.
## Short answers
- **A.** For a deterministic law the facts leave two escapes: a hidden part that the insiders do not control takes part in every ask, or the late question is foretold. If influences have finite speed, the hidden part acts *inside the laboratory*, at the place and time of the ask. It must supply about 1 unknown bit per complementary ask [Q], and in a truly sealed room it runs out after as many asks as it has bits.
- **B.** Every local law of this round has CHSH <= 2 if the settings are free. The observed 2.83 needs hidden influence outrunning light in at least 41% of the pairs, or settings correlated with the hidden part (by at least 0.10 in total variation). In the first case "inside the laboratory" loses its meaning.
- Bell data plus "no signals" already prove protection without any table of contacts: nobody can name one side's answer beforehand with chance above 3/2 - S/4 = 0.793.
- **C.** Two complementary questions need d >= 0.207 by Theorem 1, and d >= 1/2 by direct comparison. The exact trade-off for all partial looks IS possible classically for one system [E], but only with infinitely many hidden states [P], and in my example with the quantum rule written in by hand.

## A. The sealed laboratory
**Class.** Deterministic one-to-one law. World = I (everything insiders control or read, start known up to the record) + H (all the rest, inside or outside the room L). An ask has contact, copy of the answer, putting back; it lasts at most tau. In the facts single asks are as good early as late (e=0).
**Theorem 5 [P].** Suppose questions are not foretold (A5), answers are kept and shown (A4), clean cells suffice for I (A8), all m asks with putting back fit before the deadline T, and gap g>0 remains for every early transcript. Then:
 (a) *Hidden part exists and takes part.* For the asks the largest chance d of failed putting back is at least **2g/(m-1)**. In every failing case either I's motion depended on H, or something needed for putting back went into H, or no contact that corrects a *known* change is offered.
  *Proof.* Ask the m questions in random order. Question s stands on average behind (m-1)/2 others, so its loss is <= (m-1)d/2 (Theorem 1's argument). If I moves by itself and putting back is offered, d=0. QED
  (A fixed order gives the same loss on average over s; for every s at once the insider needs a coin the source does not know. Without a coin: d >= g/(m-1).)
 (b) *Where.* If nothing travels faster than v, the part of H responsible lay within v*tau of the record or apparatus during that ask. If v*tau is less than the distance to the wall, it was inside L. The seal does not matter for that single ask. *Proof.* Cells further away cannot influence the ask or be influenced. QED [Q: light speed, 1 ns: 0.3 m.]
 (c) *How much per ask.* If correcting contacts are offered, H holds h >= log2(1/(1-d)) bits per ask that insiders lack (Lemma 2).
 (d) *How much in total.* Let the answers O_1..O_K have H(O_1..O_K | what insiders know at the start) = R bits. Then R <= B + J_in, B = capacity of H inside L, J_in = unknown bits that came through the walls. *Proof.* The answers are a function of I's start, H's start in L and what came in. QED
  Also K records that stay jointly unknown to I by G bits need G <= B + bits that went out (S1's L4' with E=H).
 (e) *Which step does it.* If contact + undoing restores with failure d0 when nothing is copied, but with failure d when the answer is copied in between, then the COPYING changes, with chance >= d-d0, something that the undoing acts on. *Proof.* Otherwise the undoing meets the same state as without a copy. QED
**Reading with facts [Q].** Asking two complementary questions in turn gives a new fair, independent bit every time: R=K. So H must deliver **1 unknown bit per ask, as fast as one asks**, from a store inside or through the wall; in a room perfectly sealed also for H, at most B asks can look random.
 Shielding is a statement about I-type things, not about H. Undoing without a copy works (echoes, recombined beams), with a copy it fails: d0 near 0, d=1/2. So by (e) the reaction belongs to making the answer a copyable fact: even clean cells must carry a hidden partner.
**What excludes which escape**
| escape | excluded by | extra assumption |
|---|---|---|
| (i) no early reach | any single question can be asked early with full success | the late questions are of the same kind |
| (ii) too slow | contact without copy is undone quickly; protection lasts as long as tested | the law's putting back is this undoing; nothing follows for untested times |
| (iv) answers not copyable or idle | answers are published and decide freely (then G' applies) | none |
| (vi) too few clean cells | memories are plentiful and clean | "clean" as far as insiders can tell; hidden partners fall under (iii) |
| equal preparations | not needed: one system at a time is protected; with many, all is learned [Q], as Corollary 1 demands | - |
| (iii) irreparable change through H | **remains** | - |
| no correcting contact although all is known | not excluded by facts; then H may be empty | menu by hand; for pairs with the full linear menu any added contact ends it (Theorem F) |
| (v) foretold question | **remains**; no experiment can exclude it, only make it look arranged | free choice |
**Laws of the round [E].** Wind, mixed, joint and stripped laws: their H is the passing wind, inside the room at each ask; a wall that stopped or reflected it would end protection. O1's first law: H = unknown fine halves in every cell, no flow through the wall needed; the start must supply them, for memories too.
 M1's cold matter: H empty for cold bodies, hence no protection. A sealed room therefore favours "every cell, memory included, has a half nobody knows" over "waste leaves the room", unless walls are open to H.

## B. Entangled pairs
**Bell's assumptions.** (B1) Each side has one definite answer. (B2) Hidden state x, chances for answers fixed by x and the settings a, b. (B3) Locality: A's answer does not depend on b, B's not on a, and given x they are independent. (B4) Free settings: the law of x does not depend on (a,b). (B5) all pairs counted. Then S = E00+E01+E10-E11 <= 2. [Q: about 2.8 observed, up to 2.83 allowed.]
| law | B1 | B2 | B3 | B4 | S |
|---|---|---|---|---|---|
| W0, W2-W5, wind, mixed, joint, stripped, blind, O1's | holds | holds (deterministic) | holds if the asks are further apart than step length x duration | assumption on the start: settings independent of the rest | <= 2 |
| W1 (key sent late) | holds | holds | holds, unless a late message carries one setting to the other side in time | as above | <= 2 separated, up to 4 with the message |
| W6 (foretold) | holds | holds | holds | **fails** | up to 4 |
| M1's matter | holds | holds | speeds unlimited, so only for bounded speeds in the start | as above | <= 2 with that |
So protection found in this round, of whatever kind, gives no violation of Bell's limit. In this class B1, B2 are fixed, thus **B3 or B4 must go**. How much [P]:
- *B3.* Let p = share of x for which some answer depends on the far setting. Then S <= 2(1-p)+4p, so p >= (S-2)/2 = **0.414** at 2.83. (Deterministic x with no dependence gives at most 2, any x at most 4.)
- *B4.* If the law of x at each setting pair is within D (total variation) of one common law: each E shifts by <= 2D, so S <= 2+8D, D >= (S-2)/8 = **0.104**.
**Theorem 6 (Bell data force unreadable parts) [P].** Any world, deterministic or not. N = anything insiders anywhere hold before the settings are chosen; settings independent of N; even given N no side's answer statistics depend on the far setting (else holders of N could signal). Then the chance to name a chosen side's answer for a given setting from N is **<= 3/2 - S/4**.
 *Proof.* For fixed N=n with means A0,A1,B0,B1: E_ab <= 1-|A_a-B_b| and E_ab >= |A_a+B_b|-1. So S_n <= 4-|A0-B0|-|A1-B0|-|A0-B1|-|A1+B1| <= 4-|A0-A1|-|A0+A1| <= 4-2 max|A|. The naming chance is (1+|A|)/2 <= 3/2-S_n/4; average over n. QED
 Checked at all 24 corner tables; a signalling table breaks it (control). At S=2.83: 0.793, i.e. at least 0.414 unknown bits per pair and side (binary entropy >= 2 x error).
**What giving up means for H.**
- *Give up B3.* H joins both laboratories. 5(b) falls: what acts in the room need not have been within light range, no wall seals H. By Theorem 6 H must stay unreadable, otherwise signals. Hidden influence of finite speed, however fast, gives S <= 2 beyond its range [P]; for several parties it is known to lead to signals (cited, not reproved). So the law's "finite distance per step" must go, or be so only in a hidden frame at unlimited reach.
- *Give up B4.* H is the shared past of source and choosers: escape (v). Then d may be smaller: if foretelling is within D, Theorem 5 only gives d >= 2(g-D)/(m-1). For the pair of section C, g and the estimate D are both (sqrt2-1)/4: that amount of foretelling already removes the demand (an estimate, not a construction). The start must then carry this correlation for every future choice.
- One system alone tells nothing about this choice; entangled pairs do. That is what a one-record theory of protection cannot supply.

## C. The amount
**What Theorem 5 demands.** U = two fair bits in one two-level system, late either bit is named with 0.8536 [Q], early transcript names each with at most 3/4 [Q; short calculation: score 1/2 + 1/4 times the length of a mean of unit vectors]. So g = (sqrt2-1)/4 = 0.1036, and **d >= 0.207** per ask.
*Stronger, direct [P]:* if an early ask changes the chance of a later answer by D', then d >= D' (the answer differs only if putting back failed). Complementary question after a full ask [Q]: 1 becomes 1/2, so **d >= 1/2, h >= 1 bit**. The pair worlds with one unknown half reach exactly 1/2, 1 bit [E].
*Partial look of strength c* (names the asked bit with (1+c)/2) [Q]: d >= (1-sqrt(1-c^2))/2, about c^2/4. If n such looks together replace a full ask, Theorem 5 applied to the bundle [P] demands n*d(c) >= 2g/(m-1). So change may shrink with c no faster than the number of looks grows (n about 1/c^2). Any law whose gentle looks cost less loses protection entirely, e.g. S1's smooth world.
**Can a classical law have exactly the observed trade-off? Yes for one system [E].** Record = hidden angle f. A look (direction a, strength c<1) meets a clean fact cell and a passing seed u, uniform in [0,1), unknown to all. p = (1+c cos(f-a))/2.
 If u<p: fact "+", u'=u/p; else fact "-", u'=(u-p)/(1-p). f moves on the circle by cos t' = (cos t +- c)/(1 +- c cos t), sin t' = sqrt(1-c^2) sin t/(1 +- c cos t), t=f-a.
 One-to-one [P]: given the sign, t->t' is strictly increasing (slope sqrt(1-c^2)/(1 +- c cos t) > 0) and p is known from f, so u returns; extend by exchanging (f,u,clean) with (f',u',sign), nothing else moves. For c=1 the old angle must leave with the seed.
 With a fresh seed each time every adaptive sequence of such looks has the quantum chances [P: chance and new state agree step by step; 300 random sequences of 4 looks, all outcomes: 4e-16; control 0.17]. So early transcripts are no better than quantum theory allows; two-look plans on a grid: 0.750.
 Honest price: the quantum rule is put in as the contact table; f must not be readable by any other contact; one fresh unknown seed per look; real numbers in a cell; one system in one plane; S <= 2 for pairs of such cells.
**A cheap model fails [E].** Two hidden bits with a kick of the right average chance, independent of the outcome: c=0.6, two looks, average 0.82 as observed, but after outcomes +- the other bit should be exactly restored (1.00) and the model gives 0.82. The kick must know what was shown.
**Finite hidden states are excluded [P].** Suppose n preparations exist, each answering "yes" for sure to its own question while every other preparation may answer it "no"; the record's hidden state is independent of the question and of the apparatus' hidden part. Then N hidden states satisfy 2^N - 1 >= n.
 *Proof.* On every hidden state that preparation j can have, question j says yes for sure. If k had the same set of possible states, k would answer j with yes for sure. So all sets differ. QED For a continuum of preparations (or for endlessly repeated partial looks, which already make infinitely many) N is infinite. Finite cells can only approximate, with N >= log2(n+1).
 This hidden amount is far more than the one bit insiders can ever draw from it [Q]: hidden, never readable surplus is a necessary feature of every classical law with the observed trade-off.

## Put in by hand, limits, open
By hand: split I/H; the menu and rule of the circle law; free settings; the numbers marked [Q]. The facts are idealized (perfect asks); real errors enter as e. Not excluded: a known but uncorrectable change (poor menu). Not shown: any law with S>2, unreadable H and working observers; that H's supply of 1 bit per ask can arise by itself; the size of B in a real room.
Program seal.py (0.3 s; SHEET-4 hashed first; all four expectations stood).
