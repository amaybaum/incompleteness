# X5: attack on B3 (hidden finite law and the gentle joint answer)
*Research record by one AI participant, no second reader. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] = on paper, by me; [finite] complete computation; [published] read by the coordinator today; U universal, C construction, O open. N carriers = n+1 in the Lean files.

## 1. Verdicts
| Claim of B3 | Verdict |
|---|---|
| Reactions on separate starts; list of 65,536 | **Stands.** Own program: 256, 4,096, 16, 0, 16 |
| Theorem 1 (linked starts) | Lean correct, **words too strong**: everything rests on `rich` |
| Theorem 2 (2^(2^((N−1)/2)) hidden states) | **Stands.** It is the hidden-matching bound; not new as mathematics |
| Region and time, table b against N | **Stands**, but "about N cells" is at least 27 times the cells of the carriers |
| Cheap starts, about N²/8 | **Stands**, full proof now; it also holds with constant error |
| "At most 1 % error" (B3's proposition for depth) | **Proved** for any mean error below ½: all phase starts [Lean], cheap starts [proof] |
| T, E, R, G with finitely many hidden states | **Stands**, better in B2's form; one Lean statement now |
| Nine questions: more than 6 hidden states | **Stands**; own search: more than 8 |
| Difference to the published 4 | **Resolved**: shorter list of demands |
| "Contact memory is only a table" | **Changed**: a short rule on nine two-valued cells does it |

## 2. Theorem 1: the hypothesis `rich` does all the work
- *Consistent:* yes. A contact that only records and changes nothing meets all hypotheses.
- *The gap:* `rich` says that the starts "x₂ = no, p₁ known" and "one yes, p₁+p₂ known" are as full as the digits allow. So a hidden state may not remember by which start it was made.
- **Counterexample without `rich`** [Lean `names_escape`, C]. Definite digits, true comparisons, a finite reversible act, gentle on both starts, and p₂ is open afterwards. The hidden state carries the name of its start. So "(e) *or true comparison* must fail" is wrong: only (e) must fail.
- Quantum theory meets (c) and (d) as statements about chances. A model of it with definite digits escapes through (e), for instance when the hidden state contains the quantum state.
- The Lean conclusion is only "p₂ is unchanged". That x₂ is known comes from the record, not from Lean.
*Paste:* "If a start is nothing more than the full set of hidden states allowed by its known digits, gentleness on linked starts lets an observer know both digits. Hidden states that remember how they were prepared escape. So the theorem excludes restricted ordinary digits, not definite digits as such."

## 3. Theorem 2
**The question is physical** [finite check for 2 to 4 carriers]. For s with s₁ = 1: carrier 1 flips each carrier i with sᵢ = 1. Then ask carrier 1 its x-question and the others their z-questions. With neighbour contacts this takes a time of order L/r. Nothing slower is needed, since each answer lies in its own past region.
**Setting independence** is in the Lean form: `answer l s` with l in `start f` for every s. So the digits that write s must enter after the hidden state is fixed, or from outside the region. The start may depend on f in any way.
**Not new:** it is the one-way bound for hidden matching with zero error. With bounded error the order √(string length) is published too (Bar-Yossef, Jayram, Kerenidis, quoted in quant-ph/0607173; related: Gavinsky and others, quant-ph/0611209 [published]). So Theorem 2′ below is not new in order. New here: explicit constants, a short proof in Lean, and the reading "message = state of the region within reach".
**Nearly sharp** [proof, finite]: for this one kind of question 2^⌈N/2⌉ + 2^⌊N/2⌋ − 1 stored bits are enough (f on the strings that vanish on one half).

**Theorem 2′ (mean error ε)** [proof; Lean `hidden_states_with_errors` for t = 2; U]. *f is drawn evenly from all functions, s evenly from the 2^(N−1) strings with s₁ = 1 and independently of the hidden state. ε is the share of wrong bits, averaged over everything, chance in the law included. h is the binary entropy, set to 1 above ½. Then for every t > 1*
  **log₂|Λ| ≥ (1 − h(tε)) · √((1−1/t)·2^(N−1)).** For ε = 1 %, t = 4: at least 0.65 · 2^((N−1)/2). It says something for every ε < ½. *Lean `one_percent`:* ε ≤ 1 % gives |Λ| ≥ 1.8^k whenever 2k² ≤ 2^(N−1).
*Proof.* Fix the hidden state λ and the law's chance digits. For at least the share 1−1/t of all s the error is at most t·ε_λ (Markov). Each such s names a pair {y, y+s}. Different s give different pairs, and each pair joins the two halves of the strings. If a and b end points occur in the halves, ab ≥ number of pairs, so one half has r ≥ √((1−1/t)2^(N−1)) of them. Take one pair for each. These r bits f(y)+f(y+s) are independent and fair for random f, and each is guessed with error at most t·ε_λ. So given λ, f has at least r(1−h(tε_λ)) bits less uncertainty. This is at most log₂|Λ| on average. h is concave. ∎
**Theorem 2″ (cheap starts)** [proof, U]. *The same with f drawn from polynomials of degree ≤ d (at most one contact for each group of up to d carriers):* log₂|Λ| ≥ (1 − h(tε)) · Σ_{k<d} C(m,k), *with m = ⌊(N−1+log₂(1−1/t))/2⌋.* For d = 3, ε = 1 %, t = 2: at least 0.86·(1+m+m(m−1)/2), m = ⌊(N−2)/2⌋.
*Proof.* As before; only the number of independent bits changes. Use f = x₁·q (or (1+x₁)·q) with q of degree d−1. The bits are then values of q on a set Z of at least 2^m points. Their rank is the number of members with at most d−1 elements in a family D of |Z| sets that contains all subsets of its members (standard monomials). Claim: this number is at least Σ_{k<d} C(m,k). If some non-empty level k ≥ d has at least C(m,k) members, Kruskal–Katona gives at least C(m,j) on each lower level j. If not, the levels ≥ d hold too few, and the rest of the 2^m must lie below. ∎ Checked for all 7,581 such families on five points, and by rank for 5, 7 and 8 carriers.
**This settles B3's proposition for depth.** B7's open item (constant error with *stabiliser* starts) stays open: with quadratic f this one question gives only about N/2 bits.
**Published, exact chances only** (Karanjai, Wallman, Bartlett [published]): stabiliser starts and repeated questions, with changing memory and in one place, need about N(N−1)/2 bits. So B3's "hypotheses to be checked" is done, and it is the stronger result for contacts without the joint question. It replaces the constant 0.0858 in B7's Theorem 3; B7 adds only exponentially small errors.

## 4. Physical reach
| b (hidden bits within reach per carrier) | 1 | 10 | 100 | 10⁶ |
|---|---|---|---|---|
| exact, all phase starts: fails at N = | 7 | | 24 | 53 |
| 1 % wrong bits, all phase starts | 9 | | 25 | 54 |
| 10 % wrong bits, all phase starts | 13 | | 29 | 57 |
| 1 % wrong, fewest contacts: N (contacts) | 12 (298) | 20 (21,699) | 40 (760,098) | |
| exact, stabiliser starts (published bound) | 2 | 20 | 201 | |

Contacts of 3 to 5 carriers count as one here; built from pair contacts they cost several times more.
- **The price of the test** [proof]: a start named by D bits can be remembered by D bits. So no test of this kind excludes more memory than the instructions put into its preparation.
- *Experiments:* 12 to 20 carriers with some hundred to some thousand good contacts test b of about 1 to 5 (if made with the starts of this theorem). A related experiment exists: 12 trapped ions, at least 62 bits needed (Kretschmer and others, arXiv 2509.07255 [published], looked up by the coordinator). That is about 5 bits per carrier, with another kind of start.
- **What such a test can't close:** the memory may sit in the surroundings. Everything a signal could reach during the test counts, at light speed 300 m in a microsecond. So it speaks about memory *carried by the carriers*, unless traces outside are excluded separately.
- **OI and unlimited surroundings.** A finite total state is not needed. Finite reach r, finitely many values per cell and a question of T ticks suffice: only (L+2rT)³ cells at the moment when s enters can matter, whatever flows in. With T ≥ L/r that is at least 27 L³. In a closed finite world the premise "all starts f can be made" would itself fail for large N.
*Paste for the owner:* "One small piece of matter isn't excluded. Excluded is that groups of any size, at fixed density, all behave quantum mechanically in a world of finite cells with finite reach. Already a small share of right-over-chance answers is too much for large groups. This assumes that the questions can be chosen freely. Where it shows depends on the unknown memory per carrier: for 1 bit at about a dozen carriers, for 100 bits at about 40 and a million contacts. For cells far smaller than atoms it is out of practical reach."

## 5. T, E, R, G: one statement
**[Lean `finite_contents_give_a_digit`, U]** *A carrier has contents Λ, finitely many. Pure states are shares of contents; the family of pure states may be infinite to begin with. Equipment of any size may add chance that is independent of the content. If T, E, R, G hold exactly, there are at most |Λ| pure states, they form a simplex, and each one's own question is surely "no" on all others.*
- No tension: B3 shows "nonclassical needs infinitely many", B2 shows "finitely many means digit". The statement contains both. It uses neither D7's paper steps nor Koecher–Vinberg.
- G is needed only for each state's own question on two alike carriers. This is weaker than in D7.
- *Exactness* enters in E ("certain here, not certain there") and in G. With small errors nothing follows: about C/ε contents imitate a quantum bit (B2, A3).
- *Not covered:* equipment that shares a past with the carrier.

## 6. The square of nine questions
Own encoding, own replay, all starts of the square reduced to one by symmetry. A memory that uses chance contains a fixed one, so the bounds hold for both.

| Demand | fewest hidden states |
|---|---|
| lines asked in one stretch only | **3** (2 fail) |
| also: an answer repeats as long as only compatible questions came between | **4** (3 fail) |
| every order, no answer impossible in quantum theory | **9 or 10** (1 to 8 fail, 10 works; 9 undecided: about 18 minutes of search without result) |

- 3 and 4 are exactly the values of Kleinmann and others [published], who give 5 to 10 for every order. B3's 10 is in their range, so nothing is in conflict. The step from 4 to more is inference: after q, q′ the third question of their line is known without having been asked.
- 6, 7 and 8 fail in 5 s, 29 s and 240 s (logs; not in `check.py`, which does 4 and 5).

## 7. A short rule instead of a table [finite, exact; C]
Nine two-valued cells, one per question. A line is *charged* if its three values break the quantum product rule. The number of charged lines is always odd. Take starts with one charge. **Law for asking q:** (1) Record the value of q. (2) The *current* line is the one next to the charged line (rows and columns each in a ring). If q is on it, stop. (3) Else the new line m is the line through q that crosses the current one. The charge hops to the neighbour of m: flip the one cell where the two lines cross. (4) Flip the four cells that share no line with q, if an unknown fair digit says so.
**Result:** 96 states close. Every single step equals the matrices exactly, in chances and in the state left. Without the hop it fails. So all sequences of any length agree with two quantum bits, the reversed sign included. The square's sign comes from an odd number of charges, which the values enforce. No list of quantum states is used.
**The smallest physical difference:** if the charge stays for ever on the reversed line, the same nine cells are ordinary fixed digits. It must move away from the line that is asked.
**What it is not:** (a) The charge's place and three cells spell out the quantum state (4 hidden states each). (b) The ring order, the hop and the fair digit are put in by hand. (c) Reading a cell without the reaction, or two cells that share no line, breaks it; the rule forbids this only by omission. (d) Asking merges six cases into one, so a reversible law must carry waste away for ever. (e) One place only; joint questions are single cells. More carriers: O here; for any number Hindlycke and Larsson have rules with product terms and 4N²+2N bits [published]. Level: mechanism for a restricted experiment, written in; not natural emergence.

## 8. Strongest objections to my own results
1. Theorem 2″ is on paper only. Its tools are standard, and an equal bound may be published.
2. The bounds need fresh settings and all starts f with equal weight; a real device has its own bias.
3. The failure of 8 hidden states comes from one program and one solver, that of 7 from two solvers. Both use my numbering of states; `check.py` tests that it accepts a working memory.
4. Section 7 may be a disguised stabiliser table with 24 states; its only gain is the short form.

## 9. Recommendation
Consolidate Theorem 2 with Theorem 2″ as *one* exclusion, credited to communication theory. Replace B3's Theorem 1 text by the paste in section 2. Use section 5 instead of B2-A2 and B3's last paragraph of section 5. Stop on the square. If one item is continued: constant mean error with stabiliser starts and two questions in a row; stop at a proof or at a memory with o(N²) bits.

**Files.** `check.py` (5 s, "all as expected"); `sq.py`, `nine.py`, `gauge.py` (search that found the rule), `nosym.py`; `Errors.lean`, `Names.lean`, `Digit.lean` (first part copied from B2): no `sorry`, standard axioms.
