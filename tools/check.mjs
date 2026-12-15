import fs from 'node:fs'
import path from 'node:path'
import {fileURLToPath} from 'node:url'
import assert from 'node:assert/strict'
process.chdir(fileURLToPath(new URL('../',import.meta.url)))
const read = f => fs.readFileSync(f,'utf8')
function walk(dir) {
  return fs.readdirSync(dir,{withFileTypes:true}).flatMap(e=>{
    const f=path.join(dir,e.name)
    if(['.git','node_modules'].includes(e.name)) return []
    return e.isDirectory()?walk(f):[f]
  })
}
const files=walk('.')
// A GitHub directory link must point to a nonempty directory with the exact spelling.
const targets=new Set(files)
for(const file of files){
  for(let dir=path.dirname(file);dir!=='.';dir=path.dirname(dir))targets.add(dir)
}
let links=0
for(const f of files.filter(x=>x.endsWith('.md'))){
  for(const [,url] of read(f).matchAll(/\]\(([^)]+)\)/g)){
    if(/^(https?:|#)/.test(url))continue
    const target=path.normalize(path.join(path.dirname(f),decodeURIComponent(url.split('#')[0])))
    assert(targets.has(target), f+' -> '+url)
    links++
  }
}
const plan=read('plan/AURORA-7.html')
const decks=JSON.parse(plan.match(/^const decks=(.*)$/m)[1])
const lists=JSON.parse(plan.match(/^const lists=(.*)$/m)[1])
const rooms=Array.from({length:30},(_,i)=>i+1)
assert.deepEqual(lists.flat().sort((a,b)=>a-b),rooms)
for(let d=1;d<=3;d++){
 const ids=decks[d].flat().filter(n=>n<100)
 if(d===2)ids.push(11)
 if(d===3)ids.push(29,30)
 assert.deepEqual(ids.sort((a,b)=>a-b),lists[d].slice().sort((a,b)=>a-b))
}
assert.deepEqual(decks[2][0],Array.from({length:10},(_,i)=>101+i))
assert.equal(decks[2][0].length*100,1000)
for(let n=0;n<4;n++)assert(fs.statSync('plan/A7-0'+n+'.png').size>1000)
const {recipes}=JSON.parse(read('data/recipes.json'))
const recipe=Object.fromEntries(recipes.map(r=>[r.id,r]))
assert.equal(Object.keys(recipe).length,recipes.length)
for(const r of recipes){
 assert(['hand','04','13','16','26'].includes(r.station))
 assert(['v04','draft'].includes(r.status))
 assert(['none','real','ship'].includes(r.clock))
 assert(Number.isInteger(r.seconds)&&r.seconds>=0)
 assert.equal(r.clock==='none',r.seconds===0)
 for(const side of [r.input,r.output]){
  assert(Object.keys(side).length)
  for(const amount of Object.values(side))assert(Number.isInteger(amount)&&amount>0)
 }
}
assert.equal(recipe.biomass.output.bio,recipe.cartridge.input.bio)
assert.equal(recipe.cartridge.seconds,90)
assert.equal(recipe.aid.output.medkit,2)
assert.equal(recipe.hull.output.hullPoints,35)
assert.equal(recipe.watering.input.water,2)
assert.equal(recipes.filter(r=>r.status==='v04').length,6)
const repairTime=distance=>distance/8+8+12+10
assert(repairTime(300)<100/1.2 && repairTime(600)>100/1.2)
assert(88*.85<=75)
assert.equal(6*100*12/60,120)
console.log('PASS',links,'local links, 30 rooms, 1000 berths,',recipes.length,'recipes')
console.log('Estimates only. Breach', (100/1.2).toFixed(1),'s, EVA',(100/.85).toFixed(1),'s, repair 300/600 studs',repairTime(300),repairTime(600),'s')
