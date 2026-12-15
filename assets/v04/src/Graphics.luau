-- Original FBX/GLB geometry. Only the local client owns editable resources.
local Art=game.ReplicatedStorage:WaitForChild("Art")
local Asset=game:GetService("AssetService")
local Encoding=game:GetService("EncodingService")
local S=require(game.ReplicatedStorage.Sim)
local library=game:GetService("HttpService"):JSONDecode(Art:WaitForChild("Index").Value)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local cam=workspace.CurrentCamera
local world=workspace:WaitForChild("AURORA-7")
local layer=Instance.new("Folder");layer.Name="Aurora / PSX";layer.Parent=workspace
local player=game.Players.LocalPlayer
local models,clips,queue,busy={},{},{},{}
local G={}
local function bytes(id)
 local folder=Art:WaitForChild(id,15)
 local data={}
 for _,v in folder:GetChildren() do data[tonumber(v.Name)]=v.Value end
 return Encoding:Base64Decode(buffer.fromstring(table.concat(data)))
end
local u16,u8,f32=buffer.readu16,buffer.readu8,buffer.readf32
local function deformable(meta)
 local b=bytes(meta.id)

 local m=assert(Asset:CreateEditableMesh(),"No mesh memory")
 local verts,uv,skin,seen={},{},{},{}
 local center=V(unpack(meta.c))
 local size=V(unpack(meta.s))
 local n=meta.n
 for j=0,n-1 do
  local o=j*10
  local p=(V(u16(b,o),u16(b,o+2),u16(b,o+4))/65535-V(.5,.5,.5))*size
  local id=seen[p]
  if not id then
   id=m:AddVertex(p);seen[p]=id
   if meta.skin then
    local offset=n*10+j*3
    table.insert(skin,{id,p+center,u8(b,offset),u8(b,offset+1),u8(b,offset+2)/255})
   end
  end
  verts[j]=id;uv[j]=m:AddUV(Vector2.new(u16(b,o+6),u16(b,o+8))/65535)
 end
 local nextYield=os.clock()+.01
 for o=n*(if meta.skin then 13 else 10),buffer.len(b)-6,6 do
  local i,j,k=u16(b,o),u16(b,o+2),u16(b,o+4)
  if verts[i]~=verts[j] and verts[j]~=verts[k] and verts[i]~=verts[k] then
   local f=m:AddTriangle(verts[i],verts[j],verts[k])
   local normal=m:AddNormal()
   m:SetFaceNormals(f,{normal,normal,normal})
   m:SetFaceUVs(f,{uv[i],uv[j],uv[k]})
  end
  if os.clock()>nextYield then task.wait();nextYield=os.clock()+.01 end
 end
 m:RemoveUnused()
 local p=Asset:CreateMeshPartAsync(Content.fromObject(m),{CollisionFidelity=Enum.CollisionFidelity.Box})
 p.TextureID="rbxasset://Aurora7_04/"..meta.t..".png"
 p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.CanQuery=false;p.CastShadow=false
 p.Name=meta.k;p.Color=Color3.new(1,1,1)
 p.Material=if meta.glow then Enum.Material.Neon else Enum.Material.SmoothPlastic
 return {p=p,m=m,c=center,skin=skin,glow=meta.glow}
end
local path="rbxasset://Aurora7_04/"
local function native(meta,partId,center,bone)
 local p=Instance.new("Part")
 p.Size=V(.1,.1,.1)
 p.Name=meta.k;p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.CanQuery=false;p.CastShadow=false
 p.Color=Color3.new(1,1,1)
 p.Material=if meta.glow then Enum.Material.Neon else Enum.Material.SmoothPlastic
 local shape=Instance.new("SpecialMesh")
 shape.MeshType=Enum.MeshType.FileMesh
 shape.MeshId=path..partId..".mesh";shape.TextureId=path..meta.t..".png"
 shape.Parent=p
 return {p=p,shape=shape,c=V(unpack(center)),bone=bone,skin={}}
end
local function want(k,urgent)
 if not library[k] or busy[k] then return end
 busy[k]=true
 table.insert(queue,if urgent then 1 else #queue+1,k)
end
local function place(k,cf,scale)
 local model=models[k]
 if not model then want(k,true);return false end
 scale=scale or 1
 model.used=true
 for _,entry in model.list do
  local p=entry.p
  if entry.scale~=scale then
   entry.scale=scale
   if entry.shape then entry.shape.Scale=V(scale,scale,scale) else p.Size=p.MeshSize*scale end
  end
  local transform=entry.bone and model.pose and model.pose[entry.bone]
  if transform then
   p.CFrame=cf*C((transform*entry.c)*scale)*transform.Rotation
  else p.CFrame=cf*C(entry.c*scale) end
  p.Parent=layer
 end
 return true
end
local exterior
local function install(key,offset)
 local obj=models[key]
 for _,entry in obj.list do
  local p=entry.p:Clone()
  p.CFrame=offset*C(entry.c)
  if exterior then p.LocalTransparencyModifier=1 end
  p.Parent=layer
 end
end
local function scene(k)
 if k:match("^r%d") then
  install(k,CFrame.identity)
 elseif k=="tileFloor" or k=="tileCeiling" or k=="frame" then
  for d,ids in S.layout do
   for i,num in ids do
    local x,y,side=((i-1)%5-2)*34,60-12*d,if i<=5 then -1 else 1
    if k=="frame" then
     if num~=30 then install(k,C(x,y-48,side*7)*A(0,if side==1 then math.pi else 0,0)) end
    else install(k,C(x,y+.07,side*20)) end
   end
  end
 elseif k:sub(1,5)=="aisle" then
  for _,x in {-68,0,68} do install(k,C(x,.06,0)) end
 end
end
local function load(k)
 local obj={list={}}
 for _,meta in library[k] do
  if k=="crawler" or k=="oxygen" then
   local ok,entry=pcall(deformable,meta)
   if ok then table.insert(obj.list,entry);continue end
   if k=="oxygen" then error(entry) end
   warn("ADRIFT4 using rigid fallback",entry)
  end
  if meta.skin and not k:match("Gear$") then
   for _,piece in library.pieces[meta.id] do
    table.insert(obj.list,native(meta,piece[2],piece[3],piece[1]))
   end
  else
   table.insert(obj.list,native(meta,meta.id,meta.c))
  end
 end
 models[k]=obj;scene(k)
end
want("hull");want("r11");want("tileFloor");want("tileCeiling")
for i=1,3 do want("aisle"..i) end
want("frame")
for _,id in {"Fan_Rotor_Port","Fan_Rotor_Starboard","crawler","drifter"} do want(id) end
for i=1,5 do want("bloom"..i) end
for i=1,30 do want("r"..i) end
task.spawn(function()
 local start=os.clock()
 while true do
  if #queue==0 then
   if start then print("ADRIFT4 scene ready",os.clock()-start);start=nil end
   task.wait(.1)
  else
   local k=table.remove(queue,1)
   local ok,err=pcall(load,k)
   if not ok then warn("ADRIFT4",k,err) end
   if #queue%5==0 then task.wait() end
  end
 end
end)
local function matrix(b,o)
 return C(f32(b,o+12),f32(b,o+28),f32(b,o+44),f32(b,o),f32(b,o+4),f32(b,o+8),
  f32(b,o+16),f32(b,o+20),f32(b,o+24),f32(b,o+32),f32(b,o+36),f32(b,o+40))
end
local function animate(k,bank,name,time,once,rate)
 local obj=models[k]
 if not obj then return end
 local now=os.clock()
 if name~=obj.name then
  obj.name=name;obj.start=now;obj.last=0;obj.prev=obj.pose
 end
 if now-obj.last<1/(rate or 18) then return obj.pose end
 obj.last=now
 local clip=library[bank.."Clips"][name]
 local id,duration,count,n=unpack(clip)
 if not clips[id] then clips[id]=bytes(id) end
 local b=clips[id];local t=time or now-obj.start
 local x=(if once then math.min(t,duration) else t%duration)/duration*(count-1)
 obj.sample=x/(count-1)
 local a=math.min(count-2,math.floor(x))
 local pose={}
 for j=1,n do
  local o=(a*n+j-1)*48
  local cf=matrix(b,o):Lerp(matrix(b,o+n*48),x-a)
  pose[j]=if obj.prev and now-obj.start<.17 then obj.prev[j]:Lerp(cf,(now-obj.start)/.17) else cf
 end
 obj.pose=pose
 for _,entry in obj.list do
  for _,v in entry.skin do
   local p=pose[v[3]]*v[2]
   if v[5]>0 then p=p:Lerp(pose[v[4]]*v[2],v[5]) end
   entry.m:SetPosition(v[1],p-entry.c)
  end
 end
 return pose
end
local function hide(model,yes)
 for _,p in model:GetDescendants() do
  if p:IsA("BasePart") and p.Name~="HumanoidRootPart" then p.LocalTransparencyModifier=if yes then 1 else 0
  elseif p:IsA("SurfaceGui") then p.Enabled=not yes end
 end
end
local items=table.clone(S.items);items[7]="Груз"
local function tool(held)
 local i=table.find(items,held)
 if i==5 then return "oxygen" end
 if held=="Рация" then return "radio" end
 return if i then "tool"..i else nil
end
local function radio()
 local list={}
 local function block(x,y,z,w,h,d,col)
  local p=Instance.new("Part")
  p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.CanQuery=false;p.CastShadow=false
  p.Color=Color3.fromHex(col);p.Material=Enum.Material.SmoothPlastic
  p.Size=V(w,h,d);p.Name="Comms"
  table.insert(list,{p=p,c=V(x,y,z),scale=1})
 end
 block(0,.1,0,.32,.6,.18,"272830")
 block(0,.24,.093,.23,.1,.02,"83dcca")
 block(-.1,.56,0,.044,.34,.044,"161824")
 block(.07,.42,0,.076,.073,.075,"e06e30")
 for j=0,3 do block(0,.14-j*.038,.098,.22,.018,.02,"090c11") end
 models.radio={list=list}
end
radio()
local jobs={"Radar_Tune_TP","Wrench_Repair_TP","Medic_Case_TP","Botanist_Seed_Gesture_TP","EVA_Clip_Check_TP","Bio_Scan_TP"}
local stage=C(0,1003,0)
local stageLamp=Instance.new("Part")
stageLamp.Anchored=true;stageLamp.CanCollide=false;stageLamp.CanQuery=false;stageLamp.Transparency=1
stageLamp.Position=V(-4,1006,5);stageLamp.Parent=layer
local keyLight=Instance.new("PointLight")
keyLight.Brightness=1.6;keyLight.Range=13;keyLight.Color=Color3.fromRGB(255,235,204);keyLight.Parent=stageLamp
local plinth=Instance.new("Part")
plinth.TopSurface=Enum.SurfaceType.Smooth;plinth.Material=Enum.Material.SmoothPlastic
plinth.Anchored=true;plinth.CanCollide=false;plinth.CanQuery=false;plinth.Color=Color3.fromRGB(45,53,65)
plinth.Size=V(5,.25,5);plinth.Position=V(0,999.865,0);plinth.Parent=layer
local previewStart,previewLast
local function crew(show,preview,previewRole)
 if not preview or previewLast~=previewRole then previewStart=nil;previewLast=previewRole end
 for _,p in game.Players:GetPlayers() do
  if preview and p~=player then continue end
  local m=p.Character
  if not m or not m.PrimaryPart then continue end
  local role=if preview then previewRole else m:GetAttribute("Profession")
  if not role then continue end
  local k="crew"..role
  local root=m.PrimaryPart
  if p==player and not show then continue end
  local display=preview and p==player
  if not display and (root.Position-cam.CFrame.Position).Magnitude>160 then continue end
  local cf=if display then stage*C(0,-3,0) else root.CFrame*C(0,-3,0)*A(0,math.pi,0)
  if not models[k] then want(k,true);continue end
  hide(m,true)
  local speed=root.AssemblyLinearVelocity.Magnitude
  local state=m:GetAttribute("Motion") or "Idle"
  local hum=m:FindFirstChildOfClass("Humanoid")
  if state=="Idle" and hum then
   if hum:GetState()==Enum.HumanoidStateType.Climbing then state="Ladder_Climb"
   elseif hum:GetState()==Enum.HumanoidStateType.Freefall then state="Fall"
   elseif speed>1.5 then state=if speed>16 then "Run" else "Walk" end
  end
  local held=m:GetAttribute("Selected") or ""
  local t=tool(held)
  local job=jobs[role]
  local duration=library.suitClips[job][2]
  local use=m:GetAttribute("ToolTime")
  local elapsed=if use then workspace:GetServerTimeNow()-use else math.huge
  if display then
   held=S.items[role];t="tool"..role;want(t,true)
   previewStart=previewStart or os.clock()
   elapsed=(os.clock()-previewStart)%(duration+1.6)-.65
   state="Idle"
  end
  local sync=elapsed>=0 and elapsed<=duration and (display or state=="Idle")
  if sync then state=job;t="tool"..role end
  local pose=animate(k,"suit",state,if sync then elapsed else nil,state=="Death" or sync,24)
  place(k,cf)
  local gear=k.."Gear"
  if pose and t and state~="Death" and state~="Down_Breathe" then
   local id=t.."_"..role
   if models[t] and not models[id] then
    local list={}
    for _,v in models[t].list do local p=v.p:Clone();table.insert(list,{p=p,c=v.c,shape=p:FindFirstChildOfClass("SpecialMesh"),scale=1}) end
    models[id]={list=list}
   end
   want(t,true)
   if models[id] then
    if sync then
     local track=library.propClips[job]
     local source=track[1]
     clips[source]=clips[source] or bytes(source)
     local f=(track[3]-1)*(models[k].sample or 0)
     local a=math.min(track[3]-2,math.floor(f))
     local item=matrix(clips[source],a*48):Lerp(matrix(clips[source],(a+1)*48),f-a)
     place(id,cf*item)
    elseif not display or held~=S.items[role] then
     place(id,cf*pose[10]*C(-1.11,2.77,.16)*A(if t=="tool2" then 1.4 else .18,0,0))
    end
   end
  end
  if pose and not sync and (display or held~=S.items[role]) then place(gear,cf*pose[2]) end
 end
end
local oldChase,walking=nil,0
local function enemies(g,now)
 if g.crawl>0 and world:FindFirstChild("Crawler") and world.Crawler.PrimaryPart then
  local c=world.Crawler.PrimaryPart.CFrame
  if oldChase and (oldChase-c.Position).Magnitude>.05 then walking=now+.2 end
  oldChase=c.Position
  if place("crawler",c*C(0,-3,0)*A(0,-math.pi/2,0),2.85) then
   hide(world.Crawler,true)
   local motion=world.Crawler:GetAttribute("Motion")
   animate("crawler","crawler",motion or (if now<walking then "Walk" else "Listen"),nil,motion~=nil,20)
  end
 end
 if g.drift>0 and world:FindFirstChild("Drifter") and world.Drifter.PrimaryPart then
  local pos=world.Drifter.PrimaryPart.Position
  if place("drifter",C(pos.X+228,52,pos.Z+150),2.13) then
   hide(world.Drifter,true)
   animate("drifter","drifter",if g.drift>10 then "01_Drift_Loop" else "02_Interest_Loop",nil,false,12)
  end
 end
 for i=1,g.bloom do
  local cf=C(14,36.1,30.65)*A(0,math.pi,0)
  local pulse=math.sin(now*2.35)*.015
  place("bloom"..i,cf*C(0,0,pulse*i),2.06)
 end
end
local function drift(t)
 local period,keys=unpack(library.drift)
 local x=t%period/period*(#keys-1)
 local i=math.min(math.floor(x)+1,#keys-1)
 local function sample(v) return C(v[1]*2.13,v[2]*2.38,v[3]*2.5,v[4],v[5],v[6],v[7]) end
 return sample(keys[i]):Lerp(sample(keys[i+1]),x-i+1)
end
local lighting=game:GetService("Lighting")
local lastShot
function G.draw(g,r,page,fp,held,bob,previewRole)
 local shot=if page=="space" and g.drift>0 then "drifter" elseif page=="menu" or page=="space" or page=="finish" then "hull" elseif page=="inspect" then "suit" else "game"
 if shot~=lastShot then
  lastShot=shot
  lighting.ExposureCompensation=if shot=="drifter" then .75 elseif shot=="hull" then .42 else -.23
  lighting.Ambient=if shot=="drifter" then Color3.fromRGB(105,132,180) elseif shot=="game" then Color3.fromRGB(50,59,80) else Color3.fromRGB(102,105,124)
  lighting.OutdoorAmbient=if shot=="drifter" then Color3.fromRGB(167,193,245) elseif shot=="hull" then Color3.fromRGB(145,162,183) else Color3.fromRGB(103,114,130)
  lighting.FogEnd=if shot=="drifter" then 1550 else 970
 end
 local now=os.clock()
 for _,obj in models do obj.used=false end
 local outside=page=="menu" or page=="space" or page=="finish" or (r.eva and page~="cams")
 local hull=if page=="menu" then drift(now) else CFrame.identity
 if outside and place("hull",hull) then
  for _,name in {"Fan_Rotor_Port","Fan_Rotor_Starboard"} do
   if models[name] then
    local center=models[name].list[1].c
    place(name,hull*C(center)*A(0,now*1.7,0)*C(-center))
   end
  end
 end
 local masked=outside and models.hull~=nil
 if exterior~=masked then
  exterior=masked
  for _,part in world:GetChildren() do
   if part:IsA("BasePart") and part.Name~="Star" and part.Name~="Planet" and part.Name~="Airlock" and not part.Name:match("^Repair") and part.Name~="Dock" and part.Name~="Module" and part.Name~="Bloom" then
    part.LocalTransparencyModifier=if masked then 1 else 0
    for _,s in part:GetChildren() do if s:IsA("SurfaceGui") then s.Enabled=not masked end end
   end
  end
  for _,p in layer:GetChildren() do
   if p.Name:match("^r%d") or p.Name:match("^tile") or p.Name:match("^aisle") or p.Name=="frame" then p.LocalTransparencyModifier=if masked then 1 else 0 end
  end
 end
 local dockVisible=not masked or r.eva
 for i=0,6 do
  local part=world:FindFirstChild(if i==0 then "Airlock" else "Repair"..i)
  if part then
   part.LocalTransparencyModifier=if dockVisible then 0 else 1
   local text=part:FindFirstChildOfClass("SurfaceGui")
   if text then text.Enabled=dockVisible end
  end
 end
 if page~="menu" then
  crew(page=="inspect" or page=="cams" or page=="space",page=="inspect",previewRole)
  enemies(g,now)
 end
 local useArm=false
 if fp then
  local key="arm"..r.role
  local t=tool(held)
  if t then want(t,true) end
  want(key,true)
  if models[key] and (held=="" or t and models[t]) then
   local x=math.min(.89,cam.ViewportSize.X/cam.ViewportSize.Y*.53)
   local cf=cam.CFrame*C(x,-.62+bob,-1.43)*A(.36,.22,-.12)
   place(key,cf,1.14)
   if t then
    local scale=if t=="tool4" then 1.35 elseif t=="radio" then 1 else 1.12
    local lift=if t=="tool3" or t=="tool7" then .34 else .07
    local grip=cf*C(-.02,.07,-.06)*A(-.23,-.28,.07)
    if lift>.1 then
     local raised=cf*C(-.13,lift,-.19)
     place(key,raised,1.14)
     grip=raised*C(-.03,0,-.055)*A(-.25,-.28,.07)
    end
    place(t,grip,scale)
   end
   useArm=true
  end
 end
 for _,obj in models do
  if not obj.used then for _,v in obj.list do if v.p.Parent then v.p.Parent=nil end end end
 end
 return useArm
end
return G
