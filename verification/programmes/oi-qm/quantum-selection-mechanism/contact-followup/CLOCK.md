# How fast must an autonomous jump mechanism run?

Coordinator's independent test for #2131. Before comparing the three returns. Prediction from a timing argument, with no data fitted. A hidden clock can mimic a coherent transfer fringe over a finite window. Uniform accuracy over *the whole fringe* forces the maximum microscopic event rate to grow at least in proportion to observation time divided by probability error. Counting the terminal success alone misses this scaling.

## Domain and result

Take an arbitrary time-homogeneous classical pure jump process with total exit rate at most $\Lambda$ on every reachable complete state, including all participating apparatus. A common preparation initializes each experiment. The read is a fixed function into $[0,1]$ giving the conditional chance of an affirmative answer. It receives no extra elapsed time input. An external experimenter may sample at any time. No finite bound on hidden state count, no reversibility or Markov assumption on the *observed* state. The complete process must admit uniformization at rate $\Lambda$. This includes ordinary finite continuous-time Markov chains with bounded rates.

Use dimensionless time $x=\kappa t$ for the independently calibrated contact rate $\kappa>0$. Put $L=\kappa T$, $\lambda=\Lambda/\kappa$. Suppose the read probability obeys

$$
 |p(x)-\sin^2 x|\le\epsilon\quad (0\le x\le L).
$$

For $0<\epsilon\le 1/256$ and $L\ge 2\pi$, necessarily

$$
 \lambda\ \ge\ \frac{L\log(6/5)}{36\epsilon}.
$$

A finite cyclic construction suffices with $\lambda\le L/\epsilon+1$ in this regime. The constants are loose. The scaling is sharp for this observable, with no claim of simulating arbitrary qubit operations. Exact zero error through the first full transfer is impossible at finite rate.

## Three sample times suffice for the obstruction

Propose events at rate $\lambda$, retaining the same state when a proposal is thinned away. With the generator in dimensionless time $G$, the embedded transition is $I+G/\lambda$. Thus with some $0\le q_n\le1$,

$$
 p(x)=e^{-\lambda x}\sum_{n\ge0} q_n (\lambda x)^n/n!.
$$

The probability of zero proposals is positive. If $p(0)=0$, this already excludes reaching one at any finite time. Even with error, the peak requires $\lambda\pi/2\ge\log((1-\epsilon)/\epsilon)$. The constant process is excluded.

For $0<x<y<z$ with $y^2=xz$, Cauchy-Schwarz term by term gives

$$
 p(y)^2\le p(x)p(z)\exp[\lambda(x+z-2y)].
$$

Choose $x$ the largest multiple of $\pi$ at or below $L-1$, so $x\ge\pi$ and $x\ge L/4$ since $L-1-\pi\ge L/4$. Put $h=3\sqrt\epsilon$, $y=x+h$, $z=x+2h+h^2/x$. Then $z\le L$ and $x+z-2y=h^2/x$. At these times $p(x)\le\epsilon$, $p(y)\ge 7\epsilon$ since $\sin h\ge h(1-h^2/6)$, and $p(z)\le 40\epsilon$ since $2h+h^2/x\le(6+9/(16\pi))\sqrt\epsilon$. Consequently $\exp(\lambda h^2/x)\ge49/40>6/5$. Substitution proves the bound. Only these three times need to be accurate, but they approach a late trough on the scale $\sqrt{\epsilon}/\kappa$. Imperfect timing and read calibration must be priced in the probability error. The theorem does not extract derivatives from finite observations.

## A clock matching the order

Use $N$ cyclic states, initialized at 0, each jumping to the next at common rate $\lambda=2/\sin(2\pi/N)$. Read state $j$ with probability $(1-\cos(2\pi j/N))/2$. The Poisson generating function gives

$$
 p(x)=\frac{1-e^{-2x\tan(\pi/N)}\cos(2x)}2 .
$$

The error throughout is at most $L\tan(\pi/N)$. Take $N=\lceil\pi/\arctan(\epsilon/L)\rceil$. Writing $a=\pi/N$ gives $\lambda=\cot a+\tan a\le N/\pi+\epsilon/L\le L/\epsilon+1$, using $1/\arctan u\le 1/u+u$ for $u>0$ in the stated range. This clock has stochastic autonomous motion and a deliberately designed meter. Even the phase becomes accessible to an enlarged reader that resolves its state. It proves attainability for a single time trace only.

**Physical price.** In dimensional units the required rate is of order $\kappa^2 T/\epsilon$. The bound applies to a common upper bound on the total event rate within the complete simulation, not the number of states, amount of entropy, energy or rate of each individual site. A growing volume of independently active sites may pay it. A deterministic continuous clock, synchronized external switches, time-dependent sensing, unbounded rates or dynamics without the above positive Poisson mixture need not obey it. The result constrains one route to a microscopic explanation. It does not rule out local worlds generally.
