# D1 says the direction at right angles is reached "only as a limit".  Exact check: body yes along 0, contact along 60 with a blank device, body asked along 0 again and found "no".
import note
from note import *
U=[("C",0,1,1)]
print("chance of no:",run(U,{0:(0,1)},F(0),2))
for k in range(-2,4):
    a=run(U,{0:(0,1),1:(k,0)},F(0),2); print(f"  then device asked along {60*k} from its pointer axis, yes: {R(F(8,3))*a}   (a state exactly at 90: 1/2(1+cos(90-{60*k})))")
# a built question one of whose answers never occurs for that state: helper 2 prepared along 60, device 1 meets it (pointer axis), helper looked at, device asked at +-120
for name,end in (("state at +90, answer 'no,-90'",1),("same test, answer 'yes,+90'",0)):
    for (h,k) in ((0,2),(1,2)):
        print("  ",name,(h,k),run(U+[("T",2,1),("C",1,2,0)],{0:(0,1),2:(0,h),1:(k,end)},F(0),3))
