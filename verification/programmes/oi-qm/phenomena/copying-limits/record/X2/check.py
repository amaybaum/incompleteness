"""X2: quick replay of everything that is short. The two long runs (2^27 contents per world) are in row6a.log and big3.log."""
import os,subprocess,sys
os.chdir(os.path.dirname(os.path.abspath(__file__))); res=[]
def say(n,g,w): res.append(g==w); print(("ok   " if g==w else "FAIL ")+n+": "+str(g),flush=True)
sh=lambda c: subprocess.run(c,shell=True,capture_output=True,text=True).stdout
for f in ("row6","second","single","sheet3"): subprocess.run(["g++","-O3","-march=native","-pthread","-w","-o",f,f+".cpp"],check=True)
say("A row 6 engine on 2x2x2, A's apparatus, tick 40: parts that determine all contents",sh("./row6 2 8 40 1 1 0").count("256 different"),4)
say("   control, tick 6",sh("./row6 2 8 6 1 1 0").count("256 different"),0)
o=sh("cat row6a.log"); say("   log of the full 3x3x3 run: injective parts",o.count("134217728 states, 134217728 different"),4)
o=sh("cat big3.log"); say("   log of the full 3x3x3 run with three pulses: injective parts",o.count("134217728 states, 134217728 different"),4)
say("three pulses on 3x3x3, first 2^18 contents per world",sh("./sheet3 3 13 100 4 3 3 0 18").count("262144 different"),4)
import raw3d,row4,more
a=('101000111000000','111111001110000')
say("A row 4 replayed (raw 3-D): contents kept and cloned; without auxiliary cells; one wave symbol changed",(row4.go(36,a,(2816,3136)),row4.go(36,a,None),row4.go(36,('100000111000000',a[1]),(2816,3136))),(16,1,0))
r=raw3d.report((1,1,1),[(0,{-1,0})],16,2,[8],True); say("one cell, one sheet pulse: both parity classes know it, box and rim are empty afterwards",[x[3:] for x in r],[(2,2,0),(2,2,0)])
o=sh("./second"); say("2x2x2, six sheet pulses, tick 40: part states of 256, six parts, two worlds",o.count(" 256"),12); say("   control without pulses",sh("./second x").count(" 1"),12)
w=[(0,{1,-1}),(2,{0,1,3,-2}),(2,{0,-2}),(2,{0,2,-2}),(1,{-2}),(1,{1,2})]
say("2x2x3, six sheet pulses, tick 32: even and odd cells, 4096 contents per world",[x[3:5] for x in raw3d.report((2,2,3),w,22,6,[32],True)],[(4096,4096)]*2)
P=[subprocess.Popen(f"./single 2 2 2 60 12 3 7 0.6 {k} 200 40 0 {k} 3",shell=True,stdout=subprocess.PIPE,text=True) for k in range(3)]
o=[p.communicate()[0] for p in P]; say("2x2x2: contents (non-empty, one world) removed by one or two sheet moves",sum(int(x.split("erased ")[1].split()[0]) for x in o),255); say("   ... each confirmed with a wide border",sum(x.count("failed")+x.count("NOT") for x in o),0)
L="lean"  # core Lean 4.37.1 on the PATH
q=subprocess.run([L,"-DwarningAsError=true","Sheet.lean"],capture_output=True,text=True); say("Sheet.lean accepted, no sorry",(q.returncode,"sorry" in q.stdout),(0,False)); print(q.stdout.strip())
for f in ("Plane","AnyQ"):
    q=subprocess.run([L,"../A/"+f+".lean"],capture_output=True,text=True); say("A/"+f+".lean accepted, no sorry",(q.returncode,"sorry" in q.stdout),(0,False))
print("all as expected" if all(res) else "SOMETHING FAILED")
