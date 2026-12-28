# Check of C's second report (critic: F2)

I derived the claims from the wording first. `crit2.py` is my own code of the rule. The prose gives no coordinates, so layout, times and initial cells come from `both.py`; the report should list them.

|Claim|Verdict|
|---|---|
|One rule decides and renews|**right**: 16 of 16 pairs, all hidden values; one pulse left out: 0–6, as stated; known surroundings: 4|
|...and restricts knowledge|**right for this layout only**|
|B1, one contact balances|**right with a change**|
|B2, at most 2m|**right**, and attained|
|B3, rough surroundings|**right as an approximation**|
|Headline: "never caught" is ONE condition for balance and safe decisions|**refuted**|

**B1.** (a,v)→(a+Q,v) makes q fair; v stays known. So rank 0. Needed: Q is fair *and independent of the observer's memory*, and the supply really passes that site. "The door consults a settled value" is a property of the layout, not of the rule.

**B2.** My proof: s fully known supplies give 2s known functions; at least 2s−2m avoid the m surrounding cells; a balanced set on s cells has at most s. So s ≤ 2m. Attained: use Q on one supply, P on another.

**B3.** The bias is δ^k, never 0. The k cells must be independent of each other: the same bit twice cancels.

## The headline fails
A door reads the resting Q without acting back. The contact refreshes q but leaves the partner p known. That is exactly the bad case at a door, so contact does **not** "remove" it.

*Counterexample under C's rule (all 512 hidden cases).* A supply S with p=h known touches a fresh surrounding, so q is fair. It rests at a door. A probe crosses; its path shows q. A west-going pulse fetches S. The path equals q, and p=h, in 512 of 512 cases: rank 2. No surrounding was caught.

*Would a second contact of the same kind help?* For a lone S, yes: the path then agrees with q in 256 of 512. For an S linked to A, no: the observer still knows q_A and p_S+p_A, again rank 2. What must be scrambled is **p, the partner of the bit consulted**: turn S, make the contact, turn it back. Then T1 applies.

## The spy
- A spy with a known recorder is stopped only if the recorder passes a contact before use. The rule doesn't enforce this. Otherwise it stays dangerous **for ever**: the rank is conserved.
- Many known supplies: after m fresh surrounding cells, at least s−2m of s remain fully known. The surroundings must keep pace.

## What "fair" means
It is the balanced start moved outside: nobody inside holds any function of the surrounding cells, alone or jointly with their own memory. A real gain, since the inside may be fully known; still a premise about the start.

## Does "never caught" follow from anything?
On an infinite line with one-way movers of equal speed, yes. On the square lattice, no: a mirror ahead returns it, as C says. A finite world recurs. OI doesn't give it.

## Certain knowledge or good guesses?
Rank counts certainty only. With bias δ=0.999 the rank is already 0, yet the observer guesses q rightly with chance (1+δ)/2=0.9995 while knowing p. Quantum bits need E(q)²+E(p)² ≤ 1; here it is **1+δ²**. After k contacts it is 1+δ^(2k): exponentially close, never exact. So with rough surroundings report the guessing chance, not only the rank.

## Best wording
> *In this rule, knowledge stays balanced if (1) every supply touches a fresh surrounding cell before use, (2) the partner of every consulted bit is scrambled by another fresh one, or never used again, (3) these cells are fair and independent of all the observer holds, and (4) they never return. With rough surroundings this holds up to an error that falls exponentially with the number of contacts.*

Shorter: **"Balance and safe decisions have one source, an unknown outside that doesn't come back; both supplies and consulted records must meet it."**
