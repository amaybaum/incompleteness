import Tree
/-! Primitive changes of variables and the extension over all previous outputs.
The retained output is placed first, before the two readings in T. -/
open Lean.Grind Std Join T9
namespace T9Node

abbrev two := Layout.fork .single .single
abbrev three := Layout.fork .single two

def one : Split .single (.fork .single .empty) where
  width := rfl
  g x := (x,())
  h x := (x,())
  gi x := x.1
  hi x := x.1
  gl _ := rfl
  hl _ := rfl
  gr _ := rfl
  hr _ := rfl
  dual x y := by simp only [dot]; grind

def D : Split two two where
  width := rfl
  g x := (x.1-x.2, 0-x.1-x.2)
  h x := (x.2-x.1, x.1+x.2)
  gi x := (x.2-x.1, x.2+x.1)
  hi x := (x.1-x.2, 0-x.1-x.2)
  gl x := by apply Prod.ext <;> grind
  hl x := by apply Prod.ext <;> grind
  gr x := by apply Prod.ext <;> grind
  hr x := by apply Prod.ext <;> grind
  dual x y := dualD x.1 x.2 y.1 y.2

def T : Split three three where
  width := rfl
  g x := (x.1-x.2.1,x.1+x.2.1+x.2.2,x.2.2)
  h x := (x.2.1-x.1,0-x.1-x.2.1,x.1+x.2.1+x.2.2)
  gi x := (x.2.2-x.1-x.2.1,x.1-x.2.1+x.2.2,x.2.2)
  hi x := (x.1+x.2.1,x.2.1-x.1,x.2.1+x.2.2)
  gl x := by apply Prod.ext <;> first | apply Prod.ext <;> grind | grind
  hl x := by apply Prod.ext <;> first | apply Prod.ext <;> grind | grind
  gr x := by apply Prod.ext <;> first | apply Prod.ext <;> grind | grind
  hr x := by apply Prod.ext <;> first | apply Prod.ext <;> grind | grind
  dual x y := dualT x.1 x.2.1 x.2.2 y.1 y.2.1 y.2.2

def X : Split two two where
  width := rfl
  g x := (x.1,x.2-x.1)
  h x := (x.1+x.2,x.2)
  gi x := (x.1,x.1+x.2)
  hi x := (x.1-x.2,x.2)
  gl x := by apply Prod.ext <;> grind
  hl x := by apply Prod.ext <;> grind
  gr x := by apply Prod.ext <;> grind
  hr x := by apply Prod.ext <;> grind
  dual x y := by simp only [dot]; grind

def Y : Split two two where
  width := rfl
  g := X.h
  h := X.g
  gi := X.hi
  hi := X.gi
  gl := X.hl
  hl := X.gl
  gr := X.hr
  hr := X.gr
  dual x y := by rw [dot_swap, X.dual, dot_swap]

def cmp : Split two two where
  width := rfl
  g x := (x.2-x.1,x.1)
  h x := (x.2,x.1+x.2)
  gi x := (x.2,x.1+x.2)
  hi x := (x.2-x.1,x.1)
  gl x := by apply Prod.ext <;> grind
  hl x := by apply Prod.ext <;> grind
  gr x := by apply Prod.ext <;> grind
  hr x := by apply Prod.ext <;> grind
  dual x y := by simp only [dot]; grind

def follow {a b c} (p : Split a b) (q : Split b c) : Split a c where
  width := p.width.trans q.width
  g x := q.g (p.g x)
  h x := q.h (p.h x)
  gi x := p.gi (q.gi x)
  hi x := p.hi (q.hi x)
  gl x := by rw [q.gl,p.gl]
  hl x := by rw [q.hl,p.hl]
  gr x := by rw [p.gr,q.gr]
  hr x := by rw [p.hr,q.hr]
  dual x y := by rw [q.dual,p.dual]

/-- Leave the left and right tails unchanged, including all earlier readings. -/
def extend (a b : Layout) (p : Split two two) :
    Split (.fork (.fork .single a) (.fork .single b))
          (.fork .single (.fork .single (.fork a b))) where
  width := by simp only [Layout.width]; omega
  g x := let r := p.g (x.1.1,x.2.1); (r.1,r.2,x.1.2,x.2.2)
  h x := let r := p.h (x.1.1,x.2.1); (r.1,r.2,x.1.2,x.2.2)
  gi x := let r := p.gi (x.1,x.2.1); ((r.1,x.2.2.1),(r.2,x.2.2.2))
  hi x := let r := p.hi (x.1,x.2.1); ((r.1,x.2.2.1),(r.2,x.2.2.2))
  gl x := by simp only [p.gl]
  hl x := by simp only [p.hl]
  gr x := by simp only [p.gr]
  hr x := by simp only [p.hr]
  dual x y := by
    have h := p.dual (x.1.1,x.2.1) (y.1.1,y.2.1)
    simp only [two,dot] at h ⊢
    grind

end T9Node
