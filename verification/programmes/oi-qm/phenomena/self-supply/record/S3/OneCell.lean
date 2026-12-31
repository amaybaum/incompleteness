/-! One known cell is enough. Rounded rule, q = 2, the whole infinite Z^3. Core Lean 4.37.1. File written by gen2.py.
    Apparatus: the six cells x = 0, y = 0,1,2, z = 0,1. Source: S = (-1,1,0). Everything else is 0.
    At tick -11 exactly ONE apparatus cell, (0,0,0), is known: both slots are 1. The other five cells are ARBITRARY (ten unknown bits).
    The apparatus runs alone for 11 ticks, then S is loaded with an unknown state (older p, newer c), then two more ticks.
    `pointer`: at that time c = OR of the older slots, p = OR of the newer slots, of the two cells (-1,0,0) and (-1,1,1).
    `rest`   : all other cells together also determine (p,c). So the complete state is held by two disjoint parts.
    With a seed of known slots in quiet surroundings two known slots are the least: without a known 1 in a parity world that world may be empty. -/
set_option linter.deprecated false
set_option linter.unusedSimpArgs false
namespace OneCell
abbrev Sl := Int → Int → Int → Bool
def fire (n : Nat) : Bool := decide (2 ≤ n) && decide (n ≤ 4)
def cnt (C : Sl) (x y z : Int) : Nat :=
  (C (x+1) y z).toNat + (C (x-1) y z).toNat + (C x (y+1) z).toNat + (C x (y-1) z).toNat + (C x y (z+1)).toNat + (C x y (z-1)).toNat
def step (P C : Sl) : Sl := fun x y z => xor (P x y z) (fire (cnt C x y z))
/-- (older slice, newer slice) after n ticks -/
def run (P C : Sl) : Nat → Sl × Sl
  | 0 => (P, C)
  | n+1 => ((run P C n).2, step (run P C n).1 (run P C n).2)
def load (s : Bool) (A : Sl) : Sl := fun x y z => if x = -1 ∧ y = 1 ∧ z = 0 then s else A x y z

def In (x y z : Int) : Prop := -1 ≤ x ∧ x ≤ 0 ∧ 0 ≤ y ∧ y ≤ 2 ∧ 0 ≤ z ∧ z ≤ 1
instance (x y z : Int) : Decidable (In x y z) := by unfold In; infer_instance
def emb (n : Nat) : Sl := fun x y z => if In x y z then n.testBit (6*(x+1)+2*y+z).toNat else false
theorem emb_out (n : Nat) {x y z : Int} (h : ¬ In x y z) : emb n x y z = false := if_neg h
theorem toNat_le (b : Bool) : b.toNat ≤ 1 := by cases b <;> decide
theorem confined (n : Nat) {x y z : Int} (h : ¬ In x y z) : fire (cnt (emb n) x y z) = false := by
  have k : cnt (emb n) x y z ≤ 1 := by
    unfold cnt
    have e1 := toNat_le (emb n (x+1) y z); have e2 := toNat_le (emb n (x-1) y z); have e3 := toNat_le (emb n x (y+1) z)
    have e4 := toNat_le (emb n x (y-1) z); have e5 := toNat_le (emb n x y (z+1)); have e6 := toNat_le (emb n x y (z-1))
    have o : ∀ {a b c : Int}, ¬ In a b c → (emb n a b c).toNat = 0 := fun h => by rw [emb_out n h]; rfl
    by_cases h1 : In (x+1) y z
    · rw [o (a := x-1) (by unfold In at *; omega), o (a := x) (b := y+1) (by unfold In at *; omega), o (a := x) (b := y-1) (by unfold In at *; omega),
        o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h2 : In (x-1) y z
    · rw [o h1, o (a := x) (b := y+1) (by unfold In at *; omega), o (a := x) (b := y-1) (by unfold In at *; omega),
        o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h3 : In x (y+1) z
    · rw [o h1, o h2, o (a := x) (b := y-1) (by unfold In at *; omega),
        o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h4 : In x (y-1) z
    · rw [o h1, o h2, o h3, o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h5 : In x y (z+1)
    · rw [o h1, o h2, o h3, o h4, o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    rw [o h1, o h2, o h3, o h4, o h5]; omega
  unfold fire; rw [decide_eq_false (by omega)]; rfl
def bt (n i : Nat) : Nat := (n.testBit i).toNat
def nbs (n : Nat) : List Nat := [bt n 6 + bt n 2 + bt n 1, bt n 7 + bt n 3 + bt n 0, bt n 8 + bt n 4 + bt n 0 + bt n 3, bt n 9 + bt n 5 + bt n 1 + bt n 2, bt n 10 + bt n 2 + bt n 5, bt n 11 + bt n 3 + bt n 4, bt n 0 + bt n 8 + bt n 7, bt n 1 + bt n 9 + bt n 6, bt n 2 + bt n 10 + bt n 6 + bt n 9, bt n 3 + bt n 11 + bt n 7 + bt n 8, bt n 4 + bt n 8 + bt n 11, bt n 5 + bt n 9 + bt n 10]
/-- table of the toggles, 12 bits for each of the 4096 contents of the box; checked in `tab_ok` -/
def T : Nat := 0xffffffffffffffffffffeffefffffdfffffdfffffdffeffcffffffffffffffffffffeffefdffd9fdffd9fdffd9fdefd8fffffffffffffeffeffe6fe6fffffdfffffdfeffedfe6fe4fffffffffffffeffeffe6fe6fdffd9fdffd9fcffc9fc6fc0fffffff7ef7effeffef7ef7efffffdf7ef7cffeffcf7ef7cfffffff7ef7effeffef7ef7efdffd9f5ef58fdefd8f5ef58fffffff7ef7efeefeef66f66fffffdf7ef7cfeefecf66f64fffffff7ef7efeefeef66f66fdffd9f5ef58fcefc8f46f40ffffbdffffbdffffbdffefbcffdfbdffdfbdffdfbdffcfbcffffbdffffbdffffbdffefbcfddf99fddf99fddf99fdcf98ffffbdffffbdfeffadfe6fa4ffdfbdffdfbdfedfadfe4fa4ffffbdffffbdfeffadfe6fa4fddf99fddf99fcdf89fc4f80ffffbdf7ef3cffefbcf7ef3cffdfbdf7cf3cffcfbcf7cf3cffffbdf7ef3cffefbcf7ef3cfddf99f5cf18fdcf98f5cf18ffffbdf7ef3cfeefacf66f24ffdfbdf7cf3cfecfacf64f24ffffbdf7ef3cfeefacf66f24fddf99f5cf18fccf88f44f00ffffbfffffbfffffbfffefbeffffb9ffffb9ffffb9ffefb8bffbbbbffbbbbffbbbbfebbabdbb99bdbb99bdbb99bdab98ffffbfffffbffeffaffe6fa6ffffb9ffffb9feffa9fe6fa0bffbbbbffbbbbefbabbe6ba2bdbb99bdbb99bcbb89bc2b80ffffbff7ef3effefbef7ef3effffb9f7ef38ffefb8f7ef38bffbbbb7eb3abfebbab7eb3abdbb99b5ab18bdab98b5ab18ffffbff7ef3efeefaef66f26ffffb9f7ef38feefa8f66f20bffbbbb7eb3abeebaab66b22bdbb99b5ab18bcab88b42b00fbffbdfbffbdfbffbdfbefbcdbddb9dbddb9dbddb9dbcdb8bbfbb9bbfbb9bbfbb9bbebb8999999999999999999998998fbffbdfbffbdfaffadfa6fa4dbddb9dbddb9dadda9da4da0bbfbb9bbfbb9bafba9ba6ba0999999999999989989980980fbffbdf3ef3cfbefbcf3ef3cdbddb9d3cd38dbcdb8d3cd38bbfbb9b3eb38bbebb8b3eb38999999918918998998918918fbffbdf3ef3cfaefacf26f24dbddb9d3cd38dacda8d24d20bbfbb9b3eb38baeba8b26b20999999918918988988900900fffffff7ff7ffffffff76f76fffffdf7ff7dfffffdf76f74fffffff7ff7ffffffff76f76fdffd9f5ff59fdffd9f56f507ff7ff7777777e77e77667667ff7fd7777757e77e57667647ff7ff7777777e77e77667667df7d97577517c77c1746740f7ff7ff7ef7ee7ee7ee76e76f7ff7df7ef7ce7ee7ce76e74f7ff7ff7ef7ee7ee7ee76e76f5ff59f5ef58e5ee58e56e5077f77f77677666666666666677f77d77677466666466666477f77f77677666666666666675f759756750646640646640ffffbdf7ff3dffffbdf76f34ffdfbdf7df3dffdfbdf74f34ffffbdf7ff3dffffbdf76f34fddf99f5df19fddf99f54f107ff7bd7777357e77a57667247fd7bd7757357e57a57647247ff7bd7777357e77a57667247dd7997557117c5781744700f7ff3df7ef3ce7ee3ce76e34f7df3df7cf3ce7ce3ce74e34f7ff3df7ef3ce7ee3ce76e34f5df19f5cf18e5ce18e54e1077f73d77673466662466662477d73d77473466462466462477f73d77673466662466662475d719754710644600644600ffffbff7ff3fffffbff76f36ffffb9f7ff39ffffb9f76f30bffbbbb7fb3bbffbbbb76b32bdbb99b5bb19bdbb99b52b107ff7bf7777377e77a77667267ff7b97777317e77a17667203ff3bb3773333e73a33663223db3993533113c3381342300f7ff3ff7ef3ee7ee3ee76e36f7ff39f7ef38e7ee38e76e30b7fb3bb7eb3aa7ea3aa76a32b5bb19b5ab18a5aa18a52a1077f73f77673666662666662677f73977673066662066662037f33b37633226622226622235b319352310242200242200fbffbdf3ff3dfbffbdf36f34dbddb9d3dd39dbddb9d34d30bbfbb9b3fb39bbfbb9b36b309999999199199999999109107bf7bd7377357a77a57267245bd5b95355315a55a15245203bf3b93373313a73a1326320199199111111181181100100f3ff3df3ef3ce3ee3ce36e34d3dd39d3cd38c3cc38c34c30b3fb39b3eb38a3ea38a36a3091991991891881881881081073f73d73673462662462662453d53953453042442042442033f339336330226220226220119119110110000000000000fffffffffffffeffeffeefeefffffdfffffdfeffedfeefecfffffffffffffeffeffeefeefdffd9fdffd9fcffc9fcefc87ef7ef7ef7ef7ef7ef7e67e67ef7ed7ef7ed7ef7ed7e67e47ef7ef7ef7ef7ef7ef7e67e67cf7c97cf7c97cf7c97c67c0fffffff7ef7eeeeeeee6ee6efffffdf7ef7ceeeeece6ee6cfffffff7ef7eeeeeeee6ee6efdffd9f5ef58eceec8e4ee487ef7ef76e76e6ee6ee6666667ef7ed76e76c6ee6ec6666647ef7ef76e76e6ee6ee6666667cf7c974e7486ce6c8646640ffffbdffffbdfeffadfeefacffdfbdffdfbdfedfadfecfacffffbdffffbdfeffadfeefacfddf99fddf99fcdf89fccf887ef7ad7ef7ad7ef7ad7e67a47ed7ad7ed7ad7ed7ad7e47a47ef7ad7ef7ad7ef7ad7e67a47cd7897cd7897cd7897c4780ffffbdf7ef3ceeeeace6ee2cffdfbdf7cf3ceeceace6ce2cffffbdf7ef3ceeeeace6ee2cfddf99f5cf18ecce88e4ce087ef7ad76e72c6ee6ac6666247ed7ad76c72c6ec6ac6646247ef7ad76e72c6ee6ac6666247cd78974c7086cc688644600ffffbfffffbffeffaffeefaeffffb9ffffb9feffa9feefa8bffbbbbffbbbbefbabbeebaabdbb99bdbb99bcbb89bcab887ef7af7ef7af7ef7af7e67a67ef7a97ef7a97ef7a97e67a03ef3ab3ef3ab3ef3ab3e63a23cb3893cb3893cb3893c2380ffffbff7ef3eeeeeaee6ee2effffb9f7ef38eeeea8e6ee28bffbbbb7eb3aaeeaaaa6ea2abdbb99b5ab18acaa88a4aa087ef7af76e72e6ee6ae6666267ef7a976e7286ee6a86666203ef3ab36e32a2ee2aa2662223cb38934a3082ca288242200fbffbdfbffbdfaffadfaefacdbddb9dbddb9dadda9dacda8bbfbb9bbfbb9bafba9baeba89999999999999899899889887af7ad7af7ad7af7ad7a67a45ad5a95ad5a95ad5a95a45a03af3a93af3a93af3a93a63a0189189189189189189180180fbffbdf3ef3ceaeeace2ee2cdbddb9d3cd38cacca8c2cc28bbfbb9b3eb38aaeaa8a2ea289999999189188888888088087af7ad72e72c6ae6ac6266245ad5a952c5284ac4a84244203af3a932e3282ae2a82262201891891081080880880000007ff7ff77f77f6ef6ef6666667ff7fd77f77d6ef6ed6666647ff7ff77f77f6ef6ef6666667df7d975f7596cf6c96466407ef7ef7677676e76e76666667ef7ed7677656e76e56666647ef7ef7677676e76e76666667cf7c97477416c76c164664067f67f67e67e66e66e66666667f67d67e67c66e66c66666467f67f67e67e66e66e66666665f65965e65864e64864664066f66f66666666666666666666f66d66666466666466666466f66f66666666666666666664f6496466406466406466407ff7bd77f73d6ef6ad6666247fd7bd77d73d6ed6ad6646247ff7bd77f73d6ef6ad6666247dd79975d7196cd6896446007ef7ad7677256e76a56666247ed7ad7657256e56a56646247ef7ad7677256e76a56666247cd7897457016c568164460067f63d67e63c66e62c66662467d63d67c63c66c62c66462467f63d67e63c66e62c66662465d61965c61864c60864460066f62d66662466662466662466d62d66462466462466462466f62d66662466662466662464d6096446006446006446007ff7bf77f73f6ef6af6666267ff7b977f7396ef6a96666203ff3bb37f33b2ef2ab2662223db39935b3192cb2892422007ef7af7677276e76a76666267ef7a97677216e76a16666203ef3ab3673232e72a32662223cb3893433012c328124220067f63f67e63e66e62e66662667f63967e63866e62866662027f23b27e23a26e22a26622225b21925a21824a20824220066f62f66662666662666662666f62966662066662066662026f22b26622226622226622224b2092422002422002422007bf7bd73f73d6af6ad6266245bd5b953d5394ad4a94244203bf3b933f3392af2a92262201991991191190890890000007af7ad7277256a76a56266245ad5a95255214a54a14244203af3a93273212a72a122622018918910110108108100000063f63d63e63c62e62c62662443d43943c43842c42842442023f23923e23822e22822622001901901801800800800000062f62d62662462662462662442d42942442042442042442022f229226220226220226220009009000000000000000000ffffffffffffffffffffeffefdffddfdffddfdffddfdefdcbdfbdfbdfbdfbdfbdfbdebdebdfbd9bdfbd9bdfbd9bdebd8fffffffffffffeffeffe6fe6fdffddfdffddfcffcdfc6fc4bdfbdfbdfbdfbcfbcfbc6bc6bdfbd9bdfbd9bcfbc9bc6bc0fffffff7ef7effeffef7ef7efdffddf5ef5cfdefdcf5ef5cbdfbdfb5eb5ebdebdeb5eb5ebdfbd9b5eb58bdebd8b5eb58fffffff7ef7efeefeef66f66fdffddf5ef5cfcefccf46f44bdfbdfb5eb5ebcebceb46b46bdfbd9b5eb58bcebc8b46b40ffffbdffffbdffffbdffefbcdddd9ddddd9ddddd9dddcd9cbdfb9dbdfb9dbdfb9dbdeb9c9dd9999dd9999dd9999dc998ffffbdffffbdfeffadfe6fa4dddd9ddddd9ddcdd8ddc4d84bdfb9dbdfb9dbcfb8dbc6b849dd9999dd9999cd9899c4980ffffbdf7ef3cffefbcf7ef3cdddd9dd5cd1cddcd9cd5cd1cbdfb9db5eb1cbdeb9cb5eb1c9dd99995c9189dc99895c918ffffbdf7ef3cfeefacf66f24dddd9dd5cd1cdccd8cd44d04bdfb9db5eb1cbceb8cb46b049dd99995c9189cc988944900bffbbfbffbbfbffbbfbfebbe9df9999df9999df9999de998bdfb9bbdfb9bbdfb9bbdeb9a9db9999db9999db9999da998bffbbfbffbbfbefbafbe6ba69df9999df9999cf9899c6980bdfb9bbdfb9bbcfb8bbc6b829db9999db9999cb9899c2980bffbbfb7eb3ebfebbeb7eb3e9df99995e9189de99895e918bdfb9bb5eb1abdeb9ab5eb1a9db99995a9189da99895a918bffbbfb7eb3ebeebaeb66b269df99995e9189ce988946900bdfb9bb5eb1abceb8ab46b029db99995a9189ca9889429009bf9bd9bf9bd9bf9bd9be9bc99d99999d99999d99999c99899f99999f99999f99999e9989999999999999999999989989bf9bd9bf9bd9af9ad9a69a499d99999d99998d98998498099f99999f99998f9899869809999999999999899899809809bf9bd93e93c9be9bc93e93c99d99991c91899c99891c91899f99991e91899e99891e9189999999189189989989189189bf9bd93e93c9ae9ac92692499d99991c91898c98890490099f99991e91898e988906900999999918918988988900900fffffff7ff7ffffffff76f76fdffddf5ff5dfdffddf56f54bdfbdfb5fb5fbdfbdfb56b56bdfbd9b5fb59bdfbd9b56b507ff7ff7777777e77e77667667df7dd7577557c77c57467443df3df3573573c73c73463463df3d93573513c73c1346340f7ff7ff7ef7ee7ee7ee76e76f5ff5df5ef5ce5ee5ce56e54b5fb5fb5eb5ea5ea5ea56a56b5fb59b5eb58a5ea58a56a5077f77f77677666666666666675f75d75675464664464664435f35f35635624624624624635f359356350246240246240ffffbdf7ff3dffffbdf76f34dddd9dd5dd1ddddd9dd54d14bdfb9db5fb1dbdfb9db56b149dd99995d9199dd9999549107ff7bd7777357e77a57667245dd59d5555155c55855445043df39d3573153c73853463041dd1991551111c5181144100f7ff3df7ef3ce7ee3ce76e34d5dd1dd5cd1cc5cc1cc54c14b5fb1db5eb1ca5ea1ca56a1495d91995c91885c81885481077f73d77673466662466662455d51d55451444440444440435f31d35631424620424620415d119154110044000044000bffbbfb7fb3fbffbbfb76b369df99995f9199df999956910bdfb9bb5fb1bbdfb9bb56b129db99995b9199db9999529103ff3bf3773373e73a73663261df1991571111c71811461003df39b3573133c73833463021db1991531111c3181142100b7fb3fb7eb3ea7ea3ea76a3695f91995e91885e818856810b5fb1bb5eb1aa5ea1aa56a1295b91995a91885a81885281037f33f37633626622626622615f11915611004600004600035f31b35631224620224620215b1191521100420000420009bf9bd93f93d9bf9bd93693499d99991d91999d99991491099f99991f91999f9999169109999999199199999999109101bf1bd1371351a71a512612419d19911511118518110410019f19911711118718110610019919911111118118110010093f93d93e93c83e83c83683491d91991c91881c81881481091f91991e91881e81881681091991991891881881881081013f13d13613402602402602411d11911411000400000400011f119116110006000006000119119110110000000000000fffffffffffffeffeffeefeefdffddfdffddfcffcdfcefccbdfbdfbdfbdfbcfbcfbcebcebdfbd9bdfbd9bcfbc9bcebc87ef7ef7ef7ef7ef7ef7e67e67cf7cd7cf7cd7cf7cd7c67c43cf3cf3cf3cf3cf3cf3c63c63cf3c93cf3c93cf3c93c63c0fffffff7ef7eeeeeeee6ee6efdffddf5ef5ceceecce4ee4cbdfbdfb5eb5eaceacea4ea4ebdfbd9b5eb58aceac8a4ea487ef7ef76e76e6ee6ee6666667cf7cd74e74c6ce6cc6466443cf3cf34e34e2ce2ce2462463cf3c934e3482ce2c8246240ffffbdffffbdfeffadfeefacdddd9ddddd9ddcdd8ddccd8cbdfb9dbdfb9dbcfb8dbceb8c9dd9999dd9999cd9899cc9887ef7ad7ef7ad7ef7ad7e67a45cd58d5cd58d5cd58d5c45843cf38d3cf38d3cf38d3c63841cd1891cd1891cd1891c4180ffffbdf7ef3ceeeeace6ee2cdddd9dd5cd1ccccc8cc4cc0cbdfb9db5eb1cacea8ca4ea0c9dd99995c9188cc88884c8087ef7ad76e72c6ee6ac6666245cd58d54c50c4cc48c4444043cf38d34e30c2ce28c2462041cd18914c1080cc088044000bffbbfbffbbfbefbafbeebae9df9999df9999cf9899ce988bdfb9bbdfb9bbcfb8bbceb8a9db9999db9999cb9899ca9883ef3af3ef3af3ef3af3e63a61cf1891cf1891cf1891c61803cf38b3cf38b3cf38b3c63821cb1891cb1891cb1891c2180bffbbfb7eb3eaeeaaea6ea2e9df99995e9188ce88884e808bdfb9bb5eb1aacea8aa4ea0a9db99995a9188ca88884a8083ef3af36e32e2ee2ae2662261cf18914e1080ce0880460003cf38b34e30a2ce28a2462021cb18914a1080ca0880420009bf9bd9bf9bd9af9ad9ae9ac99d99999d99998d98998c98899f99999f99998f98998e9889999999999999899899889881af1ad1af1ad1af1ad1a61a418d18918d18918d18918418018f18918f18918f1891861801891891891891891891801809bf9bd93e93c8ae8ac82e82c99d99991c91888c88880c80899f99991e91888e88880e8089999999189188888888088081af1ad12e12c0ae0ac02602418d18910c10808c08800400018f18910e10808e0880060001891891081080880880000007ff7ff77f77f6ef6ef6666667df7dd75f75d6cf6cd6466443df3df35f35f2cf2cf2462463df3d935f3592cf2c92462407ef7ef7677676e76e76666667cf7cd7477456c76c56466443cf3cf3473472c72c72462463cf3c93473412c72c124624067f67f67e67e66e66e66666665f65d65e65c64e64c64664425f25f25e25e24e24e24624625f25925e25824e24824624066f66f66666666666666666664f64d64664464664464664424f24f24624624624624624624f2492462402462402462407ff7bd77f73d6ef6ad6666245dd59d55d51d4cd48d4444043df39d35f31d2cf28d2462041dd19915d1190cd0890440007ef7ad7677256e76a56666245cd58d5455054c54854444043cf38d3473052c72852462041cd1891451010c508104400067f63d67e63c66e62c66662445d41d45c41c44c40c44440425f21d25e21c24e20c24620405d01905c01804c00804400066f62d66662466662466662444d40d44440444440444440424f20d24620424620424620404d0090440000440000440003ff3bf37f33f2ef2af2662261df19915f1190cf0890460003df39b35f31b2cf28b2462021db19915b1190cb0890420003ef3af3673272e72a72662261cf1891471010c70810460003cf38b3473032c72832462021cb1891431010c308104200027f23f27e23e26e22e26622605f01905e01804e00804600025f21b25e21a24e20a24620205b01905a01804a00804200026f22f26622626622626622604f00904600004600004600024f20b24620224620224620204b0090420000420000420001bf1bd13f13d0af0ad02602419d19911d11908d08900400019f19911f11908f0890060001991991191190890890000001af1ad1271250a70a502602418d18910510108508100400018f18910710108708100600018918910110108108100000003f03d03e03c02e02c02602401d01901c01800c00800400001f01901e01800e00800600001901901801800800800000002f02d02602402602402602400d00900400000400000400000f009006000006000006000009009000000000000000000
def tab (b : Nat) : Nat := (T >>> (12*b)) % 4096
set_option maxRecDepth 100000 in
theorem tab_ok : ((List.range 4096).all fun b => (List.range 12).all fun i => (tab b).testBit i == fire ((nbs b).getD i 0)) = true := by decide +kernel
theorem cells {x y z : Int} (h : In x y z) : (x = -1 ∧ y = 0 ∧ z = 0) ∨ (x = -1 ∧ y = 0 ∧ z = 1) ∨ (x = -1 ∧ y = 1 ∧ z = 0) ∨ (x = -1 ∧ y = 1 ∧ z = 1) ∨ (x = -1 ∧ y = 2 ∧ z = 0) ∨ (x = -1 ∧ y = 2 ∧ z = 1) ∨ (x = 0 ∧ y = 0 ∧ z = 0) ∨ (x = 0 ∧ y = 0 ∧ z = 1) ∨ (x = 0 ∧ y = 1 ∧ z = 0) ∨ (x = 0 ∧ y = 1 ∧ z = 1) ∨ (x = 0 ∧ y = 2 ∧ z = 0) ∨ (x = 0 ∧ y = 2 ∧ z = 1) := by unfold In at h; omega
theorem xorswap (a b : Nat) : a + b = a + b := rfl
theorem step_emb (a : Nat) {b : Nat} (hb : b < 4096) : step (emb a) (emb b) = emb (a ^^^ tab b) := by
  funext x y z
  by_cases i : In x y z
  · have g : ∀ j, j < 12 → (a ^^^ tab b).testBit j = xor (a.testBit j) (fire ((nbs b).getD j 0)) := fun j hj => by
      have := List.all_eq_true.1 (List.all_eq_true.1 tab_ok b (List.mem_range.2 hb)) j (List.mem_range.2 hj)
      rw [Nat.testBit_xor]; congr 1; simpa using this
    rcases cells i with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 0 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 1 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 2 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 3 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 4 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 5 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 6 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 7 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 8 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 9 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 10 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g 11 (by decide)).symm
  · show xor (emb a x y z) (fire (cnt (emb b) x y z)) = _
    rw [confined b i, emb_out a i, emb_out _ i]; rfl
def nxt (s : Nat × Nat) : Nat × Nat := (s.2, s.1 ^^^ tab s.2)
/-- kernel friendly iteration -/
def it : Nat → Nat → Nat → Nat × Nat
  | 0, a, b => (a, b)
  | n+1, a, b => it n b (a ^^^ tab b)
theorem tab_lt (b : Nat) : tab b < 4096 := Nat.mod_lt _ (by decide)
theorem run_head (P C : Sl) : ∀ n, run P C (n+1) = run C (step P C) n
  | 0 => rfl
  | n+1 => by rw [run, run_head P C n]; rfl
theorem run_emb : ∀ (n : Nat) {a b : Nat}, a < 4096 → b < 4096 → run (emb a) (emb b) n = (emb (it n a b).1, emb (it n a b).2)
  | 0, _, _, _, _ => rfl
  | n+1, a, b, ha, hb => by
    rw [run_head, step_emb a hb]; exact run_emb n hb (Nat.xor_lt_two_pow (n := 12) ha (tab_lt b))

/-! ### preparations: any slices that are 0 outside the six cells -/
def Only (P : Sl) : Prop := ∀ x y z, ¬ (x = 0 ∧ 0 ≤ y ∧ y ≤ 2 ∧ 0 ≤ z ∧ z ≤ 1) → P x y z = false
def code (k : Nat) : Nat := 64 + 128*k
theorem coded {P : Sl} (h : Only P) (one : P 0 0 0 = true) : ∃ k, k < 32 ∧ P = emb (code k) := by
  refine ⟨(P 0 0 1).toNat + 2*(P 0 1 0).toNat + 4*(P 0 1 1).toNat + 8*(P 0 2 0).toNat + 16*(P 0 2 1).toNat, ?_, ?_⟩
  · have := toNat_le (P 0 0 1); have := toNat_le (P 0 1 0); have := toNat_le (P 0 1 1); have := toNat_le (P 0 2 0); have := toNat_le (P 0 2 1); omega
  · funext x y z
    by_cases i : In x y z
    · rcases cells i with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
      iterate 6 (rw [h _ _ _ (by omega)]; generalize P 0 0 1 = a1; generalize P 0 1 0 = a2; generalize P 0 1 1 = a3; generalize P 0 2 0 = a4; generalize P 0 2 1 = a5; revert a1 a2 a3 a4 a5; decide)
      · rw [one]; generalize P 0 0 1 = a1; generalize P 0 1 0 = a2; generalize P 0 1 1 = a3; generalize P 0 2 0 = a4; generalize P 0 2 1 = a5; revert a1 a2 a3 a4 a5; decide
      all_goals (generalize P 0 0 1 = a1; generalize P 0 1 0 = a2; generalize P 0 1 1 = a3; generalize P 0 2 0 = a4; generalize P 0 2 1 = a5; revert a1 a2 a3 a4 a5; decide)
    · rw [emb_out _ i]; exact h _ _ _ (by unfold In at i; omega)
/-- the experiment: prepare, 11 ticks alone, load the source, 2 ticks -/
def exper (P C : Sl) (p c : Bool) : Sl × Sl := run (load p (run P C 11).1) (load c (run P C 11).2) 2
def s0 (k l : Nat) : Nat × Nat := it 11 (code k) (code l)
def s1 (k l : Nat) (p c : Bool) : Nat × Nat := it 2 ((s0 k l).1 + 4*p.toNat) ((s0 k l).2 + 4*c.toNat)
/-- what the rest (all cells of the box except the two pointer cells) shows, separately for the two parity worlds -/
def vc (s : Nat × Nat) : Nat := ((s.2 &&& 1638) ||| (s.1 &&& 2457)) &&& 4086
def vp (s : Nat × Nat) : Nat := ((s.1 &&& 1638) ||| (s.2 &&& 2457)) &&& 4086
def DC : Nat := 0x400000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000100000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000400000000000000000000000000000004000000000000000000000000000000040044000000000005000400000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000001000000000000000000000000000000000000000000000004000400000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000004000000000004000000000000000000040000000100050000000000000000000000000000004400000000000000100000000000000000
def DP : Nat := 0x100000000000000000000000000000001000000000000000000000000000000010000000000000001000000000000000100000000000000000000000000000001000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000001000000000000000000000000000000010000000000000000000000000000000100000000000000010000000000000001000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000001000000000000000000000000000000010000000000000000000000000001000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000001000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000001000000000000000000000000000000010000000000000000000000000000000100000000000000000000000000000001000000000000000000000000000000010000000000000000000000000000000100000000000000000
def good (k l : Nat) (p c : Bool) : Bool :=
  let s := s1 k l p c
  Nat.beq ((s0 k l).1 % 64) 0 && Nat.beq ((s0 k l).2 % 64) 0 && Nat.blt (s0 k l).1 4096 && Nat.blt (s0 k l).2 4096 &&
  ((s.1.testBit 0 || s.1.testBit 3) == c) && ((s.2.testBit 0 || s.2.testBit 3) == p) && (DC.testBit (vc s) == c) && (DP.testBit (vp s) == p)
set_option maxRecDepth 100000 in
theorem all_good : ((List.range 32).all fun k => (List.range 32).all fun l => [false,true].all fun p => [false,true].all fun c => good k l p c) = true := by decide +kernel
theorem use {k l : Nat} (hk : k < 32) (hl : l < 32) (p c : Bool) : good k l p c = true := by
  have a := List.all_eq_true.1 (List.all_eq_true.1 all_good k (List.mem_range.2 hk)) l (List.mem_range.2 hl)
  have b := List.all_eq_true.1 a p (by cases p <;> decide)
  exact List.all_eq_true.1 b c (by cases c <;> decide)
theorem load_emb (s : Bool) {n : Nat} (h : n % 64 = 0) : load s (emb n) = emb (n + 4*s.toNat) := by
  have z : ∀ j, j < 6 → n.testBit j = false := fun j hj => by
    have := Nat.testBit_mod_two_pow n 6 j; rw [show 2^6 = 64 from rfl, h] at this; simpa [hj] using this.symm
  have e : ∀ j, (n + 4*s.toNat).testBit j = if j = 2 then s else n.testBit j := fun j => by
    cases s
    · simp only [Bool.toNat_false, Nat.mul_zero, Nat.add_zero]; split
      · next q => rw [q]; exact z 2 (by decide)
      · rfl
    · have o : n + 4*true.toNat = n ^^^ 4 := by
        have : n = 64*(n/64) := by omega
        have l : (2^6*(n/64)) + 4 = (2^6*(n/64)) ||| 4 := Nat.two_pow_add_eq_or_of_lt (by decide) _
        have m : n ||| 4 = n ^^^ 4 := by
          apply Nat.eq_of_testBit_eq; intro j; rw [Nat.testBit_or, Nat.testBit_xor]
          by_cases q : j = 2
          · subst q; rw [z 2 (by decide)]; rfl
          · have : Nat.testBit 4 j = false := by rw [show 4 = 2^2 from rfl, Nat.testBit_two_pow]; exact decide_eq_false (fun h => q h.symm)
            rw [this]; simp
        rw [← m]; show n + 4 = _; rw [show (2^6 : Nat) = 64 from rfl, ← this] at l; exact l
      rw [o, Nat.testBit_xor, show 4 = 2^2 from rfl, Nat.testBit_two_pow]
      split
      · next q => subst q; rw [z 2 (by decide)]; rfl
      · next q => rw [decide_eq_false (fun h => q h.symm)]; simp
  funext x y z'; unfold load
  by_cases k : x = -1 ∧ y = 1 ∧ z' = 0
  · obtain ⟨rfl, rfl, rfl⟩ := k; simp [emb, In, e]
  · rw [if_neg k]; unfold emb
    by_cases i : In x y z'
    · rw [if_pos i, if_pos i, e, if_neg (by unfold In at i; omega)]
    · rw [if_neg i, if_neg i]
theorem exper_eq {P C : Sl} (hP : Only P) (hC : Only C) (oP : P 0 0 0 = true) (oC : C 0 0 0 = true) :
    ∃ k l, k < 32 ∧ l < 32 ∧ ∀ p c, exper P C p c = (emb (s1 k l p c).1, emb (s1 k l p c).2) := by
  obtain ⟨k, hk, rfl⟩ := coded hP oP; obtain ⟨l, hl, rfl⟩ := coded hC oC
  refine ⟨k, l, hk, hl, fun p c => ?_⟩
  have g := use hk hl p c
  simp only [good, Bool.and_eq_true] at g
  obtain ⟨⟨⟨⟨⟨⟨⟨g1, g2⟩, g3⟩, g4⟩, _⟩, _⟩, _⟩, _⟩ := g
  have g1 := Nat.eq_of_beq_eq_true g1; have g2 := Nat.eq_of_beq_eq_true g2
  have g3 : (s0 k l).1 < 4096 := by simpa using g3
  have g4 : (s0 k l).2 < 4096 := by simpa using g4
  have bp := toNat_le p; have bc := toNat_le c
  unfold exper; rw [run_emb 11 (by unfold code; omega) (by unfold code; omega)]
  show run (load p (emb (s0 k l).1)) (load c (emb (s0 k l).2)) 2 = _
  rw [load_emb p g1, load_emb c g2, run_emb 2 (by omega) (by omega)]; rfl
/-- **Pointer.** Two cells that were empty show the complete state, by an OR of raw slot values, whatever the ten unknown bits are. -/
theorem pointer {P C : Sl} (hP : Only P) (hC : Only C) (oP : P 0 0 0 = true) (oC : C 0 0 0 = true) (p c : Bool) :
    ((exper P C p c).1 (-1) 0 0 || (exper P C p c).1 (-1) 1 1) = c ∧ ((exper P C p c).2 (-1) 0 0 || (exper P C p c).2 (-1) 1 1) = p := by
  obtain ⟨k, l, hk, hl, e⟩ := exper_eq hP hC oP oC
  have g := use hk hl p c
  simp only [good, Bool.and_eq_true] at g
  obtain ⟨⟨⟨⟨_, g5⟩, g6⟩, _⟩, _⟩ := g
  rw [e]; exact ⟨by simpa [emb, In] using g5, by simpa [emb, In] using g6⟩
/-- the cells of the second part: everything except the two pointer cells -/
def Rest (x y z : Int) : Prop := ¬ (x = -1 ∧ y = 0 ∧ z = 0) ∧ ¬ (x = -1 ∧ y = 1 ∧ z = 1)
theorem emb_bit (n : Nat) : n.testBit 1 = emb n (-1) 0 1 ∧ n.testBit 2 = emb n (-1) 1 0 ∧ n.testBit 4 = emb n (-1) 2 0 ∧ n.testBit 5 = emb n (-1) 2 1 ∧
    n.testBit 6 = emb n 0 0 0 ∧ n.testBit 7 = emb n 0 0 1 ∧ n.testBit 8 = emb n 0 1 0 ∧ n.testBit 9 = emb n 0 1 1 ∧ n.testBit 10 = emb n 0 2 0 ∧ n.testBit 11 = emb n 0 2 1 := by
  simp [emb, In]
theorem same_bits {n m : Nat} (h : ∀ x y z, Rest x y z → emb n x y z = emb m x y z) : n &&& 4086 = m &&& 4086 := by
  have a := emb_bit n; have b := emb_bit m
  rw [h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega),
    h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega), h _ _ _ (by unfold Rest; omega)] at a
  apply Nat.eq_of_testBit_eq; intro j; rw [Nat.testBit_and, Nat.testBit_and]
  by_cases hj : j < 12
  · have : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 ∨ j = 9 ∨ j = 10 ∨ j = 11 := by omega
    obtain ⟨a1, a2, a4, a5, a6, a7, a8, a9, a10, a11⟩ := a; obtain ⟨b1, b2, b4, b5, b6, b7, b8, b9, b10, b11⟩ := b
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · simp [show Nat.testBit 4086 0 = false by decide]
    · rw [a1, b1]
    · rw [a2, b2]
    · simp [show Nat.testBit 4086 3 = false by decide]
    · rw [a4, b4]
    · rw [a5, b5]
    · rw [a6, b6]
    · rw [a7, b7]
    · rw [a8, b8]
    · rw [a9, b9]
    · rw [a10, b10]
    · rw [a11, b11]
  · have : Nat.testBit 4086 j = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (show 4086 < 2^12 by decide) (Nat.pow_le_pow_right (by decide) (by omega)))
    simp [this]
theorem mask (a b e o r : Nat) : ((a &&& e) ||| (b &&& o)) &&& r = (((a &&& r) &&& e) ||| ((b &&& r) &&& o)) := by
  apply Nat.eq_of_testBit_eq; intro j; simp only [Nat.testBit_and, Nat.testBit_or]
  cases a.testBit j <;> cases b.testBit j <;> cases e.testBit j <;> cases o.testBit j <;> cases r.testBit j <;> rfl
/-- **The rest.** If two experiments, with any preparations and any sources, look the same on all cells except the two pointer cells, the sources were the same. -/
theorem rest {P C P' C' : Sl} (hP : Only P) (hC : Only C) (oP : P 0 0 0 = true) (oC : C 0 0 0 = true)
    (hP' : Only P') (hC' : Only C') (oP' : P' 0 0 0 = true) (oC' : C' 0 0 0 = true) (p c p' c' : Bool)
    (same : ∀ x y z, Rest x y z → (exper P C p c).1 x y z = (exper P' C' p' c').1 x y z ∧ (exper P C p c).2 x y z = (exper P' C' p' c').2 x y z) :
    p = p' ∧ c = c' := by
  obtain ⟨k, l, hk, hl, e⟩ := exper_eq hP hC oP oC
  obtain ⟨k', l', hk', hl', e'⟩ := exper_eq hP' hC' oP' oC'
  have g := use hk hl p c; have g' := use hk' hl' p' c'
  rw [e, e'] at same
  have s1' := same_bits fun x y z h => (same x y z h).1
  have s2' := same_bits fun x y z h => (same x y z h).2
  simp only [good, Bool.and_eq_true, beq_iff_eq] at g g'
  obtain ⟨⟨_, gc⟩, gp⟩ := g; obtain ⟨⟨_, gc'⟩, gp'⟩ := g'
  have ec : vc (s1 k l p c) = vc (s1 k' l' p' c') := by unfold vc; rw [mask, mask, s1', s2']
  have ep : vp (s1 k l p c) = vp (s1 k' l' p' c') := by unfold vp; rw [mask, mask, s1', s2']
  exact ⟨by rw [← gp, ← gp', ep], by rw [← gc, ← gc', ec]⟩
end OneCell
#print axioms OneCell.pointer
#print axioms OneCell.rest
