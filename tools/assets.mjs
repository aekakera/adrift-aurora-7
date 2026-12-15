// Run from the repository root. Only --write replaces the generated indexes.
import fs from 'node:fs'
import path from 'node:path'
import {fileURLToPath} from 'node:url'
import {createHash} from 'node:crypto'
import assert from 'node:assert/strict'
process.chdir(fileURLToPath(new URL('../assets/',import.meta.url)))
const text=f=>fs.readFileSync(f,'utf8').replace(/^\uFEFF/,'')
const json=f=>JSON.parse(text(f))
const files=dir=>fs.readdirSync(dir,{withFileTypes:true}).flatMap(e=>{
 const f=dir+'/'+e.name
 return e.isDirectory()?files(f):[f]
})
const data=['import','preview-v11','v04'].flatMap(files).sort()
const sums=new Map()
for(const file of data){
 const bytes=fs.readFileSync(file)
 assert(bytes.length>0,file)
 sums.set(file,createHash('sha256').update(bytes).digest('hex'))
 if(file.endsWith('.glb')){
  assert.equal(bytes.toString('ascii',0,4),'glTF',file)
  assert.equal(bytes.readUInt32LE(4),2,file)
  assert.equal(bytes.readUInt32LE(8),bytes.length,file)
  const scene=JSON.parse(bytes.toString('utf8',20,20+bytes.readUInt32LE(12)))
  assert(scene.meshes?.length || scene.animations?.length,file)
 }
 if(file.endsWith('.fbx'))assert(bytes.toString('ascii',0,18).startsWith('Kaydara FBX Binary'),file)
 if(file.endsWith('.mesh')){
  assert.equal(bytes.toString('ascii',0,13),'version 2.00\n',file)
  assert.equal(bytes.length,25+36*bytes.readUInt32LE(17)+12*bytes.readUInt32LE(21),file)
 }
 if(file.endsWith('.json'))json(file)
}
const source=text('import/SHA256SUMS.txt').trim().split(/\r?\n/)
assert.equal(source.length,546)
for(const line of source){
 const [hash,file]=line.split(/  (.+)/)
 assert.equal(sums.get('import/'+file),hash,file)
}
const exists=file=>assert(sums.has(file),file)
const clips=json('import/00_Contracts/ADRIFT_167_Animation_Catalog.json').clips
const clipIDs=new Set(clips.map(c=>c.id))
assert.equal(clipIDs.size,167)
assert.equal(clips.length,167)
const runtime=new Map([['Ship_Menu_Drift','v04/drift.json']])
const prop=new Set()
for(const [prefix,name] of [['Crew','suit'],['Drifter','drifter'],['Crawler','crawler'],['Crew','prop']]){
 const bank=json('v04/baked/'+name+'Clips.json')
 for(const [short,[key,seconds,count,bones]] of Object.entries(bank)){
  const id=prefix+'_'+short,bin='v04/baked/'+key+'.bin'
  assert(clipIDs.has(id),id)
  assert(seconds>0 && count>1 && bones>0)
  assert.equal(fs.statSync(bin).size,count*bones*48,bin)
  if(name==='prop')prop.add(id)
  else runtime.set(id,bin)
 }
}
const reserve=new Set(['Crew_Hurt','Crawler_Recover'])
assert.equal(runtime.size,27)
assert.equal(prop.size,6)
const ship=json('import/03_Ship/Contracts/Ship_31_Local_Transform_Tracks.json').clips
const link=(v,f)=>'['+v+']('+f+')'
const table=(header,rows)=>[header,header.map(()=> '---'),...rows].map(row=>'| '+row.map(v=>String(v).replaceAll('|','&#124;')).join(' | ')+' |').join('\n')
function output(file,body){
 if(process.argv.includes('--write'))fs.writeFileSync(file,body+'\n')
 else assert.equal(text(file).replace(/\r\n/g,'\n').trimEnd(),body.trimEnd(),'Index changed: '+file)
}
let anim='# Анимации ADRIFT\n\n[Все материалы](README.md) · [Маркеры и исходные интервалы](import/00_Contracts/ADRIFT_167_Animation_Catalog.json)\n\n'+
 'В последней колонке «вызов» означает найденную привязку в логике v0.4, «резерв» — данные присутствуют без отдельного запуска, прочерк — нет отдельного перенесённого клипа. Это статическая сверка. Наличие вызова не подтверждает качество проигрывания. Для корабля показаны кадры общей шкалы 30 FPS. FP — первое лицо, TP — вид со стороны.'
for(const [scope,title,n] of [['Crew','Экипаж',82],['Ship','AURORA-7 R5',31],['Crawler','Ползун',23],['Bloom','Нарост',22],['Drifter','Дрейфующий',9]]){
 const group=clips.filter(c=>c.scope===scope)
 assert.equal(group.length,n)
 const rows=group.map(c=>{
  exists('import/'+c.fbx)
  if(c.prop_animation)exists('import/'+c.prop_animation)
  if(prop.has(c.id))assert(c.prop_animation,c.id)
  if(scope==='Ship')assert(ship[c.id]&&c.frame_end>c.frame_start,c.id)
  const state=runtime.has(c.id)?link(reserve.has(c.id)?'резерв':'вызов',runtime.get(c.id)):'—'
  return [link(c.id,'import/'+c.fbx),c.id===c.title?'—':c.title,Number(c.seconds.toFixed(3)),c.loop?'да':'—',c.frame_start!=null?c.frame_start+'–'+c.frame_end:c.prop_animation?link('предмет','import/'+c.prop_animation):'—',state+(prop.has(c.id)?' + предмет':'')]
 })
 anim+='\n\n## '+title+' · '+n+'\n\n'+table(['Клип FBX','Название','Секунды','Цикл','Кадры / пара','v0.4'],rows)
}
output('ANIMATIONS.md',anim)
const items=json('import/07_Item_Gallery/Gallery_Catalog.json').items
assert.equal(new Set(items.map(i=>i.asset)).size,98)
let gallery='# Модели предметов\n\n[Все материалы](README.md) · [Габариты, атласы и описание](import/07_Item_Gallery/Gallery_Catalog.json)\n\nМасштабы BU и метры различаются. Сначала примеряйте предмет на риге. Наличие модели в галерее не делает её частью инвентаря.'
for(const type of new Set(items.map(i=>i.category))){
 const rows=items.filter(i=>i.category===type).map(i=>{
  const file='import/07_Item_Gallery/'+i.asset
  assert.equal(sums.get(file),i.asset_sha256,file)
  return [link(i.title,file),i.id,i.triangles,i.units]
 })
 gallery+='\n\n## '+type+'\n\n'+table(['Модель FBX','ID','Треугольники','Единицы'],rows)
}
output('ITEMS.md',gallery)
const roles=json('import/01_Crew/Role_Models.json')
assert.equal(Object.keys(roles).length,6)
for(const r of Object.values(roles)){
 exists('import/01_Crew/'+r.fbx)
 assert.equal(sums.get('import/01_Crew/'+r.file),r.sha256)
}
const preview=json('preview-v11/motion/bank.anim.json')
for(const name of [preview.binary,preview.smooth.binary])exists('preview-v11/motion/'+name)
assert.equal(preview.clips.length,82)
const pieces=json('v04/pieces.json')
for(const f of files('v04/baked').filter(f=>f.endsWith('.json')&&!f.endsWith('Clips.json'))){
 for(const m of json(f)){
  exists('v04/baked/'+m.id+'.bin')
  exists('v04/Aurora7_04/'+m.t+'.png')
  if(m.k!=='oxygen')exists('v04/Aurora7_04/'+m.id+'.mesh')
  if(m.skin)for(const [,piece] of pieces[m.id])exists('v04/Aurora7_04/'+piece+'.mesh')
 }
}
output('inventory.sha256',[...sums].map(([file,hash])=>hash+'  '+file).join('\n'))
console.log('PASS',data.length,'asset files,',clips.length,'canonical clips,',items.length,'props,',runtime.size,'v04 motion entries and',prop.size,'paired tracks')
