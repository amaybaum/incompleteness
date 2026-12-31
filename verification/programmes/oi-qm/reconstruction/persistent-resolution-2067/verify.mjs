// Run with node verify.mjs. All arithmetic is integer or exactly dyadic.
// No rounded tolerance. Throw before reporting any verdict on a failed control.
function check(ok, name) {
  if (!ok) throw Error(name)
}
function add(map, key, n) {
  const value = (map.get(key) || 0) + n
  if (value === 0) map.delete(key)
  else map.set(key, value)
}
function mod(k, n) {
  return ((k % n) + n) % n
}

// Truncations with rational left endpoints a/b, including negative ones.
// Scale the full target length to a block of 2^limit integer microcells.
function refinement() {
  let cases = 0
  for (let m = 0; m < 4; ++m) for (const b of [3, 5, 8, 11]) {
    for (let a = -2*b; a <= 2*b; ++a) for (let limit = 1; limit <= 7; ++limit) {
      const size = 2**limit, num = a * 2**m, cells = new Set()
      // Floor via integer remainder, including for negative numerators.
      const prefix = j => (num*2**j - mod(num*2**j,b))/b
      for (let j = 1; j <= limit; ++j) {
        const old = prefix(j-1), bit = prefix(j)-2*old
        const k = 2*old + (bit ? 2**j : 1), scale = size / 2**j
        for (let t = k*scale; t < (k+1)*scale; ++t) {
          check(!cells.has(t), "double count")
          check(t*b >= size*num && (t+1)*b <= size*(num+b), "containment")
          cells.add(t)
        }
      }
      check(cells.size === size-1 && Math.max(...cells)-Math.min(...cells)+1 === cells.size, "core")
      ++cases
    }
  }
  return cases
}

// The three entries are lower edge, length and probability.
// For these dyadic targets the aligned tail is itself one uniform cell.
// Collapse it only for the observable calculation, never to infer hidden depth.
function mixture(left, length, weight) {
  const cells = []
  let old = Math.floor(left/length)
  for (let j = 1; j <= 10; ++j) {
    const unit = length / 2**j
    const next = Math.floor(left/unit)
    const k = 2*old + (next === 2*old ? 1 : 2**j)
    cells.push([k*unit, unit, weight/2**j])
    if (j >= 2 && next*unit === left) {
      cells.push([left, unit, weight/2**j])
      return cells
    }
    old = next
  }
  throw Error("unaligned test input")
}

function composition() {
  let cases = 0
  const ops = ["reflect", "clip", -3/8, 1/4]
  for (let i = -9; i <= 9; ++i) for (const a of ops) for (const b of ops) for (const c of ops) {
    let y = i/4, law = mixture(y-.5, 1, 1)
    for (const op of [a,b,c]) {
      law = law.flatMap(([x,d,w]) => {
        if (op === "reflect") return [[-x-d,d,w]]
        if (op === "clip") return [[mod(x,1) - (x < 0 ? 1 : 0),d,w]]
        return mixture(x+op,d,w)
      })
      if (op === "clip") y = Math.max(-.5, Math.min(.5,y))
      else if (op === "reflect") y = -y
      else y += op
    }
    const jumps = new Map()
    for (const [x,d,w] of law) {
      add(jumps,x,w/d)
      add(jumps,x+d,-w/d)
    }
    check(jumps.size === 2 && jumps.get(y-.5) === 1 && jumps.get(y+.5) === -1, "decoded density")
    ++cases
  }
  // Raw stopping depths. The first coin is a head on half the strings.
  // Two additional calls strictly raise the depth on every completion.
  const depth = bits => bits.indexOf("1")+1
  const prefixes = Array.from({length:16}, (_,k) => k.toString(2).padStart(4,"0"))
  check(prefixes.filter(b => depth(b) === 1).length === 8, "one-bit flag")
  for (const a of prefixes) for (const b of prefixes) for (const c of prefixes) {
    const js = [a,b,c].map(depth)
    if (!js.includes(0)) check(js.reduce((x,y) => x+y) >= 3, "inverse leaks depth")
  }
  return cases
}

// Bin e contains the first three bits of the unchanged uniform fraction.
// For the eighth-grid data its lower tail never affects these operations.
function oriented() {
  let cases = 0
  for (let i = -20; i <= 20; ++i) for (let a = -11; a <= 11; ++a) {
    for (const s of [-1,1]) for (let e = 0; e < 8; ++e) {
      const integer = (x,sign,bin) => Math.floor((sign*x+4-bin-1)/8)
      const k = integer(i,s,e)
      check(integer(-i,-s,e) === k,"reflection")
      const moved = 8*k+e+s*a
      check(integer(i+a,s,mod(moved,8)) === Math.floor(moved/8),"complete law")
      check(moved-s*a === 8*k+e,"physical inverse")
    }
    ++cases
  }
  return cases
}

function pop(x) {
  return x.toString(2).split("1").length-1
}

// Exact BigInt weights. Compare ordered observations independently
// with the count expression, before applying a second-moment bound.
function program() {
  let cases = 0
  for (let m = 1; m <= 4; ++m) for (const [p,q] of [[0n,1n],[1n,2n],[1n,1n],[4n,1n],[1n,0n]]) {
    const n = 2*m-1, N = 2**n
    const weights = mask => p**BigInt(pop(mask)) * q**BigInt(n-pop(mask))
    const law = k => {
      const rows = new Map()
      for (let w = 0; w < N; ++w) if (pop(w) === k) for (let z = 0; z < N; ++z) {
        const outcome = z*N + (z & w)
        rows.set(outcome,(rows.get(outcome) || 0n) + weights(z))
      }
      return rows
    }
    const u = law(m), v = law(m-1)
    const sum = rows => [...rows.values()].reduce((a,b) => a+b,0n)
    const mass = sum(u)
    check(mass === sum(v) && mass > 0n,"normalization")
    let l1 = 0n
    for (const z of new Set([...u.keys(),...v.keys()])) {
      const delta = (u.get(z) || 0n)-(v.get(z) || 0n)
      l1 += delta < 0n ? -delta : delta
    }
    if (q === 0n) check(l1 === 2n*mass,"disjoint")
    else {
      if (p === 0n) check(l1 === 0n,"identical")
      // Coefficients of (q + p*x)^m, where p,q are unnormalized.
      let row = [1n]
      for (let k = 1; k <= m; ++k) row = Array.from({length:k+1},
        (_,i) => (row[i] || 0n)*q + (row[i-1] || 0n)*p)
      let moment = 0n
      for (let i = 0; i <= m; ++i) for (let j = 0; j <= m; ++j)
        moment += BigInt(Math.abs(i-j))*row[i]*row[j]
      check(l1*BigInt(m)*q*(p+q)**BigInt(2*m-1) === moment*mass,"ordered vs counts")
      check(BigInt(2*m)*q*l1*l1 <= 4n*mass*mass*p,"moment inequality")
    }
    ++cases
  }
  return cases
}

function rounding() {
  let cases = 0
  for (let bits = 2; bits <= 5; ++bits) for (let i = -10; i <= 10; ++i) {
    const mesh = 2**(-bits), x = i*mesh/2
    for (const r of [0,1,3,7]) {
      const gap = Math.min(1, Math.abs((r+1)*(x-Math.round(x/mesh)*mesh)))
      const cap = Math.min(1,(r+1)*mesh/2)
      check(gap <= cap && (i%2 === 0 || gap === cap),"rounding")
      ++cases
    }
  }
  return cases
}

const checked = {refinements:refinement(), compositions:composition(), dyadic_shifts:oriented(),
  ordered_program_comparisons:program(), rounding:rounding()}
console.log(JSON.stringify({checked, passed:true}))
