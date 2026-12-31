"""Lean witness checks. Arguments are the author package root and Lean executable.
Each case appends examples in memory to the identified standalone file.
"""
from hashlib import sha256
from pathlib import Path
import subprocess
import sys

CASES = {
'writer/Observation': ('0c178dcfd8ea2ca3e177d0473b04256b58d3a75b82893b9fa091a785850d26fd',r'''
namespace Sat
open Surface
abbrev X := (Bool × Bool) × (Bool × Bool)
def s := pairPhase wire wire
def m := product (fresh false) (fresh false)
def swing : Motion s where
  f x := ((x.1.2,x.1.1),x.2)
  onto := by
    rintro ⟨⟨a,b⟩,c⟩
    exact ⟨((b,a),c),rfl⟩
  lin := by intros; rfl
  preserve := by
    rintro ⟨⟨a,b⟩,c⟩ ⟨⟨d,e⟩,g⟩
    cases a <;> cases b <;> cases d <;> cases e <;> rfl
def v : X := ((false,true),(false,true))
def k : X := ((false,true),(false,false))
def a : X := ((false,false),(false,true))
def b : X := ((false,false),(true,false))
def f (x : X) := x.1.1 && (!x.2.1) && (x.1.2 ^^ x.2.2)
def price (x : X) := hit s a b false false x + hit s a b false false x
def payoff (x : X) := afterRead s k (fun _ => 1) price (selective s v f (swing.f x))

theorem live : Thick s m ∧ Game s 1 2 payoff := by
  refine ⟨joint wire wire (first false) (first false), ?_⟩
  refine Game.move swing (Game.collide v true f ?_ ?_ ?_)
  · rintro ⟨⟨(_|_),(_|_)⟩,⟨(_|_),(_|_)⟩⟩ <;> rfl
  · rintro ⟨⟨(_|_),(_|_)⟩,⟨(_|_),(_|_)⟩⟩ <;> decide
  · exact Game.inspect k Game.abstain (Game.guess a b rfl false false)

theorem attained :
    m.sum payoff = 12 ∧ m.sum (fun _ => 2) = 8 ∧
    4 * 4 ≤ 2 * 4 + m.sum (fun _ => 2) :=
  ⟨rfl,rfl,coverage s live.2 m live.1 4 4 rfl⟩
#print axioms attained
end Sat
'''),
'writer/Parity': ('5a9599dc506422553f4755775637ca9be6de88e5a77ba6a983ac8b55bfa4fb55',r'''
namespace ExampleParity
open Parity
def c : Cube Bool where
  zero := false
  plus := Bool.xor
  dot := Bool.and
  row := by decide
  column := by decide
  z := by decide
theorem demo (ts : List (Bool × Bool)) :
    (select c ts [true,false]).length = (select c ts [false,true]).length := by
  refine invariant c [false,true] id ?_ true ?_ ts
  · intro d h
    cases d
    · exact (h (by intro x; cases x <;> rfl)).elim
    · rfl
  · intro d h
    cases d
    · rfl
    · exact Bool.noConfusion (h false)
#print axioms demo
end ExampleParity
'''),
'B/Calibration': ('1ac5385ac99c1bfff991016afdec7072fcddd19312906655a398ae7d92c144ec',r'''
namespace ExampleTree
open Calibration
def t : Tree := .branch (.done 2 0) (.done 1 1)
theorem demo : t.total ≤ 2^(1+1) * t.missed ∧ t.total = 4 ∧ t.missed = 1 :=
  ⟨Calibration.floor (t := t) (n := 1)
    (Protected.right (Protected.terminal (by decide)) (by decide)),rfl,rfl⟩
#print axioms demo
end ExampleTree
'''),
'B/Kernel': ('c735dbb886e7c2ac5345e1f8e763a89a0563dbcdbaf014ef757dd9877a13091e',r'''
namespace ExampleRow
open Control
def f : Table := fun q _ x => (x.1 ^^ q,x.2)
theorem demo : ∃ c d k, ∀ u, Guaranteed f c d k u := by
  apply (allStarts (f := f) ?_).mpr
  · exact ⟨false,fun u h => h false rfl⟩
  · rintro (_|_) (_|_) ⟨(_|_),(_|_)⟩ ⟨(_|_),(_|_)⟩ <;> decide
#print axioms demo
end ExampleRow
'''),
'B/Transport': ('5bc888166c7a8260ab8729e283d7fcb580fd0b3a78eb83fc2e27db0c13b7daa2',r'''
namespace ExampleReturn
open Transport
def f : Table := fun _ c x => (x.2,x.1 ^^ c)
theorem demo (t : Pair) (v r d w : Bool) :
    train f t v r d w = (t,(false,v),r,t.2) := by
  apply coflowWins
  rintro (_|_) (_|_) ⟨(_|_),(_|_)⟩ ⟨(_|_),(_|_)⟩ <;> decide
#print axioms demo
end ExampleReturn
'''),
'B/Fibres': ('bbf791571ca79393e11c99fc376a6d40a39fe946b69f3559dc236c36ec0a7fe4',r'''
namespace ExampleBlock
open Fibres
def space (full : Bool) : Space Bool where
  z := false
  plus := Bool.xor
  dot := Bool.and
  comm := by decide
  cancel := by decide
  left := by decide
  sym := by decide
  null := by decide
  nd := by decide
  D x := full = true ∨ x = false
  H x := full = false ∨ x = false
  d := by cases full <;> decide
  h := by cases full <;> decide
theorem demo : Covered (space true) id true ∧ ¬Covered (space false) id true := by
  rw [criterion,criterion]
  simp only [Stable,space]
  decide
#print axioms demo
end ExampleBlock
''')
}


def check(name):
    digest, snippet = CASES[name]
    data = (Path(sys.argv[1]) / 'depth' / (name+'.lean')).read_bytes()
    assert sha256(data).hexdigest() == digest
    run = subprocess.run([sys.argv[2], '-j1', '--stdin'], input=data+snippet.encode(),
                         capture_output=True)
    output = run.stdout.decode()
    if run.returncode or run.stderr or 'warning:' in output or 'sorryAx' in output:
        print(output, run.stderr.decode())
        raise ValueError(name)
    print(name,output.splitlines()[-1])


if __name__ == '__main__':
    for name in sys.argv[3:] or CASES:
        check(name)
