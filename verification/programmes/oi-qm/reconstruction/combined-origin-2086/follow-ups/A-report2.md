# A5 with numbers: how much one cell can say
Paper proofs, unread by others; `check2.py` exact unless marked numeric. Frame, LT, cell=ball with m numbers, and (H): half turns are laws of one cell. For the bound, half turns about m perpendicular axes suffice.

**Short answer.** With the second cell's own state fixed, a pair of ball cells can hold at most 2 fully readable messages for even m, 2(m−1)/(m−2) for odd m. Only m=3 allows four.  Three preparations and one joint readout already exclude every m≠3, given LT and H.

## B1. The bound
Let λ(m)=2 for even m, λ(m)=2(m−1)/(m−2) for odd m≥3: λ(3)=4, λ(5)=8/3, λ(7)=12/5, falling to 2.

**Theorem.** Pair states z₁,…,z_k have the same second-cell state q. A joint readout has answers E₁,…,E_k. Then **ΣEⱼ(zⱼ)≤λ(m)**. If the second-cell states lie within ρ of a common point, the bound is λ(m)(1+ρ).

**Proof.** Let c be the cell's centre, H_i the half turn about axis i, all on cell 1.
- *Even m:* H₁…H_m=−1, so ½z+½(−1⊗1)z=c⊗q by LT.
- *Odd m:* on each axis (m−2)+1−(m−1)=0. So [(m−2)z+Σ(H_i⊗1)z]/(2m−2)=c⊗q.

All terms are states and Eⱼ≥0 on them, so Eⱼ(zⱼ)≤λEⱼ(c⊗q). Sum over j: at most λ. If q varies, Eⱼ(c⊗y)=κⱼ(1+vⱼ·y), Σκⱼ=1, Σκⱼvⱼ=0, |vⱼ|≤1; this gives 1+ρ. ∎

**Best possible for pairs.** Even m: two perfectly readable messages. Odd m: states 1+Oⱼ, answers ¼(1+Oⱼ/(m−2)), with four diagonal turns Oⱼ (signs ±1, determinant 1, ΣOⱼ=0). They are positive on products and all turned states, as a turn has trace ≥2−m. The sum is λ(m). Larger groups weren't checked.

**LT is needed.** Real quantum bits (m=2) hold four messages perfectly: averaging leaves the hidden number.

## B2. A contact with a record
Inputs: n or n′ beside r or r′ (n⊥a). Three requirements:
1. *Record:* after g, the answers to a (cell) and b (recorder) agree for r, disagree for r′; chance of failing ≤w for each input.
2. *Chances kept:* a has chance (1±p)/2 after g.
3. *Recovery:* after g and h, reading n on the cell and r on the recorder returns the input; mean chance of failing: e.

**Lemma.** The recorder's own state has length ρ≤√(4w(1−w)+p²).
Proof. Given the answers to a (chances P₁,P₂), the recorder has states s₁,s₂. Then |P₁s₁+P₂s₂|²+|P₁s₁−P₂s₂|²≤2P₁²+2P₂²=1+p², and the second vector has b-part ±(1−2w) or more. ∎

**Theorem.** 1−e≤(λ(m)/4)(1+√(4w(1−w)+p²)).

If a's chance is kept exactly and w,e≤ε, then ε≥η(m):

|m|η(m)|
|---|---|
|2 and all even|(2−√2)/4=0.1464|
|5|(11−4√6)/25=0.0480|
|7, 9, 11|0.078, 0.094, 0.104 (numeric)|

So **0.048 serves for every m≠3.** Quantum bits reach 0. If a's chance may also be off by ε (p≤2ε), then η(m)=((√(λ²−4λ+16)−λ)/4)²: 1−√3/2=0.134 for even m, 0.046 for m=5.
If the record is tested only on inputs a, a′, use w≤2ε.

**What is reached.** For *every* m≥2, 0.1464 is reached in world B^m: g reads n and r and prepares a real quantum pair with amplitudes √((1−ε)/2) on 00, 11 and √(ε/2) on 01, 10 (or its mirror form); h reads n and w and prepares afresh. So the even bound is **exact for these readings**. For m=5 the truth lies between 0.048 and 0.1464.
**Caution:** this g depends on n. Demanding all x may raise the bound.

## B3. The test
Prepare a linked pair. Do one of k things **to cell 1 only**. Bring the cells together; one joint readout must name the choice. (Without influence between cells, cell 2 then has the same state every time; check it.)

|k|Mean success excluding every m≠3|Excluding even m only|Ideal quantum bits|Same with a share V of the ideal pair, rest noise|
|---|---|---|---|---|
|3|**above 8/9**|above 2/3|1|(1+2V)/3 (fourth answer: name one choice): needs V>5/6|
|4|**above 2/3**|above 1/2|1|(1+3V)/4: needs V>5/9|

V=0.95 gives 0.967 (k=3), 0.9625 (k=4). Two choices can't decide: every m scores 1. So three is the least.

If cell 2's state may vary by ρ, multiply thresholds by 1+ρ.
**What a pass says:** m=3, or LT fails, or H fails, or the carrier isn't one ball cell. Real quantum bits score 1, so m must also be measured (three balanced questions). A pass plus R5 doesn't prove LT. The readout itself needn't be trusted; that only cell 1 was touched must be.

## B4. A5 without H
- *m=2 is still excluded.* Reading a random axis and preparing the opposite gives x→−x/m. Hence, without H, ΣEⱼ(zⱼ)≤m+1: at most 3 for m=2, but A5 needs 4.
- *m=3: H follows* if (S) holds for every sharp question. Put the recorder in f⊥b, read f, use the pulled-back questions: these are laws of the cell with constant chance. Their average, with one sign reversed, is x₀a−(2/(m−1))x⊥. For m=3 this is the half turn.
- *m≥4: open.* The same average over all axes gives only −x/m, so again m+1. No proof, no counterworld.

## Strongest objections
LT carries the result. Four messages in quantum bits is the known dense coding; the coordinator reports the bound m+1 (no half turns) as published; λ(m) uses half turns.
