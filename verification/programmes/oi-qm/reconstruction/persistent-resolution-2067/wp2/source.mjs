// A finite wedge with zero-padded setting, warmed before slot zero.
// Compare two descriptions. The reference receives no internal clock,
// raw decision bit, comparison prefix or site records.
import assert from 'node:assert/strict'

const k=3, n=2**k, slots=6, idle=-1, start=-2, none=-3
const digit=(word,i)=>Math.floor(word/2**(k-i))%2
const zeros=()=>Array(k+2).fill(0)
const blank=()=>Array(k+2).fill(none)
function outDigit(q,i) {
  return i<=Math.abs(q) ? Math.sign(q) : 0
}
function localCarry(Q,i,b) {
  if(!b) return Q[i]
  if(Q[i+1]===-1) return -1
  if(i===1) return Number(Q[1]>=0)
  return Number(Q[i-1]===1)
}
function symbol(sign,bit) {
  return 2*(sign+1)+bit
}
function request(policy,s,old) {
  if(s>=3) return false
  if(policy<8) return !!(policy&(1<<s))
  return s===0 || (s===2 && old>=0 && (old%2===0))
}
// Lattice time r runs at two ticks per slot. Negative ticks fill delay
// lines and comparisons. Incoming digits irrelevant to tested diagonals
// can be varied without changing the required public transcript.
function lattice(q,x,words,policy,noise) {
  const Q=zeros().map((_,i)=>outDigit(q,i))
  const delays=Array.from({length:k+1},(_,i)=>Array(2*i+1).fill(noise))
  let C=zeros(), A=blank(), R=blank()
  const log=[]
  for(let r=-k;r<=2*(slots-1);++r) {
    const c=zeros(), a=blank(), rr=blank()
    if(r>=0 && r%2===0) {
      const yes=request(policy,r/2,log.at(-1))
      a[0]=yes?C[1]:none
      log.push(yes?start:R[1]===none?idle:R[1])
    }
    for(let i=1;i<=k;++i) {
      const s=(r+i)/2
      const bit=Number.isInteger(s)&&s>=0&&s<3 ? digit(words[s],i) : noise
      const u=digit(x,i)
      c[i]=bit===u?C[i+1]:u
      const line=delays[i]
      for(let j=2*i;j>0;--j) line[j]=line[j-1]
      line[0]=bit
      a[i]=A[i-1]
      rr[i]=a[i]===none ? R[i+1] : symbol(localCarry(Q,i,a[i]),line[2*i])
    }
    C=c; A=a; R=rr
  }
  return log
}
function packet(q,x,v) {
  // Index of the k-bit bin of Z+1/2. No arithmetic in the simulator
  // needs the setting after this scalar is supplied at an accepted call.
  const code=q*n+v+(v<x?n:0)
  assert.ok(code>=q*n+x && code<q*n+x+n)
  return code
}
function receiver(getPacket,policy) {
  const log=[]
  let active=false, i=0, z
  for(let s=0;s<slots;++s) {
    if(request(policy,s,log.at(-1))) {
      z=getPacket(s)
      i=0
      active=true
      log.push(start)
    } else if(active && i<k) {
      ++i
      log.push(symbol(outDigit(Math.floor(z/n),i),digit(z-n*Math.floor(z/n),i)))
    } else log.push(idle)
  }
  return log
}
let cases=0, traces=0
for(let x=0;x<n;++x) for(let seed=0;seed<n**3;++seed) {
  const words=[seed%n,Math.floor(seed/n)%n,Math.floor(seed/n**2)]
  for(let q=-2;q<=2;++q) for(let policy=0;policy<=8;++policy) {
    const wanted=receiver(s=>packet(q,x,words[s]),policy)
    for(const noise of [0,1]) {
      assert.deepEqual(lattice(q,x,words,policy,noise),wanted)
      ++traces
    }
    ++cases
  }
}
// Attack tests. Same sample and opposite private carry. An extra
// first-match latch in an overlapping pair is also distinguishable.
assert.equal(packet(-1,6,4),packet(0,2,4))
assert.notEqual(4<6,4<2)
assert.equal(packet(0,3,1),packet(0,4,1))
assert.notEqual(digit(1,1)===digit(3,1),digit(1,1)===digit(4,1))
let renewed=0
for(const x of [0,1]) for(const bit of [0,1]) for(const tail of [0,1]) {
  let I=0, work=0
  I=(I+x+bit)%4
  work^=(I%2)^bit
  assert.equal(work,x)
  assert.equal(Math.floor((I+tail/2-1))+1,I)
  work^=(I%2)^bit
  I=(I+4-x-bit)%4
  assert.deepEqual([I,work],[0,0])
  ++renewed
}
assert.deepEqual([cases,traces,renewed],[184320,368640,8])
console.log(JSON.stringify({cases,traces,renewed}))
