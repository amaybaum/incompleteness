# A3 dependency graph.  rule = (id, conclusion, premises, layer, class, lines)
# layer S = Substratum.md:369 and 391 read with the classical temperature (the text says "classical horizon thermodynamics")
# layer P = stated in the papers; N = in the papers, but only a number/size is used (support); C = combined by us (published or proved here), not claimed by any paper
import csv, itertools, os, sys
D=os.path.dirname(os.path.abspath(__file__))
R=[
("r01","CUT",["METRIC"],"P","imported","GR.md:40;GR.md:350"),
("r02","QFT",["CUT","PRIOR","NET","LOCLIFT"],"P","derived (conditional)","GR.md:32;GR.md:330-334"),
("r03","T_CL",["FL_DS","ETA_SPH","G"],"P","derived","GR.md:98-102"),
("r04","FL_DS",["EFE"],"P","imported","GR.md:98;GR.md:162"),
("r05","BETA_E",["FL_DS","HCOUNT","ETA_SPH","G","SHELL"],"P","derived","GR.md:58"),
("r06","DB",["MICROREV","TEVEN"],"P","derived","GR.md:68-70"),
("r07","DS",["METRIC"],"P","assumed","GR.md:56"),
("r08","HSLOPE",["HSPEC","DS","QFT"],"P","derived (conditional)","GR.md:86;GR.md:144"),
("r09","HSPEC",["LB","HHAWK","HFRAME","VAC"],"P","motivated","GR.md:88;GR.md:646"),
("r10","GAP",["BETA_E","DB","HSLOPE","IDENT","DS"],"P","derived","GR.md:74-82;GR.md:144-154"),
("r11","EPSRATIO",["GAP","G","HBAR_M"],"P","derived","GR.md:306-310"),
("r12","BH14",["GAP","ETA_SPH"],"P","derived","GR.md:316-320"),
("r13","LB",["CS"],"P","assumed","GR.md:646;GR.md:658"),
("r14","CS",["CONE","HBLIND","HOP","RUN"],"P","motivated","GR.md:658;SM.md:138"),
("r15","CS",["HWEIGHT"],"P","derived (conditional)","SM.md:140-144"),
("r16","CONE",["NET"],"P","derived","GR.md:648;SM.md:126"),
("r17","T_U",["LB","BW","VAC","HHAWK","HBAR_M"],"P","derived (conditional)","SM.md:154-156"),
("r18","EFE",["METRIC","CURV","ETA_LOC","T_U","CS","SRC","CONS"],"P","derived (conditional, open)","SM.md:120;SM.md:164;SM.md:174"),
("r19","EFE",["METRIC","CS","DIFFEO"],"P","imported","GR.md:162"),
("r20","CS",["SPIN2","SOFTHYP"],"P","imported","GR.md:162"),
("r21","UC",["SPIN2","SOFTHYP"],"P","imported","GR.md:162"),
("r22","NEWTON",["GAP","T_CL","ETA_SPH","G","SHELL","EQUIP"],"P","derived","GR.md:704-706"),
("r23","D3",["PROPG","STABLE"],"P","motivated","SM.md:188-194"),
("r24","PROPG",["EFE"],"P","motivated","SM.md:188"),
("r25","METRIC",["CONE","D3","CURV"],"C","open programme; the derivations take the metric as input","GR.md:700-706;SM.md:164"),
("n1","RUN",["EPSRATIO"],"N","number","GR.md:658;SM.md:138"),
("n2","HHAWK",["EPSRATIO","FFGROUND","SMOOTHH"],"N","number","GR.md:160;GR.md:654-658"),
("c1","FL_LOC",["EFE"],"C","proved T1","PROOFS T1"),
("c2","EFE",["FL_LOC","METRIC","CONS","SRC"],"S","Jacobson step; proved T1","Substratum.md:369"),
("c3","FL_LOC",["T_CL","ETA_LOC"],"S","T_cl read as the Clausius temperature at all local horizons","Substratum.md:369;GR.md:98"),
("c4","SPIN2",["EFE"],"C","published: linearised field equations","W4 report, sec. 2"),
("c5","HBAR",["GAP","G","ETA_SPH"],"C","reading 1: hbar as output","GR.md:154;Substratum.md:369"),
("c6","T_U",["LB","BW","VAC","HHAWK","HBAR"],"C","reading 1 fed to the temperature","SM.md:174"),
("c7","G",["ETA_LOC","HBAR"],"C","reading 2: G as output (Jacobson)","GR.md:160"),
("c8","METRIC",["EFE"],"C","dynamical metric","SM.md:172"),
("c9","CS",["EFE","EXCH"],"C","proved T6","PROOFS T6"),
("c10","ETA_LOC",["ETA_SPH","ISO"],"C","isotropy needed","GR.md:104;GR.md:160"),
]
NODES={ # name:(meaning,class)
"NET":("fixed cubic network and its rule","assumed"),
"METRIC":("smooth Lorentzian metric: geometry, signature, causal structure, light cone","imported"),
"CURV":("network curvature converges to Ricci","assumed; fails for the hop metric (SM.md:164)"),
"CUT":("horizon as visible/hidden cut","imported"),
"PRIOR":("start law","assumed"),"LOCLIFT":("local continuous observer generator","assumed"),
"QFT":("emergent quantum fields","derived, conditional"),
"DS":("exact de Sitter horizon, kappa = cH","assumed"),
"FL_DS":("first law on the de Sitter horizon","imported"),
"FL_LOC":("first law at every local horizon","same content as EFE (T1)"),
"G":("Newton's constant","assumed (supplied)"),
"ETA_SPH":("entropy sigma per area eps^2, sphere average","assumed"),
"ETA_LOC":("dS = eta dA with one eta at every local horizon","assumed"),
"ISO":("eta independent of orientation","assumed; fails for the single-link count (GR.md:104)"),
"HCOUNT":("whole energy-dependent hidden entropy is the boundary count; finite","assumed"),
"SHELL":("conserved energy shell","assumed"),
"T_CL":("classical horizon temperature","derived"),"BETA_E":("inverse-energy slope","derived"),
"MICROREV":("reversible update with time reversal","assumed"),"TEVEN":("time-reversal-even coarse states","assumed"),
"DB":("symmetric detailed balance","derived"),
"HSPEC":("KMS / free-fall vacuum at the horizon","assumed"),"HSLOPE":("infrared slope = 2 pi c/kappa","assumed"),
"VAC":("choice of the ground state","assumed"),"HHAWK":("dispersive robustness conditions (i)-(v)","assumed"),
"HFRAME":("network frame is comoving","assumed"),"FFGROUND":("cut-off modes in free-fall ground state","assumed"),
"SMOOTHH":("horizon smooth, cell much smaller than horizon","assumed"),
"IDENT":("shell and detector transitions are the same","assumed"),
"GAP":("relation 4 G hbar eta = c^3","derived, conditional"),
"HBAR_M":("measured hbar","imported"),"HBAR":("hbar as an output","motivated; circular together with c7"),
"EPSRATIO":("eps/sqrt(sigma) = 2 l_P","derived, conditional"),"BH14":("S = A/4 l_P^2","derived, same relation as GAP"),
"CONE":("one long-wave cone per free field","derived"),
"HBLIND":("observer blind to components","assumed"),"HOP":("one hop matrix","assumed"),
"RUN":("speed splittings suppressed by (mass/cut-off)^2","motivated"),
"HWEIGHT":("hypercubic Euclidean weight","assumed"),
"CS":("one speed for interacting species","motivated; circular if taken from EFE"),
"LB":("local boosts at the horizon","assumed"),"BW":("Bisognano-Wichmann form","assumed"),
"T_U":("temperature hbar kappa/2 pi c","derived, conditional"),
"SRC":("energy-momentum sources geometry, equivalence principle","assumed (open G3)"),
"CONS":("symmetric conserved energy-momentum","assumed"),"DIFFEO":("closure/uniqueness hypotheses","imported"),
"EFE":("field equations; cosmological constant is a free constant","imported"),
"SPIN2":("massless field with exactly two modes","assumed, not available"),
"SOFTHYP":("translations, rotations, long range, no instantaneous action, energy exchange","imported"),
"UC":("universal coupling","imported, conditional"),
"EXCH":("species exchange energy and momentum","imported"),
"EQUIP":("equipartition with A/l_P^2 terms","assumed (GR.md:706)"),"NEWTON":("weak field","derived from G in"),
"PROPG":("propagating gravity","motivated"),"STABLE":("stable matter","imported"),"D3":("three dimensions","motivated"),
}
for r in R:
    for x in [r[1]]+r[2]: assert x in NODES,x
def edges(layers,skip=()): return sorted({(p,r[1]) for r in R if r[3] in layers and r[0] not in skip for p in r[2]})
def cycles(E):
    adj={}
    for a,b in E: adj.setdefault(a,[]).append(b)
    names=sorted({x for e in E for x in e}); out=[]
    # restrict to strongly connected parts
    def reach(s):
        seen=set(); st=[s]
        while st:
            for y in adj.get(st.pop(),[]):
                if y not in seen: seen.add(y); st.append(y)
        return seen
    rc={n:reach(n) for n in names}; core=[n for n in names if n in rc[n]]
    for s in core:
        def go(path):
            for y in adj.get(path[-1],[]):
                if y==s: out.append(tuple(path))
                elif y>s and y not in path and y in rc and s in rc[y]: go(path+[y])
        go([s])
    return core,out
def hit(cyc):
    U=sorted({x for c in cyc for x in c})
    for k in range(len(U)+1):
        h=[c for c in itertools.combinations(U,k) if all(set(c)&set(y) for y in cyc)]
        if h: return h
def supports(target,rules,leaves):
    """all minimal leaf sets that derive target (labels, fixpoint)"""
    lab={}
    def mini(S):
        S=sorted(set(S),key=len); o=[]
        for s in S:
            if not any(t<=s for t in o): o.append(s)
        return o
    for l in leaves: lab[l]=[frozenset([l])]
    while True:
        ch=False
        for r in rules:
            combos=[frozenset()]
            for p in r[2]: combos=mini([a|b for a in combos for b in lab.get(p,[])])
            new=mini(lab.get(r[1],[])+combos)
            if set(new)!=set(lab.get(r[1],[])): lab[r[1]]=new; ch=True
        if not ch: return lab.get(target,[])
if __name__=="__main__":
    # controls
    T=[("J1","EFE",["metric","eta","Unruh","conservation","all local horizons"]),("J2","Unruh",["hbar","local boosts","vacuum"]),("J3","G",["eta","hbar"])]
    e=[(p,c) for _,c,ps in T for p in ps]
    c0=cycles(e)[1]; c1=cycles(e+[("G","hbar")])[1]
    print("CONTROL textbook chain loops:",len(c0)," artificial loop G->hbar found:",c1)
    assert c0==[] and len(c1)==1
    with open(D+"/graph.csv","w") as f:
        w=csv.writer(f); w.writerow("from,to,kind,file:line,layer,rule".split(","))
        for r in R:
            for p in r[2]: w.writerow([p,r[1],r[4],r[5],{"P":"papers","N":"papers, size only","S":"one reading of a paper","C":"combined"}[r[3]],r[0]])
    with open(D+"/nodes.csv","w") as f:
        w=csv.writer(f); w.writerow(["node","meaning","class"]); [w.writerow([k,*v]) for k,v in NODES.items()]
    print("nodes",len(NODES),"rules",len(R),"edges",sum(len(r[2]) for r in R))
    for nm,L in (("papers","P"),("papers + Substratum 369 read with T_cl","PS"),("papers + sizes","PN"),("papers + combined","PSC"),("all","PSNC")):
        core,cy=cycles(edges(L)); print("\n==",nm,": simple loops",len(cy)," nodes on loops:",core)
        if cy and len(cy)<4000:
            h=hit(cy); print("  smallest breaking node sets:",h)
        for c in sorted(cy,key=len)[:14]: print("   "," -> ".join(c+(c[0],)))
    print("\nMinimal inputs. Leaf nodes may always be assumed; target only by rules.")
    P=[r for r in R if r[3]=="P"]; C=[r for r in R if r[3] in "SC"]
    base=[n for n in NODES if n not in {r[1] for r in P}]
    print("  (papers graph with r25 counted as a claim:",cycles(edges("P")+[(p,"METRIC") for p in ("CONE","D3","CURV")])[1],")")
    print("\nWhich single combined rules close a loop when added to the papers graph:")
    for r in C:
        cy=cycles(sorted(set(edges("P"))|{(p,r[1]) for p in r[2]}))[1]
        print("  ",r[0],r[1],"<-",r[2],":",[" -> ".join(c+(c[0],)) for c in cy][:3],len(cy))
    want=("CS","LB","HSPEC","HSLOPE","GAP","HBAR","T_U","EFE","SPIN2"); cy=cycles(edges("PSC"))[1]
    can=lambda c:{c[i:]+c[:i] for i in range(len(c))}
    print("suspected cycle present in papers+combined:",any(want in can(c) for c in cy))
    for k in range(1,4):
        s=[x for x in itertools.combinations(C,k) if any(want in can(c) for c in cycles(sorted(set(edges("P"))|{(p,r[1]) for r in x for p in r[2]}))[1])]
        if s: print("  it needs combined rules:",[[r[0] for r in x] for x in s]); break
    # with T3 (dS calibration does not need CS) the edge CS->LB is dropped for the calibration: LB split
    print("\nMinimal inputs (papers rules only)")
    def show(t,rules,extra,b=None):
        s=supports(t,rules,(b or base)+extra); print(" ",t,"| also assumable:",extra,"->",len(s))
        for x in s[:5]: print("     ",len(x),sorted(x))
    show("GAP",P,[]); show("GAP",P,["FL_DS","HSLOPE","DS","DB"]); show("EFE",P,[]); show("EFE",P,["CS","T_U"]); show("CS",P,[]); show("CS",P,["RUN"])
    show("CS",P+[r for r in R if r[0] in("n1","n2")],[])
