# M2 sheet 2 (after sheet 1; paper arguments done, programs not yet written)
Seen on sheet 1: T4's matchings contained states that hold momentum and never move (trapped near the loose particle). So T4 as run is NOT a pass. Replace by an explicit rule (T7).
T6. Two dimensions, weakest push along x, three loose particles A(row 0), B(row +s), C(row -s), B and C out of each other's reach, A behind both.
  p=xB-xA, q=xC-xA >= R. Paper count: bijection forces J_AB+J_AC=-1, J = sum of A-steps over near token states minus number of rest states (integer).
  Two wall types: type 0 (hand over, nobody moves) J=-1; type + (hand over, both move one) J=0.
  Expected: (0,0) and (+,+) no perfect matching for any near zone; (0,+),(+,0) perfect matching. With a two-valued mark on the token and mixed types (0 for one mark, + for other): feasible.
  Refuted if (0,0) or (+,+) is matched once, or the mixed one never.
T7. Line, clusters = groups of span <= S, gaps between groups > S, one token. Rule: holder's right neighbour at contact (1 inside, S+1 to next group) -> hand right, nobody moves;
  holder is last of its group and span = S -> whole group moves one, token to first; else holder moves one.
  Expected: one-to-one, |sum x + index of holder - t| constant, all rest shapes N=2..8 take up the push. Control: without the group move (hand back, nobody moves) the speed is wrong; with one entry changed not one-to-one.
