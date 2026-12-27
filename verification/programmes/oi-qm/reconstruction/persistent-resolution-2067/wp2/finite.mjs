// A separate finite controller check. Compare a privately shortened
// pipeline followed by the tip's independent tail with a public decoder
// driven solely by the two accepted packets. All arithmetic integral.
import assert from 'node:assert/strict'

const bits=4, n=2**bits, blank=-1
function digit(w,i) { return (w >> (bits-i)) & 1 }
function signed(q,i) { return i<=Math.abs(q)?Math.sign(q):0 }
function activate(q,x) {
  // Include extra unused rows. No stopping marker is an input.
  let old=Array(bits+4).fill(false)
  for(let t=0;t<bits+3;++t) {
    const next=old.slice()
    for(let i=1;i<=bits+2;++i)
      next[i]=i===1 || (i<=bits && digit(x,i)===1) || signed(q,i-1)!==0 || old[i+1]
    old=next
  }
  const L=old.lastIndexOf(true)
  assert.ok(old.slice(1,L+1).every(Boolean))
  assert.ok(Math.abs(q)+1<=L && x%2**(bits-L)===0 && L<bits)
  return L
}
function publicDigit(z,i) {
  const j=Math.floor(z/n)
  return (signed(j,i)+1)*2+digit(z-n*j,i)
}
function packet(q,x,v) {
  const start=q*n+x
  return start+((v-x+n)%n)
}
function world(q,x,L,words,mode) {
  // At tick zero accept the first packet. A second request can arrive
  // before the switch, after it or after a data-dependent delay.
  const registers=()=>Array(L+2).fill(blank)
  const rows=Array.from({length:L+1},(_,i)=>Array(2*i+1).fill(blank))
  let cmp=registers(), launch=registers(), ret=registers()
  const signedWord=Array.from({length:L+2},(_,i)=>signed(q,i))
  const marker=mode===0?1:mode===1?4:2+digit(words[0],1)
  // The adaptive marker depends on a first digit already received.
  const origins=[0,marker], out=[], expected=[]
  for(let tick=-8*L-8;tick<=2*(marker+bits);++tick) {
    const c=registers(), a=registers(), r=registers()
    c[L+1]=0
    if(tick>=0 && tick%2===0) {
      const s=tick/2
      const call=Number(s>=marker), i=s-origins[call]
      const v=words[call]
      if(!i) {
        a[0]=cmp[1]
        assert.equal(a[0],Number(v<x))
        out.push('start')
        expected.push('start')
      } else {
        // Coupled fair tail. This digit was absent from the comparison.
        assert.equal(ret[1]===blank,i>L)
        out.push(ret[1]===blank ? 2+digit(v,i) : ret[1])
        expected.push(publicDigit(packet(q,x,v),i))
      }
    }
    for(let i=1;i<=L;++i) {
      const pos=origins.indexOf((tick+i)/2)
      const v=pos<0?((tick+i)&1):digit(words[pos],i)
      const b=digit(x,i)
      c[i]=v===b?cmp[i+1]:b
      rows[i].unshift(v)
      rows[i].pop()
      a[i]=launch[i-1]
      if(a[i]===blank) r[i]=ret[i+1]
      else {
        const j=a[i]===0?signedWord[i]:
          signedWord[i+1]===-1?-1:i===1?Number(signedWord[1]>=0):Number(signedWord[i-1]===1)
        r[i]=2*(j+1)+rows[i][2*i]
      }
    }
    cmp=c; launch=a; ret=r
  }
  assert.deepEqual(out,expected)
  if(mode===2) assert.equal(marker,2+(out[1]&1))
}
let runs=0
const activations=[0,0,0,0]
for(let q=-2;q<=2;++q) for(let x=0;x<n;x+=2) {
  const L=activate(q,x)
  ++activations[L]
  const support=new Set()
  for(let v=0;v<n;++v) {
    support.add(packet(q,x,v))
    for(let w=0;w<n;++w) for(let mode=0;mode<3;++mode) {
      world(q,x,L,[v,w],mode)
      ++runs
    }
  }
  assert.equal(support.size,n)
}
assert.equal(runs,30720)
assert.deepEqual(activations,[0,2,10,28])
// Leakage control. A public switch time would distinguish identical
// packets at two settings. On the private link they agree exactly.
assert.equal(packet(0,0,10),packet(0,2,10))
assert.notEqual(activate(0,0),activate(0,2))
console.log(JSON.stringify({runs,activations}))
