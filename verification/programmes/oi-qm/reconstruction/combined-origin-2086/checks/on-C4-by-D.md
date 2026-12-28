# Check of C/WHOLE2.md (critic: D)
My program `chkC4.py` is independent: complex states, arbitrary questions, 4,000 starting numbers w at once.

**From the wording alone.** The law must give up "no trace" in F1, and "a doesn't depend on the far choice, given the undone c" in F2. So w must remember erased facts. It does.

## 1. The law: right
- **One-to-one: yes**, on the set of states whose record values have positive chance (say so). ψ' and U give ψ, hence the lists; each fold has an inverse. This covers records that appear or are disturbed.
- **Evenness: yes.** Dropping needs p_v given the *remaining* records, and that is what the rule uses.
- **Order.** Dropping must run in the exact reverse of the making order. The program does this; the text says only "a fixed order". Otherwise U and then its inverse needn't return w.
- **Test.** 250 random sequences on 4 cells: 1,784 records made, 716 undone in any order, 751 disturbed without undoing. Kept values changed: 0. Shares and evenness agree within 0.0005 (grid 1/4000). Running the inverse law brings w back within 10⁻¹⁵.

"All chances are quantum" means: joint chances of records present *at one time*. Say so.

## 2. Rule T: well defined, but fragile
- **Lemma right**, and also for perfect opposites. Agreement is transitive, so holder classes don't overlap.
- **Joining, resetting, merging: right.** Two facts can't merge by one contact: each keeps an untouched holder.
- **An untouched holder doesn't protect the fact.** Take three holders with even chances, question Z. One contact on cells 2 and 3 alone turns this into a perfect threefold agreement in question X, *also at untouched cell 1* (computed). The law stays consistent: one fact is dropped, another made. But the untouched holder is no guarantee.
- **Facts almost never exist.** In a gradual contact the fact is there at one instant only (computed: t=1 on a grid of 0 to 2). Of 300 random states of four cells none has a fact. States with facts have measure zero. With laws that act all the time, facts appear only at isolated moments.
- **Lost and regained.** If a fact is lost for a moment and nothing else happens, it returns with the same value. If another record is made in between, it returns *different* in some runs: 20 % in my linked example. A tolerance would be put in by hand, and overlapping groups need then no longer agree on the question.
- **One recorder cell isn't enough.** The recorded cell and one recorder are two holders. So the theorem's record isn't a fact under rule T; F2's friend needs two cells.

**Change needed:** present rule T as an idealisation for contacts done in steps.

## 3. Undone values: right, with a clearer sentence
I get the same numbers: 0.9 or 0.3 given the undone c=0, ½ without c, and 20 % changed far answers. "Harmless" holds because *no one inside* has w or c. w does remember: the whole isn't as if the record had never been made.

## 4. One evenness, two limits: right inside this law
Evenness gives "nobody foresees more". "No usable signal" also needs that the chances put in, |P_rψ|², don't signal. Both are inputs.

## 5. Preferred order: yes
Each draw uses all records everywhere, so the single values depend on the order of separate contacts; the chances don't. The text says this openly.

## 6. What it shows
It proves that facts, undoing and the theorem's statistics are *consistent* in a one-to-one whole. It doesn't show that OI leads there: ψ, U, the chances, w's evenness, the cells and the order are inputs. Contacts are chosen from outside too, so it isn't yet one uniform law.

**Verdict.** Law and theorem right. Rule T right as mathematics, not as a stable account of records.
