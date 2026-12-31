"""Locate the first actual flip-history violation before any earlier forced triggers."""
from fractions import Fraction
from time import process_time
cpu=process_time()

cycle='0010010001001110011111110011100100010111001001001100010110001001'
def bit(t, a):
    return int(cycle[(t+a)%64])
def genuine(t, path):
    if path == 'B':
        return bit(t,0)
    z = bit(t,0 if t<104 else 49 if t<217 else 16)
    return 1-z if path==t else z

D = [i for i in range(331) if genuine(i,'A')!=genuine(i,'B')]
marker, trigger = D[:2]
paths=['B'] + D[1:]
hazard=Fraction(1,6400000)
# Condition only on a single flip, exactly at the marker, before the first trigger.
# All paths give the pattern the same probability because no prior nonconstant
# hazard has yet been used. Thus the schedule weights remain their priors.
def trigger_context(path):
    return (all(genuine(t,path) ^ (t==marker) == genuine(t,'A') for t in range(trigger))
            and genuine(trigger,path)==genuine(trigger,'B'))
assert [x for x in paths if trigger_context(x)] == ['B']
forced = sum((1 if x=='B' else 2)*Fraction(1,257)
             *(1 if trigger_context(x) else hazard) for x in paths)
assert forced == Fraction(1,257)+Fraction(256,257)*hazard
assert forced>Fraction(1,100000)
print('marker / first nonconstant trigger', marker,trigger)
print('hazard given only this actual flip history', forced, float(forced))
print('CPU seconds',process_time()-cpu)
