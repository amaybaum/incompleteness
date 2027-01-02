# K2 on the gravity return (returns3). FIRST3.md sealed before returns3/ was opened; programs my3/a.py, b.py, c.py; own rerun of t3.py and anytie.py

## A. False
1. FALSE: P4 and REPORT 2, "All four linear cube-symmetric tie rules have no conserved odd quadratic sum, d=2 and 3" (also G3). Counterexample: tie rule a_c -> -a_{-c} on general starts, d=3. The alternating sum of the four link numbers round every plaquette is frozen up to (-1)^t.
   With F = loop sums in the 1-2 planes and G = loop sums in the 2-3 planes, sum_p F(p)[G(p+w)-G(p-w)] (w = distance of the plaquette centres) is translation-invariant, finite-range, quadratic, not explicitly time-dependent, conserved and odd under inversion.
   Checked with 4 shifts, 12 ticks, 8^3, exact: values 1705, -144, 4083, -983; inverted state gives the opposite sign; control tie "pass" fails at once.
   The return's d=3 run (I repeated it: 6 conserved, 0 odd) uses offsets 0, +-2e_1, +-e_1+-e_j only and cannot see it. In d=2 the count 0 stands without time dependence; with a factor (-1)^t an odd one exists there too.
   All of these vanish on difference fields, so P3 (W) is not touched. They are frozen labels, not a wave momentum. Corrected: "three of the four rules have only E; the fourth has infinitely many frozen loop sums, also odd ones in d=3, all zero on W's states."
   G3 as "none beyond E" already fails in d=2 by P4's own number 11.
2. ANSWERED, and the title overclaims: "exact energy costs the exact momentum of waves"; section 6 "Is there a local reversible whole-number law with exact positive energy, interaction and a conserved odd quadratic sum? Prove no, or show one." One exists: node map (p,p,r,r) -> (r,r,p,p) when
   a_{+1}=a_{-1} and a_{+2}=a_{-2}, else pass. Conserved: sum a_c^2, A, J and P_j = sum(a_{+j}^2 - a_{-j}^2). Run: 32x32, 200 ticks, 14955 real collisions, all exact, exactly reversed. With values 0,1 this is the HPP lattice gas (Hardy, Pomeau, de Pazzis, 1973):
   finite cell, positive energy, momentum, interaction, sound 1/sqrt 2 in the mean. So energy does not "cost" momentum; the step "a_c -> A/d - a_{-c} at divisible nodes only" does. The table has no lattice-gas row: a serious omission. (Such gases have no known bound matter; HPP has the line invariants too.)
   Corrected title: "In W and N, and their reflection-type relatives, wave momentum is not exact."

## B. Proofs P2, P3, P4, P6
3. P2: OK for one leading form with constant coefficients. Independent proof found first. Several ticks: covered (also conservation only every p ticks). Steps (1)-(4) checked.
   Position parity: NOT covered and really different: the staggered energy sum (-1)^(|n|+t) a_c^2 is a second conserved quadratic sum (checked). P2 lists "dependence on position" as not covered but not this example. No momentum arises: my proof with position-dependent coefficients leaves only the two energies.
   Residues mod d: NOT covered and NOT listed as such: GAP. "f = f2 + o(|a|^2)" fixes one f2; a density like g(a mod m) a^2 has none. So "leading part" is well defined only inside the theorem's hypothesis, and G1/REPORT ("the only conserved finite-range sums with a quadratic leading part") must state it.
   Partial closure by me: exact rank test, N, d=2, all two-number densities with offsets <=1 and coefficients depending on the parity of both numbers (651 independent functions): conserved = E, A, J1, J2, constant. Three-number or longer-range residue dependence stays open.
4. G1 "up to linear conserved sums": P2 gives only "remainder of growth below quadratic". Write that.
5. P3: OK, elegant, and does not need translation invariance (so parity is covered: one energy per class). Same residue gap. "No linear conserved sum at all": add "non-trivial"; the slope of a tilted plane (gradient sums J) is conserved.
6. P5: correct as a finite check (offsets <=3, d=2; I repeated all numbers). It covers only laws that REFLECT when divisible; REPORT section 5 "P4 shows that no simple tie rule combines them" is an OVERCLAIM: P4 is about quadratic sums, says nothing about matter, and slow movers with A=J=0 in N are open (REPORT says so in section 2).
7. P6/G4: OK for |v|_1<1. But "slow matter cannot take up J" does not mean "cannot be pushed": J of a slow body is always 0, so J is not its momentum, and nothing forbids a velocity change. For moving bodies the statement is empty so far (none known in N).

## C. G5 / P7
8. OK, but run once per case, one wavelength, one amplitude. My repeats: wavelength 64: 0.223 (amplitude 12), 0.243 (amplitude 40), 0.225 (cold background .4); wavelength 32 at t=150: 0.240; theory exp(-k^2t/4)=0.236. Diagonal 0.985. With NO background: irregular, 0.38 0.42 0.33 0.20 0.05. State "in a random background".
   It is the known axis damping squared, not a new effect. Calling the energy flux "the momentum" is an identification (true for the real wave rule), not a result.

## D. The chain: marks to change
9. Link 11: "their linear tie rules" -> finding 1; "square energy + switch, d>=2" as blocked class -> false (finding 2): "reflection-type rules". Link 15 inherits this.
   Link 5 "shown: N singly": the N test destroyed its carrier (my first report, finding 2). Link 8: D only for the E=8 carrier in clean vacuum; "survives" fails for overlap and spacing 10.
   Link 7: correct for isotropic rules of form (xiii). But section 5 point 2 turns "at least three values, OR another form" into "at least three values": NOT supported. Two-valued reversible block rules with colliding bodies exist (Margolus billiard-ball model, known); HPP has two values per direction.
   Link 9: conditions finitely many components, translation-invariant, exactly linear on Z are given: OK. ".707/.579": only in a hot background; in thin gas (.02 per port) damping is about 2.2 k^2 and no sound lives for one period at wavelength 64.
   Link 13 "fails on the axis in N": unit speed 1 against sound .707 is no failure of a LIMITING speed. What fails is that units fly only along axes. Table column "common speed" for N: X -> OP or another heading.
   Link 10: "exact wave energy forces hold" holds only for one-cell steps with no extra register: say so in the link (P9 does). Links 1-4, 14, 16-18 rest on SM, Main and GR, which I could not see: not checked. The table has 19 rows, not 18.

## E. Best case for the rounded rule R3
10. REPORT: "nobody has shown ... a limit in which the error vanishes". For waves the limit is trivial and I ran it. The difference from the real rule is driven by a source |r|<=1/3 per cell and tick, so at fixed time it is bounded independently of the amplitude B: relative error O(1/B), and energy AND quadratic momentum become exact.
   d=3, wavelength 24, warm background: relative error at t=100: .126, .0115, .0011 for B=30, 300, 3000; at t=400: .74, .040, .006. Momentum P/P0 at t=400: .984, .9995, .9997 (N loses it at rate k^2/4 at EVERY amplitude).
   Further for R3: same form (xiii), already in the papers, finite alphabet possible, isotropic warm speed .576, body-diagonal fronts exact, and it is the "third case" of link 7 (+-1 does not excite, larger values do), so no theorem forbids compact matter. Interaction present.
   Against it: energy grows by 2/27 per cell and tick for ever (E/E0=2.0 at B=30, t=400); the limit is also the limit of no interaction (the real rule is linear); vacuum seeds ignite; no compact mover known. A useful regime needs large waves and small-number matter in ONE state: nobody tested it.

## F. The recommendation
11. "Keep R as a reference with stated limits": SUPPORTED (no compact matter, additive, no ordinary energy, d>=2).
   "Drop linearity for matter": SUPPORTED for matter as exact microscopic patterns; not for observer-level matter, as the return says itself. Better: "matter chain: linearity is not assumed".
   "Adopt neither W nor N": SUPPORTED. "At least three values": NOT supported (9). "Don't extend minimally" via P4: NOT supported (6). Missing: lattice gases as a class, and R3 as the serious rival in the same form.
   Corrected wording: "Keep R as reference model. Do not assume linearity for matter. Adopt no new law. Compare next, on one test set: R3 at large amplitude, and momentum-keeping gases."

## G. Known (memory)
12. HPP, FHP, FCHC gases; their extra invariants; energy and momentum with exact reversibility; billiard-ball model; over-relaxation in the discrete Gaussian model. P2-P3 in style follow the standard search for collision invariants (Hattori, Takesue). P5/P6 for this rule may be new.

## H. Verdict
Strongest surviving statement: P3: in W (d>=2, whole numbers) the only conserved finite-range sums with one constant quadratic leading form are the energies of the two parity halves; so W's waves and movers have no exact quadratic momentum. P2 likewise for N.
Strongest counterexample to the return's larger message: finding 2, a reversible whole-number law with exact energy, interaction and exact momentum.
Most decisive next test: in one d=2 law that keeps E, A, J and P (rule of finding 2, or a richer one that exchanges equal squares and momenta), search for compact bodies with |v|_1<1 that survive a hit. If one exists, energy, momentum and slow matter fit into one law and the chain's link 11 is no obstacle;
   if the plane and line sums forbid it (they are kept by this simplest rule as far as J goes), prove that. Second: R3, d=3, small-number seeds inside a wave of amplitude 3000.

## I. Not checked
P7 programs not rerun (own ones used), P10, P11's 77 million seeds, P8 against SM/GR texts, all rows quoted from EARLIER or from SM/Main/GR, rows L, M, K, A. R3 results: one run per amplitude, wavelength 24 only. Rule of finding 2: sound not measured by me on whole numbers; collisions are rare for large generic values.
