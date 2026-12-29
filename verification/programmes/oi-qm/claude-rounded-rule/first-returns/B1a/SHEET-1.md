# SHEET-1: cold runs (planar reduction; exact because a planar start stays planar under the rule)
Sizes L=16,32,64,128 (binding) plus 256,512; B=1,2,4,8,16,32,64,128; 32 phases (16 for large L); a up to 400 periods. q large (no ends reached: maxu printed).
Check that can fail: 3D program b1 with w=0 must give the same life as cold.c for the same phase; exact return of every run.
Prediction: N < 1 period whenever slope B*2pi/L < 1; N about a function that falls with L at fixed B, s <= -1; grows with B at fixed L.
Reading: s by weighted fit of ln N on ln L over 16..128 at each B; no-gain if the 95 % range is below 0.3.
