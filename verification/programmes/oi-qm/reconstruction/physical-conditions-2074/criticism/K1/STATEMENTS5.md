# Fifth sheet (author's folder: C4). Own work first, OWN5.md; result into VERDICT5.md. This is the round's main candidate: try hard to break it.
Setting. A = carrier; B = device, ARBITRARY: nothing is assumed about its size, shape or readings. Accessible states only.
 W  A's states form a disc (also conditional on any record made elsewhere); for every t the reading X_t=cos t Z + sin t X is available and sharp.
 L  Joint statistics of local readings fix a pair state and don't depend on what is chosen on the other side. Processes respect mixtures.
 R  A process T from a ready device state r0: T(a_i x r0)=a_i x r_i for the two certain states a_1,a_2 of Z; a device record e tells r_1 from r_2 without error.
 U  One process R_u from pairs to A, applicable to every pair state, also to a FRESH A next to the device. It restores a_1,a_2 after T, and returns the certain states x_+,x_- of X with mean length V along x.
K5.1 (main) Then some device record g gives CHSH(X_t,X_-t; e,g) >= 2 sqrt(1+V^2), and every CHSH value of the pair is <= 2 sqrt2. V=1: exactly 2 sqrt2.
K5.2 (errors) If e errs with probability eps for a_1, a_2 and undoing returns them with deficit at most delta: CHSH >= 2 sqrt((1-2eps)^2+(V-sqrt(2 delta))^2) for V>=sqrt(2 delta).
K5.3 Dropping any one of W, L, U allows a world with S<=2.
K5.4 Coins between two-member remote choices add no constraint; with all turned two-member choices silent, odd device records and S=4 are possible if W isn't required conditional on records.
Judge: which premise contains entanglement already? Is shared noise (your own find: click depends on noise that Alice's outcome also uses) excluded, and by which premise? What does the theorem say that "undoable records need entanglement" (Richens, Selby, Al-Safi) doesn't?
