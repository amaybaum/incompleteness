# B2, stage 2: ordinary and excluding matter in a law that wasn't written for it

*2 January 2027. One AI participant, reviewed by BY, who ran the full law separately; corrections entered. B1's second stage was not read. Tags as before; [sample] = 20,000 to 65,536 runs of the full law, nothing linearised.*

## Answer
**Half of it works.** In B1's mixing law with a random background: with a strong pump of fixed phase, supplied by hand, one contact compares any two waves, and copies any wave with one background unit of noise. A body is ordinary for marks that lie far apart in both coordinates, measured in background units. This is a matter of preparation. No ban is used and no comparison table stands in the law.
**The other half fails.** The exclusion of weak single questions holds against all devices that treat weak waves linearly. It falls to a device of the same matter that *sorts out the quiet background waves*. With 32 background waves per reading, the error product drops from 1 to 0.04, if the background isn't renewed meanwhile.
**Why:** some background waves are quieter than others, and a contact can show which. The exclusion is a limit of apparatus and not yet a law.
Everything here is a **classical simulation with S ≤ 2**, local, not quantum matter.

## The law
Three waves: dC/dt = a b, da/dt = −C b̄, db/dt = −C ā. Each wave has two coordinates, q and p. *Background:* each coordinate of every undisturbed wave is random with spread 1. *Spacing A:* marks stand at ±A, in both coordinates, in these units. *Strong pump:* C = P ≫ A, with fixed phase and a set time; these decide which contents are compared. Every gain is paid by the pump. Waves of any kind can also be parted and joined by a half-mirror. *Supplied:* the law, the background, strong pumps, mirrors, times.
Questions here: q ("X") and p ("Z"). Comparisons: q₁ − q₂ and p₁ + p₂. There is no third question, so no sign.

## One contact, two jobs
With c = cosh Pt, s = sinh Pt, the contact gives a → c·a − s·b̄ and b → c·b − s·ā.
- **Compares** [Lean `compare`]: q₁ − q₂ and p₁ + p₂ both grow by c + s, and nothing of the other two combinations enters. After a half-mirror they stand in two separate strong bodies. Error 0.007 for both in one run at P = 400; in general about 3/P [sample].
- **Copies** [Lean `copy`]: b becomes a mirrored copy of a. Its error is b's old content, one background unit.
- **Keeps weak singles apart** [Lean `singles`]: two readings q + (helpers) and p + (helpers) that can stand side by side have errors with product ≥ 1, for any number of background helpers and contacts, as long as weak waves are acted on linearly. [proof] Choices that depend on strong records don't help: given the records, each step is linear again. Reached: 1.001 [sample].

The contact doesn't switch jobs: strong waves are compared too, and weak ones copied with the same noise. One unit of noise is negligible for widely spaced marks and covers closely spaced ones, while it cancels in the comparison. Without a pump, marks of strength 3 or 10 aren't copied at all (49 % wrong) [sample, BY].

## Where is the boundary?
Φ̄(x) is the chance that normal noise exceeds x.

| Spacing A, in q and p | 0.5 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| wrong marks in the copy, q and p alike [sample; formula Φ̄(A/√(1 + c²/s²))] | 37 % | 24 % | 8 % | 1.9 % | 0.3 % |

The change is gradual, around A ≈ 1. It is set by preparation, not by a ban. Strength as such doesn't decide [sample, BY]: marks ±0.5 on q alone are copied with 0.03 % errors if body and helper are sharp in q; a body of strength 50 with marks ±0.5 around that value gives 38 % errors.
**How long is a record ordinary?** Every refresh (gain g, then back to the old strength) adds 2(1 − 1/g²) to the spread [Lean `cycle`]. After m refreshes the mark is wrong in Φ̄(A/√(1 + 2m(1 − 1/g²))). For an error Φ̄(x) this allows m ≈ A²/(2x²(1 − 1/g²)) readings: in proportion to the energy. A = 12, g = 2: 0.3 % wrong after 12, 2.5 % after 24 [sample]. A contact that restores marks would prolong this; I haven't built one.

## A device of strong waves
One history [sample, no wrong marks in 20,000]: a weak body with a sharp mark q = ±2 is read into a strong record (strength 77). The record is split; one half is kept and stays right. The other half *is* the strong pump of the next contact, and its sign decides whether q₂ − q₃ and p₂ + p₃ of a fresh weak pair are read, or q₂ + q₃ and p₂ − p₃. So reading, keeping, and acting on a record work with this contact and mirrors. Each round needs fresh pumps. Endless repetition isn't shown. Timetable and mirrors are supplied.
**What reading does to the weak body:** with this contact it becomes strong itself: its q is now public, its p covered by the helper's wide p. In the linear class error of q times blur of p is at least 1.

## The attack that breaks the exclusion
1. Two background waves pass a half-mirror, mix once with a meter wave and pass back. The meter shows which wave carries less energy: right in 95 % [sample]. Reading turns only their phases, in the ideal case.
2. Keep the quieter one. Let winners meet winners. The program does this by a threshold; *no contact for this switch was built*. The exclusion falls without it too: fix the winner beforehand and keep only the runs in which all records agree, a share 1/K. In these known runs both questions are read [BY].
3. Use the winner as helper in the side-by-side reading of q and p.

| Background waves sorted, K | 1 | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|---|
| product of the two errors [sample] | 0.99 | 0.61 | 0.35 | 0.18 | 0.09 | 0.04 |
| ideal sorting, 1/K [proof: the least of K exponential energies has mean 1/K] | 1 | 0.50 | 0.25 | 0.13 | 0.06 | 0.03 |

*Price:* K − 1 meters, strong pumps and decisions for K waves.
*Renewal:* if each kept wave takes up a share l of fresh background per round, the product stops near 2l: 0.08 at l = 0.03, 0.2 at 0.1, 0.5 at 0.3 [sample, BY]. Full renewal between sorting and use undoes the gain. Quicker meters need more strength, so renewal is a price and not a ban, unless it is faster than every contact.
The boundary **A ≈ 1/√K** holds without loss. With renewal l per round it stays at about **√(2l)**. This doesn't contradict `singles`: the meter contact isn't linear in the weak waves. A loss of 1 % to the surroundings at the meter doesn't stop the first step (93 % right) [sample].

**Class of laws excluded** [proof]. *Assume:* (i) both comparisons can be read in one run; (ii) undisturbed bodies are sometimes quiet, both contents within δ of a known value; (iii) some contact shows this without spoiling it; (iv) the quiet body stays quiet until it is compared. *Then*, in the runs in which quietness was shown, both single questions of any body can be read in one run up to δ: compare it with the quiet body. *So* exclusion inside a law with definite contents needs at least one of: the joint comparison isn't available; no body is ever quiet; nothing shows quietness without spoiling it; quietness doesn't last until use.

| Candidate | How the exclusion falls or stands |
|---|---|
| waves with background | falls by sorting, as far as renewal of the background allows |
| reciprocal bits with a conditional contact | falls after five contacts [Lean, B1] |
| world Z with the turn T | stands; copying works; but the contact rule is written by hand and the joint comparisons are missing |

In the first two, it is a nonlinear act on weak bodies that breaks the exclusion. In the waves it is the contact that also makes copies and controlled acts.

## Bell tests
The law is local, so S ≤ 2. No link beyond that was found.
*If* a silent link were supplied, would bodies with widely spaced marks be ordinary? Yes.
- `one_copy`, for tests that use the copied mark: S ≤ 2 + 4ε with ε the error of the copy. At A = 3 this is S ≤ 2.08.
- If both marks are read side by side, each turned with chance e independently of everything else, then S(1 − 2e) ≤ 2 [proof]. Here e = Φ̄(A). So 2√2 would need A ≤ 1.05, and 4 would need A ≤ 0.67 background units. With sorted helpers these limits shrink by √K, down to the limit set by renewal.
So even with a supplied silent link, bodies with widely spaced marks would stay close to 2. If sorting is allowed without much renewal, so would the others.

## Two perspectives
*Outside:* every wave has definite q and p; nothing is undefined. *Inside:* with linear use the two can't be known together; with sorting they can. *Connection:* proved for the linear class, broken by an explicit device outside it. *Better equipment:* changes the result, so the exclusion is a limit of apparatus, not of the world.

## What is missing
1. A reason why no contact can show more than one unit of area (q and p together). Equal strength of all background waves isn't enough and would even reveal more: the two comparisons of two such waves fix q and p of *both* up to a choice of two [proof; sample, BY]. Put in as a premise, the limit on knowledge is the uncertainty rule itself, a quantum premise in other words. Even then linear waves keep a local description: S ≤ 2, no odd sign.
2. A restoring contact for endless records; a third question with its sign; any source for S > 2.

Linear waves with a background are known as a model that imitates part of quantum optics [memory: Bartlett, Rudolph, Spekkens; "stochastic optics"]. The sorting attack is in spirit Maxwell's demon; I don't know whether it is printed for this case.

**Files.** `Mix.lean`, `waves.py`, `sort.py`, `check.sh`, `check.log`.
