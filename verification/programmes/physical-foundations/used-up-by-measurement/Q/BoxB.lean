import BoxTable
/-! open and order-free, lines 105 to 209 -/
theorem Q.Box.ok2B : Q.Box.al 105 (fun i => Q.Box.c2 (105 + i)) = true := by decide +kernel
