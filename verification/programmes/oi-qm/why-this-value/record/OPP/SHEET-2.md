# After run 1. E1 held. Two of my tests were wrong, new expectations before run 2
- E3 "half known": both digits came back although a copy was kept. Reason found: the lattice around was all zero, known in BOTH digits. New test: every other cell and helper has one known digit (0), the other random. EXPECT: never note=u for sure AND u, v both back for sure (proof: brackets). 
- E2: odd ring failed at every radius because the chessboard's seam lay at the centre; put it far away. Whole-ring test needs the sign (-1)^t. EXPECT ball works there; whole odd ring fails, even ring exact.
- E5: covered switch as in SHEET.

Run 3 (tip.py): SM 110's ring too: the right-hand tip of any change runs on with coefficient 1, whatever the background. EXPECT 0 exceptions. CONTROL: left-hand side: not always.
