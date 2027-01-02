import BoxTable
/-! open and order-free, lines 210 to 314 -/
theorem Q.Box.ok2C : Q.Box.al 105 (fun i => Q.Box.c2 (210 + i)) = true := by decide +kernel
