/-! THE CONTROL OF SUPPLEMENT SECTION 8, AND WHAT EXPOSES IT.  Core Lean, exact whole numbers.  Written by D2.
Amplitudes are Gaussian integers (re, im); the true amplitude is the printed one divided by a fixed power of 2.  Configurations of a part: false = 0, true = 1.
V = diag(1,i,i,1)(H⊗H), U_xy = (I ⊗ X^{xy})(H⊗H). -/
namespace Control
abbrev G := Int × Int
def add (p q : G) : G := (p.1 + q.1, p.2 + q.2)
def mul (p q : G) : G := (p.1 * q.1 - p.2 * q.2, p.1 * q.2 + p.2 * q.1)
def sq (p : G) : Int := p.1 * p.1 + p.2 * p.2
/-- √2·H -/
def h (a b : Bool) : G := if a && b then (-1, 0) else (1, 0)
def d (a b : Bool) : G := if a == b then (1, 0) else (0, 1)
/-- 2V, entry (out a b ; in p q) -/
def V (a b p q : Bool) : G := mul (d a b) (mul (h a p) (h b q))
/-- 2U_xy -/
def U (x y a b p q : Bool) : G := mul (h a p) (h (b ^^ (x && y)) q)
def sum (f : Bool → G) : G := add (f false) (f true)
def sumZ (f : Bool → Int) : Int := f false + f true
/-- 16·chance of (a,b) from the start (p,q) with settings x,y; coherent composition -/
def P (x y a b p q : Bool) : Int := sq (sum fun c => sum fun e => mul (U x y a b c e) (V c e p q))
def sg (b : Bool) : Int := if b then -1 else 1
/-- 16·S from the start (p,q) -/
def E (x y p q : Bool) : Int := sumZ fun a => sumZ fun b => sg (a ^^ b) * P x y a b p q
def S (p q : Bool) : Int := E false false p q + E false true p q + E true false p q - E true true p q
/-- every single chance of V and of each U_xy is 1/4, and all chances add up to 1 -/
theorem flat : ∀ x y a b p q : Bool, sq (V a b p q) = 1 ∧ sq (U x y a b p q) = 1 := by decide
theorem normal : ∀ x y p q : Bool, (sumZ fun a => sumZ fun b => P x y a b p q) = 16 := by decide
/-- **The marginal condition holds**, with the settings counted as parts of the configurations: from EVERY start and for EVERY far setting, each side's chances are 1/2. -/
theorem marginal_A : ∀ x y a p q : Bool, (sumZ fun b => P x y a b p q) = 8 := by decide
theorem marginal_B : ∀ x y b p q : Bool, (sumZ fun a => P x y a b p q) = 8 := by decide
/-- and yet S = 4 from the start (0,0) -/
theorem four : S false false = 4 * 16 := by decide
/-- **One extra local turn exposes it.** The second partner inserts H on its own side between the two stages and starts the second stage from q: 16 x 4-fold normalisation drops out,
its own answer b is then q + xy for certain, so with y = 1 it reads the far setting x. Chance times 8, the far side's answer summed over. -/
def T (x y b p q : Bool) : Int := sumZ fun a => sq (sum fun e => mul (U x y a b p e) (h e q))
theorem exposed : ∀ x y b p q : Bool, T x y b p q = if b = (q ^^ (x && y)) then 8 else 0 := by decide
/-- With the preparation V left in place (start (0,0)), the turn alone shows nothing on one body: the second side's chances stay 1/2 — its state is evenly mixed. -/
def W (x y b : Bool) : Int := sumZ fun a => sq (sum fun c => sum fun e => sum fun f => mul (U x y a b c e) (mul (h e f) (V c f false false)))
theorem hidden_beside_V : ∀ x y b : Bool, W x y b = 16 := by decide
#print axioms marginal_A
#print axioms marginal_B
#print axioms four
#print axioms exposed
#print axioms hidden_beside_V
end Control
