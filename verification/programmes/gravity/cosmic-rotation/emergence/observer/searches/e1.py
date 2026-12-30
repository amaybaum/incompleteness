from base import *
z=np.arange(-300,301)
# pulse x oscillator
print("pulse x oscillator at 0 phase p")
for s in (1,-1):
  for c in range(0,8):
    t0=-61+0
    f=lambda t: pulse(z,t,c,s)+osc(z,t,0,0)
    a,b=run(f(-90),f(-89),180)
    print(s,c,parse(z,a,b,91))
print("head-on: right pulse lag C sign s, left lag 0 sign +")
for s in (1,-1):
  for c in range(0,12):
    f=lambda t: pulse(z,t,c,s)+pulse(-z,t,0,1)
    a,b=run(f(-90),f(-89),180)
    print(s,c,parse(z,a,b,91))
