import Build
open OIBridge.Cells OIBridge.Cells.World
/-- no extra argument: for every native Common, the square test is R4 with R5 -/
theorem native {W : World} {Z : W.Labels} (H : Common W Z) :
    NativeAccess.Square H ↔ StrongLink Z H.X ∧ ThreeEven H.X :=
  NativeAccess.viaData (NativeAccess.data H)
#check @native
#print axioms native
