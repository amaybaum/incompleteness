// Exact small-grid controls for PREFIX.md and CONTROLLER.md.
// All numbers are small integers or binary fractions. No tolerance.
import assert from 'node:assert/strict'

const frac = x => x - Math.floor(x)
const bit = x => Math.floor(2 * frac(x))
const signs = [-1, 1]

// First compare against the whole feasible range. Ask for another
// signal bit only if both decisions are still possible.
function finiteReader(k, bin, nextBit) {
  let lo = 0, width = 2**k, reads = 0
  while (lo <= bin && bin < lo + width - 1) {
    width /= 2
    lo += nextBit() * width
    ++reads
  }
  return {reads, above: bin < lo}
}

// The unknown-length reader has no access to k, including at m = k.
// Record only whether it has stopped by each tested prefix.
function matching(u, t, k) {
  let m = 0
  while (m < k && bit(u) === bit(t)) {
    ++m
    u *= 2
    t *= 2
  }
  return m
}

function record(x, s, t) {
  const E = frac(0.5 + s*t)
  return {s, E, A: Math.floor(s*x + 0.5 - E)}
}

const sample = ({s, A, E}) => s*(A+E)

function costs() {
  let cases = 0, tails = 0
  for (let k = 0; k <= 7; ++k) {
    const n = 2**k
    for (let i = 0; i < n; ++i) {
      const u = i/n
      const finite = Array(k+1).fill(0), stream = Array(k+1).fill(0)
      let sum = 0
      for (let j = 0; j < n; ++j) {
        // Each open bin gives the same answers and tails up to depth k.
        const t = (j+(k === 0 ? 0.25 : 0.5))/n
        let digit = u
        const {reads, above} = finiteReader(k, j, () => {
          const b = bit(digit)
          digit *= 2
          return b
        })
        assert.ok(reads <= k)
        assert.equal(above, i > j)
        sum += reads
        const equal = matching(u, t, k)
        for (let m = 0; m <= k; ++m) {
          if (reads > m) ++finite[m]
          if (equal >= m) ++stream[m]
        }
        for (const s of signs) {
          const q = i % 3 - 1
          const {A, E} = record(q+u, s, t)
          assert.equal(A, s*q + Math.floor(0.5-E) + s*Number(above))
        }
        ++cases
      }
      for (let m = 0; m <= k; ++m) {
        assert.equal(stream[m], n/2**m)
        assert.equal(finite[m], n/2**m - 1)
        ++tails
      }
      assert.equal(sum, 2*n - k - 2)
    }
  }
  return {cases, tails}
}

// Physical shift uses only the stored triple, leaving the tail intact.
function shift({s, A, E}, j, r) {
  const b = 2**r
  const w = b*A + Math.floor(b*E) + s*j
  return {s, A: Math.floor(w/b), E: frac(w/b) + frac(b*E)/b}
}

function timing() {
  let cells = 0, contrasts = 0, stale = 0, conditional = 0
  const n = 32
  for (const s of signs) for (let i = 0; i < n; ++i) {
    const x = i/n
    let early = 0
    for (let j = 0; j < n; ++j) {
      const t = (j+0.5)/n
      const z = sample(record(x, s, t))
      const stopped = matching(x, t, 1) === 0
      if (stopped) ++early
      assert.equal(bit(z) ^ Number(!stopped), bit(x))
      assert.equal(stopped, Math.floor(2*z) === Math.floor(2*x))
      // Use only the surviving triple and one timing flag to choose
      // an integer translation. Check the complete target and inverse.
      const b = bit(z) ^ Number(!stopped)
      const changed = shift(record(x, s, t), b, 0)
      assert.deepEqual(changed, record(x+bit(x), s, t))
      assert.equal(matching(x+bit(x), t, 1) === 0, stopped)
      const undo = bit(sample(changed)) ^ Number(!stopped)
      assert.deepEqual(shift(changed, -undo, 0), record(x, s, t))
      ++conditional
      ++cells
    }
    assert.equal(early, n/2)
    // Full triple TV from the differing conditional A values at fixed s,E.
    for (let h = 0; h <= n+1; ++h) {
      let different = 0
      for (let j = 0; j < n; ++j) {
        const t = (j+0.5)/n
        if (record(x, s, t).A !== record(x+h/n, s, t).A) ++different
      }
      assert.equal(different, Math.min(n, h))
      ++contrasts
    }
  }
  for (const s of signs) for (let j = 0; j < n; ++j) {
    const t = (j+0.5)/n
    const x = 0.25
    const stopped = matching(x, t, 1) === 0
    const moved = shift(record(x, s, t), 1, 2)
    assert.deepEqual(moved, record(0.5, s, frac(t+0.25)))
    if ((bit(sample(moved)) ^ Number(!stopped)) !== bit(0.5)) ++stale
  }
  assert.equal(stale, n) // Half of the two signs times n bins.
  assert.notEqual(1 + bit(1), 2*(0.5 + bit(0.5)))
  return {cells, contrasts, conditional, stale, trials: 2*n}
}

// Conditional on sign and threshold bin, both A and the visible flag
// are deterministic. Their pair differs on precisely the TV contribution.
function deadlines() {
  const n = 64
  let aligned = 0, unaligned = 0
  for (let m = 1; m <= 5; ++m) for (let h = 0; h < n; ++h) {
    const w = n/2**m, step = h/n
    const late = (x,t) => matching(x,t,m) === m
    for (const s of signs) {
      let before = 0, after = 0, cleared = 0, kept = 0
      for (let j = 0; j < n; ++j) {
        const t = (j+0.5)/n
        const movedT = frac(t+step)
        const different = (x,y,v) =>
          record(x,s,v).A !== record(y,s,v).A || late(x,v) !== late(y,v)
        before += Number(different(-step-1/n, -step, t))
        after += Number(different(-1/n, 0, movedT))
        for (const x of [-step-1/n, -step]) {
          const moved = shift(record(x,s,t),h,6)
          assert.deepEqual(moved, record(x+step,s,movedT))
          cleared += Number(late(x+step,movedT))
          kept += Number(late(x,t) !== late(x+step,movedT))
        }
      }
      assert.equal(after, 2*w)
      assert.equal(cleared, 2*w)
      if (h % w === 0) {
        assert.equal(before, after)
        assert.equal(kept, 0)
        ++aligned
      } else {
        assert.equal(before, 1)
        assert.ok(kept > 0)
        ++unaligned
      }
    }
  }
  return {aligned, unaligned}
}

// One block of the autonomous enumeration. Use all one- and two-letter
// words over reflection and the indicated commands, including aliases.
function renewal() {
  const letters = [null]
  for (let j = -1; j <= 1; ++j)
    for (let r = 0; r <= 2; ++r) letters.push([j,r])
  let cycles = 0
  function apply(z, a, dir) {
    return a === null ? {...z, s: -z.s} : shift(z, dir*a[0], a[1])
  }
  for (const a of letters) for (const b of [undefined, ...letters]) {
    const word = b === undefined ? [a] : [a,b]
    for (const s of signs) for (const A of [-2,0,1]) for (let i = 0; i < 8; ++i) {
      const start = {s, A, E: (i+0.5)/8}
      let z = start, ideal = sample(z)
      for (const op of word) {
        z = apply(z, op, 1)
        ideal = op === null ? -ideal : ideal + op[0]/2**op[1]
        assert.equal(sample(z), ideal)
        assert.ok(z.E >= 0 && z.E < 1)
      }
      const answer = Number(sample(z) < 0.25)
      assert.equal(answer, Number(ideal < 0.25))
      for (const op of word.toReversed()) z = apply(z, op, -1)
      assert.deepEqual(z, start)
      ++cycles
    }
  }
  return cycles
}

const results = {costs: costs(), timing: timing(), deadlines: deadlines(), cycles: renewal()}
assert.deepEqual(results, {
  costs: {cases: 21845, tails: 1793},
  timing: {cells: 2048, contrasts: 2176, conditional: 2048, stale: 32, trials: 64},
  deadlines: {aligned: 124, unaligned: 516},
  cycles: 5280
})
console.log(JSON.stringify(results))
