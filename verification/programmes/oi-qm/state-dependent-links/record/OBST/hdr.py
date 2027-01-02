src=open('../OLD/2115-HiddenCost.lean').read()
a=src.index('/-- `μ` is a distribution'); b=src.index('/-- the better of the two directions')
imp=src[:src.index('/-!')]
core=src[a:b].rstrip()+"\nend Bell\n"
core=core.replace("/-! ## 1. Knowledge against signals -/\n","")
open('NotesAndLinks.lean','w').write(imp+"import Mathlib.Data.ZMod.Defs\nimport Mathlib.GroupTheory.OrderOfElement\n"+'''
/-! # Notes about linked pairs, kept runs, and laws of second order
Definitions up to `linked_share` are copied from the file HiddenCost of #2115. -/
namespace NotesAndLinks
open Finset

'''+core+open('body.txt').read())
