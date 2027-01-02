"""Search for a small memory without numbering the states (faster when one exists)."""
import sq,sys
m=int(sys.argv[1]); r,k=sq.solve(m,sq.full_start(),sq.full_known,sq.full_step,sym=False); print(m,r,flush=True)
if r: print("replay",sq.replay(r,sq.full_start(),sq.full_known,sq.full_step,2000))
