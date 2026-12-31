// Independent finite controls for #2076. Node 24, no packages.
// All loop numerators, products and squared inequalities are safe integers.
// Counts follow new grids. No claim to recreate a missing script.
import assert from 'node:assert/strict'

const mod = (i,n) => ((i%n)+n)%n
const sum = a => a.reduce((u,v)=>u+v,0)
const absdiff = (a,b) => sum(a.map((v,i)=>Math.abs(v-b[i])))
const bit = (x,place) => Math.floor(x/place)%2
function mismatch(x,t,n) {
  // Integers denote indices in equal-width bins. Equal through all
  // requested bits is the final capped category.
  let j=1
  for (let scale=n/2; scale>=1; scale/=2, ++j)
    if (bit(mod(x,n),scale)!==bit(t,scale)) return j
  return j
}
function prefix() {
  let pairs=0
  for (let k=0; k<=7; ++k) {
    const n=2**k
    for (let x=-4*n; x<4*n; ++x) {
      const hist=Array(k+2).fill(0)
      const out=new Set()
      for (let t=0; t<n; ++t) {
        const j=mismatch(x,t,n)
        ++hist[j]
        // Read only through the deciding digit or resolve a known grid tie.
        const scale=2**Math.max(0,k-j)
        const carry=Number(Math.floor(t/scale)<Math.floor(mod(x,n)/scale))
        const z=(Math.floor(x/n)+carry)*n+t  // bin for Z + 1/2
        assert.ok(x<=z && z<x+n)
        out.add(z)
        ++pairs
      }
      assert.equal(out.size,n)
      for(let m=0; m<=k; ++m) assert.equal(sum(hist.slice(m+1)),n/2**m)
    }
  }
  return pairs
}
function carry(x,t,n) {
  return Math.floor(x/n)+Number(t<mod(x,n))
}
function clockGap(x,y,n,flag,rows) {
  const mass=sum(rows[0])
  let diff=0
  for (let t=0;t<n;++t)
    diff += carry(x,t,n)===carry(y,t,n)
      ? absdiff(rows[flag(x,t)],rows[flag(y,t)]) : 2*mass
  return diff/2
}
function flags() {
  const n=256
  const noises=[
    [[4,0],[0,4]], [[3,1],[1,3]], [[2,2],[2,2]], [[1,3],[3,1]],
    [[3,0,1],[0,2,2]]
  ]
  let cases=0
  for(let m=1;m<=4;++m) for(let j=0;j<16;++j) for(const rows of noises) {
    const h=j*8, w=n/2**m, alpha=absdiff(...rows)/2, mass=sum(rows[0])
    assert.equal(sum(rows[1]),mass)
    const flag=(x,t)=>Number(mismatch(x,t,n)>m)
    for(let d=1;d<=5;++d) {
      const x=-h-d, y=-h
      // Source lies inside one bin if unaligned. At target the differing
      // bins include the arc on which the carries already separate.
      const before=clockGap(x,y,n,flag,rows)
      const after=clockGap(-d,0,n,flag,rows)
      assert.equal(after,d*mass+(2*w-d)*alpha)
      let redraw=0, retain=0
      for(let t=0;t<n;++t) {
        const u=mod(t+h,n)
        assert.equal(carry(x,t,n)*n+t+h,carry(x+h,u,n)*n+u)
        const target=rows[flag(x+h,u)]
        redraw+=absdiff(rows[0],target)
        retain+=absdiff(rows[flag(x,t)],target)
      }
      assert.equal(redraw,2*w*alpha)
      if(h%w===0) {
        assert.equal(retain,0)
        assert.equal(before,after)
      } else {
        assert.equal(before,d*mass)
        assert.equal(after-before+d*alpha,redraw)
      }
      ++cases
    }
  }
  return cases
}
function capped() {
  let cases=0
  for(let cap=2;cap<=9;++cap) {
    const n=2**(cap-1)
    for(let mask=0;mask<2**cap;++mask) {
      const report=j=>bit(mask,2**(j-1))
      let jump=0, formula=0
      const hist=[0,0]
      for(let t=0;t<n;++t) {
        const a=report(mismatch(n/2-1,t,n)), b=report(mismatch(n/2,t,n))
        jump+=Math.abs(a-b)
        hist[0]+=a
        hist[1]+=b
      }
      for(let j=2;j<=cap;++j)
        formula+=Math.abs(report(j)-report(1))*(j===cap ? 2 : 2*n/2**j)
      assert.equal(hist[0],hist[1])
      assert.equal(jump,formula)
      assert.equal(jump===0,mask===0||mask===2**cap-1)
      ++cases
    }
  }
  return cases
}
function samples() {
  // Integers code Z+1/2. For every draw pair check the joint stop rule.
  const n=16
  let cases=0
  for(let x=-6;x<=6;++x) {
    const tails=Array(5).fill(0)
    const points=[]
    for(let t=0;t<n;++t) for(let u=0;u<n;++u) {
      const j=Math.max(mismatch(x,t,n),mismatch(x,u,n))
      for(let m=0;m<j;++m) ++tails[m]
      points.push([n*carry(x,t,n)+t,n*carry(x,u,n)+u])
    }
    for(let m=0;m<=4;++m) assert.equal(tails[m],n*n-(n-n/2**m)**2)
    for(let h=0;h<=18;++h) {
      const overlap=points.filter(([a,b])=>a>=x+h && b>=x+h).length
      assert.equal(overlap,Math.max(0,n-h)**2)
      ++cases
    }
  }
  return cases
}
// Exact finite partition inequality in BOUNDS.md. All compositions of 16.
// phi(l/n) scaled by n is a sum of minimum lengths and a geometric tail.
function partitions() {
  const n=16
  let cases=0, equal=0
  for(let mask=0;mask<2**(n-1);++mask) {
    const parts=[]
    let start=0
    for(let j=1;j<=n;++j) if(j===n || bit(mask,2**(j-1))) {
      parts.push(j-start)
      start=j
    }
    const phi=l=>sum([8,4,2,1].map(v=>Math.min(v,l)))+1
    const cost=sum(parts.map(phi))-n
    const peak=n-Math.max(...parts)
    assert.ok(cost>=2*peak)
    if(cost===2*peak) ++equal
    const A=sum(parts.map(l=>l*(n-l))), B=n*cost
    assert.ok(4*B>=A && (4*B-A)**2>=12*B**2)
    ++cases
  }
  return {cases,equal}
}
// A carry-sensitive alternative. Only R_2 differs. The threshold-only
// record allows a toggled quarter shift. The full law must gain variation.
function carryControl() {
  const n=64,h=n/4, rows=[[1,0],[0,1]]
  const flag=(x,t)=>Number(mismatch(x,t,n)===2)
  const toggle=i=>i^h
  for(let x=0;x<n;++x) for(let t=0;t<n;++t) {
    const u=toggle(mod(toggle(t)+h,n))
    assert.equal(flag(x,t),flag(x+h,u))
  }
  const x=1,y=2*h-1
  const increase=clockGap(x+h,y+h,n,flag,rows)-clockGap(x,y,n,flag,rows)
  assert.ok(increase>=2*h-2)
  return increase
}
const result={prefix:prefix(),noisy:flags(),capped:capped(),two:samples(),
  partitions:partitions(),quarterGainOver64:carryControl()}
assert.deepEqual(result,{prefix:174760,noisy:1600,capped:1020,two:247,
  partitions:{cases:32768,equal:2},quarterGainOver64:30})
console.log(JSON.stringify(result))
