# relations between contacts for the three laws, more samples; additive law's own checks
import itertools, random, sys
import w; from w import W
from w2 import A
import r2lib
mk={'quantum':lambda n:W(n,True),'sign term removed':lambda n:W(n,False),'additive':lambda n:A(n)}
r2lib.go(mk)
