import re
src=open('../../N9/LEAN/Ratio.lean').read()
def cut(a,b):
    i=src.index(a); return src[i:src.index(b,i)]
frame=cut('/-- **the real world**','/-- real chances of window and outside together')
sec=src[src.index('section KickWorld') if 'section KickWorld' in src else src.index('namespace KickWorld'):]
kick=sec[:sec.index('/-- the same plan written as')].rsplit('variable {T : ℕ}',1)[0]
beg=cut('/-- the start of the outside: records','/-- in the ideal world the limit holds')
fall=open('Fall.part').read()
dev='''import KickBase
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.LinearAlgebra.Charpoly.Basic
namespace Frame
open Finset
variable {W R A : Type*} [Fintype W] [Fintype R] [Fintype A] [DecidableEq W] [DecidableEq A]
'''+frame+'end Frame\nnamespace Ratio\nopen Finset Frame\n'+kick+'''
variable [Fintype K] [DecidableEq K] {N H : Type*} [Fintype N] [DecidableEq N] [Fintype H] [DecidableEq H]
  [Fintype Mem] [DecidableEq Mem]
'''+beg+'\nend KickWorld\nend Ratio\n'
open('Dev.lean','w').write(dev+fall)
import sys
if len(sys.argv)>1:
    i=src.index('\n#print axioms'); body=src[:i]
    j=body.index('import Mathlib.Data.Fintype.BigOperators')
    body=body[:j]+'import Mathlib.Analysis.SpecialFunctions.Log.Base\nimport Mathlib.LinearAlgebra.Charpoly.Basic\n'+body[j:]
    open('Border.lean','w').write(body+'\n'+fall+open('Join.part').read())
