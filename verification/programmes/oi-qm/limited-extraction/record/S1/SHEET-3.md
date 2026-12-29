# SHEET-3 (S1), before principle.py. Question: can one principle replace the hand-made contact list?
E1 Two readings of "contacts preserve the pairing", bits, one whole pair (x,p) and one bare b, ALL 40320 one-to-one contacts:
   weak (for each fixed b the pair part is a pairing-preserving affine map): I expect it to CONTAIN b->b+x.
   strong (shifts of the pair go to shifts of the pair, pairing value kept, bare digit not moved by them): expect 1152 contacts, none lets x or p reach b.
E2 Strong linear contacts = what whole-pair contacts (all 720 for two pairs) do to the present digits when one half is absent and not needed.
   Expect equal sets (24). Control: b->b+x is in neither.
E3 No-go: strip, copy the bare digit, strip backwards = gentle contact, for all states. Control: mover replaced in between by another: record not restored.
E4 Claim "at most n of 2n if halves of the RECORD never return" is REFUTED: read an arriving unknown loose half, join it to a known bare digit, use
   that fully known pair. Expect both digits, all values. Control: same plan without reading the arriving half: only 1 digit.
Refuted if any expectation fails.
