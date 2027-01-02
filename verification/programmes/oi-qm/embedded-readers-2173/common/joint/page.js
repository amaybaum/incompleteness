// Standalone replay harness. Use only with this repository's inspected page.
const fs=require('node:fs'),vm=require('node:vm'),crypto=require('node:crypto');
const input=fs.readFileSync('../lab.html','utf8');
function part(name){
 const group=input.split('<script id="'+name+'">');
 if(group.length!==2)throw Error('script absent');
 return group[1].split('</script>')[0];
}
const engine=part('engine'),ui=part('ui');
const elements={};
const put=(id)=>elements[id]??=( {
 value:0,options:[{}, {}, {}, {}],selectedIndex:0,checked:false,
 replaceChildren(){},appendChild(){},addEventListener(){},
 getContext(){return {fillRect(){},fillText(){},beginPath(){},moveTo(){},lineTo(){},stroke(){},strokeRect(){}}}
} );
const sandbox={document:{getElementById:put,createElement:()=>({})}};
vm.createContext(sandbox);
const run=code=>vm.runInContext(code,sandbox);
run(engine);
const calculate=run('integrate');
const rows=JSON.parse(fs.readFileSync('oracle.json','utf8'));
for(const [args,digest] of rows){
 const {rows:state}=calculate(...args);
 const h=crypto.createHash('sha256');
 for(const v of state)h.update(v);
 if(h.digest('hex')!==digest)throw Error(JSON.stringify(args));
}
run(ui);
put('reset').onclick();
if(put('v1').textContent!==4||put('v2').textContent!==4||put('v3').textContent!==4)throw Error('startup');
put('mode').selectedIndex=1;run('refresh()');
if(put('v2').textContent!==2)throw Error('adverse phase');
put('mode').selectedIndex=2;run('refresh()');
if(put('v2').textContent!==3)throw Error('archive');
put('edit').selectedIndex=2; put('replacement').selectedIndex=0; run('refresh()');
if(put('v2').textContent!==5||put('v3').textContent!==3)throw Error('replacement');
put('reset').onclick(); put('edit').selectedIndex=3; run('refresh()');
if(put('v1').textContent!==3||!put('replacement').disabled)throw Error('invert copy');
console.log('Full field hashes matched',rows.length,'and five interface checks passed');
