// Check the exact offline script in the article using Node 18+.
const assert=require("node:assert/strict"), fs=require("node:fs"), path=require("node:path")
const text=fs.readFileSync(path.join(__dirname,"lab.html"),"utf8")
const sections=[...text.matchAll(/<script[^>]*>([^]*?)<\/script>/g)].map(m=>m[1])
assert.equal(sections.length,2)
const simulate=Function(sections[0]+"\nreturn simulate")()
let cases=0
for(let mode of ["ordinary","wait","echo","single","split"])for(let prev of [false,true]){
  for(let d of mode==="wait"?[0,1,2,3]:["single","split"].includes(mode)?[0]:[0,1]){
    const rows=[0,1,2,3].map(p=>simulate(mode,d,p,prev))
    const at=(t,w=0)=>rows.map(r=>r[t][w&127]).join("")
    if(mode==="wait"){
      assert.equal(at(4),["4333","4433","4343","4444"][d])
      if(d===1||d===2){
        assert.equal(at(6),d===1?"3232":"3322")
        assert.equal(at(10),d===1?"4232":"4322")
        assert.equal(at(12),d===1?"6453":"6543")
        assert.equal(at(16),"6442")
      }
    }else{
      assert.equal(at(4),d?"4343":"4433")
      assert.equal(at(4,d?-6:6),d?"4433":"4343")
      if(mode==="single"){
        const port=t=>rows.map(r=>r[t][7*128+125]).join("")
        assert.deepEqual([29,33,41].map(port),["3434","4334","4433"])
      }
      if(mode==="split"){
        assert.equal(at(42),"4321");assert.equal(at(43,-1),"4422");assert.equal(at(43,1),"1212")
      }
      if(mode==="echo")assert.equal(at(32),d?"1324":"1234")
      if(mode==="ordinary")for(let t=0;t<=43;t++){
        let v=at(t)
        assert(v[0]===v[d?2:1]&&v[3]===v[d?1:2])
      }
    }
    cases+=4
  }
}
// Stand-in for the small DOM surface used by the article. Exercise interaction paths.
const ctx=new Proxy({},{get:()=>()=>{}})
const tag=()=>({children:[],replaceChildren(){this.children=[]},appendChild(z){this.children.push(z)},setAttribute(){},getContext(){return ctx}})
const nodes=Object.fromEntries([...text.matchAll(/ id="([a-z]+)"/g)].map(m=>[m[1],tag()]))
nodes.mode.value="wait";nodes.dir.value=1
Function("document",sections.join("\n"))({createElement:tag,getElementById:k=>nodes[k]})
assert.equal(nodes.readout.textContent,"Digit 5 · 4 of 4 codes")
nodes.times.children[0].onclick()
assert.equal(nodes.readout.textContent,"Digit 3 · 2 of 4 codes")
nodes.bits.children[0].onclick()
assert.equal(nodes.readout.textContent,"Digit 4 · 2 of 4 codes")
nodes.mode.value="echo";nodes.dir.value=0;nodes.mode.onchange()
assert.equal(nodes.readout.textContent,"Digit 1 · 4 of 4 codes")
nodes.prev.checked=true;nodes.prev.onchange()
assert.equal(nodes.readout.textContent,"Digit 1 · 4 of 4 codes")
nodes.mode.value="single";nodes.mode.onchange()
assert.equal(nodes.readout.textContent,"Digit 4 · 2 of 4 codes")
nodes.mode.value="split";nodes.mode.onchange()
assert.equal(nodes.readout.textContent,"Digit 4 · 4 of 4 codes")
console.log(JSON.stringify({cases,controls:7}))
