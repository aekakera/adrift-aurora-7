local layout=require(script.Parent.Layout)
local S=require(game.ReplicatedStorage:WaitForChild("Sim"))
local W={rooms={},lamps={},plants={},nodes={},doors={},bloom={},cameras={},actions={}}
local V=Vector3.new
local CF=CFrame.new
local function rgb(h) return Color3.fromHex(h) end
local ivory,steel,ink,amber,green,red,blue,white="a49f91","424751","181d27","db692d","82db9f","ea4839","65b7d8","f6d69d"
W.colors={"477fff","ffbf28","d84a46","6baf56","ed802b","a370ec"}
local root=Instance.new("Folder")
root.Name="AURORA-7"
W.root=root
W.engines={};W.beacons={};W.screens={} :: {[number]: TextLabel}
local function part(pos,size,col,name,solid,mat,par)
 local p=Instance.new("Part")
 p.Name=name or "Panel"
 p.Anchored=true
 p.Size=size;p.CFrame=CF(pos);p.Color=rgb(col)
 p.CanCollide=solid==true
 p.Material=mat or Enum.Material.SmoothPlastic
 p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=par or root
 return p
end
W.part=part
local function glow(pos,size,col,name)
 return part(pos,size,col,name,false,Enum.Material.Neon)
end
local function label(obj,txt,c,face)
 local s=Instance.new("SurfaceGui")
 s.Face=face or Enum.NormalId.Front
 local width=if face==Enum.NormalId.Left or face==Enum.NormalId.Right then obj.Size.Z else obj.Size.X
 s.CanvasSize=Vector2.new(640,math.floor(640*obj.Size.Y/width))
 s.LightInfluence=0;s.Parent=obj
 local l=Instance.new("TextLabel")
 l.BackgroundTransparency=1;l.Size=UDim2.fromScale(1,1);l.Text=txt;l.TextScaled=true
 l.Font=Enum.Font.Code;l.TextColor3=rgb(c);l.Parent=s
 return l
end
W.label=label
function W.prompt(p,title,action,id,delay)
 local pr=Instance.new("ProximityPrompt")
 pr.ObjectText=title;pr.ActionText=action;pr.HoldDuration=delay or 0
 pr.RequiresLineOfSight=false;pr.MaxActivationDistance=if type(id)=="number" then 7.5 else 8
 pr:SetAttribute("Outside",id=="return" or type(id)=="string" and id:sub(1,3)=="fix")
 pr.UIOffset=Vector2.new(0,55);pr.Parent=p
 W.actions[pr]=id
 return pr
end
local function lamp(pos,d)
 local p=glow(pos,V(4.5,.18,1.3),white,"PanelLight")
 part(pos+V(0,.23,0),V(5.5,.45,1.95),ink)
 for _,x in ipairs({-2,-1,1,2}) do part(pos+V(x,-.1,0),V(.09,.13,1.6),steel) end
 local l=Instance.new("PointLight")
 l.Range=17;l.Shadows=false;l.Parent=p
 l.Color=rgb(({white,"adceea","ffb277"})[d]);l.Brightness=.68
 table.insert(W.lamps,{p,l,l.Color})
end
local function cabinet(pos,w,h,col)
 part(pos+V(0,h/2,0),V(w,h,3),col or ivory,"Cabinet",true)
 part(pos+V(0,h*.7,0),V(w+.08,.28,3.04),ink)
end
local function room(n,d,x,z,side,y)
 local origin=V(x,y,z)
 W.rooms[n]={pos=origin,side=side,d=d}
 local hue=if n==16 then green elseif n==12 or n==13 then red else ({blue,"74b4c6",amber})[d]
 local function at(a,b,c) return origin+V(a,b,side*c) end
 local face=if side>0 then Enum.NormalId.Front else Enum.NormalId.Back
 local wall=if side>0 then Enum.NormalId.Back else Enum.NormalId.Front
 local name=string.format("%02d  %s",n,S.names[n])
 for _,k in ipairs({-1,1}) do
  for _,u in ipairs({-10,0,10}) do
   part(at(16.55*k,5.6,u),V(.22,11,.34),steel)
  end
  if n==29 and k==1 or n==30 and k==-1 then
   for _,j in ipairs({-1,1}) do
    part(at(16.4*k,3.8,8*j),V(.4,.58,9.9),amber)
    glow(at(16.4*k,4,3.2*j),V(.45,8,.21),green)
   end
  else
   part(at(16.4*k,.55,0),V(.48,1,25.9),ink)
   part(at(16.4*k,3.8,0),V(.4,.58,25.9),amber)
  end
  part(at(14.8*k,10.3,0),V(.62,.62,25.9),amber)
  part(at(7.05*k,5.55,12.3),V(.48,5.65,.45),steel)
  part(at(3.55*k,5.55,12.4),V(.22,5.65,.35),ink)
  part(at(k*10,8.35,12.34),V(3.5,1.8,.42),ink)
  for j=-1,1 do part(at(k*10,8.35+j*.42,12.08),V(3.1,.12,.19),steel) end
 end
 if n~=30 then
  for _,s in ipairs({-1,1}) do
   part(at(10*s,6,-13),V(14,12,.6),"565354","Wall",true)
   for _,j in {6.6,13.4} do
    part(at(j*s,5.75,-13.32),V(6.7,7.8,.09),"89867e")
    part(at(j*s,1.05,-13.35),V(6.65,1.45,.14),"262a32")
    part(at(j*s,8.5,-13.39),V(4.5,.65,.1),"292b30")
    for l=-1,1 do part(at(j*s,8.5+l*.2,-13.46),V(4.25,.075,.05),"555254") end
   end
   part(at(10*s,4,-13),V(14,.25,.85),hue)
   part(at(3.2*s,4,-13),V(.5,8,1),steel,"Jamb",true)
  end
  part(at(0,10,-13),V(6,4,.65),steel,"Lintel",true)
  label(part(at(0,9,-13.5),V(10,1.35,.4),ink),name,hue,wall)
  local door=part(at(0,4,-13),V(6,8,.35),steel,"Hatch",true)
  W.doors[n]={p=door,closed=door.CFrame}
  local key=glow(at(3.85,3.8,-13),V(.6,1,1.18),green)
  W.doors[n].key=key
  W.prompt(key,"Люк "..n,"Открыть / закрыть","door"..n)
 else
  part(at(0,6,-13),V(34,12,.7),steel,"Seal",true)
 end
 if n~=30 then
  part(at(-17,6,0),V(.6,12,26),ivory,"Wall",true)
 else
  for _,s in ipairs({-1,1}) do part(at(-17,6,8*s),V(.65,12,10),steel,"Seal",true) end
  part(at(-17,10,0),V(.65,4,6),steel,"Seal",true)
  local door=part(at(-17,4,0),V(.5,8,6),amber,"InnerHatch",true)
  W.doors[30]={p=door,closed=door.CFrame}
  W.prompt(door,"29 → 30","Внутренний люк","door30")
 end
 for _,s in ipairs({-1,1}) do
  part(at(12*s,6,13),V(10,12,1),ivory,"Hull",true)
  part(at(12*s,4,13),V(10,.5,1.1),amber)
  part(at(12*s,10,0),V(.6,.65,26),steel)
 end
 part(at(0,1.5,13),V(14,3,1),steel,"Hull",true)
 part(at(0,10,13),V(14,4,1),steel,"Hull",true)
 local glass=part(at(0,5.5,13),V(14,5,1),blue,"Window",true)
 glass.Transparency=.86
 lamp(at(0,10.49,0),d)
 local t=S.terminal(n)
 local front=if t==0 then 1 else -1
 local function panel(x,h,z) return at(t+x,h,(if t==0 then 5.3 else -10.5)+front*z) end
 local screenFace=if t==0 then face else wall
 local pos=panel(0,0,.72)
 cabinet(pos,5.2,2.4,steel)
 part(panel(0,3.8,.65),V(5.2,2.95,1.3),ivory,"Housing",true)
 part(panel(0,3.8,-.01),V(4.96,2.7,.1),steel)
 local screen=part(panel(-.25,3.8,-.11),V(4.06,2.25,.18),ink,"Terminal",true)
 W.screens[n]=label(screen,name,green,screenFace)
 for j=0,3 do glow(panel(2,3.08+j*.44,-.13),V(.42,.14,.24),if j==3 then green else amber) end
 for j=-4,4 do part(panel(j*.46,2.46,-.45),V(.38,.12,.32),if j==4 then hue else ink) end
 local actions={"Прыжок","Искать сигнал","Камеры","Приготовить","Поесть","Спрятаться","Спрятаться","Отдохнуть","Душ","Обзор","Карта","Взять аптечку","Регенерация","Семена","Очистить","Грядки","Поесть","Камеры","Записи","Изолировать","Перезапуск","Двигатель","Питание","Подать воздух","Фильтровать","Мастерская","Взять груз","Детали","Взять скафандр","Выйти в космос"}
 W.prompt(screen,name,actions[n],n,if n==15 or n==30 then 1.25 elseif n==21 or n==25 then .7 else .15)
 W.cameras[n]=CF(at(-13,9,-9),at(0,3,2))
 for _,box in layout[n] do
  local p=part(at(box[1],1.45,box[2]),V(box[3],2.9,box[4]),ink,"Solid",true)
  p.Transparency=1;p.CanQuery=false
 end
 if n==16 then
  for i=1,5 do
   local k=if i<=3 then -1 else 1
   local j=(i-1)%3-1
     local plant=part(at(7.7*k,2.7,j*5.6),V(2.6,.3,1.5),"88be42","Crop")
     W.plants[i]={p=plant,pos=plant.Position}
  end
 end
end
function W.build()
 local lighting=game:GetService("Lighting")
 lighting.ClockTime=2.2
 lighting.ExposureCompensation=-.23
 local grade=Instance.new("ColorCorrectionEffect")
 grade.Contrast=.105;grade.Saturation=-.2;grade.TintColor=rgb("fff5ed");grade.Parent=lighting
 lighting.FogColor=rgb("101523");lighting.FogStart=170;lighting.FogEnd=970
 lighting.EnvironmentDiffuseScale=.12;lighting.EnvironmentSpecularScale=0
 lighting.Ambient=rgb("323b50");lighting.OutdoorAmbient=rgb("677282")
 lighting.Brightness=1.35
 for d,ids in ipairs(S.layout) do
  local y=60-12*d
  for i,n in ipairs(ids) do
   local side=if i<=5 then -1 else 1
   local x=((i-1)%5-2)*34
   room(n,d,x,side*20,side,y)
  end
  for _,z in ipairs({-20,20}) do
   part(V(0,y-.4,z),V(170,.8,27),steel,"Floor",true,Enum.Material.DiamondPlate)
  end
  for _,a in ipairs({{-85,-53},{-49,49},{53,85}}) do
   part(V((a[1]+a[2])/2,y-.4,0),V(a[2]-a[1],.8,13),ink,"Walkway",true,Enum.Material.DiamondPlate)
  end
  for _,x in ipairs({-51,51}) do
   for _,z in ipairs({-4.25,4.25}) do part(V(x,y-.4,z),V(4,.8,4.5),steel,"Deck",true) end
   if d==3 then part(V(x,y-.4,0),V(4,.8,4),steel,"Base",true) end
   local tr=Instance.new("TrussPart")
   tr.Size=V(2,12,2);tr.Anchored=true;tr.Position=V(x,y+6,0);tr.Color=rgb(amber);tr.Parent=root
  end
  for _,x in ipairs({-85,85}) do part(V(x,6+y,0),V(1,12,67),steel,"Hull",true) end
  for x=-80,80,10 do
   for _,z in ipairs({-5.8,5.8}) do glow(V(x,y+.04,z),V(8,.06,.12),amber) end
   if x%20==0 then lamp(V(x,y+10.9,0),d) end
  end
  for _,k in ipairs({-1,1}) do
   part(V(0,y+10.3,k*5),V(169,.55,.55),amber)
   part(V(0,y+9.85,k*5.6),V(169,.32,.32),steel)
   for x=-78,78,13 do
    if math.abs(x%34-17)<12 then
     part(V(x,y+5,k*6.37),V(.47,10,.5),steel)
     part(V(x,y+9.38,k*5.05),V(.48,.75,3.65),steel).CFrame*=CFrame.Angles(-k*.73,0,0)
    end
   end
  end
  local lift=part(V(6,y+3,4.7),V(2,6,1.7),steel,"Lift",true)
  label(lift,"LIFT\n0"..d,white)
  W.prompt(lift,"Грузовой лифт","Выбрать палубу","lift")
 end
 part(V(0,60.4,0),V(171,.8,68),steel,"Roof",true)
 for _,x in ipairs({-68,-34,0,34,68}) do
  for _,z in ipairs({-24,24}) do
   part(V(x,61,z),V(28,1,15),ink,"Radiator",true)
   for j=-4,4 do part(V(x+j*3,61.7,z),V(1.7,.7,14),steel,"Fin",true) end
   part(V(x,43,math.sign(z)*34.4),V(2,34,1),steel,"Rib",true)
  end
  glow(V(x,62,0),V(1,.7,2),amber)
 end
 for _,z in ipairs({-11,11}) do
  part(V(0,61.5,z),V(164,1.3,1.3),amber,"Conduit",true)
  for x=-80,80,10 do part(V(x,61.5,z),V(1,2,2),ink,"Clamp",true) end
 end
 for _,x in ipairs({-62,-58,-54}) do
  local h=x+74
  part(V(x,61+h/2,0),V(.7,h,.7),ivory,"Aerial",true)
  table.insert(W.beacons,glow(V(x,61+h,0),V(1,1,1),red,"Beacon"))
 end
 label(part(V(-47,57,34.4),V(24,5,.5),ink,"Mark")," AURORA-7 ",white,Enum.NormalId.Back)
 for _,z in ipairs({-23,23}) do
  part(V(92,42,z),V(14,20,19),ivory,"Engine",true)
  part(V(99,42,z),V(1,16,16),ink,"Nozzle")
  table.insert(W.engines,glow(V(100,42,z),V(1,11,11),amber,"Drive"))
  part(V(12,40,z*2),V(18,.8,27),"284889","Solar",true)
 end
 part(V(-32,26,38),V(14,1,10),steel,"Dock",true)
 W.anchor=glow(V(-32,29,39),V(2,2,2),green,"Airlock")
 W.prompt(W.anchor,"Шлюз","Вернуться","return")
 for i,name in ipairs(S.faults) do
  local x=-72+22*i
  local pos=V(x,30+4*(i%3),39)
  part(pos,V(7,5,4),steel,"Module",true)
  local node=glow(pos+V(0,0,2.1),V(6,2,.4),green,"Repair"..i)
  label(node,name,ink,Enum.NormalId.Back)
  W.nodes[i]=node
  W.prompt(node,name,"Ремонт","fix"..i,1.2)
 end
 local function marker(name)
  local model=Instance.new("Model");model.Name=name;model.Parent=root
  local p=part(V(0,-400,0),V(.2,.2,.2),ink,"Root",false,nil,model)
  p.Transparency=1;p.CanQuery=false;model.PrimaryPart=p
  return model
 end
 W.dr=marker("Drifter");W.crawler=marker("Crawler")
 W.planet=part(V(-105,52,-290),V(155,155,155),"a54b34","Planet",false,Enum.Material.Slate)
 W.planet.CFrame*=CFrame.Angles(.16,.5,.13)
 W.home=Instance.new("Model");W.home.Name="Earth"
 local pixels={
  "...WWWWWWWWW....WWWWWWWWWWW....","..WWWWWWW...WWW..WWWWWWWWWWWWW.",
  "..GGGGGGGG.WWW.....GGGGGGGGGGG.",".GGGGGGGGG..W...G.GGGGGGGGGGGGG",
  "GGGGGGGGGGG....GGGGGGGGGGGGGGG.","...GGGGGGG....GGGGGGGGGGGGGGG..",
  "....GGGGG......SSS.GGSSGGGG.G..","WW...GG....WW.SSSSSS.SS.GGG..W.",
  "..WWW.GG.....SSSSSSSS.G..G.....",".......GG.....GGGGGGGG....G....",
  "........GGGG....GGGGG......GG..","........GGGGG...GGGG......G..G.",
  ".........GGGG....GGG....WWWW...",".........GGG.....GG.G.....SSS..",
  ".........GG..............SSSSS.","....WW...GG.....WWW......G...G.",
  "...WWWW..G...WWWWW.............",".........G..............WWW....",
  "...WWW......WWWWWWWWW..WWWWWWW.","WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
 }
 for y,row in ipairs(pixels) do
  local x=1
  while x<=#row do
   local k=row:sub(x,x);local j=x+1
   while row:sub(j,j)==k do j+=1 end
   if k~="." then
    local tile=part(Vector3.zero,V((j-x)*5,7.75,2),({W="bbdae1",G="41916c",S="c0a766"})[k],"Land",false,Enum.Material.Neon,W.home)
    tile.CFrame=W.planet.CFrame*CF((x+j-33)*2.5,(10.5-y)*7.75,78)
   end
   x=j
  end
 end
 for i=1,240 do
  local a=math.random()*6.28
  glow(V(math.sin(a)*620,math.random(-300,350),math.cos(a)*620),V(1,1,1)*(.35+math.random()^5*1.35),white,"Star")
 end
 root.Parent=workspace
end
function W.instruments(g)
 local alert=g.black>0 or g.air<60 or g.drift>0 or g.fault>0
 local flash=math.floor(os.clock()*2)%2==1
 for _,b in ipairs(W.beacons) do b.Color=rgb(if flash then red else "481223") end
 for _,b in ipairs(W.engines) do
  b.Color=rgb(if g.fault==6 or not S.online(g,6) then "412739" elseif g.charge==100 then "aceaff" else amber)
  local d=4+g.charge*.07;b.Size=V(1,d,d)
 end
 local readout={[1]=g.jumps.." / 6",[2]=math.floor(g.charge).."%  DRIVE",[4]=g.food.."  RAW",[5]=g.cooked.."  HOT",
  [12]=g.meds.."  MED",[13]=g.carts.."  DNA",[15]="LV "..g.bloom,[16]=g.seeds.."  SEED",
  [17]=g.food.."  FOOD",[21]=if g.black>0 then "OFFLINE" else "ONLINE",[22]=math.floor(g.charge).."%  DRIVE",
  [23]=S.used(g).." / 100",[24]=math.ceil(g.air).."%  AIR",[25]=g.waterStore.." / 10",[26]=math.floor(g.integrity).."%  HULL",
  [28]=g.supplies.."  BOX",[30]=g.evac.." / 2  EVA"}
 for n,l in pairs(W.screens) do
  local str=(readout[n] or "A7").."\n"..("%02d"):format(n).." "..S.names[n]
  if str~=l.Text then l.Text=str end
  l.TextColor3=rgb(if alert and (n==21 or n==23 or n==24 or n==30) then red elseif g.black>0 then "886040" else green)
 end
end
return W
