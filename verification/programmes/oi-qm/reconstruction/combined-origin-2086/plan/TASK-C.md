# Strand C: one law, one complete experiment
Read: BRIEF.md, READ/WAVE.md. First attempt due 10:20 UTC in C/REPORT.md.
Goal: within ONE fixed microscopic law and an initial state, with no outside hand: an observer region forms or is present, a signal and a reference are prepared, a recorder takes the answer, a memory keeps it, a controller acts at the right time, hidden information returns or doesn't depending on a physically decided intervention, the apparatus is restored, waste leaves, and it runs again.
1. Is this possible with the linear XOR rule? Look for a **general obstruction**: superposition of solutions, no gates, no control of one signal by another. Prove what linear rules can and can't do (conditional intervention, copying, memory that waits, restoration, renewal).
2. If not, take the simplest suitable reversible law that can (for instance a block rule or a second-order rule with a nonlinear function; a known universal reversible automaton is allowed) and build the full cycle: explicit rule, explicit initial state, every tick computed. Matched runs that differ in one bit must show by which route the information travels. Count sites, ticks, blanks used, waste.
3. In a one-to-one law, what does renewal cost? Prove a bound: number of runs against blanks, or waste carried away; what happens in a finite world (recurrence)?
4. Compare with an irreversible law: what becomes easier, what is lost?
Working programs: C/*.py, exact, with controls that fail when they should.
