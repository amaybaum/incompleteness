"""Port checks. Separate an accessible response bit from a terminal label."""
from itertools import combinations_with_replacement

def dot(a,b):
    return (a & b).bit_count()%2

def fibres():
    cube = range(8)
    histograms = []
    for kicks in combinations_with_replacement(cube,4):
        # Compute the invariance group directly from the multiset.
        inv = {w for w in cube if tuple(sorted(x^w for x in kicks))==kicks}
        # Max hits from a fixed choice of correction on this response.
        usable = {d for d in cube if sum(dot(d,x) for x in kicks)!=2}
        histograms.append((inv,usable))
    safe,total = 0,0
    for mask in range(1,256):
        row = {x for x in cube if mask>>x&1}
        periods = {d for d in cube if all((x^d) in row for x in row)}
        annihilator = {w for w in cube if all(not dot(w,d) for d in periods)}
        for inv,usable in histograms:
            assert (annihilator<=inv)==(usable<=periods)
            total += 1
            safe += usable<=periods
    print('Nonempty three-bit fibres times four-seed histograms',total,'safe',safe)

def closure(initial):
    # Directions of A.q,A.p,B.q,B.p as masks in the two free input p bits.
    # All affine offsets drop out of these differences.
    seen = {initial}
    todo = [initial]
    while todo:
        a,b,c,d = todo.pop()
        for state in [(b,a,c,d),(a,b,d,c),(a,b^d,c^a,d),(a^c,b,c,d^b)]:
            if state not in seen:
                seen.add(state)
                todo.append(state)
    return seen

def isolated():
    # Port on A has E=x, y=x. The label survives but cannot affect the work.
    # Free slot exchanges are three Cs, so using the port on B is covered.
    total,constant = 0,0
    for y,p,z,t in closure((0,1,0,2)):
        for a,b,c,d in closure((y,p^y,z,t)):
            total += 1
            if a:
                continue  # Restoration of q alone costs at least half the inputs.
            constant += 1
            assert any(dot(b,u) and not dot(c,u) and not dot(y,u) for u in (1,2,3))
    print('Two-slot pre/post direction cases with one terminal-only label',total)
    print('Constant target q cases, all retain a hidden target flip',constant)

if __name__=='__main__':
    assert __debug__
    fibres()
    isolated()
