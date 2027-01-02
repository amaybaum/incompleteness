# SHEET 9 (I1) - law W
## 9a Exhaustive (finite by translation symmetry): standing single (E=2) hit by ONE smallest glider: direction (1,1) (others by lattice symmetry), all offsets
 across the path (-14..14), all 8 glider phases x 4 target phases x sign. Claim to test: the single is ALWAYS restored (some translate, some phase) and the glider always
 leaves. Suggested by 912/912. PREDICTION: true without exception. Control: contacts at the largest offsets are zero (window wide enough).
 Also record largest |difference| to a neighbour ever met: gives the alphabet size q for the finite version.
## 9b defect test: smallest glider, 8 phases, one cell within the 5x5 surroundings (either layer, own parity class) changed by +1 or -1; 400 ticks.
 Is a glider (any direction) present among the components at the end? PREDICTION: <50%. Same for standing single, bar, sq4: are they back in own cycle? <20%.
## 9c surroundings: glider starts into a plane with static +-1 litter: each cell of a 60x60 field filled independently with probability p (value +1 or -1, now layer or
 next layer by class). p=0.002,0.005,0.01,0.02,0.05; 40 seeds; ticks until no glider exists within the field or beyond (max 1500), check every 25. Unconditional numbers.
 Also spontaneous formation: field WITHOUT launched glider: number of runs with a glider at some check. PREDICTION: survival long for p<=0.005, short for p>=0.02;
 formation without launch: none for p<=0.01, some at 0.05 and above (add p=0.1,0.2).
## 9d d=3: seeds symmetric under permutations of the axes, 3x3x3, one class (10 free values), values -1..1 exhaustively (3^10) and 200 000 random with -3..3;
 200 ticks; report seeds whose hull exceeds 14. PREDICTION: none with a travelling compact object.
