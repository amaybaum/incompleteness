import Capacity
/-! OB: the hypotheses can be met together.  Two finite worlds with 60 preparations of two carriers (pure preparations: two compatible answers known):
`pauli` (product rule of the Pauli matrices) has capacity 4 for tests of every length AND a half-step; `toy` has capacity 4 and the silent mirror.
Tables made by gen.py; everything used about them is decided by the kernel. -/
namespace OB
open HD
structure Tab where (C N F H : Nat)
/-- twice the chance of answer a -/
def Tab.c (T : Tab) (s q a : Nat) : Nat := (T.C >>> (2 * ((s * 16 + q) * 2 + a))) % 4
def Tab.n (T : Tab) (s q a : Nat) : Nat := (T.N >>> (6 * ((s * 16 + q) * 2 + a))) % 64
/-- four times the overlap -/
def Tab.f (T : Tab) (s t : Nat) : Nat := (T.F >>> (3 * (60 * s + t))) % 8
def Tab.h (T : Tab) (s : Nat) : Nat := (T.H >>> (6 * s)) % 64
def omN (p q : Nat) : Bool := om2 (Fin.ofNat 4 (p / 4), Fin.ofNat 4 (p % 4)) (Fin.ofNat 4 (q / 4), Fin.ofNat 4 (q % 4))
def al (n : Nat) (f : Nat → Bool) : Bool := (List.range n).all f
theorem al_spec {n f} (h : al n f = true) : ∀ i < n, f i = true := fun i hi => List.all_eq_true.mp h i (List.mem_range.mpr hi)
def Tab.g1 (T : Tab) : Bool := al 60 fun s => al 16 fun q => (T.c s q 0 + T.c s q 1 == 2) && al 2 fun a => decide (T.n s q a < 60) && (T.c s q a == 0 || T.c (T.n s q a) q (1 - a) == 0)
def Tab.g2 (T : Tab) : Bool := al 60 fun s => al 16 fun p => al 2 fun a => T.c s p a == 0 || al 16 fun q => al 2 fun b =>
  if omN p q then T.c (T.n s p a) q b != 0 else T.c (T.n s p a) q b == 0 || (T.c s q b != 0 && T.c (T.n s q b) p a != 0 && T.n (T.n s p a) q b == T.n (T.n s q b) p a)
def Tab.w (T : Tab) (s t q a : Nat) : Nat := if T.c s q a = 0 then 0 else T.c t q a * T.f (T.n s q a) (T.n t q a)
def Tab.g3 (T : Tab) : Bool := al 60 fun s => al 60 fun t => al 16 fun q => decide (2 * T.f s t ≤ T.w s t q 0 + T.w s t q 1)
def Tab.g4 (T : Tab) : Bool := al 60 fun s => ((List.range 60).map (T.f s)).sum == 60 && al 60 fun t => decide (T.f s t ≤ 4)
def Tab.g5 (T : Tab) (sX sZ : Bool) : Bool := al 60 fun s => decide (T.h s < 60) && (al 2 fun a =>
    (T.c s 4 (1 - a) != 0 || T.c (T.h s) 8 (if sX then a else 1 - a) == 0) && (T.c s 8 (1 - a) != 0 || T.c (T.h s) 4 (if sZ then a else 1 - a) == 0) &&
    (T.c s 12 (1 - a) != 0 || T.c (T.h s) 12 (1 - a) == 0)) &&
  al 4 fun q => al 2 fun b => T.c (T.h s) q b == 0 || q == 0 || (T.c s q b != 0 && T.n (T.h s) q b == T.h (T.n s q b))
def pauli : Tab := ⟨0x552558558555555255855255855555525855558585555552525555258555555255855855255555525525525525555552525555852555555258555525255555525585855558555552552525555855555225555585585555528555552558555552552585555255555255852555525555528555558552555552255555255255555252558555558555525855255555855552855558555585555225555255558555525855855555255552525525555525555225555855552555528555525555255552255855555555855285525555555585525555255855558552555585525555855255555555255885525555555585528552855855555555255225525555555525525555855855552552555525525555255255555555855825525555555525522552525855555555585258525555555558525555525855555852555558525555585255555555525858525555555558525852585855555555525252525555555552525555585855555252555552525555525255555555585852525555555552525252552855555555558255825555555555825555552855555582555555825555558255555555552855825555555555825582558855555555552255225555555555225555558855555522555555225555552255555555558855225555555555225522, 0xa65e78efb2c4bf2efbe783d4efbcafa6565e79950f2c4efb928e78eba14aceeebae7854eebaceea2465e79954e285ebab71e79ebb4569eaefae790c8e79c6daa765e799591203e79c2ce38ebb5d0ae6efae38242e38c2cae665e7995d0242e38a65d35df714aceedf7d743d4df7ceea657d87d850f285df7928d35db62c4bf2db6d7454edb6cafa247d87d854e2c4db6b71d75df65d0ae6df6d750c8d75c6dae67d87d85d0203d75c2cd34df64569eadf6d34242d34c2caa77d87d8591242d34c319ebcf314acf3dfac706e0eb7cf3ae735281b48d285cf3c31aa6cb22c4cb2ef6c7085aef6cb2aa635285a48d2c4cb2c71e75cf28dccf2968c710c8e75c71a253528dc48d203c71c30d38cf2762cf2a64c30242e34c30a6435289d48d242c30b6c9ebbef2c4befef6b6c6e0ef6befae74cc81b4cc2c4befb6caa6bae14abaedfab6c85aeb7baeaa64cc85a4cc285baeb6de75baf762beea64b6d0c8e75b6da644cc89d4cc203b6db2cd38baf8dcbee968b2c242e34b2ca254cc8dc4cc242b2ca68aebcef5d0aeba68d786e0e35cefaeb04681b5d0181aeba68aaabb2456aaaa68e7485ae74caeaaa04685a591181aaaa69aabdfb762aeaa69b703d4ef7c2da6904689d50f181a69a28aabeb68dcaeaa28c6c54eeb6c6ca280468dc54e181a289259e7cef4569e7964e746e0e74cef9e71c081b5911c09e79259a6bb25d09a6964d7885ae35cae9a61c085a5d01c09a69659e6dfb8dc9e6965c6c3d4ef7c6c9651c08dc50f1c09659249e6eb67629e6924b7054eeb6c2d9241c089d54e1c09248e345714b8e3821968c6c86079fc6ca257de8e35d12c58e38a25902848a2821a64b7086079fc2da647de8a25902848a28a3aa6bb28e28613d50c986179fcaeaa67de86154f2438618a39ebcef8e282050e20282079fcefae77de82050e2028208a3d35df68e2821df6d748607df3530477df7df4cd1c17df8a3e78ebb8e2821efae7886079e48c18079e79e48c18079e75d45714b75d6daa64b706da658c2da6465875d5d12c575d71c59028471c6da968c6c6da658c6ca2565871c59028471c75c9ebcef75c6db3d50c96db658cefae76586db54f2436db75caa6bb275c69a50e20269a658caeaa665869a50e20269a75ce78ebb75c6daefae786da6593530476596594cd1c165975cd35df675c6dadf6d746da61848c18061861848c1806187635d714b5d7ae6515d78554e35493ae64d28dd5d72c55d789c5962845969ea515e74554e74493aa74d289c596284596928597eb65d66e15550c9555eb6493a244d285b555243555a65597dfb5d681a514202514ef7493a654d281a514202514b6c597baf5d6bee515b6c55465f4d30474d37d94d31c14d3c31597cf25d6cf2515c7055479849218049279849218049276345114b4519ea3cee743cee7434caa734c8dd4512c545189c410284410ae63ced783cee3534cae634c89c410284410a65450dfb4506e13cf0c93cfef734ca6534c85b3cf2433cf928450eb645081a38e20238eeb634ca2434c81a38e20238ec31450cf2450cf23cec703ce65f34d04734d7d934d1c134db6c450baf450bee3ceb6c3ce79830c18030c79830c18030c7634572cb2cbbf2ef6209248ef6caf1871c68dd5d12cb2cb89c59028a28aceedfa209248eb7cee1871c689c59028a28ac2cd3828b2ca6e13d5249249e34c2c1871c685b54f249249b71e7528b2ca81a50e208208e75c6d1871c681a50e2082089259e628b2ca9e696420924865f3531c71c77d94cd1c71c7a68aab28b2caaeaa6820924879848c18618679848c186186763457145145ceedfa0c20c2eb7cee0400408dd5d114514589c590104104bf2ef60c20c2ef6caf04004089c590104104b71e751441446e13d50c30c3e75c6d04004085b54f0c30c3c2cd3814414481a50e082082e34c2c04004081a50e082082a68aab144144aeaa680c20c265f3530410417d94cd0410419259e61441449e69640c20c279848c00000079848c000000, 0x8120000894092502502490892502422494094092422491120004090892422422490892502502490890892502494a00002502500894092490892500892502492422494094840002422424090892490892504092422492502490890008124090892502502494092422422494090892502490001120894092422422494092422502490894092422490004a02502504090892494092424092422492422494090004842422420894092494092420892502492502490890894098120004094092422494092490892500892502494090891120000890892502490892490892504092422492502504a00002422504092422492490892502422494092422424840002502420892502492490892502502490894090890008124094092422494092494092424092422490894090001120890892502490892494092420892502492502500004a02502420892502492494092422422494092422420004842422504092422492494092422502490892422504094098120002422494094092422492490892502502420890891120002502490890892502492490892504094092422504a00000892502492422494092490892500890892502424840004092422492502490892490892502502424094090008122422494090892502492494092422422500890890001122502490894092422492494092424094092502420004a04092422492422494092494092420890892422500004840892502492502490892494092422492492502422422508124800004092502494092502492492492422502502421124800000892422490892422492492490890890890894a04800002502494092502494092492494094094094094844800002422490892422490890004922492492492494928000002494092502494092504920002492492492494921000002490892422490892422492492422502502420000204924092502494092502492492492502422422500000044920892422490892422492492494094094094090000128122502494092502494092492490890890890890000121122422490892422490894920002492492492490000124a02494092502494092500004922492492492490000124842490892422490892422422502492494090894092502498124800004092502492502422492490894090892422491124800000892422490890892492492422422502494094a04800002502494094094092492492502502422490894844800002422490892492490004922492492494092504928000002494092502492494920002492492490892424921000002490892422502422492490894094092502490000204924092502492422502492494090890892422490000044920892422494094092492492502502502494090000128122502494090890892492492422422422490890000121122422490892492494920002492492494092500000124a02494092502492490004922492492490892420000124842490892424090890894092492494092502494092502498124800000894094090892492490892422490892422491124800002422422422422492492502494092502494094a04800002502502502502492492422490892422490894844800002492492492490004922494092502494092504928000002492492492494920002490892422490892424921000000894094090892492494092502494092502490000204924090890894092492490892422490892422490000044922502502502502492492502494092502494090000128122422422422422492492422490892422490890000121122492492492494920002494092502494092500000124a0249249249249000492249089242249089242000012484, 0xbf39ebbb29aadfb969dba928d79b71d38b308e279f86075c6196da5d649355445030d3ce2ca1872481440010c2⟩
def toy : Tab := ⟨0x552558558555555255855255855555525255558585555552585555258555555255855855255555525525525525555552585555852555555252555525255555525525855558555552558525555855555225555585585555528555552558555552558585555255555255252555525555528555558552555552255555255255555252558555558555525855255555855552255558555585555285555255558555525855855555255552525525555525555285555855552555522555525555255552255855555555855285525555555585525555255855558552555585525555855255555555255885525555555585528552855855555555255225525555555525525555855855552552555525525555255255555555855825525555555525522552525855555555585258525555555558525555525855555852555558525555585255555555525858525555555558525852585855555555525252525555555552525555585855555252555552525555525255555555585852525555555552525252552855555555558255825555555555825555552855555582555555825555558255555555552855825555555555825582558855555555552255225555555555225555558855555522555555225555552255555555558855225555555555225522, 0x969e39efb2c4ceeefbe783d4efbceea6565e79950f2c4efba24e39eba14abf2ebae7854eebacafa2465e79954e285ebab71e79ebb5d0ae6efae790c8e79c6dae665e7995d0203e79c2ce38ebb4569eaefae38242e38c2caa765e799591242e38969d74df714abf2df7d743d4df7cafa657d87d850f285df7a24d74db62c4ceedb6d7454edb6ceea247d87d854e2c4db6b71d75df64569eadf6d750c8d75c6daa77d87d8591203d75c2cd34df65d0ae6df6d34242d34c2cae67d87d85d0242d34c319ebcf32c4cf3ef6c706e0ef6cf3ae735281b48d2c4cf3c31aa6cb214acb2dfac7085aeb7cb2aa635285a48d285cb2c71d79cb38dccf2a64c710c8e75c71a643528dc48d203c71c30e34cb3762cf2968c30242e34c30a2535289d48d242c30b6c9ebbef14abefdfab6c6e0eb7befae74cc81b4cc285befb6caa6bae2c4baeef6b6c85aef6baeaa64cc85a4cc2c4baeb6dd79bee762bee968b6d0c8e75b6da254cc89d4cc203b6db2ce34bee8dcbeea64b2c242e34b2ca644cc8dc4cc242b2ca29aebbf35d0aeba68e746e0e74cefaeb04681b5d0181aeba29aaacae456aaaa68d7885ae35caeaaa04685a591181aaaa69aabdfb8dcaeaa69c6c3d4ef7c6ca690468dc50f181a69a28aabeb6762aeaa28b7054eeb6c2da2804689d54e181a289649e7bf34569e7964d786e0e35cef9e71c081b5911c09e79649a6cae5d09a6964e7485ae74cae9a61c085a5d01c09a69659e6dfb7629e6965b703d4ef7c2d9651c089d50f1c09659249e6eb68dc9e6924c6c54eeb6c6c9241c08dc54e1c09248e345714b8e3821a64c6c86079fc6ca647de8e35d12c58e38a25902848a2821968b7086079fc2da257de8a25902848a28a3aa6cae8e28613d50c986179fcaeaa67de86154f2438618a39ebbf38e282050e20282079fcefae77de82050e2028208a3d74df68e2821df6d748607df3530477df7df4cd1c17df8a3e39ebb8e2821efae7886079e48c18079e79e48c18079e75d45714b75d6da968b706da658c2da2565875d5d12c575d71c59028471c6daa64c6c6da658c6ca6465871c59028471c75c9ebbf375c6db3d50c96db658cefae76586db54f2436db75caa6cae75c69a50e20269a658caeaa665869a50e20269a75ce39ebb75c6daefae786da6593530476596594cd1c165975cd74df675c6dadf6d746da61848c18061861848c1806187635d714b5d7ae6515e74554e74493ae64d28dd5d72c55d789c5962845969ea515d78554e35493aa74d289c596284596a24597eb65d66e15550c9555eb6493a244d285b555243555969597dfb5d681a514202514ef7493a654d281a514202514b6c597bee5d6bee515b6c55465f4d30474d37d94d31c14d3c31597cb35d6cf2515c7055479849218049279849218049276345114b4519ea3ced783cee3534caa734c8dd4512c545189c410284410ae63cee743cee7434cae634c89c410284410969450dfb4506e13cf0c93cfef734ca6534c85b3cf2433cfa24450eb645081a38e20238eeb634ca2434c81a38e20238ec31450cb3450cf23cec703ce65f34d04734d7d934d1c134db6c450bee450bee3ceb6c3ce79830c18030c79830c18030c7634572cb2cbceeef6209248ef6cee1871c68dd5d12cb2cb89c59028a28abf2dfa209248eb7caf1871c689c59028a28ac2ce3428b2ca6e13d5249249e34c2c1871c685b54f249249b71d7928b2ca81a50e208208e75c6d1871c681a50e2082089649e628b2ca9e696420924865f3531c71c77d94cd1c71c7a29aab28b2caaeaa6820924879848c18618679848c186186763457145145bf2dfa0c20c2eb7caf0400408dd5d114514589c590104104ceeef60c20c2ef6cee04004089c590104104b71d791441446e13d50c30c3e75c6d04004085b54f0c30c3c2ce3414414481a50e082082e34c2c04004081a50e082082a29aab144144aeaa680c20c265f3530410417d94cd0410419649e61441449e69640c20c279848c00000079848c000000, 0x8120004090892502502490892502422494094092422491120000894092422422490892502502490890892502494a00002502504090892490892504092422492422494094840002422420894092490892500892502492502490890008120894092502502494092422422494090892502490001124090892422422494092422502490894092422490004a02502500894092494092420892502492422494090004842422424090892494092424092422492502490894090898120004094092422494092490892504092422490894091120000890892502490892490892500892502492502504a00002502424092422492490892502422494092422424840002422500892502492490892502502490890894090008124094092422494092494092420892502494090890001120890892502490892494092424092422492502500004a02422500892502492494092422422494092422420004842502424092422492494092422502490892502424094098120002422494094092422492490892502422500890891120002502490890892502492490892504094092502424a00004092422492422494092490892500890892422504840000892502492502490892490892502422504094090008122422494090892502492494092422502420890890001122502490894092422492494092424094092422500004a00892502492422494092494092420890892502420004844092422492502490892494092422492492502422502428124800004092502494092502492492492422502422501124800000892422490892422492492490890890890894a04800002502494092502494092492494094094094094844800002422490892422490890004922492492492494928000002494092502494092504920002492492492494921000002490892422490892422492492422502422500000204924092502494092502492492492502422502420000044920892422490892422492492494094094094090000128122502494092502494092492490890890890890000121122422490892422490894920002492492492490000124a02494092502494092500004922492492492490000124842490892422490892422502422492494090894092502498124800004092502492422502492490894090892422491124800000892422490890892492492422422502494094a04800002502494094094092492492502502422490894844800002422490892492490004922492492494092504928000002494092502492494920002492492490892424921000002490892422422502492490894094092502490000204924092502492502422492494090890892422490000044920892422494094092492492502502502494090000128122502494090890892492492422422422490890000121122422490892492494920002492492494092500000124a02494092502492490004922492492490892420000124842490892424090894090892492494092502494092502498124800000894090894092492490892422490892422491124800002422422422422492492502494092502494094a04800002502502502502492492422490892422490894844800002492492492490004922494092502494092504928000002492492492494920002490892422490892424921000000894090894092492494092502494092502490000204924090894090892492490892422490892422490000044922502502502502492492502494092502494090000128122422422422422492492422490892422490890000121122492492492494920002494092502494092500000124a0249249249249000492249089242249089242000012484, 0xcefae7caeaa6ef7a65eb6a24e75c6de34c2c8e27de86075c6586da5d64d255445034c3ce2ca1c62481440400c2⟩

theorem pauli_ok : (pauli.g1 && pauli.g2 && pauli.g3 && pauli.g4 && pauli.g5 false true) = true := by decide +kernel
theorem toy_ok : (toy.g1 && toy.g2 && toy.g3 && toy.g4 && toy.g5 false false) = true := by decide +kernel
def b2 (a : Bool) : Nat := if a then 1 else 0
def ix (q : Fin 4 × Fin 4) : Nat := 4 * q.1.val + q.2.val
theorem ix_lt (q) : ix q < 16 := by unfold ix; omega
theorem b2_lt (a) : b2 a < 2 := by cases a <;> decide
theorem om_ix : ∀ p q, omN (ix p) (ix q) = om2 p q := by decide +kernel
variable (T : Tab) (h1 : T.g1 = true) (h2 : T.g2 = true)
include h1 in
theorem g1s (s : Fin 60) (q : Fin 4 × Fin 4) : T.c s (ix q) 0 + T.c s (ix q) 1 = 2 ∧ ∀ a, T.n s (ix q) (b2 a) < 60 ∧ (T.c s (ix q) (b2 a) = 0 ∨ T.c (T.n s (ix q) (b2 a)) (ix q) (1 - b2 a) = 0) := by
  have h := al_spec (al_spec h1 s s.2) _ (ix_lt q)
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  refine ⟨h.1, fun a => ?_⟩
  have := al_spec h.2 _ (b2_lt a)
  simpa only [Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, beq_iff_eq] using this
def nx (s : Fin 60) (q : Fin 4 × Fin 4) (a : Bool) : Fin 60 := ⟨T.n s (ix q) (b2 a), ((g1s T h1 s q).2 a).1⟩
include h2 in
theorem g2s (s : Fin 60) (p q : Fin 4 × Fin 4) (a b : Bool) (h : T.c s (ix p) (b2 a) ≠ 0) :
    if om2 p q then T.c (nx T h1 s p a) (ix q) (b2 b) ≠ 0 else T.c (nx T h1 s p a) (ix q) (b2 b) = 0 ∨
      (T.c s (ix q) (b2 b) ≠ 0 ∧ T.c (nx T h1 s q b) (ix p) (b2 a) ≠ 0 ∧ nx T h1 (nx T h1 s p a) q b = nx T h1 (nx T h1 s q b) p a) := by
  have k := al_spec (al_spec (al_spec h2 s s.2) _ (ix_lt p)) _ (b2_lt a)
  simp only [Bool.or_eq_true, beq_iff_eq, h, false_or] at k
  have k := al_spec (al_spec k _ (ix_lt q)) _ (b2_lt b)
  rw [om_ix] at k
  cases o : om2 p q <;> simp only [o, if_true, if_false, Bool.false_eq_true, bne_iff_ne, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at k ⊢
  · rcases k with k | ⟨⟨k1, k2⟩, k3⟩
    · exact .inl k
    · exact .inr ⟨k1, k2, Fin.ext k3⟩
  · exact k
/-- the world of a table -/
def W : World (Fin 4 × Fin 4) om2 where
  P := Fin 60
  poss s q a := T.c s (ix q) (b2 a) ≠ 0
  next := nx T h1
  ans s q := by
    have := (g1s T h1 s q).1
    by_cases h : T.c s (ix q) 0 = 0
    · exact ⟨true, by show T.c s (ix q) 1 ≠ 0; omega⟩
    · exact ⟨false, h⟩
  rep s q a b h k := by
    have := ((g1s T h1 s q).2 a).2.resolve_left h
    by_contra ne
    have e : b2 b = 1 - b2 a := by cases a <;> cases b <;> simp_all [b2]
    rw [e] at k; exact k this
  opn s p q a b o h := by have := g2s T h1 h2 s p q a b h; rw [o] at this; exact this
  comm s p q a b o h k := by
    have := g2s T h1 h2 s p q a b h; rw [o] at this
    exact this.resolve_left k
/-- mean of φ(record) -/
def mean : List (Fin 4 × Fin 4) → (List Bool → ℚ) → Fin 60 → ℚ
  | [], φ, _ => φ []
  | q :: qs, φ, s => (T.c s (ix q) 0 * mean qs (fun r => φ (false :: r)) (nx T h1 s q false) + T.c s (ix q) 1 * mean qs (fun r => φ (true :: r)) (nx T h1 s q true)) / 2
theorem mean_nonneg : ∀ qs φ s, (∀ r, 0 ≤ φ r) → 0 ≤ mean T h1 qs φ s
  | [], φ, s, h => h _
  | q :: qs, φ, s, h => by
    have a := mean_nonneg qs (fun r => φ (false :: r)) (nx T h1 s q false) (fun _ => h _)
    have b := mean_nonneg qs (fun r => φ (true :: r)) (nx T h1 s q true) (fun _ => h _)
    simp only [mean]; positivity
theorem mean_le : ∀ qs φ s, (∀ r, φ r ≤ 1) → mean T h1 qs φ s ≤ 1
  | [], φ, s, h => h _
  | q :: qs, φ, s, h => by
    have a := mean_le qs (fun r => φ (false :: r)) (nx T h1 s q false) (fun _ => h _)
    have b := mean_le qs (fun r => φ (true :: r)) (nx T h1 s q true) (fun _ => h _)
    have e : (T.c s (ix q) 0 : ℚ) + T.c s (ix q) 1 = 2 := by exact_mod_cast (g1s T h1 s q).1
    simp only [mean]
    have := mul_le_mul_of_nonneg_left a (Nat.cast_nonneg (α := ℚ) (T.c s (ix q) 0)); have := mul_le_mul_of_nonneg_left b (Nat.cast_nonneg (α := ℚ) (T.c s (ix q) 1))
    linarith
theorem mean_sum {I : Type} (S : Finset I) : ∀ qs (φ : I → List Bool → ℚ) s, mean T h1 qs (fun r => ∑ i ∈ S, φ i r) s = ∑ i ∈ S, mean T h1 qs (φ i) s
  | [], φ, s => rfl
  | q :: qs, φ, s => by
    simp only [mean]
    rw [mean_sum S qs (fun i r => φ i (false :: r)), mean_sum S qs (fun i r => φ i (true :: r)), Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, Finset.sum_div]
/-- a record that is certain from s has at least the overlap as chance from t -/
theorem overlap (h3 : T.g3 = true) (h4 : T.g4 = true) : ∀ qs φ (s t : Fin 60), (∀ r, 0 ≤ φ r) → (∀ r, Run (W T h1 h2) s qs r → φ r = 1) →
    (T.f s t : ℚ) / 4 ≤ mean T h1 qs φ t
  | [], φ, s, t, _, h => by
    have k := al_spec h4 s s.2
    simp only [Bool.and_eq_true] at k
    have k := of_decide_eq_true (al_spec k.2 t t.2)
    have : (T.f s t : ℚ) ≤ 4 := by exact_mod_cast k
    simp only [mean]; rw [h [] trivial]; linarith
  | q :: qs, φ, s, t, h0, h => by
    have st := of_decide_eq_true (al_spec (al_spec (al_spec h3 s s.2) t t.2) _ (ix_lt q))
    have part : ∀ a : Bool, (T.w s t (ix q) (b2 a) : ℚ) / 4 ≤ T.c t (ix q) (b2 a) * mean T h1 qs (fun r => φ (a :: r)) (nx T h1 t q a) := by
      intro a
      have nn := mean_nonneg T h1 qs (fun r => φ (a :: r)) (nx T h1 t q a) (fun _ => h0 _)
      unfold Tab.w; split
      · simp only [Nat.cast_zero, zero_div]; positivity
      · rename_i c
        have := overlap h3 h4 qs (fun r => φ (a :: r)) (nx T h1 s q a) (nx T h1 t q a) (fun _ => h0 _) (fun r hr => h _ ⟨c, hr⟩)
        have := mul_le_mul_of_nonneg_left this (Nat.cast_nonneg (α := ℚ) (T.c t (ix q) (b2 a)))
        change (T.c t (ix q) (b2 a) : ℚ) * ((T.f (T.n s (ix q) (b2 a)) (T.n t (ix q) (b2 a)) : ℚ) / 4) ≤ _ at this
        push_cast; linarith
    have p0 := part false; have p1 := part true
    have st' : (2 * T.f s t : ℚ) ≤ T.w s t (ix q) 0 + T.w s t (ix q) 1 := by exact_mod_cast st
    simp only [mean, b2, Bool.false_eq_true, if_false, if_true] at p0 p1 ⊢; linarith
theorem sum60 (h4 : T.g4 = true) (s : Fin 60) : ∑ t : Fin 60, T.f s t = 60 := by
  have k := al_spec h4 s s.2
  simp only [Bool.and_eq_true, beq_iff_eq] at k
  rw [Fin.sum_univ_eq_sum_range (fun t => T.f s t) 60]; exact k.1
/-- **Capacity 4 for tests of every length.** -/
theorem cap4 (h3 : T.g3 = true) (h4 : T.g4 = true) : Cap (W T h1 h2) 4 := by
  classical
  intro qs I _ F told
  let φ : I → List Bool → ℚ := fun i r => if Run (W T h1 h2) (F i) qs r then 1 else 0
  have p0 : ∀ i r, 0 ≤ φ i r := fun i r => by simp only [φ]; split <;> norm_num
  have big : ∀ i, (15 : ℚ) ≤ ∑ t, mean T h1 qs (φ i) t := by
    intro i
    have e : ∑ t : Fin 60, T.f (F i).val t = 60 := sum60 T h4 (F i)
    have e' : ∑ t : Fin 60, (T.f (F i).val t : ℚ) / 4 = 15 := by
      rw [← Finset.sum_div, ← Nat.cast_sum, e]; norm_num
    rw [← e']
    exact Finset.sum_le_sum fun t _ => overlap T h1 h2 h3 h4 qs (φ i) (F i) t (p0 i) fun r hr => by simp [φ, hr]
  have small : ∀ t, ∑ i, mean T h1 qs (φ i) t ≤ 1 := by
    intro t; rw [← mean_sum]
    refine mean_le T h1 qs _ t fun r => ?_
    by_cases h : ∃ i, Run (W T h1 h2) (F i) qs r
    · obtain ⟨i, hi⟩ := h
      rw [Finset.sum_eq_single i (fun j _ hj => by simp only [φ]; rw [if_neg]; exact fun k => hj (told _ _ _ k hi)) (by simp)]
      simp [φ, hi]
    · push Not at h; simp [φ, h]
  have t : (Fintype.card I * 15 : ℚ) ≤ 60 := by
    calc (Fintype.card I * 15 : ℚ) = ∑ _i : I, (15 : ℚ) := by simp
      _ ≤ ∑ i, ∑ t, mean T h1 qs (φ i) t := Finset.sum_le_sum fun i _ => big i
      _ = ∑ t, ∑ i, mean T h1 qs (φ i) t := Finset.sum_comm
      _ ≤ ∑ _t : Fin 60, (1 : ℚ) := Finset.sum_le_sum fun t _ => small t
      _ = 60 := by simp
  have : Fintype.card I * 15 ≤ 60 := by exact_mod_cast t
  omega
/-- the act of the table -/
theorem exchange (sX sZ : Bool) (h5 : T.g5 sX sZ = true) : ∃ H, Exchange (W T h1 h2) Prod.mk H sX sZ := by
  have lt : ∀ s : Fin 60, T.h s < 60 := fun s => by
    have := al_spec h5 s s.2; simp only [Bool.and_eq_true] at this; exact of_decide_eq_true this.1.1
  have one : ∀ s : Fin 60, ∀ a : Bool, _ := fun s a => by
    have := al_spec h5 s s.2; simp only [Bool.and_eq_true] at this; exact al_spec this.1.2 _ (b2_lt a)
  have two : ∀ s : Fin 60, ∀ q : Fin 4, ∀ b : Bool, _ := fun s q b => by
    have := al_spec h5 s s.2; simp only [Bool.and_eq_true] at this; exact al_spec (al_spec this.2 _ q.2) _ (b2_lt b)
  -- certain = the other answer has chance 0
  have sure : ∀ (s : Fin 60) q a, Sure (W T h1 h2) s q a ↔ T.c s (ix q) (1 - b2 a) = 0 := by
    intro s q a
    have e : 1 - b2 a = b2 (!a) := by cases a <;> rfl
    rw [e]; constructor
    · intro h; by_contra k; have := h (!a) k; cases a <;> simp at this
    · intro h b hb; by_contra ne
      have : b = !a := by cases a <;> cases b <;> simp_all
      subst this; exact hb h
  refine ⟨fun s : Fin 60 => (⟨T.h s, lt s⟩ : Fin 60), ?_, ?_, ?_, ?_⟩
  · intro (s : Fin 60) a h; replace h := (sure s _ a).1 h; refine (sure ⟨T.h s, lt s⟩ _ _).2 ?_
    have := one s a; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq] at this
    have := this.1.1.resolve_left (fun k => k h)
    cases a <;> cases sX <;> exact this
  · intro (s : Fin 60) a h; replace h := (sure s _ a).1 h; refine (sure ⟨T.h s, lt s⟩ _ _).2 ?_
    have := one s a; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq] at this
    have := this.1.2.resolve_left (fun k => k h)
    cases a <;> cases sZ <;> exact this
  · intro (s : Fin 60) a h; replace h := (sure s _ a).1 h; refine (sure ⟨T.h s, lt s⟩ _ _).2 ?_
    have := one s a; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq] at this
    exact this.2.resolve_left (fun k => k h)
  · intro (s : Fin 60) q b hq hb
    have := two s q b; simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at this
    have i0 : ix ((0 : Fin 4), q) = q.val := by simp [ix]
    have hb' : T.c (T.h s) q (b2 b) ≠ 0 := by have := hb; simpa [W, i0] using this
    have k := (this.resolve_left (fun h => h.elim hb' (fun h => hq (Fin.ext h))))
    refine ⟨by simpa [W, i0] using k.1, Fin.ext ?_⟩
    show T.n (T.h s) (ix (0, q)) (b2 b) = T.h (T.n s (ix (0, q)) (b2 b))
    rw [i0]; exact k.2
/-- **The hypotheses of `capacity_and_half_step` can be met together**, and without the half-step the sign-free world meets the rest. -/
theorem together : ∃ W : World (Fin 4 × Fin 4) om2, Nonempty W.P ∧ Cap W 4 ∧ ∃ H, Exchange W Prod.mk H false true := by
  have h := pauli_ok; simp only [Bool.and_eq_true] at h
  exact ⟨W pauli h.1.1.1.1 h.1.1.1.2, ⟨(0 : Fin 60)⟩, cap4 _ _ _ h.1.1.2 h.1.2, exchange _ _ _ _ _ h.2⟩
theorem together_toy : ∃ W : World (Fin 4 × Fin 4) om2, Nonempty W.P ∧ Cap W 4 ∧ (∃ H, Exchange W Prod.mk H false false) ∧ ∀ H sX sZ, Exchange W Prod.mk H sX sZ → sX = sZ := by
  have h := toy_ok; simp only [Bool.and_eq_true] at h
  have ne : Nonempty (W toy h.1.1.1.1 h.1.1.1.2).P := ⟨(0 : Fin 60)⟩
  obtain ⟨H0, e0⟩ := exchange toy h.1.1.1.1 h.1.1.1.2 _ _ h.2
  have c := cap4 toy h.1.1.1.1 h.1.1.1.2 h.1.1.2 h.1.2
  refine ⟨_, ne, c, ⟨H0, e0⟩, fun H sX sZ e => ?_⟩
  obtain ⟨K, L⟩ := capacity_lines c
  have a := exchange_reads_square pairIn2 L e0
  have b := exchange_reads_square pairIn2 L e
  rw [a] at b; revert b; cases sX <;> cases sZ <;> decide
#print axioms together
#print axioms together_toy
end OB
