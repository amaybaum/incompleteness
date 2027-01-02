import BoxTable
/-! open and order-free, lines 0 to 104 -/
theorem Q.Box.ok2A : Q.Box.al 105 (fun i => Q.Box.c2 (0 + i)) = true := by decide +kernel
