# LEAN: priority change (13:33 UTC). Finish what you have of OnlyChains/Losses at a clean stop, then do THIS before OneLaw.lean.
Read ../K2/LEAN-CRITIC.md, ../K2/Repair.lean, ../K2/Frozen.lean, ../K2/Support.lean.
`local_law` is hollow: its dials never change, so its limit holds without the wind. Make **LocalLaw.lean**: ONE concrete one-to-one law, the same at every place along the row, range 1, finitely many states per place, in which dials change (by data in the memory: arriving messages or the answers themselves) so that
(a) both halves hold: any late question that arrives as a message after the record was written is answered exactly; everything the memory ever held names at most d^n of the d^(nk) records, for every start of memory, messages and wind;
(b) controls for the SAME law: with the gentle contact in place of the exchange, and with standing wind, some start gives away a whole record (small n is enough);
(c) at least one answer steers something afterwards.
Also correct REPORT.md: quote `one_law` and `local_law` only in the critic's wording; weaken `scarce` to possible starts (his Support.lean may be used, credit it in a comment as "critic").
Finish by 14:20 UTC.

Added 13:39 UTC, SHORT and worth it, after LocalLaw.lean: **NoGentleBan.lean** = the no-go of ../S1/PRINCIPLE.md in general form. A set of allowed bijections on (system x facts), closed under composition (finite: hence under inverse; prove that), containing (i) a contact C after which some fact cell's change shows f(z) for a clean fact cell, (ii) copying of fact cells without change of anything else; conclusion: the map (z, b, e) -> (z, b, e+f(z)) (for clean b) is in the set. Corollary: no property P of contacts that is closed under composition and holds for (i) and (ii) excludes the gentle contact. Control: without (ii) there is a closed set with (i) and no gentle contact.
