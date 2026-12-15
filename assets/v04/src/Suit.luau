local W=require(script.Parent.Ship)
local V,C=Vector3.new,CFrame.new
local suit={}
function suit.spawn(pl,r,cf)
 local m=Instance.new("Model")
 m.Name=pl.Name;m:SetAttribute("Profession",r.role)
 local function body(name,size,color)
  local p=W.part(cf.Position,size,color,name,false,nil,m)
  p.Anchored=false;p.Massless=true
  return p
 end
 local root=body("HumanoidRootPart",V(2,2,1),"000000")
 root.Transparency=1;root.Massless=false;root.RootPriority=127
 m.PrimaryPart=root
 local ivory,black,orange="d8ccb4","232633",W.colors[r.role]
 local function joint(p,n,name,c0,c1)
  local a=Instance.new("Motor6D")
  a.Part0=p;a.Part1=n;a.C0=c0;a.C1=c1 or CFrame.identity;a.Name=name
  n.CFrame=p.CFrame*a.C0*a.C1:Inverse()
  a.Parent=p
  return a
 end
 local function attach(p,name,size,col,offset)
  local q=body(name,size,col)
  q.Parent=p;q.CFrame=p.CFrame*offset
  local w=Instance.new("WeldConstraint")
  w.Part0=p;w.Part1=q;w.Parent=q
  return q
 end
 local torso=body("Torso",V(2,2,1),ivory)
 torso.CanCollide=true
 r.spine=joint(root,torso,"RootJoint",CFrame.identity)
 local h=body("Head",V(1.7,1.58,1.55),ivory)
 h.CanCollide=true
 joint(torso,h,"Neck",C(0,1.84,0))
 attach(h,"Glass",V(1.53,1.03,.15),"0a111d",C(0,0,-.8))
 attach(h,"Stripe",V(.32,.08,1.56),orange,C(0,.8,0))
 attach(h,"LampHousing",V(.36,.44,.61),"232633",C(.96,0,-.48))
 r.lens=attach(h,"LED",V(.26,.32,.045),"554f43",C(.96,0,-.8))
 local plate=attach(torso,"ID",V(.64,.45,.05),black,C(.46,.45,-.52))
 W.label(plate,string.format("%02d",r.id),"fef5cb")
 r.status=attach(torso,"Pulse",V(.58,.14,.08),"62ff75",C(.46,.09,-.54))
 r.status.Material=Enum.Material.Neon
 attach(torso,"Belt",V(2.07,.32,1.2),black,C(0,-.74,0))
 r.joints={}
 local hand
 for _,s in ipairs({-1,1}) do
  local side=if s<0 then "Left" else "Right"
  local a=body(side.." Arm",V(.85,1.92,.88),ivory)
  local leg=body(side.." Leg",V(.91,2,.92),ivory)
  r.joints[s]=joint(torso,a,side.." Shoulder",C(1.5*s,.65,0),C(0,.65,0))
  r.joints[s*2]=joint(torso,leg,side.." Hip",C(.51*s,-1,0),C(0,1,0))
  attach(a,"Stripe",V(.88,.28,.91),orange,C(0,.43,0))
  attach(a,"Glove",V(.88,.55,.92),black,C(0,-.83,0))
  attach(leg,"Boot",V(.95,.5,1.15),black,C(0,-.77,-.08))
  if s==1 then hand=a end
 end
 r.gear={}
 for i=1,4 do
  local parent=if i==4 then torso else torso
  r.gear[i]=attach(parent,"Slot"..i,if i==4 then V(1.6,1.6,.6) else V(.45,.5,.4),if i==1 then orange else black,if i==4 then C(0,0,.79) else C((i-2)*.7,-.73,-.73))
 end
 r.held=attach(hand,"Held",V(.55,.53,1.05),orange,C(0,-1.1,-.35))
 local light=Instance.new("SpotLight")
 light.Brightness=1.35;light.Range=37;light.Angle=63;light.Color=Color3.fromRGB(255,224,171)
 local beam=Instance.new("Attachment")
 beam.Name="HelmetBeam";beam.Position=V(.96,0,-.84);beam.Parent=h
 light.Enabled=false;light.Parent=beam;r.light=light
 local hum=Instance.new("Humanoid")
 hum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
 hum.BreakJointsOnDeath=false;hum.RequiresNeck=false;hum.Parent=m
 r.hum=hum;r.root=root
 m:PivotTo(cf)
 m.Parent=workspace;pl.Character=m
 local att=Instance.new("Attachment");att.Parent=root
 local force=Instance.new("VectorForce");force.Attachment0=att;force.ApplyAtCenterOfMass=true
 force.RelativeTo=Enum.ActuatorRelativeTo.World;force.Parent=root;r.force=force
 local rope=Instance.new("Beam");rope.Attachment0=att;rope.Attachment1=Instance.new("Attachment",W.anchor)
 rope.Width0=.09;rope.Width1=.09;rope.Color=ColorSequence.new(Color3.fromRGB(255,154,56))
 rope.FaceCamera=true;rope.Enabled=false;rope.Parent=root;r.rope=rope
end
function suit.update(r,gravity)
 local move=r.root.AssemblyLinearVelocity.Magnitude>1
 local fallen=r.down or r.dead
 local floating=r.eva or gravity
 local m=r.root.Parent
 m:SetAttribute("Selected",r.inv[r.slot])
 m:SetAttribute("Motion",if r.dead then "Death" elseif r.down then "Down_Breathe"
  elseif floating then "EVA_Drift" elseif r.hidden then "Crouch_Idle"
  elseif r.sneak then (if move then "Crouch_Creep" else "Crouch_Idle")
  elseif move and r.hp<30 then "Limp" elseif r.tired and not move then "Idle_Tired" else "Idle")
 local walk=math.sin(os.clock()*(if r.run then 12 else 7))*(if move and not floating then .62 else 0)
 local pose=if fallen then C(0,if floating then 0 else -2,0)*CFrame.Angles(-1.5,0,0)
  elseif floating then CFrame.Angles(-.18,0,0) else CFrame.identity
 r.spine.C0=r.spine.C0:Lerp(pose,.42)
 for s,j in pairs(r.joints) do
  local a=if math.abs(s)==2 then walk*s/2 else -walk*s
  if s==1 and r.inv[r.slot]~="" then a=1.3 end
  if fallen then a=0 elseif floating and math.abs(s)==2 then a=.26+.1*s end
  local roll=if fallen or floating then s*(if math.abs(s)==2 then .06 else .32) else 0
  local target=C(if math.abs(s)==2 then .51*s/2 else 1.5*s,if math.abs(s)==2 then -1 else .65,0)*CFrame.Angles(a,0,roll)
  j.C0=j.C0:Lerp(target,.68)
 end
 r.hum.WalkSpeed=if r.down or r.dead or r.hidden or not r.ready then 0 elseif r.run and not r.tired and r.energy>0 then 22 elseif r.sneak then 5 elseif r.energy<=0 or r.hp<30 then 8 else 12
 r.hum.Jump=if r.down or r.dead then false else r.hum.Jump
 r.status.Color=Color3.fromHex(if r.dead then "131319" elseif r.hp<30 then "eb3935" elseif r.hp<65 then "ffbc44" else "54fa68")
 for i,v in ipairs(r.gear) do v.Transparency=if r.slot==i or r.inv[i]=="" then 1 else 0 end
 r.held.Transparency=if r.inv[r.slot]=="" then 1 else 0
 local lit=r.flash and not fallen and r.ready and not r.hidden
 if r.light.Enabled~=lit then
  r.light.Enabled=lit
  r.lens.Material=if lit then Enum.Material.Neon else Enum.Material.SmoothPlastic
  r.lens.Color=Color3.fromHex(if lit then "ffedbf" else "554f43")
 end
 r.rope.Enabled=r.eva
 r.force.Force=if (r.eva or gravity) and not r.root.Anchored then V(0,r.root.AssemblyMass*workspace.Gravity,0) else Vector3.zero
 if (r.eva or gravity) and not r.root.Anchored then
  local v=r.root.AssemblyLinearVelocity
  r.root.AssemblyLinearVelocity=V(v.X,if r.vertical~=0 then r.vertical*9 else v.Y*.76,v.Z)
 end
end
return suit
