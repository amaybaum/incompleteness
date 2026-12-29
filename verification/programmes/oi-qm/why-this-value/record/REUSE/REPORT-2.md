# REUSE, card 2: check of CRIT/REPORT.md
**Verdict: the proofs hold under their premises. Three headline sentences claim too much, and the even-start result needs one more premise.** No sheet was written for this card.
## Section 1 (k(S-2)/8 and the repeated kick)
- **Bound: correct.** Proof followed line by line; own random worlds: 1,424 with S > 2, 0 exceptions to the (S-2)/8 step, smallest ratio 2 (CALCULATED). The four changes add to (S-2)/2, one is at least (S-2)/8, and k multiplies because s is independent of z.
- **Repeated kick: correct.** Needed and only half said: all notes act by the same T, and n fresh notes with the same s exist. n may be enormous and the signal is then only P(s)^n times (S-2)/8.
- **Conflict with BUILD, in the wording.** "Kicks of the pairing kind even exclude it" and "the pairing contact meets b-d with k = 1/d" are true only if the kick is the value of a DEFINITE hidden digit s, independent of z. BUILD uses the same pairing contact, d = 2, S = 82/29, and finds no signal in any plan, "copy, wait, copy again" included. No contradiction: there the kick changes the table f whenever the answer isn't already certain, so premise (d) fails exactly where it matters.
- **Proposed sentence:** "If the kick is the value of a definite digit in the note, secrecy fails." CRIT's point 3 (react to the FACT of a copy) then fits BUILD.
## Section 2 (test, table, even start)
- **Test: correct** in both directions. **Hidden premise:** nothing happens by itself. OI's law runs all the time, so the waiting step must be added as a contact, and "A does g" compared with "A does nothing for the same time".
- **Table:** no error found in the rows I followed (commuting, every start, order). The two "known" rows I took over.
- **Even start => S <= 2: correct if the setting is a one-to-one act chosen from OUTSIDE.** If the setting is the content of a cell that is itself part of the even start, and one sorts by it, it fails. Counterexample (ALL CASES, 16 states): cells u, w, a, b, all even; A sees u; the one-to-one step u' = w, w' = u + ab; B sees w'. Then S = 4, and B alone sees no signal. Reason: sorting by a visible cell makes that cell known, which has the same effect as a blank.
- **Even stronger the other way:** if both results AND both settings lie in separate cells at the end and everything started even, all correlations are 0, not only S <= 2 (PROVED: a one-to-one law keeps "completely even"). So blanks are needed for keeping results at all, not specially for links.
## Section 3 (S = 4)
- Construction plausible, consistent with my result (one pair: 4 allowed) and BUILD's result 2. I did not rerun the 40,752 cases.
- **"S = 4 passes with deciding" needs its limits in the headline:** one given pair, notes can't be asked their p or taken back. BUILD: with decisions as contacts steered by cells (and p of notes askable) one pair with 4 gives a negative chance from 4 contacts per side on. The two agree only because CRIT's contacts are fewer.
- Not shown: that the list world is finite and one-to-one for plans without a length limit. Point 6 should read "for the contacts tested".
## What the even start means for OI
- Main.md line 56 (Lemma 3) selects the counting measure on all states by maximal entropy, "not uniqueness"; line 60 allows a structured hidden start; line 270 uses an even start on the HIDDEN part only.
- **Even over hidden states, visible state known: S > 2 is NOT excluded.** The visible cells are the blanks. Example: visible cells A = B = 0, hidden u even; A becomes u, B becomes u + ab. S = 4 (PROVED, one line). A's acts leave the starting set, so CRIT's lemma doesn't apply.
- **Even over everything, settings from outside: S <= 2.** So Lemma 3's measure can't be used without conditioning on what is seen.
- **Duration:** a one-to-one law never makes new blanks. With an even hidden part only the visible cells supply them; continued experiments need blanks in the hidden part or undoing. OI's own construction has them: line 500 starts with an empty ledger and clock 0, line 502 calls this a structured prior.
- **So:** no conflict with OI, but a premise to name: "the start is not completely even; blank cells exist". It is the known need for a special beginning, and holds for records in general, not only for Bell's experiment.
Files: v.py, v.out; 0.2 processor seconds. Nothing in Lean.
