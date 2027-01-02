# SHEET 12 (I1) - last runs, law W d=2
## 12a repeated impacts with patience: as 8c for bar, sq2, sq3, sq4, but after each contact wait (steps of 40) until the only non-glider component is again in the target's own
 cycle, at most 2400 ticks (then "changed"). Departing gliders are removed when >30 cells away. 25 sequences, up to 25 launches. Report restoration per contact, waiting times,
 contacts before change. PREDICTION: bar about 0.95, sq3 0.75, sq4 0.65: patience helps, larger is still not safer.
## 12b counterexample hunt for the "always restored" single: (i) two smallest gliders, second delayed by 0..24 ticks (steps of 1..), second direction (1,1) or (1,-1),
 offsets -3..3; (ii) one glider of class E=11 (axis mover, period 9), all offsets, phases. PREDICTION: both contain failures.
## 12c finite alphabet W_q: values mod q, x' = before + D/2 where D = sum over neighbours of centred(x_m - before), used only if D is even AND the same formula
 applied to the result gives back 'before'; else hold. Checks: (i) one-site map is an involution for every neighbour choice (exhaustive q=5); (ii) glider + single
 collisions of 9a agree with the integer law mod 5 at every tick, on vacuum c=0 and c=3. PREDICTION: agrees (largest neighbour difference in 9a was 2).
