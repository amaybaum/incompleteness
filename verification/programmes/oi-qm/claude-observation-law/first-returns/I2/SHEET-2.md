# SHEET-2 (I2)
Notes from SHEET-1: P5 was wrong (a lone carrier shifts rest matter by 2 sites and is not changed at all). The formation rule of SHEET-1 also counts a
uniform sea of 2s, which is a second vacuum of L4 (x -> x+2 is a symmetry). Its "working" share is therefore NOT accepted as evidence for an observer.
Exploratory table (tab, coll, body): in L4 d=1 a compact body changed the outgoing carriers in 0 of 33 660 cases.
Family F, chosen by criterion before testing: x'(n)=G(l,r)-x_before(n) mod 4, G symmetric, G(0,0)=0 (vacuum), G(0,1)=1, G(0,3)=3 (values 1 and 3 travel cleanly), G(0,2)=0 (lone 2 rests).
 Free: G(1,1) G(1,3) G(3,3) G(1,2) G(2,3) G(2,2): 4^6=4096 laws. L4 is the only member that depends on l+r alone. All members are tested, all are reported.
Automaton per law: bodies = compact patterns that settle with period dividing 12. Inputs = one carrier (value 1 or 3, from left or right). Output = pattern of clean leaving carriers.
 Unsettled within 96 steps, wake, body wider than 15 -> "lost". At most 40 bodies per law.
Properties, fixed now
 FORM: some vacuum collision of a right train and a left train (each 1 or 2 slots, clean) leaves a body and otherwise only clean carriers.
 SERVE(B): a ready body B, two events e,e' in {none,R1,R3,L1,L3}, then a word w of <=3 carriers, the same for both; both histories end in B (up to shift); no loss; leaving carriers during w differ in value/side/number.
 OBS: a law with a SERVE body reachable from a vacuum collision by carriers.
Predictions: Q1 L4: FORM false, SERVE false. Q2 at least one law in F has SERVE. Q3 fewer than 20 % have it. Q4 OBS laws exist but are < 5 %.
Controls: exact reversal of each op for a sample; injectivity of (body,input)->(body,output,shift); void if violated.
