--[[
    SWEETY HUB v6.4 - sweetush1234
    FIXES: anti-knockback no longer freezes movement
    THEME: void blue loading screen, clean design
    DRAFT: saves keybinds + config theme
]]--

local Players                = game:GetService("Players")
local TweenService           = game:GetService("TweenService")
local UserInputService       = game:GetService("UserInputService")
local RunService             = game:GetService("RunService")
local ReplicatedStorage      = game:GetService("ReplicatedStorage")
local ProximityPromptService = game:GetService("ProximityPromptService")
local Stats                  = game:GetService("Stats")
local LP                     = Players.LocalPlayer
local Camera                 = workspace.CurrentCamera

local T = {
    panel=Color3.fromRGB(8,10,18), card=Color3.fromRGB(12,15,28),
    cardHov=Color3.fromRGB(16,20,38), header=Color3.fromRGB(6,8,14),
    accent=Color3.fromRGB(60,140,255), accentDark=Color3.fromRGB(20,50,120),
    accentGlow=Color3.fromRGB(120,180,255), red=Color3.fromRGB(220,30,30),
    redDark=Color3.fromRGB(80,10,10), stroke=Color3.fromRGB(40,80,180),
    strokeDim=Color3.fromRGB(20,35,80), text=Color3.fromRGB(220,235,255),
    muted=Color3.fromRGB(100,120,170), dim=Color3.fromRGB(50,65,110),
    mint=Color3.fromRGB(60,255,160), pink=Color3.fromRGB(255,80,180),
    amber=Color3.fromRGB(255,190,60), cyan=Color3.fromRGB(60,210,255),
    white=Color3.fromRGB(255,255,255), green=Color3.fromRGB(60,220,120),
    toggleOff=Color3.fromRGB(18,22,45),
}

local THEMES = {
    ["Void Blue"]   ={accent=Color3.fromRGB(60,140,255),accentDark=Color3.fromRGB(20,50,120),accentGlow=Color3.fromRGB(120,180,255),red=Color3.fromRGB(220,30,30),redDark=Color3.fromRGB(80,10,10),stroke=Color3.fromRGB(40,80,180),strokeDim=Color3.fromRGB(20,35,80),panel=Color3.fromRGB(8,10,18),card=Color3.fromRGB(12,15,28),cardHov=Color3.fromRGB(16,20,38),header=Color3.fromRGB(6,8,14),toggleOff=Color3.fromRGB(18,22,45),muted=Color3.fromRGB(100,120,170),dim=Color3.fromRGB(50,65,110),text=Color3.fromRGB(220,235,255)},
    ["Default"]     ={accent=Color3.fromRGB(255,140,0),accentDark=Color3.fromRGB(120,55,0),accentGlow=Color3.fromRGB(255,180,60),red=Color3.fromRGB(220,30,30),redDark=Color3.fromRGB(100,10,10),stroke=Color3.fromRGB(180,40,40),strokeDim=Color3.fromRGB(80,20,20),panel=Color3.fromRGB(13,7,7),card=Color3.fromRGB(20,11,11),cardHov=Color3.fromRGB(30,16,14),header=Color3.fromRGB(10,5,5),toggleOff=Color3.fromRGB(50,28,28),muted=Color3.fromRGB(160,120,100),dim=Color3.fromRGB(90,60,50),text=Color3.fromRGB(255,245,235)},
    ["Neon Void"]   ={accent=Color3.fromRGB(160,60,255),accentDark=Color3.fromRGB(60,20,120),accentGlow=Color3.fromRGB(200,120,255),red=Color3.fromRGB(130,40,220),redDark=Color3.fromRGB(50,15,90),stroke=Color3.fromRGB(130,50,220),strokeDim=Color3.fromRGB(70,25,130),panel=Color3.fromRGB(14,8,30),card=Color3.fromRGB(20,12,42),cardHov=Color3.fromRGB(28,18,58),header=Color3.fromRGB(11,6,24),toggleOff=Color3.fromRGB(30,18,60),muted=Color3.fromRGB(110,90,160),dim=Color3.fromRGB(70,55,110),text=Color3.fromRGB(220,210,255)},
    ["Crimson Fire"]={accent=Color3.fromRGB(220,30,60),accentDark=Color3.fromRGB(100,10,25),accentGlow=Color3.fromRGB(255,100,120),red=Color3.fromRGB(200,20,20),redDark=Color3.fromRGB(90,8,8),stroke=Color3.fromRGB(200,40,40),strokeDim=Color3.fromRGB(100,20,20),panel=Color3.fromRGB(18,5,5),card=Color3.fromRGB(28,8,8),cardHov=Color3.fromRGB(40,12,10),header=Color3.fromRGB(14,4,4),toggleOff=Color3.fromRGB(50,15,15),muted=Color3.fromRGB(160,100,90),dim=Color3.fromRGB(90,55,50),text=Color3.fromRGB(255,240,238)},
    ["Ocean Cyber"] ={accent=Color3.fromRGB(0,200,255),accentDark=Color3.fromRGB(0,60,100),accentGlow=Color3.fromRGB(80,230,255),red=Color3.fromRGB(0,160,210),redDark=Color3.fromRGB(0,50,90),stroke=Color3.fromRGB(0,170,220),strokeDim=Color3.fromRGB(0,70,120),panel=Color3.fromRGB(4,12,22),card=Color3.fromRGB(6,18,34),cardHov=Color3.fromRGB(10,26,48),header=Color3.fromRGB(3,8,16),toggleOff=Color3.fromRGB(5,20,36),muted=Color3.fromRGB(80,140,170),dim=Color3.fromRGB(40,80,110),text=Color3.fromRGB(220,245,255)},
    ["Sunset Gold"] ={accent=Color3.fromRGB(255,175,0),accentDark=Color3.fromRGB(120,70,0),accentGlow=Color3.fromRGB(255,215,80),red=Color3.fromRGB(220,130,0),redDark=Color3.fromRGB(100,55,0),stroke=Color3.fromRGB(200,130,0),strokeDim=Color3.fromRGB(100,65,0),panel=Color3.fromRGB(20,12,4),card=Color3.fromRGB(30,18,6),cardHov=Color3.fromRGB(42,26,8),header=Color3.fromRGB(14,8,2),toggleOff=Color3.fromRGB(40,24,5),muted=Color3.fromRGB(160,130,80),dim=Color3.fromRGB(90,70,35),text=Color3.fromRGB(255,248,230)},
    ["Forest Toxic"]={accent=Color3.fromRGB(50,255,80),accentDark=Color3.fromRGB(10,100,25),accentGlow=Color3.fromRGB(120,255,140),red=Color3.fromRGB(30,200,60),redDark=Color3.fromRGB(10,80,25),stroke=Color3.fromRGB(40,190,65),strokeDim=Color3.fromRGB(15,90,35),panel=Color3.fromRGB(5,14,8),card=Color3.fromRGB(8,20,12),cardHov=Color3.fromRGB(12,30,18),header=Color3.fromRGB(4,10,6),toggleOff=Color3.fromRGB(10,28,16),muted=Color3.fromRGB(80,150,95),dim=Color3.fromRGB(40,85,55),text=Color3.fromRGB(225,255,232)},
    ["Rose Quartz"] ={accent=Color3.fromRGB(255,105,180),accentDark=Color3.fromRGB(130,30,80),accentGlow=Color3.fromRGB(255,180,220),red=Color3.fromRGB(220,60,130),redDark=Color3.fromRGB(100,20,55),stroke=Color3.fromRGB(200,70,140),strokeDim=Color3.fromRGB(100,30,70),panel=Color3.fromRGB(22,8,16),card=Color3.fromRGB(32,10,22),cardHov=Color3.fromRGB(44,14,30),header=Color3.fromRGB(16,5,11),toggleOff=Color3.fromRGB(50,15,30),muted=Color3.fromRGB(160,90,120),dim=Color3.fromRGB(90,45,65),text=Color3.fromRGB(255,235,245)},
    ["Lava Lamp"]   ={accent=Color3.fromRGB(255,80,0),accentDark=Color3.fromRGB(120,30,0),accentGlow=Color3.fromRGB(255,160,60),red=Color3.fromRGB(220,50,0),redDark=Color3.fromRGB(100,20,0),stroke=Color3.fromRGB(200,70,10),strokeDim=Color3.fromRGB(100,35,5),panel=Color3.fromRGB(20,8,4),card=Color3.fromRGB(30,10,5),cardHov=Color3.fromRGB(42,14,7),header=Color3.fromRGB(14,5,2),toggleOff=Color3.fromRGB(48,16,6),muted=Color3.fromRGB(160,100,70),dim=Color3.fromRGB(90,50,30),text=Color3.fromRGB(255,240,230)},
}
local THEME_ORDER={"Void Blue","Default","Neon Void","Crimson Fire","Ocean Cyber","Sunset Gold","Forest Toxic","Rose Quartz","Lava Lamp"}

local THEME_REGISTRY={}
local function reg(obj,prop,key) table.insert(THEME_REGISTRY,{obj=obj,prop=prop,key=key}) end
local function applyTheme(name)
    local th=THEMES[name]; if not th then return end
    for k,v in pairs(th) do T[k]=v end
    for _,e in ipairs(THEME_REGISTRY) do
        pcall(function()
            if e.obj and e.obj.Parent and th[e.key] then
                TweenService:Create(e.obj,TweenInfo.new(0.25),{[e.prop]=th[e.key]}):Play()
            end
        end)
    end
end

local function getChar() return LP.Character end
local function getHum() local c=getChar(); return c and c:FindFirstChildOfClass("Humanoid") end
local function getHRP() local c=getChar(); return c and c:FindFirstChild("HumanoidRootPart") end
local function tw(o,i,p) TweenService:Create(o,i,p):Play() end
local TIF=TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
local TIM=TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
local TIS=TweenInfo.new(0.5,Enum.EasingStyle.Back,Enum.EasingDirection.Out)

local KEYBINDS={fov="None",speed="None",superSpeed="None",antiRag="None",antiLag="None",highJump="None",infJump="None",graphics="None",espBrain="None",espPlayer="None",grab="None"}
local icoSetters={}
local bindIconRefs={}
local bindLblRefs={}
local keybindCallbacks={}
local keybindConn=nil

local function updateBindUI(feat)
    local kn=KEYBINDS[feat] or "None"
    if icoSetters[feat] then icoSetters[feat](kn)
    elseif bindIconRefs[feat] then bindIconRefs[feat].Text=(kn=="None" or kn=="") and "Button" or kn end
    if bindLblRefs[feat] then
        bindLblRefs[feat].Text=(kn~="None" and kn~="") and ("["..kn.."]") or "[-]"
    end
end
local function rebuildKeybindListener()
    if keybindConn then keybindConn:Disconnect(); keybindConn=nil end
    local active={}
    for feat,kn in pairs(KEYBINDS) do
        if kn~="None" and kn~="" then
            local ok,kc=pcall(function() return Enum.KeyCode[kn] end)
            if ok and kc then active[kc]=feat end
        end
    end
    if not next(active) then return end
    keybindConn=UserInputService.InputBegan:Connect(function(inp,gp)
        if gp then return end
        local feat=active[inp.KeyCode]
        if feat and keybindCallbacks[feat] then keybindCallbacks[feat]() end
    end)
end

_G.SweetyDraft=_G.SweetyDraft or {}
local DRAFT=_G.SweetyDraft

local STATE={
    fovOn=false,speedOn=false,superSpeedOn=false,
    antiRagOn=false,antiLagOn=false,
    highJumpOn=false,infJumpOn=false,
    graphicsOn=false,autoExecOn=false,
    espBrainOn=false,espPlayerOn=false,
    vel=Vector3.zero,speedLoop=nil,superSpeedLoop=nil,antiRagLoop=nil,
}
local DEFAULT_FOV=90; local TARGET_FOV=120
local NORMAL_SPEED=58; local STEAL_SPEED=30; local SUPER_SPEED=58
local LERP_SPEED=15; local JUMP_POWER=65

local function applyFOV(on)
    STATE.fovOn=on
    TweenService:Create(Camera,TweenInfo.new(0.35,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{FieldOfView=on and TARGET_FOV or DEFAULT_FOV}):Play()
end

local function isHoldingBrainrot()
    local char=getChar(); if not char then return false end
    if char:FindFirstChildOfClass("Tool") then return true end
    local std={HumanoidRootPart=true,Head=true,Torso=true,["Left Arm"]=true,["Right Arm"]=true,["Left Leg"]=true,["Right Leg"]=true,["Upper Torso"]=true,["Lower Torso"]=true,LeftUpperArm=true,RightUpperArm=true,LeftLowerArm=true,RightLowerArm=true,LeftHand=true,RightHand=true,LeftUpperLeg=true,RightUpperLeg=true,LeftLowerLeg=true,RightLowerLeg=true,LeftFoot=true,RightFoot=true}
    for _,v in ipairs(char:GetChildren()) do
        if v:IsA("BasePart") and not std[v.Name] then return true end
        if v:IsA("Model") then return true end
    end
    local hrp=getHRP()
    if hrp then
        for _,v in ipairs(hrp:GetChildren()) do
            if v:IsA("WeldConstraint") then return true end
            if v:IsA("Weld") and v.Name~="RootJoint" then return true end
        end
    end
    return false
end

local function startSpeedLoop()
    if STATE.speedLoop then STATE.speedLoop:Disconnect() end
    STATE.speedLoop=RunService.Heartbeat:Connect(function(dt)
        if not STATE.speedOn then STATE.vel=Vector3.zero; return end
        local hrp=getHRP(); local hum=getHum(); if not hrp or not hum then return end
        local tspd=isHoldingBrainrot() and STEAL_SPEED or NORMAL_SPEED
        local dir=hum.MoveDirection
        if dir.Magnitude>0.01 then STATE.vel=STATE.vel:Lerp(Vector3.new(dir.X*tspd,0,dir.Z*tspd),math.min(1,LERP_SPEED*dt))
        else STATE.vel=STATE.vel:Lerp(Vector3.zero,math.min(1,LERP_SPEED*dt)) end
        if STATE.vel.Magnitude>0.3 then hrp.AssemblyLinearVelocity=Vector3.new(STATE.vel.X,hrp.AssemblyLinearVelocity.Y,STATE.vel.Z) end
    end)
end
local function applySpeed(on) STATE.speedOn=on; if not on then STATE.vel=Vector3.zero end end

local superVel=Vector3.zero
local function startSuperSpeedLoop()
    if STATE.superSpeedLoop then STATE.superSpeedLoop:Disconnect() end
    STATE.superSpeedLoop=RunService.Heartbeat:Connect(function(dt)
        if not STATE.superSpeedOn then superVel=Vector3.zero; return end
        local hrp=getHRP(); local hum=getHum(); if not hrp or not hum then return end
        local dir=hum.MoveDirection
        if dir.Magnitude>0.01 then superVel=superVel:Lerp(Vector3.new(dir.X*SUPER_SPEED,0,dir.Z*SUPER_SPEED),math.min(1,LERP_SPEED*dt))
        else superVel=superVel:Lerp(Vector3.zero,math.min(1,LERP_SPEED*dt)) end
        if superVel.Magnitude>0.3 then hrp.AssemblyLinearVelocity=Vector3.new(superVel.X,hrp.AssemblyLinearVelocity.Y,superVel.Z) end
    end)
end
local function applySuperSpeed(on) STATE.superSpeedOn=on; if not on then superVel=Vector3.zero end end

-- ============================================================
-- ANTI-KNOCKBACK (FIXED - does NOT disable joints)
-- Only does 3 things:
--   1. Block ragdoll Humanoid states + force GettingUp if entered
--   2. Watch BasePart.Anchored - unanchor immediately if anchored (freeze attack)
--   3. Velocity cancel: if deviation from intended walk > 25 studs/s, cancel it
-- NEVER disables BallSocketConstraint or HingeConstraint - those are needed for movement
-- ============================================================
local antiRagDescConn=nil
local antiRagAnchorConns={}

local function watchPartAnchor(part)
    if not part or not part:IsA("BasePart") then return end
    local c=part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if STATE.antiRagOn and part and part.Parent then
            pcall(function() part.Anchored=false end)
        end
    end)
    table.insert(antiRagAnchorConns,c)
    pcall(function() if part.Anchored then part.Anchored=false end end)
end

local function clearAnchorConns()
    for _,c in ipairs(antiRagAnchorConns) do pcall(function() c:Disconnect() end) end
    antiRagAnchorConns={}
end

local function blockRagdollStates(hum)
    if not hum then return end
    pcall(function()
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Physics,false)
    end)
end
local function restoreRagdollStates(hum)
    if not hum then return end
    pcall(function()
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Physics,true)
    end)
end

local function setupAntiRagChar(char)
    if not char then return end
    blockRagdollStates(char:FindFirstChildOfClass("Humanoid"))
    for _,v in ipairs(char:GetDescendants()) do
        if v:IsA("BasePart") then watchPartAnchor(v) end
    end
end

local function applyAntiRag(on)
    STATE.antiRagOn=on
    if STATE.antiRagLoop then STATE.antiRagLoop:Disconnect(); STATE.antiRagLoop=nil end
    if antiRagDescConn then antiRagDescConn:Disconnect(); antiRagDescConn=nil end
    clearAnchorConns()
    if on then
        setupAntiRagChar(getChar())
        local char=getChar()
        if char then
            antiRagDescConn=char.DescendantAdded:Connect(function(v)
                if not STATE.antiRagOn then return end
                task.defer(function()
                    if v:IsA("BasePart") then pcall(function() watchPartAnchor(v) end) end
                end)
            end)
        end
        STATE.antiRagLoop=RunService.Heartbeat:Connect(function()
            if not STATE.antiRagOn then return end
            local hum=getHum(); local hrp=getHRP()
            if hum then
                pcall(function()
                    local st=hum:GetState()
                    if st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown or st==Enum.HumanoidStateType.Physics then
                        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                    end
                end)
                blockRagdollStates(hum)
            end
            if hrp and hum then
                local ix,iz=0,0
                if STATE.speedOn then ix=STATE.vel.X; iz=STATE.vel.Z
                elseif STATE.superSpeedOn then ix=superVel.X; iz=superVel.Z
                else local md=hum.MoveDirection; local ws=hum.WalkSpeed; ix=md.X*ws; iz=md.Z*ws end
                local v=hrp.AssemblyLinearVelocity
                local dx=v.X-ix; local dz=v.Z-iz
                if math.sqrt(dx*dx+dz*dz)>25 then
                    hrp.AssemblyLinearVelocity=Vector3.new(ix,v.Y,iz)
                end
            end
        end)
    else
        restoreRagdollStates(getHum())
    end
end

local antiLagConn=nil
local antiLagLastPos=Vector3.new(0,0,0)
local function applyAntiLag(on)
    STATE.antiLagOn=on
    if antiLagConn then antiLagConn:Disconnect(); antiLagConn=nil end
    if on then
        local hrp=getHRP(); if hrp then antiLagLastPos=hrp.Position end
        antiLagConn=RunService.Heartbeat:Connect(function()
            if not STATE.antiLagOn then return end
            local hrp2=getHRP(); if not hrp2 then return end
            local curPos=hrp2.Position
            local dx=curPos.X-antiLagLastPos.X; local dz=curPos.Z-antiLagLastPos.Z
            if math.sqrt(dx*dx+dz*dz)>10 then
                local dy=curPos.Y-antiLagLastPos.Y
                hrp2.CFrame=CFrame.new(antiLagLastPos.X,antiLagLastPos.Y+dy,antiLagLastPos.Z)*hrp2.CFrame.Rotation
            else antiLagLastPos=curPos end
        end)
    end
end

local highJumpConn=nil
local function applyHighJump(on)
    if highJumpConn then highJumpConn:Disconnect(); highJumpConn=nil end
    if on then
        local hum=getHum(); if hum then hum.JumpPower=JUMP_POWER; pcall(function() hum.UseJumpPower=true end) end
        highJumpConn=RunService.Heartbeat:Connect(function() local h=getHum(); if h then h.JumpPower=JUMP_POWER; pcall(function() h.UseJumpPower=true end) end end)
    else local hum=getHum(); if hum then hum.JumpPower=50 end end
    STATE.highJumpOn=on
end

local infJumpConn=nil; local infJumpWasSpace=false
local function applyInfJump(on)
    STATE.infJumpOn=on
    if infJumpConn then infJumpConn:Disconnect(); infJumpConn=nil end
    infJumpWasSpace=false
    if on then
        infJumpConn=RunService.Heartbeat:Connect(function()
            if not STATE.infJumpOn then return end
            local hum=getHum(); if not hum then return end
            local inAir=hum.FloorMaterial==Enum.Material.Air
            local spaceDown=UserInputService:IsKeyDown(Enum.KeyCode.Space)
            if not inAir then infJumpWasSpace=false; return end
            if not spaceDown then infJumpWasSpace=false; return end
            if spaceDown and not infJumpWasSpace then
                infJumpWasSpace=true
                local hrp=getHRP(); if hrp then local v=hrp.AssemblyLinearVelocity; hrp.AssemblyLinearVelocity=Vector3.new(v.X,50,v.Z) end
            end
        end)
    end
end

local graphicsOriginals={}
local function applyGraphics(on)
    STATE.graphicsOn=on
    if on then
        pcall(function() local L=game:GetService("Lighting"); graphicsOriginals.gs=L.GlobalShadows; graphicsOriginals.fe=L.FogEnd; L.GlobalShadows=false; L.FogEnd=9e8 end)
        for _,obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Trail") then
                pcall(function() graphicsOriginals[obj]=obj.Enabled; obj.Enabled=false end)
            end
        end
    else
        pcall(function() local L=game:GetService("Lighting"); if graphicsOriginals.gs~=nil then L.GlobalShadows=graphicsOriginals.gs end; if graphicsOriginals.fe~=nil then L.FogEnd=graphicsOriginals.fe end end)
        for obj,orig in pairs(graphicsOriginals) do if typeof(obj)=="Instance" then pcall(function() if obj.Parent then obj.Enabled=orig end end) end end
        graphicsOriginals={}
    end
end

local RARITY_MAP={brainrotgod={tier=5,col=Color3.fromRGB(255,100,255),name="Brainrot God"},secret={tier=4,col=Color3.fromRGB(255,215,0),name="Secret"},rare={tier=3,col=Color3.fromRGB(200,80,255),name="Rare"},uncommon={tier=2,col=Color3.fromRGB(80,160,255),name="Uncommon"},common={tier=1,col=Color3.fromRGB(120,220,120),name="Common"}}
local function getRarity(inst)
    local targets={inst}; local par=inst.Parent
    if par and (par:IsA("Model") or par:IsA("Tool") or par:IsA("BasePart")) then table.insert(targets,par) end
    for _,target in ipairs(targets) do
        for _,child in ipairs(target:GetChildren()) do
            if child:IsA("BillboardGui") then
                for _,desc in ipairs(child:GetDescendants()) do
                    if desc:IsA("TextLabel") and desc.Text and #desc.Text>0 then
                        local low=desc.Text:lower():gsub("[%s%-%_]+","")
                        for kw,data in pairs(RARITY_MAP) do if low:find(kw,1,true) then return data.tier,data.col,data.name,target.Name end end
                    end
                end
            end
        end
    end
    return 0,nil,nil,nil
end
local espTags={}; local espDistConn=nil
local function clearESP() for _,d in pairs(espTags) do pcall(function() d.bb:Destroy() end) end; espTags={} end
local function makeESPTag(anchor,itemName,col,rarName)
    if not anchor or espTags[anchor] then return end
    local bb=Instance.new("BillboardGui"); bb.AlwaysOnTop=true; bb.Size=UDim2.new(0,160,0,60); bb.StudsOffset=Vector3.new(0,6,0); bb.Adornee=anchor; bb.Parent=Camera
    local bg=Instance.new("Frame"); bg.Size=UDim2.new(1,0,1,0); bg.BackgroundColor3=Color3.fromRGB(0,0,0); bg.BackgroundTransparency=0.4; bg.BorderSizePixel=0; bg.Parent=bb; Instance.new("UICorner",bg).CornerRadius=UDim.new(0,8)
    local stripe=Instance.new("Frame"); stripe.Size=UDim2.new(1,0,0,3); stripe.BackgroundColor3=col; stripe.BorderSizePixel=0; stripe.Parent=bg
    local n=Instance.new("TextLabel"); n.Size=UDim2.new(1,-8,0,20); n.Position=UDim2.new(0,4,0,5); n.BackgroundTransparency=1; n.Text=itemName; n.Font=Enum.Font.GothamBold; n.TextSize=12; n.TextColor3=Color3.fromRGB(255,255,255); n.TextXAlignment=Enum.TextXAlignment.Center; n.TextStrokeTransparency=0.3; n.Parent=bg
    local r=Instance.new("TextLabel"); r.Size=UDim2.new(1,-8,0,14); r.Position=UDim2.new(0,4,0,26); r.BackgroundTransparency=1; r.Text=rarName or ""; r.Font=Enum.Font.GothamBold; r.TextSize=11; r.TextColor3=col; r.TextXAlignment=Enum.TextXAlignment.Center; r.Parent=bg
    local dist=Instance.new("TextLabel"); dist.Size=UDim2.new(1,-8,0,12); dist.Position=UDim2.new(0,4,0,42); dist.BackgroundTransparency=1; dist.Text="--m"; dist.Font=Enum.Font.Gotham; dist.TextSize=10; dist.TextColor3=Color3.fromRGB(180,180,180); dist.TextXAlignment=Enum.TextXAlignment.Center; dist.Parent=bg
    espTags[anchor]={bb=bb,distLbl=dist,anchor=anchor}
end
local function scanBrainrots()
    clearESP(); local seen={}; local charSet={}
    for _,plr in ipairs(Players:GetPlayers()) do if plr.Character then charSet[plr.Character]=true end end
    for _,obj in ipairs(workspace:GetDescendants()) do
        if not seen[obj] then
            local skip=false; local p=obj.Parent
            while p and p~=workspace do if charSet[p] then skip=true; break end; p=p.Parent end
            if not skip and (obj:IsA("Model") or obj:IsA("Tool") or obj:IsA("BasePart")) then
                local tier,col,rarName,itemName=getRarity(obj)
                if tier>0 then
                    local anchor=nil
                    if obj:IsA("BasePart") then anchor=obj
                    elseif obj:IsA("Model") then anchor=obj.PrimaryPart or obj:FindFirstChildOfClass("BasePart")
                    elseif obj:IsA("Tool") then anchor=obj:FindFirstChildOfClass("BasePart") end
                    if anchor and not seen[anchor] then seen[obj]=true; seen[anchor]=true; if obj.Parent then seen[obj.Parent]=true end; makeESPTag(anchor,itemName,col,rarName) end
                end
            end
        end
    end
end
local function applyEspBrain(on)
    STATE.espBrainOn=on
    if espDistConn then espDistConn:Disconnect(); espDistConn=nil end
    if on then
        scanBrainrots()
        espDistConn=RunService.RenderStepped:Connect(function()
            if not STATE.espBrainOn then return end
            local hrp=getHRP(); local pos=hrp and hrp.Position or Vector3.new(0,0,0)
            for anchor,d in pairs(espTags) do
                if not anchor or not anchor.Parent then pcall(function() d.bb:Destroy() end); espTags[anchor]=nil
                else pcall(function() d.distLbl.Text=math.round((anchor.Position-pos).Magnitude).."m" end) end
            end
        end)
    else clearESP() end
end

local plrHL={}; local plrConns={}
local function clearPlrESP(plr) if plrConns[plr] then plrConns[plr]:Disconnect(); plrConns[plr]=nil end; if plrHL[plr] then for _,h in ipairs(plrHL[plr]) do pcall(function() h:Destroy() end) end; plrHL[plr]=nil end end
local function addPlrESP(plr)
    if plr==LP then return end; clearPlrESP(plr); plrHL[plr]={}
    local function attach(char)
        if not char then return end
        for _,h in ipairs(plrHL[plr]) do pcall(function() h:Destroy() end) end; plrHL[plr]={}
        local hl=Instance.new("Highlight"); hl.Adornee=char; hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; hl.FillColor=Color3.fromRGB(60,140,255); hl.FillTransparency=0.82; hl.OutlineColor=Color3.fromRGB(60,140,255); hl.OutlineTransparency=0; hl.Parent=char; table.insert(plrHL[plr],hl)
        local hrp=char:FindFirstChild("HumanoidRootPart"); if hrp then
            local bb=Instance.new("BillboardGui"); bb.AlwaysOnTop=true; bb.Size=UDim2.new(0,130,0,28); bb.StudsOffset=Vector3.new(0,3.2,0); bb.Adornee=hrp; bb.Parent=char
            local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,0,1,0); nl.BackgroundTransparency=1; nl.Text=plr.Name; nl.Font=Enum.Font.GothamBold; nl.TextSize=13; nl.TextColor3=Color3.fromRGB(255,255,255); nl.TextStrokeTransparency=0; nl.TextStrokeColor3=Color3.fromRGB(60,140,255); nl.Parent=bb; table.insert(plrHL[plr],bb)
        end
    end
    attach(plr.Character); plrConns[plr]=plr.CharacterAdded:Connect(function(c) task.wait(0.3); attach(c) end)
end
local function applyEspPlayer(on)
    STATE.espPlayerOn=on
    if on then for _,plr in ipairs(Players:GetPlayers()) do addPlrESP(plr) end
    else for plr,_ in pairs(plrHL) do clearPlrESP(plr) end; for plr,c in pairs(plrConns) do c:Disconnect(); plrConns[plr]=nil end end
end
Players.PlayerAdded:Connect(function(plr) if STATE.espPlayerOn then addPlrESP(plr) end end)
Players.PlayerRemoving:Connect(function(plr) clearPlrESP(plr) end)

local function triggerPrompt(p) if not p then return end; pcall(function() p.HoldDuration=0; p:InputHoldBegin(); task.wait(0.05); p:InputHoldEnd() end) end
local function doGrab(onResult)
    task.spawn(function() pcall(function()
        local char=LP.Character; if not char or not char:FindFirstChild("HumanoidRootPart") then onResult(false,"No character"); return end
        local root=char.HumanoidRootPart
        for _,prompt in pairs(workspace:GetDescendants()) do
            if prompt:IsA("ProximityPrompt") then
                local part=prompt.Parent; while part and not part:IsA("BasePart") do part=part.Parent end
                if part and part:IsA("BasePart") then local bb=part:FindFirstChildOfClass("BillboardGui"); if bb and bb.Enabled then root.CFrame=part.CFrame*CFrame.new(0,3,0); task.wait(0.1); triggerPrompt(prompt); task.wait(0.05); triggerPrompt(prompt); onResult(true,part.Name); return end end
            end
        end
        onResult(false,"Nothing found")
    end) end)
end
ProximityPromptService.PromptButtonHoldBegan:Connect(function(p) triggerPrompt(p); task.wait(0.05); triggerPrompt(p) end)

local SPAM_CMDS={";rocket",";balloon",";nightvision",";jumpscare",";ragdoll",";inverse",";jail",";tiny",";morph"}
local SPAM={target=nil,active=false,thread=nil}
local spamStatusLbl,spamDot
local function sendChat(msg)
    pcall(function() local de=ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents"); local r=de and de:FindFirstChild("SayMessageRequest"); if r then r:FireServer(msg,"All") end end)
    pcall(function() local tcs=game:GetService("TextChatService"); local ch=tcs:FindFirstChild("TextChannels") and tcs.TextChannels:FindFirstChild("RBXGeneral"); if ch then ch:SendAsync(msg) end end)
end
local function stopSpam()
    SPAM.active=false; SPAM.target=nil
    if SPAM.thread then pcall(function() task.cancel(SPAM.thread) end); SPAM.thread=nil end
    if spamStatusLbl then spamStatusLbl.Text="No target selected"; spamStatusLbl.TextColor3=T.muted end
    if spamDot then tw(spamDot,TIF,{BackgroundColor3=T.red}) end
end
local function startSpam(name)
    stopSpam(); SPAM.target=name; SPAM.active=true
    if spamStatusLbl then spamStatusLbl.Text="SPAMMING: "..name; spamStatusLbl.TextColor3=T.red end
    if spamDot then tw(spamDot,TIF,{BackgroundColor3=T.green}) end
    SPAM.thread=task.spawn(function()
        for _,cmd in ipairs(SPAM_CMDS) do if not SPAM.active then break end; sendChat(cmd.." "..name); task.wait(0.06) end
        SPAM.active=false; SPAM.target=nil
        if spamStatusLbl then spamStatusLbl.Text="Done! -> "..name; spamStatusLbl.TextColor3=T.mint end
        if spamDot then tw(spamDot,TIF,{BackgroundColor3=T.red}) end
    end)
end

local userLog={}
local function logUser(name) for _,v in ipairs(userLog) do if v==name then return end end; table.insert(userLog,name) end
logUser(LP.Name); Players.PlayerAdded:Connect(function(p) logUser(p.Name) end)

LP.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if STATE.fovOn then applyFOV(true) end
    if STATE.antiRagOn then
        clearAnchorConns()
        if antiRagDescConn then antiRagDescConn:Disconnect(); antiRagDescConn=nil end
        setupAntiRagChar(char)
        antiRagDescConn=char.DescendantAdded:Connect(function(v)
            if not STATE.antiRagOn then return end
            task.defer(function()
                if v:IsA("BasePart") then pcall(function() watchPartAnchor(v) end) end
            end)
        end)
    end
    if STATE.antiLagOn then local hrp=char:FindFirstChild("HumanoidRootPart"); if hrp then antiLagLastPos=hrp.Position end end
    if STATE.highJumpOn then local hum=char:FindFirstChildOfClass("Humanoid"); if hum then hum.JumpPower=JUMP_POWER; pcall(function() hum.UseJumpPower=true end) end end
end)

startSpeedLoop(); startSuperSpeedLoop()

local function _buildGUI()
local oldGui=LP.PlayerGui:FindFirstChild("SweetyHub"); if oldGui then oldGui:Destroy() end
local Gui=Instance.new("ScreenGui"); Gui.Name="SweetyHub"; Gui.ResetOnSpawn=false; Gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; Gui.DisplayOrder=99; Gui.IgnoreGuiInset=true; Gui.Parent=LP.PlayerGui

local HUD=Instance.new("Frame"); HUD.Size=UDim2.new(0,200,0,28); HUD.Position=UDim2.new(0.5,-100,0,8); HUD.BackgroundColor3=Color3.fromRGB(4,6,14); HUD.BackgroundTransparency=0.1; HUD.BorderSizePixel=0; HUD.ZIndex=20; HUD.Parent=Gui; Instance.new("UICorner",HUD).CornerRadius=UDim.new(0,10)
local hudSt=Instance.new("UIStroke"); hudSt.Color=T.stroke; hudSt.Thickness=1; hudSt.Transparency=0.3; hudSt.Parent=HUD; reg(hudSt,"Color","stroke")
local fpsPill=Instance.new("Frame"); fpsPill.Size=UDim2.new(0,88,0,20); fpsPill.Position=UDim2.new(0,6,0.5,-10); fpsPill.BackgroundColor3=T.accentDark; fpsPill.BorderSizePixel=0; fpsPill.Parent=HUD; Instance.new("UICorner",fpsPill).CornerRadius=UDim.new(0,6); reg(fpsPill,"BackgroundColor3","accentDark")
local fpsTag=Instance.new("TextLabel"); fpsTag.Size=UDim2.new(0,28,1,0); fpsTag.BackgroundTransparency=1; fpsTag.Text="FPS"; fpsTag.TextSize=9; fpsTag.Font=Enum.Font.GothamBold; fpsTag.TextColor3=T.accent; fpsTag.Parent=fpsPill; reg(fpsTag,"TextColor3","accent")
local fpsLbl=Instance.new("TextLabel"); fpsLbl.Size=UDim2.new(1,-28,1,0); fpsLbl.Position=UDim2.new(0,28,0,0); fpsLbl.BackgroundTransparency=1; fpsLbl.Text="--"; fpsLbl.Font=Enum.Font.GothamBold; fpsLbl.TextSize=11; fpsLbl.TextColor3=T.text; fpsLbl.TextXAlignment=Enum.TextXAlignment.Left; fpsLbl.Parent=fpsPill
local divH=Instance.new("Frame"); divH.Size=UDim2.new(0,1,0,16); divH.Position=UDim2.new(0.5,0,0.5,-8); divH.BackgroundColor3=T.strokeDim; divH.BorderSizePixel=0; divH.Parent=HUD; reg(divH,"BackgroundColor3","strokeDim")
local pingPill=Instance.new("Frame"); pingPill.Size=UDim2.new(0,88,0,20); pingPill.Position=UDim2.new(1,-94,0.5,-10); pingPill.BackgroundColor3=T.accentDark; pingPill.BorderSizePixel=0; pingPill.Parent=HUD; Instance.new("UICorner",pingPill).CornerRadius=UDim.new(0,6); reg(pingPill,"BackgroundColor3","accentDark")
local pingTag=Instance.new("TextLabel"); pingTag.Size=UDim2.new(0,28,1,0); pingTag.BackgroundTransparency=1; pingTag.Text="MS"; pingTag.TextSize=9; pingTag.Font=Enum.Font.GothamBold; pingTag.TextColor3=T.accent; pingTag.Parent=pingPill; reg(pingTag,"TextColor3","accent")
local pingLbl=Instance.new("TextLabel"); pingLbl.Size=UDim2.new(1,-28,1,0); pingLbl.Position=UDim2.new(0,28,0,0); pingLbl.BackgroundTransparency=1; pingLbl.Text="--"; pingLbl.Font=Enum.Font.GothamBold; pingLbl.TextSize=11; pingLbl.TextColor3=T.text; pingLbl.TextXAlignment=Enum.TextXAlignment.Left; pingLbl.Parent=pingPill
local fpsAcc=0; local fpsT=0
RunService.Heartbeat:Connect(function(dt)
    fpsT=fpsT+dt; fpsAcc=fpsAcc+1
    if fpsT>=0.5 then local fps=math.round(fpsAcc/fpsT); fpsLbl.Text=fps.." FPS"; fpsLbl.TextColor3=fps>=50 and T.mint or (fps>=30 and T.amber or T.red); fpsT=0; fpsAcc=0 end
    pcall(function() local ping=math.round(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()); pingLbl.Text=ping.." ms"; pingLbl.TextColor3=ping<=80 and T.mint or (ping<=150 and T.amber or T.red) end)
end)

-- LOADING SCREEN - void blue, clean, no circle, no lines
local Loader=Instance.new("Frame"); Loader.Size=UDim2.new(1,0,1,0); Loader.BackgroundColor3=Color3.fromRGB(3,5,12); Loader.BorderSizePixel=0; Loader.ZIndex=50; Loader.Parent=Gui
local LoadCard=Instance.new("Frame"); LoadCard.Size=UDim2.new(0,400,0,220); LoadCard.Position=UDim2.new(0.5,-200,0.5,-110); LoadCard.BackgroundColor3=Color3.fromRGB(7,10,22); LoadCard.BackgroundTransparency=0.0; LoadCard.BorderSizePixel=0; LoadCard.ZIndex=51; LoadCard.Parent=Loader; Instance.new("UICorner",LoadCard).CornerRadius=UDim.new(0,18)
local cardStroke=Instance.new("UIStroke"); cardStroke.Color=Color3.fromRGB(60,140,255); cardStroke.Thickness=1.5; cardStroke.Transparency=0.3; cardStroke.Parent=LoadCard
local topStripe=Instance.new("Frame"); topStripe.Size=UDim2.new(1,0,0,3); topStripe.BackgroundColor3=Color3.fromRGB(60,140,255); topStripe.BorderSizePixel=0; topStripe.ZIndex=53; topStripe.Parent=LoadCard; Instance.new("UICorner",topStripe).CornerRadius=UDim.new(0,18)
Instance.new("UIGradient",topStripe).Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(30,80,200)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(60,140,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(120,200,255))})
local lbIconBg=Instance.new("Frame"); lbIconBg.Size=UDim2.new(0,56,0,56); lbIconBg.Position=UDim2.new(0.5,-28,0,18); lbIconBg.BackgroundColor3=Color3.fromRGB(20,50,120); lbIconBg.BorderSizePixel=0; lbIconBg.ZIndex=53; lbIconBg.Parent=LoadCard; Instance.new("UICorner",lbIconBg).CornerRadius=UDim.new(1,0)
local iconRing=Instance.new("UIStroke"); iconRing.Color=Color3.fromRGB(60,140,255); iconRing.Thickness=2; iconRing.Transparency=0.1; iconRing.Parent=lbIconBg
local lbIcon=Instance.new("TextLabel"); lbIcon.Size=UDim2.new(1,0,1,0); lbIcon.BackgroundTransparency=1; lbIcon.Text="S"; lbIcon.TextSize=28; lbIcon.Font=Enum.Font.GothamBlack; lbIcon.TextColor3=Color3.fromRGB(60,140,255); lbIcon.ZIndex=54; lbIcon.Parent=lbIconBg
local lbTitle=Instance.new("TextLabel"); lbTitle.Size=UDim2.new(1,-20,0,36); lbTitle.Position=UDim2.new(0,10,0,82); lbTitle.BackgroundTransparency=1; lbTitle.Text="SWEETY HUB"; lbTitle.TextSize=28; lbTitle.Font=Enum.Font.GothamBlack; lbTitle.TextColor3=Color3.fromRGB(220,235,255); lbTitle.ZIndex=52; lbTitle.Parent=LoadCard
local lbDiv=Instance.new("Frame"); lbDiv.Size=UDim2.new(0,180,0,2); lbDiv.Position=UDim2.new(0.5,-90,0,122); lbDiv.BackgroundColor3=Color3.fromRGB(60,140,255); lbDiv.BorderSizePixel=0; lbDiv.ZIndex=53; lbDiv.Parent=LoadCard; Instance.new("UICorner",lbDiv).CornerRadius=UDim.new(1,0)
Instance.new("UIGradient",lbDiv).Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(20,60,180)),ColorSequenceKeypoint.new(1,Color3.fromRGB(60,140,255))})
local lbSub=Instance.new("TextLabel"); lbSub.Size=UDim2.new(1,-20,0,16); lbSub.Position=UDim2.new(0,10,0,130); lbSub.BackgroundTransparency=1; lbSub.Text="v6.4  -  Steal a Brainrot  -  sweetush1234"; lbSub.TextSize=10; lbSub.Font=Enum.Font.GothamMedium; lbSub.TextColor3=Color3.fromRGB(80,110,180); lbSub.ZIndex=52; lbSub.Parent=LoadCard
local barTrack=Instance.new("Frame"); barTrack.Size=UDim2.new(0,320,0,5); barTrack.Position=UDim2.new(0.5,-160,0,162); barTrack.BackgroundColor3=Color3.fromRGB(12,18,40); barTrack.BorderSizePixel=0; barTrack.ZIndex=52; barTrack.Parent=LoadCard; Instance.new("UICorner",barTrack).CornerRadius=UDim.new(1,0)
local barFill=Instance.new("Frame"); barFill.Size=UDim2.new(0,0,1,0); barFill.BackgroundColor3=Color3.fromRGB(60,140,255); barFill.BorderSizePixel=0; barFill.ZIndex=53; barFill.Parent=barTrack; Instance.new("UICorner",barFill).CornerRadius=UDim.new(1,0)
Instance.new("UIGradient",barFill).Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(30,80,200)),ColorSequenceKeypoint.new(0.6,Color3.fromRGB(60,140,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(120,200,255))})
local loadSt=Instance.new("TextLabel"); loadSt.Size=UDim2.new(1,-20,0,14); loadSt.Position=UDim2.new(0,10,0,178); loadSt.BackgroundTransparency=1; loadSt.Text="Initializing..."; loadSt.TextSize=10; loadSt.Font=Enum.Font.GothamMedium; loadSt.TextColor3=Color3.fromRGB(50,80,140); loadSt.ZIndex=52; loadSt.Parent=LoadCard
local loadMsgs={"Initializing features...","Loading keybinds...","Preparing ESP...","Anti-knockback ready...","Almost done!"}
local loadMsgI=1
task.spawn(function() while Loader and Loader.Parent do task.wait(0.4); loadMsgI=loadMsgI%#loadMsgs+1; pcall(function() loadSt.Text=loadMsgs[loadMsgI] end) end end)
tw(barFill,TweenInfo.new(2.0,Enum.EasingStyle.Quart,Enum.EasingDirection.InOut),{Size=UDim2.new(1,0,1,0)})
task.delay(2.2,function()
    tw(LoadCard,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{BackgroundTransparency=1})
    tw(Loader,TweenInfo.new(0.45,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{BackgroundTransparency=1})
    task.wait(0.5); if Loader and Loader.Parent then Loader:Destroy() end
end)

local Shadow=Instance.new("Frame"); Shadow.Size=UDim2.new(0,290,0,10); Shadow.Position=UDim2.new(0.5,-145,0.5,-240); Shadow.BackgroundColor3=T.accent; Shadow.BackgroundTransparency=0.82; Shadow.BorderSizePixel=0; Shadow.AutomaticSize=Enum.AutomaticSize.Y; Shadow.Parent=Gui; Instance.new("UICorner",Shadow).CornerRadius=UDim.new(0,20); reg(Shadow,"BackgroundColor3","accent")
local Panel=Instance.new("Frame"); Panel.Size=UDim2.new(0,282,0,0); Panel.Position=UDim2.new(0,4,0,4); Panel.BackgroundColor3=T.panel; Panel.BorderSizePixel=0; Panel.ClipsDescendants=true; Panel.AutomaticSize=Enum.AutomaticSize.Y; Panel.Parent=Shadow; Instance.new("UICorner",Panel).CornerRadius=UDim.new(0,16); reg(Panel,"BackgroundColor3","panel")
local PStroke=Instance.new("UIStroke"); PStroke.Color=T.stroke; PStroke.Thickness=1.5; PStroke.Transparency=0.25; PStroke.Parent=Panel; reg(PStroke,"Color","stroke")
local Header=Instance.new("Frame"); Header.Size=UDim2.new(1,0,0,54); Header.BackgroundColor3=T.header; Header.BorderSizePixel=0; Header.Parent=Panel; Instance.new("UICorner",Header).CornerRadius=UDim.new(0,16); reg(Header,"BackgroundColor3","header")
local hFix=Instance.new("Frame"); hFix.Size=UDim2.new(1,0,0,16); hFix.Position=UDim2.new(0,0,1,-16); hFix.BackgroundColor3=T.header; hFix.BorderSizePixel=0; hFix.Parent=Header; reg(hFix,"BackgroundColor3","header")
local hIco=Instance.new("TextLabel"); hIco.Size=UDim2.new(0,32,0,32); hIco.Position=UDim2.new(0,12,0.5,-16); hIco.BackgroundColor3=T.accentDark; hIco.BorderSizePixel=0; hIco.Text="S"; hIco.TextSize=18; hIco.Font=Enum.Font.GothamBlack; hIco.TextColor3=T.accent; hIco.Parent=Header; Instance.new("UICorner",hIco).CornerRadius=UDim.new(0,8); reg(hIco,"BackgroundColor3","accentDark"); reg(hIco,"TextColor3","accent")
local hTL=Instance.new("TextLabel"); hTL.Size=UDim2.new(0,140,0,20); hTL.Position=UDim2.new(0,52,0,8); hTL.BackgroundTransparency=1; hTL.Text="SWEETY HUB"; hTL.TextSize=15; hTL.Font=Enum.Font.GothamBlack; hTL.TextColor3=T.white; hTL.TextXAlignment=Enum.TextXAlignment.Left; hTL.Parent=Header
local hSL=Instance.new("TextLabel"); hSL.Size=UDim2.new(0,180,0,13); hSL.Position=UDim2.new(0,52,0,29); hSL.BackgroundTransparency=1; hSL.Text="v6.4  sweetush1234"; hSL.TextSize=9; hSL.Font=Enum.Font.GothamMedium; hSL.TextColor3=T.muted; hSL.TextXAlignment=Enum.TextXAlignment.Left; hSL.Parent=Header; reg(hSL,"TextColor3","muted")
local hChev=Instance.new("TextButton"); hChev.Size=UDim2.new(0,28,0,28); hChev.Position=UDim2.new(1,-34,0.5,-14); hChev.BackgroundColor3=T.accentDark; hChev.BorderSizePixel=0; hChev.Text="v"; hChev.TextSize=11; hChev.Font=Enum.Font.GothamBold; hChev.TextColor3=T.muted; hChev.AutoButtonColor=false; hChev.ZIndex=10; hChev.Parent=Header; Instance.new("UICorner",hChev).CornerRadius=UDim.new(0,6); reg(hChev,"BackgroundColor3","accentDark")
local hLine=Instance.new("Frame"); hLine.Size=UDim2.new(0.9,0,0,1); hLine.Position=UDim2.new(0.05,0,1,-1); hLine.BackgroundColor3=T.strokeDim; hLine.BorderSizePixel=0; hLine.Parent=Header; Instance.new("UICorner",hLine).CornerRadius=UDim.new(1,0); reg(hLine,"BackgroundColor3","strokeDim")
local isMin=false; local TabBar,ContentWrap
local function setMin(m)
    isMin=m; hChev.Text=m and "^" or "v"
    if TabBar then TabBar.Visible=not m end; if ContentWrap then ContentWrap.Visible=not m end
    if m then
        Panel.AutomaticSize=Enum.AutomaticSize.None; Shadow.AutomaticSize=Enum.AutomaticSize.None
        tw(Panel,TIF,{Size=UDim2.new(0,282,0,54)}); tw(Shadow,TIF,{Size=UDim2.new(0,290,0,62)})
    else
        tw(Panel,TIF,{Size=UDim2.new(0,282,0,0)})
        task.delay(0.15,function() Panel.AutomaticSize=Enum.AutomaticSize.Y; Shadow.AutomaticSize=Enum.AutomaticSize.Y end)
    end
end
hChev.MouseButton1Click:Connect(function() setMin(not isMin) end)
do
    local drag=false; local ds=nil; local ss=nil
    Header.InputBegan:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseButton1 then
            local mp=inp.Position; local cp=hChev.AbsolutePosition; local cs=hChev.AbsoluteSize
            if mp.X>=cp.X and mp.X<=cp.X+cs.X and mp.Y>=cp.Y and mp.Y<=cp.Y+cs.Y then return end
            drag=true; ds=inp.Position; ss=Shadow.Position
            inp.Changed:Connect(function() if inp.UserInputState==Enum.UserInputState.End then drag=false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if drag and inp.UserInputType==Enum.UserInputType.MouseMovement then local d=inp.Position-ds; Shadow.Position=UDim2.new(ss.X.Scale,ss.X.Offset+d.X,ss.Y.Scale,ss.Y.Offset+d.Y) end
    end)
end
TabBar=Instance.new("Frame"); TabBar.Size=UDim2.new(1,0,0,34); TabBar.Position=UDim2.new(0,0,0,54); TabBar.BackgroundColor3=T.header; TabBar.BorderSizePixel=0; TabBar.Parent=Panel; reg(TabBar,"BackgroundColor3","header")
local tbLine=Instance.new("Frame"); tbLine.Size=UDim2.new(1,0,0,1); tbLine.Position=UDim2.new(0,0,1,-1); tbLine.BackgroundColor3=T.strokeDim; tbLine.BorderSizePixel=0; tbLine.Parent=TabBar; reg(tbLine,"BackgroundColor3","strokeDim")
local function mkTab(lbl,x,w)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(w,0,1,0); b.Position=UDim2.new(x,0,0,0); b.BackgroundTransparency=1; b.Text=lbl; b.Font=Enum.Font.GothamBold; b.TextSize=8; b.TextColor3=T.muted; b.AutoButtonColor=false; b.Parent=TabBar
    local u=Instance.new("Frame"); u.Size=UDim2.new(0.7,0,0,2); u.Position=UDim2.new(0.15,0,1,-2); u.BackgroundColor3=T.accent; u.BorderSizePixel=0; u.BackgroundTransparency=1; u.Parent=b; Instance.new("UICorner",u).CornerRadius=UDim.new(1,0); reg(u,"BackgroundColor3","accent")
    return b,u
end
ContentWrap=Instance.new("ScrollingFrame"); ContentWrap.Size=UDim2.new(1,0,0,380); ContentWrap.Position=UDim2.new(0,0,0,88); ContentWrap.BackgroundTransparency=1; ContentWrap.BorderSizePixel=0; ContentWrap.ScrollBarThickness=3; ContentWrap.ScrollBarImageColor3=T.stroke; ContentWrap.CanvasSize=UDim2.new(0,0,0,0); ContentWrap.AutomaticCanvasSize=Enum.AutomaticSize.Y; ContentWrap.ElasticBehavior=Enum.ElasticBehavior.Never; ContentWrap.Parent=Panel; reg(ContentWrap,"ScrollBarImageColor3","stroke")
local function mkPage()
    local p=Instance.new("Frame"); p.Size=UDim2.new(1,0,0,0); p.BackgroundTransparency=1; p.AutomaticSize=Enum.AutomaticSize.Y; p.Visible=false; p.Parent=ContentWrap
    local ll=Instance.new("UIListLayout"); ll.Padding=UDim.new(0,6); ll.HorizontalAlignment=Enum.HorizontalAlignment.Center; ll.SortOrder=Enum.SortOrder.LayoutOrder; ll.Parent=p
    local pad=Instance.new("UIPadding"); pad.PaddingTop=UDim.new(0,8); pad.PaddingBottom=UDim.new(0,12); pad.Parent=p
    return p
end
local pgMain=mkPage(); local pgEsp=mkPage(); local pgSpam=mkPage(); local pgCfg=mkPage(); local pgSett=mkPage()
local tMB,tMU=mkTab("Main",0,0.2); local tEB,tEU=mkTab("ESP",0.2,0.2)
local tSpB,tSpU=mkTab("Spam",0.4,0.2); local tCB,tCU=mkTab("Config",0.6,0.2); local tStB,tStU=mkTab("Info",0.8,0.2)
local allTabs={{tMB,tMU,pgMain},{tEB,tEU,pgEsp},{tSpB,tSpU,pgSpam},{tCB,tCU,pgCfg},{tStB,tStU,pgSett}}
local curPage=nil
local function switchTab(page,btn,ul)
    if curPage then curPage.Visible=false end
    for _,t in ipairs(allTabs) do tw(t[1],TIF,{TextColor3=T.muted}); tw(t[2],TIF,{BackgroundTransparency=1}) end
    page.Visible=true; curPage=page; ContentWrap.CanvasPosition=Vector2.new(0,0)
    tw(btn,TIF,{TextColor3=T.accent}); tw(ul,TIF,{BackgroundTransparency=0})
end
tMB.MouseButton1Click:Connect(function() switchTab(pgMain,tMB,tMU) end)
tEB.MouseButton1Click:Connect(function() switchTab(pgEsp,tEB,tEU) end)
tSpB.MouseButton1Click:Connect(function() switchTab(pgSpam,tSpB,tSpU) end)
tCB.MouseButton1Click:Connect(function() switchTab(pgCfg,tCB,tCU) end)
tStB.MouseButton1Click:Connect(function() switchTab(pgSett,tStB,tStU) end)
local function mkSec(parent,lo,lbl)
    local r=Instance.new("Frame"); r.Size=UDim2.new(1,-20,0,20); r.BackgroundTransparency=1; r.LayoutOrder=lo; r.Parent=parent
    local l1=Instance.new("Frame"); l1.Size=UDim2.new(0.26,0,0,1); l1.Position=UDim2.new(0,0,0.5,0); l1.BackgroundColor3=T.strokeDim; l1.BorderSizePixel=0; l1.Parent=r; Instance.new("UICorner",l1).CornerRadius=UDim.new(1,0); reg(l1,"BackgroundColor3","strokeDim")
    local lb=Instance.new("TextLabel"); lb.Size=UDim2.new(0.48,0,1,0); lb.Position=UDim2.new(0.26,0,0,0); lb.BackgroundTransparency=1; lb.Text=lbl; lb.Font=Enum.Font.GothamBold; lb.TextSize=9; lb.TextColor3=T.accent; lb.Parent=r; reg(lb,"TextColor3","accent")
    local l2=Instance.new("Frame"); l2.Size=UDim2.new(0.26,0,0,1); l2.Position=UDim2.new(0.74,0,0.5,0); l2.BackgroundColor3=T.strokeDim; l2.BorderSizePixel=0; l2.Parent=r; Instance.new("UICorner",l2).CornerRadius=UDim.new(1,0); reg(l2,"BackgroundColor3","strokeDim")
end
local bindOverlay=nil
local function closeBindOverlay() if bindOverlay then bindOverlay:Destroy(); bindOverlay=nil end end
local function openBindOverlay(featName)
    closeBindOverlay()
    local over=Instance.new("Frame"); over.Size=UDim2.new(1,0,1,0); over.BackgroundColor3=Color3.fromRGB(0,0,0); over.BackgroundTransparency=0.5; over.BorderSizePixel=0; over.ZIndex=200; over.Parent=Gui; bindOverlay=over
    local box=Instance.new("Frame"); box.Size=UDim2.new(0,250,0,130); box.Position=UDim2.new(0.5,-125,0.5,-65); box.BackgroundColor3=T.panel; box.BorderSizePixel=0; box.ZIndex=201; box.Parent=over; Instance.new("UICorner",box).CornerRadius=UDim.new(0,14)
    local bSt=Instance.new("UIStroke"); bSt.Color=T.accent; bSt.Thickness=1.5; bSt.Parent=box; reg(bSt,"Color","accent")
    local title=Instance.new("TextLabel"); title.Size=UDim2.new(1,-16,0,28); title.Position=UDim2.new(0,8,0,8); title.BackgroundTransparency=1; title.Text="Press a key to bind"; title.Font=Enum.Font.GothamBold; title.TextSize=14; title.TextColor3=T.text; title.ZIndex=202; title.Parent=box
    local sub=Instance.new("TextLabel"); sub.Size=UDim2.new(1,-16,0,18); sub.Position=UDim2.new(0,8,0,36); sub.BackgroundTransparency=1; sub.Text="Binding: "..featName:upper(); sub.Font=Enum.Font.GothamMedium; sub.TextSize=10; sub.TextColor3=T.accent; sub.ZIndex=202; sub.Parent=box; reg(sub,"TextColor3","accent")
    local cur=Instance.new("TextLabel"); cur.Size=UDim2.new(1,-16,0,16); cur.Position=UDim2.new(0,8,0,56); cur.BackgroundTransparency=1; cur.Text="Current: "..KEYBINDS[featName]; cur.Font=Enum.Font.Gotham; cur.TextSize=10; cur.TextColor3=T.muted; cur.ZIndex=202; cur.Parent=box
    local cancelF=Instance.new("Frame"); cancelF.Size=UDim2.new(0,86,0,28); cancelF.Position=UDim2.new(0,8,1,-38); cancelF.BackgroundColor3=T.redDark; cancelF.BorderSizePixel=0; cancelF.ZIndex=202; cancelF.Parent=box; Instance.new("UICorner",cancelF).CornerRadius=UDim.new(0,8)
    local cancelB=Instance.new("TextButton"); cancelB.Size=UDim2.new(1,0,1,0); cancelB.BackgroundTransparency=1; cancelB.Text="Cancel"; cancelB.Font=Enum.Font.GothamBold; cancelB.TextSize=11; cancelB.TextColor3=T.text; cancelB.ZIndex=203; cancelB.AutoButtonColor=false; cancelB.Parent=cancelF
    cancelB.MouseButton1Click:Connect(closeBindOverlay)
    local clearF=Instance.new("Frame"); clearF.Size=UDim2.new(0,86,0,28); clearF.Position=UDim2.new(1,-94,1,-38); clearF.BackgroundColor3=T.accentDark; clearF.BorderSizePixel=0; clearF.ZIndex=202; clearF.Parent=box; Instance.new("UICorner",clearF).CornerRadius=UDim.new(0,8)
    local clearB=Instance.new("TextButton"); clearB.Size=UDim2.new(1,0,1,0); clearB.BackgroundTransparency=1; clearB.Text="Clear"; clearB.Font=Enum.Font.GothamBold; clearB.TextSize=11; clearB.TextColor3=T.accentGlow; clearB.ZIndex=203; clearB.AutoButtonColor=false; clearB.Parent=clearF
    clearB.MouseButton1Click:Connect(function() KEYBINDS[featName]="None"; updateBindUI(featName); rebuildKeybindListener(); closeBindOverlay() end)
    local conn
    conn=UserInputService.InputBegan:Connect(function(inp,gp)
        if gp then return end
        local kc=inp.KeyCode; if kc==Enum.KeyCode.Unknown then return end
        if kc==Enum.KeyCode.Escape then conn:Disconnect(); closeBindOverlay(); return end
        local name=tostring(kc):match("KeyCode%.(.+)$") or "?"
        KEYBINDS[featName]=name; updateBindUI(featName); rebuildKeybindListener(); conn:Disconnect(); closeBindOverlay()
    end)
    over.AncestryChanged:Connect(function() if not over.Parent then pcall(function() conn:Disconnect() end) end end)
end
local function mkToggle(parent,lo,label,hint,color,featName)
    local safeColor=color or T.accent
    local card=Instance.new("Frame"); card.Size=UDim2.new(1,-20,0,60); card.BackgroundColor3=T.card; card.BorderSizePixel=0; card.LayoutOrder=lo; card.Parent=parent; Instance.new("UICorner",card).CornerRadius=UDim.new(0,12)
    local cSt=Instance.new("UIStroke"); cSt.Color=T.strokeDim; cSt.Thickness=1.2; cSt.Transparency=0.4; cSt.Parent=card; reg(card,"BackgroundColor3","card"); reg(cSt,"Color","strokeDim")
    local bar=Instance.new("Frame"); bar.Size=UDim2.new(0,3,0,32); bar.Position=UDim2.new(0,0,0.5,-16); bar.BackgroundColor3=safeColor; bar.BorderSizePixel=0; bar.Parent=card; Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)
    local icoBg=Instance.new("TextButton"); icoBg.Size=UDim2.new(0,36,0,36); icoBg.Position=UDim2.new(0,10,0.5,-18); icoBg.BackgroundColor3=T.accentDark; icoBg.BorderSizePixel=0; icoBg.AutoButtonColor=false; icoBg.ZIndex=6; icoBg.Parent=card; Instance.new("UICorner",icoBg).CornerRadius=UDim.new(0,9); reg(icoBg,"BackgroundColor3","accentDark")
    local icoSt=Instance.new("UIStroke"); icoSt.Color=safeColor; icoSt.Thickness=1.5; icoSt.Transparency=0.4; icoSt.Parent=icoBg
    local icoLbl=Instance.new("TextLabel"); icoLbl.Size=UDim2.new(1,0,1,0); icoLbl.BackgroundTransparency=1; icoLbl.Text="Button"; icoLbl.TextSize=7; icoLbl.Font=Enum.Font.GothamBold; icoLbl.TextColor3=T.muted; icoLbl.ZIndex=7; icoLbl.Parent=icoBg
    local function setIcoText(kn)
        if not kn or kn=="None" or kn=="" then icoLbl.Text="Button"; icoLbl.TextSize=7; icoLbl.TextColor3=T.muted
        else icoLbl.Text=kn; icoLbl.TextSize=10; icoLbl.TextColor3=safeColor end
    end
    setIcoText(nil)
    if featName then
        bindIconRefs[featName]=icoLbl; icoSetters[featName]=setIcoText
        setIcoText(KEYBINDS[featName] or "None")
        icoBg.MouseEnter:Connect(function() tw(icoBg,TIF,{BackgroundColor3=T.stroke}) end)
        icoBg.MouseLeave:Connect(function() tw(icoBg,TIF,{BackgroundColor3=T.accentDark}) end)
        icoBg.MouseButton1Click:Connect(function() openBindOverlay(featName) end)
    end
    local nameLbl=Instance.new("TextLabel"); nameLbl.Size=UDim2.new(1,-148,0,20); nameLbl.Position=UDim2.new(0,54,0,10); nameLbl.BackgroundTransparency=1; nameLbl.Text=label; nameLbl.Font=Enum.Font.GothamBold; nameLbl.TextSize=12; nameLbl.TextColor3=T.text; nameLbl.TextXAlignment=Enum.TextXAlignment.Left; nameLbl.Parent=card; reg(nameLbl,"TextColor3","text")
    local hintLbl=Instance.new("TextLabel"); hintLbl.Size=UDim2.new(1,-148,0,13); hintLbl.Position=UDim2.new(0,54,0,30); hintLbl.BackgroundTransparency=1; hintLbl.Text=hint; hintLbl.Font=Enum.Font.Gotham; hintLbl.TextSize=9; hintLbl.TextColor3=T.dim; hintLbl.TextXAlignment=Enum.TextXAlignment.Left; hintLbl.Parent=card; reg(hintLbl,"TextColor3","dim")
    if featName then
        local kbLbl=Instance.new("TextLabel"); kbLbl.Size=UDim2.new(0,48,0,13); kbLbl.Position=UDim2.new(1,-100,0,31); kbLbl.BackgroundTransparency=1
        local kb=KEYBINDS[featName] or "None"; kbLbl.Text=(kb~="None" and kb~="") and ("["..kb.."]") or "[-]"
        kbLbl.Font=Enum.Font.GothamMedium; kbLbl.TextSize=8; kbLbl.TextColor3=T.dim; kbLbl.TextXAlignment=Enum.TextXAlignment.Right; kbLbl.Parent=card
        bindLblRefs[featName]=kbLbl
    end
    local track=Instance.new("Frame"); track.Size=UDim2.new(0,44,0,24); track.Position=UDim2.new(1,-52,0.5,-12); track.BackgroundColor3=T.toggleOff; track.BorderSizePixel=0; track.Parent=card; Instance.new("UICorner",track).CornerRadius=UDim.new(1,0); reg(track,"BackgroundColor3","toggleOff")
    local trkSt=Instance.new("UIStroke"); trkSt.Color=T.strokeDim; trkSt.Thickness=1.2; trkSt.Parent=track; reg(trkSt,"Color","strokeDim")
    local knob=Instance.new("Frame"); knob.Size=UDim2.new(0,18,0,18); knob.Position=UDim2.fromOffset(3,3); knob.BackgroundColor3=T.muted; knob.BorderSizePixel=0; knob.Parent=track; Instance.new("UICorner",knob).CornerRadius=UDim.new(1,0)
    local btn=Instance.new("TextButton"); btn.Size=UDim2.new(1,0,1,0); btn.BackgroundTransparency=1; btn.Text=""; btn.ZIndex=5; btn.Parent=card
    card.MouseEnter:Connect(function() tw(card,TIF,{BackgroundColor3=T.cardHov}); cSt.Transparency=0.1 end)
    card.MouseLeave:Connect(function() tw(card,TIF,{BackgroundColor3=T.card}); cSt.Transparency=0.4 end)
    local isOn=false
    local function setVis(on)
        tw(track,TIF,{BackgroundColor3=on and safeColor or T.toggleOff})
        tw(knob,TIF,{BackgroundColor3=on and T.white or T.muted,Position=on and UDim2.fromOffset(23,3) or UDim2.fromOffset(3,3)})
        trkSt.Color=on and safeColor or T.strokeDim; hintLbl.TextColor3=on and safeColor or T.dim
        tw(bar,TIF,{BackgroundColor3=on and safeColor or T.strokeDim})
    end
    return {btn=btn,isOn=function() return isOn end,setOn=function(v) isOn=v; setVis(v) end}
end

mkSec(pgMain,1,"MOVEMENT")
local rFov     = mkToggle(pgMain,2,  "POV BOOST",      "90 to 120 FOV",               T.accent,  "fov")
local rSpeed   = mkToggle(pgMain,3,  "SMART SPEED",    "Walk:58  Hold brainrot:30.1", T.cyan,    "speed")
local rSuper   = mkToggle(pgMain,4,  "SUPER SPEED",    "Always 58 speed",             T.mint,    "superSpeed")
local rAnti    = mkToggle(pgMain,5,  "ANTI-KNOCKBACK", "Blocks fling, keeps movement", T.pink,   "antiRag")
local rAntiLag = mkToggle(pgMain,6,  "ANTI-LAGBACK",   "Cancels server lag teleports", T.amber,  "antiLag")
local rHJump   = mkToggle(pgMain,7,  "HIGH JUMP",      "Boosted jump power",           T.accent, "highJump")
local rIJump   = mkToggle(pgMain,8,  "INF JUMP",       "Press Space again in air",     T.accentGlow,"infJump")
mkSec(pgMain,9,"OPTIONAL")
local rGraphics= mkToggle(pgMain,10, "LOW GRAPHICS",   "Kill shadows/particles",       T.muted,  "graphics")
local rAutoExec= mkToggle(pgMain,11, "AUTO EXEC",      "Run on game join",             T.muted,  nil)

rFov.btn.MouseButton1Click:Connect(function() local on=not rFov.isOn(); rFov.setOn(on); applyFOV(on) end)
rSpeed.btn.MouseButton1Click:Connect(function()
    local on=not rSpeed.isOn()
    if on and rSuper.isOn() then rSuper.setOn(false); applySuperSpeed(false) end
    rSpeed.setOn(on); applySpeed(on)
end)
rSuper.btn.MouseButton1Click:Connect(function()
    local on=not rSuper.isOn()
    if on and rSpeed.isOn() then rSpeed.setOn(false); applySpeed(false) end
    rSuper.setOn(on); applySuperSpeed(on)
end)
rAnti.btn.MouseButton1Click:Connect(function() local on=not rAnti.isOn(); rAnti.setOn(on); applyAntiRag(on) end)
rAntiLag.btn.MouseButton1Click:Connect(function() local on=not rAntiLag.isOn(); rAntiLag.setOn(on); applyAntiLag(on) end)
rHJump.btn.MouseButton1Click:Connect(function() local on=not rHJump.isOn(); rHJump.setOn(on); applyHighJump(on) end)
rIJump.btn.MouseButton1Click:Connect(function() local on=not rIJump.isOn(); rIJump.setOn(on); applyInfJump(on) end)
rGraphics.btn.MouseButton1Click:Connect(function() local on=not rGraphics.isOn(); rGraphics.setOn(on); applyGraphics(on) end)
rAutoExec.btn.MouseButton1Click:Connect(function() local on=not rAutoExec.isOn(); rAutoExec.setOn(on); STATE.autoExecOn=on end)

keybindCallbacks["fov"]       = function() local on=not rFov.isOn(); rFov.setOn(on); applyFOV(on) end
keybindCallbacks["speed"]     = function() local on=not rSpeed.isOn(); if on and rSuper.isOn() then rSuper.setOn(false); applySuperSpeed(false) end; rSpeed.setOn(on); applySpeed(on) end
keybindCallbacks["superSpeed"]= function() local on=not rSuper.isOn(); if on and rSpeed.isOn() then rSpeed.setOn(false); applySpeed(false) end; rSuper.setOn(on); applySuperSpeed(on) end
keybindCallbacks["antiRag"]   = function() local on=not rAnti.isOn(); rAnti.setOn(on); applyAntiRag(on) end
keybindCallbacks["antiLag"]   = function() local on=not rAntiLag.isOn(); rAntiLag.setOn(on); applyAntiLag(on) end
keybindCallbacks["highJump"]  = function() local on=not rHJump.isOn(); rHJump.setOn(on); applyHighJump(on) end
keybindCallbacks["infJump"]   = function() local on=not rIJump.isOn(); rIJump.setOn(on); applyInfJump(on) end
keybindCallbacks["graphics"]  = function() local on=not rGraphics.isOn(); rGraphics.setOn(on); applyGraphics(on) end

mkSec(pgMain,12,"INSTANT GRAB")
local grabCard=Instance.new("Frame"); grabCard.Size=UDim2.new(1,-20,0,46); grabCard.BackgroundColor3=T.card; grabCard.BorderSizePixel=0; grabCard.LayoutOrder=13; grabCard.Parent=pgMain; Instance.new("UICorner",grabCard).CornerRadius=UDim.new(0,12); reg(grabCard,"BackgroundColor3","card")
local grabDot=Instance.new("Frame"); grabDot.Size=UDim2.new(0,7,0,7); grabDot.Position=UDim2.new(0,12,0.5,-3); grabDot.BackgroundColor3=T.muted; grabDot.BorderSizePixel=0; grabDot.Parent=grabCard; Instance.new("UICorner",grabDot).CornerRadius=UDim.new(1,0)
local grabSt=Instance.new("TextLabel"); grabSt.Size=UDim2.new(0.55,0,1,0); grabSt.Position=UDim2.new(0,24,0,0); grabSt.BackgroundTransparency=1; grabSt.Text="Ready"; grabSt.Font=Enum.Font.GothamMedium; grabSt.TextSize=10; grabSt.TextColor3=T.muted; grabSt.TextXAlignment=Enum.TextXAlignment.Left; grabSt.Parent=grabCard
local grabF=Instance.new("Frame"); grabF.Size=UDim2.new(0,100,0,30); grabF.Position=UDim2.new(1,-108,0.5,-15); grabF.BackgroundColor3=T.accent; grabF.BorderSizePixel=0; grabF.Parent=grabCard; Instance.new("UICorner",grabF).CornerRadius=UDim.new(0,9); reg(grabF,"BackgroundColor3","accent")
local grabBtn=Instance.new("TextButton"); grabBtn.Size=UDim2.new(1,0,1,0); grabBtn.BackgroundTransparency=1; grabBtn.Text="GRAB"; grabBtn.Font=Enum.Font.GothamBold; grabBtn.TextSize=12; grabBtn.TextColor3=T.white; grabBtn.AutoButtonColor=false; grabBtn.Parent=grabF
local grabBusy=false
local function doGrabUI()
    if grabBusy then return end; grabBusy=true
    grabSt.Text="Scanning..."; grabSt.TextColor3=T.amber; tw(grabDot,TIF,{BackgroundColor3=T.amber})
    doGrab(function(ok,name)
        if ok then grabSt.Text="Got: "..tostring(name); grabSt.TextColor3=T.mint; tw(grabDot,TIF,{BackgroundColor3=T.mint})
        else grabSt.Text="Nothing found"; grabSt.TextColor3=T.pink; tw(grabDot,TIF,{BackgroundColor3=T.pink}) end
        task.delay(1.5,function() grabBusy=false; grabSt.Text="Ready"; grabSt.TextColor3=T.muted; tw(grabDot,TIF,{BackgroundColor3=T.muted}) end)
    end)
end
grabBtn.MouseButton1Click:Connect(doGrabUI); keybindCallbacks["grab"]=doGrabUI

mkSec(pgEsp,1,"BRAINROT ESP")
local rEspBrain=mkToggle(pgEsp,2,"BRAINROT ESP","Labels above brainrots",T.accent,"espBrain")
local scanF=Instance.new("Frame"); scanF.Size=UDim2.new(1,-20,0,36); scanF.BackgroundColor3=T.accentDark; scanF.BorderSizePixel=0; scanF.LayoutOrder=3; scanF.Parent=pgEsp; Instance.new("UICorner",scanF).CornerRadius=UDim.new(0,10); reg(scanF,"BackgroundColor3","accentDark")
local scanB=Instance.new("TextButton"); scanB.Size=UDim2.new(1,0,1,0); scanB.BackgroundTransparency=1; scanB.Text="Re-Scan Brainrots"; scanB.Font=Enum.Font.GothamBold; scanB.TextSize=11; scanB.TextColor3=T.accentGlow; scanB.AutoButtonColor=false; scanB.Parent=scanF; reg(scanB,"TextColor3","accentGlow")
scanB.MouseButton1Click:Connect(function() if STATE.espBrainOn then scanBrainrots() end end)
mkSec(pgEsp,4,"PLAYER ESP")
local rEspPlr=mkToggle(pgEsp,5,"PLAYER ESP","Blue outline + name",T.cyan,"espPlayer")
rEspBrain.btn.MouseButton1Click:Connect(function() local on=not rEspBrain.isOn(); rEspBrain.setOn(on); applyEspBrain(on) end)
rEspPlr.btn.MouseButton1Click:Connect(function() local on=not rEspPlr.isOn(); rEspPlr.setOn(on); applyEspPlayer(on) end)
keybindCallbacks["espBrain"] =function() local on=not rEspBrain.isOn(); rEspBrain.setOn(on); applyEspBrain(on) end
keybindCallbacks["espPlayer"]=function() local on=not rEspPlr.isOn(); rEspPlr.setOn(on); applyEspPlayer(on) end

local function mkCard(parent,h,lo)
    local f=Instance.new("Frame"); f.Size=UDim2.new(1,-20,0,h); f.BackgroundColor3=T.card; f.BorderSizePixel=0; f.LayoutOrder=lo; f.Parent=parent; Instance.new("UICorner",f).CornerRadius=UDim.new(0,11)
    local st=Instance.new("UIStroke"); st.Color=T.strokeDim; st.Thickness=1.1; st.Transparency=0.4; st.Parent=f; reg(f,"BackgroundColor3","card"); reg(st,"Color","strokeDim"); return f
end
local sm1=mkCard(pgSpam,40,1)
spamStatusLbl=Instance.new("TextLabel"); spamStatusLbl.Size=UDim2.new(1,-30,1,0); spamStatusLbl.Position=UDim2.new(0,10,0,0); spamStatusLbl.BackgroundTransparency=1; spamStatusLbl.Text="No target selected"; spamStatusLbl.Font=Enum.Font.GothamBold; spamStatusLbl.TextSize=11; spamStatusLbl.TextColor3=T.muted; spamStatusLbl.TextXAlignment=Enum.TextXAlignment.Left; spamStatusLbl.Parent=sm1
spamDot=Instance.new("Frame"); spamDot.Size=UDim2.new(0,7,0,7); spamDot.Position=UDim2.new(1,-14,0.5,-3); spamDot.BackgroundColor3=T.red; spamDot.BorderSizePixel=0; spamDot.Parent=sm1; Instance.new("UICorner",spamDot).CornerRadius=UDim.new(1,0)
local sm2=mkCard(pgSpam,68,2)
local sm2t=Instance.new("TextLabel"); sm2t.Size=UDim2.new(1,-16,0,16); sm2t.Position=UDim2.new(0,8,0,6); sm2t.BackgroundTransparency=1; sm2t.Text="Spams 9 commands:"; sm2t.Font=Enum.Font.GothamBold; sm2t.TextSize=9; sm2t.TextColor3=T.accent; sm2t.TextXAlignment=Enum.TextXAlignment.Left; sm2t.Parent=sm2; reg(sm2t,"TextColor3","accent")
local sm2c=Instance.new("TextLabel"); sm2c.Size=UDim2.new(1,-16,0,44); sm2c.Position=UDim2.new(0,8,0,22); sm2c.BackgroundTransparency=1
sm2c.Text=";rocket ;balloon ;nightvision ;jumpscare\n;ragdoll ;inverse ;jail ;tiny ;morph"
sm2c.Font=Enum.Font.GothamMedium; sm2c.TextSize=9; sm2c.TextColor3=T.dim; sm2c.TextWrapped=true; sm2c.TextXAlignment=Enum.TextXAlignment.Left; sm2c.Parent=sm2
local sm3=mkCard(pgSpam,40,3)
local stopF=Instance.new("Frame"); stopF.Size=UDim2.new(1,-16,0,28); stopF.Position=UDim2.new(0,8,0.5,-14); stopF.BackgroundColor3=T.redDark; stopF.BorderSizePixel=0; stopF.Parent=sm3; Instance.new("UICorner",stopF).CornerRadius=UDim.new(0,9); reg(stopF,"BackgroundColor3","redDark")
local stopB=Instance.new("TextButton"); stopB.Size=UDim2.new(1,0,1,0); stopB.BackgroundTransparency=1; stopB.Text="STOP SPAM"; stopB.Font=Enum.Font.GothamBold; stopB.TextSize=11; stopB.TextColor3=T.accent; stopB.AutoButtonColor=false; stopB.Parent=stopF; reg(stopB,"TextColor3","accent")
stopB.MouseButton1Click:Connect(stopSpam)
local sm4=mkCard(pgSpam,24,4); sm4.BackgroundColor3=T.header
local sm4l=Instance.new("TextLabel"); sm4l.Size=UDim2.new(1,-16,1,0); sm4l.Position=UDim2.new(0,8,0,0); sm4l.BackgroundTransparency=1; sm4l.Text="Select player:"; sm4l.Font=Enum.Font.GothamBold; sm4l.TextSize=9; sm4l.TextColor3=T.accent; sm4l.TextXAlignment=Enum.TextXAlignment.Left; sm4l.Parent=sm4; reg(sm4l,"TextColor3","accent")
local spamList=Instance.new("Frame"); spamList.Size=UDim2.new(1,-20,0,0); spamList.BackgroundTransparency=1; spamList.AutomaticSize=Enum.AutomaticSize.Y; spamList.LayoutOrder=5; spamList.Parent=pgSpam
local spamLL=Instance.new("UIListLayout"); spamLL.Padding=UDim.new(0,4); spamLL.HorizontalAlignment=Enum.HorizontalAlignment.Center; spamLL.Parent=spamList
local sm6=mkCard(pgSpam,40,6)
local refF=Instance.new("Frame"); refF.Size=UDim2.new(1,-16,0,28); refF.Position=UDim2.new(0,8,0.5,-14); refF.BackgroundColor3=T.accentDark; refF.BorderSizePixel=0; refF.Parent=sm6; Instance.new("UICorner",refF).CornerRadius=UDim.new(0,9); reg(refF,"BackgroundColor3","accentDark")
local refB=Instance.new("TextButton"); refB.Size=UDim2.new(1,0,1,0); refB.BackgroundTransparency=1; refB.Text="Refresh Player List"; refB.Font=Enum.Font.GothamBold; refB.TextSize=11; refB.TextColor3=T.accent; refB.AutoButtonColor=false; refB.Parent=refF; reg(refB,"TextColor3","accent")
local spamBadges={}
local function rebuildSpam()
    for _,c in ipairs(spamList:GetChildren()) do if not c:IsA("UIListLayout") then c:Destroy() end end; spamBadges={}
    local others={}; for _,plr in ipairs(Players:GetPlayers()) do if plr~=LP then table.insert(others,plr) end end
    if #others==0 then
        local none=Instance.new("Frame"); none.Size=UDim2.new(1,0,0,34); none.BackgroundColor3=T.header; none.BorderSizePixel=0; none.Parent=spamList; Instance.new("UICorner",none).CornerRadius=UDim.new(0,10); reg(none,"BackgroundColor3","header")
        local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,-16,1,0); nl.Position=UDim2.new(0,8,0,0); nl.BackgroundTransparency=1; nl.Text="No other players"; nl.Font=Enum.Font.Gotham; nl.TextSize=10; nl.TextColor3=T.dim; nl.TextXAlignment=Enum.TextXAlignment.Left; nl.Parent=none; return
    end
    for _,plr in ipairs(others) do
        local pn=plr.Name
        local row=Instance.new("TextButton"); row.Size=UDim2.new(1,0,0,44); row.BackgroundColor3=T.card; row.BorderSizePixel=0; row.Text=""; row.AutoButtonColor=false; row.Parent=spamList; Instance.new("UICorner",row).CornerRadius=UDim.new(0,10); reg(row,"BackgroundColor3","card")
        local rSt=Instance.new("UIStroke"); rSt.Color=T.strokeDim; rSt.Thickness=1; rSt.Transparency=0.3; rSt.Parent=row; reg(rSt,"Color","strokeDim")
        local nL=Instance.new("TextLabel"); nL.Size=UDim2.new(1,-60,0,20); nL.Position=UDim2.new(0,10,0.5,-10); nL.BackgroundTransparency=1; nL.Text=pn; nL.Font=Enum.Font.GothamBold; nL.TextSize=12; nL.TextColor3=T.text; nL.TextXAlignment=Enum.TextXAlignment.Left; nL.Parent=row; reg(nL,"TextColor3","text")
        local dot=Instance.new("Frame"); dot.Size=UDim2.new(0,9,0,9); dot.Position=UDim2.new(1,-16,0.5,-4); dot.BackgroundColor3=T.strokeDim; dot.BorderSizePixel=0; dot.Parent=row; Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0); reg(dot,"BackgroundColor3","strokeDim")
        spamBadges[pn]={dot=dot}
        row.MouseEnter:Connect(function() tw(row,TIF,{BackgroundColor3=T.cardHov}) end)
        row.MouseLeave:Connect(function() if not(SPAM.active and SPAM.target==pn) then tw(row,TIF,{BackgroundColor3=T.card}) end end)
        row.MouseButton1Click:Connect(function()
            if SPAM.active and SPAM.target==pn then stopSpam(); for _,b in pairs(spamBadges) do tw(b.dot,TIF,{BackgroundColor3=T.strokeDim}) end
            else stopSpam(); for _,b in pairs(spamBadges) do tw(b.dot,TIF,{BackgroundColor3=T.strokeDim}) end; startSpam(pn); local b=spamBadges[pn]; if b then tw(b.dot,TIF,{BackgroundColor3=T.green}) end end
        end)
    end
end
refB.MouseButton1Click:Connect(rebuildSpam)
Players.PlayerAdded:Connect(function() task.wait(0.4); rebuildSpam() end)
Players.PlayerRemoving:Connect(function() task.wait(0.1); rebuildSpam() end)

local currentTheme="Void Blue"; local cfgActiveLbl
local cfgHdr=Instance.new("Frame"); cfgHdr.Size=UDim2.new(1,-20,0,32); cfgHdr.BackgroundColor3=T.card; cfgHdr.BorderSizePixel=0; cfgHdr.LayoutOrder=1; cfgHdr.Parent=pgCfg; Instance.new("UICorner",cfgHdr).CornerRadius=UDim.new(0,10); reg(cfgHdr,"BackgroundColor3","card")
local cfgHdrL=Instance.new("TextLabel"); cfgHdrL.Size=UDim2.new(1,-16,1,0); cfgHdrL.Position=UDim2.new(0,10,0,0); cfgHdrL.BackgroundTransparency=1; cfgHdrL.Text="Color Theme"; cfgHdrL.Font=Enum.Font.GothamBold; cfgHdrL.TextSize=11; cfgHdrL.TextColor3=T.accent; cfgHdrL.TextXAlignment=Enum.TextXAlignment.Left; cfgHdrL.Parent=cfgHdr; reg(cfgHdrL,"TextColor3","accent")
local cfgAB=Instance.new("Frame"); cfgAB.Size=UDim2.new(1,-20,0,24); cfgAB.BackgroundColor3=T.header; cfgAB.BorderSizePixel=0; cfgAB.LayoutOrder=2; cfgAB.Parent=pgCfg; Instance.new("UICorner",cfgAB).CornerRadius=UDim.new(0,8); reg(cfgAB,"BackgroundColor3","header")
cfgActiveLbl=Instance.new("TextLabel"); cfgActiveLbl.Size=UDim2.new(1,-16,1,0); cfgActiveLbl.Position=UDim2.new(0,10,0,0); cfgActiveLbl.BackgroundTransparency=1; cfgActiveLbl.Text="Active: Void Blue"; cfgActiveLbl.Font=Enum.Font.GothamMedium; cfgActiveLbl.TextSize=9; cfgActiveLbl.TextColor3=T.muted; cfgActiveLbl.TextXAlignment=Enum.TextXAlignment.Left; cfgActiveLbl.Parent=cfgAB
for i,tName in ipairs(THEME_ORDER) do
    local th=THEMES[tName]
    local tCard=Instance.new("Frame"); tCard.Size=UDim2.new(1,-20,0,56); tCard.BackgroundColor3=T.header; tCard.BorderSizePixel=0; tCard.LayoutOrder=i+2; tCard.Parent=pgCfg; Instance.new("UICorner",tCard).CornerRadius=UDim.new(0,12); reg(tCard,"BackgroundColor3","header")
    local tSt=Instance.new("UIStroke"); tSt.Color=th.strokeDim; tSt.Thickness=1.4; tSt.Transparency=0.2; tSt.Parent=tCard
    local tBar=Instance.new("Frame"); tBar.Size=UDim2.new(0,4,0,38); tBar.Position=UDim2.new(0,0,0.5,-19); tBar.BackgroundColor3=th.accent; tBar.BorderSizePixel=0; tBar.Parent=tCard; Instance.new("UICorner",tBar).CornerRadius=UDim.new(1,0)
    local dot=Instance.new("Frame"); dot.Size=UDim2.new(0,20,0,20); dot.Position=UDim2.new(0,10,0.5,-10); dot.BackgroundColor3=th.accent; dot.BorderSizePixel=0; dot.Parent=tCard; Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
    local tL=Instance.new("TextLabel"); tL.Size=UDim2.new(1,-120,0,20); tL.Position=UDim2.new(0,36,0,10); tL.BackgroundTransparency=1; tL.Text=tName; tL.Font=Enum.Font.GothamBold; tL.TextSize=12; tL.TextColor3=Color3.fromRGB(220,235,255); tL.TextXAlignment=Enum.TextXAlignment.Left; tL.Parent=tCard
    local chips=Instance.new("Frame"); chips.Size=UDim2.new(1,-120,0,12); chips.Position=UDim2.new(0,36,0,32); chips.BackgroundTransparency=1; chips.Parent=tCard
    local cLL=Instance.new("UIListLayout"); cLL.FillDirection=Enum.FillDirection.Horizontal; cLL.Padding=UDim.new(0,3); cLL.Parent=chips
    for _,col in ipairs({th.accent,th.accentGlow,th.stroke,th.accentDark}) do local chip=Instance.new("Frame"); chip.Size=UDim2.new(0,12,0,12); chip.BackgroundColor3=col; chip.BorderSizePixel=0; chip.Parent=chips; Instance.new("UICorner",chip).CornerRadius=UDim.new(1,0) end
    local apF=Instance.new("Frame"); apF.Size=UDim2.new(0,60,0,28); apF.Position=UDim2.new(1,-68,0.5,-14); apF.BackgroundColor3=th.accentDark; apF.BorderSizePixel=0; apF.Parent=tCard; Instance.new("UICorner",apF).CornerRadius=UDim.new(0,8)
    local apB=Instance.new("TextButton"); apB.Size=UDim2.new(1,0,1,0); apB.BackgroundTransparency=1; apB.Text="Apply"; apB.Font=Enum.Font.GothamBold; apB.TextSize=10; apB.TextColor3=th.accentGlow; apB.AutoButtonColor=false; apB.Parent=apF
    local cBtn=Instance.new("TextButton"); cBtn.Size=UDim2.new(1,0,1,0); cBtn.BackgroundTransparency=1; cBtn.Text=""; cBtn.ZIndex=5; cBtn.AutoButtonColor=false; cBtn.Parent=tCard
    tCard.MouseEnter:Connect(function() tSt.Transparency=0 end); tCard.MouseLeave:Connect(function() tSt.Transparency=0.2 end)
    local tnc=tName; local apFR=apF; local apBR=apB
    local function doApply()
        applyTheme(tnc); currentTheme=tnc; cfgActiveLbl.Text="Active: "..tnc; cfgActiveLbl.TextColor3=T.accent
        tw(apFR,TIF,{BackgroundColor3=Color3.fromRGB(10,50,20)}); tw(apBR,TIF,{TextColor3=Color3.fromRGB(60,255,120)})
        task.delay(0.7,function() pcall(function() tw(apFR,TIM,{BackgroundColor3=THEMES[tnc].accentDark}); tw(apBR,TIM,{TextColor3=THEMES[tnc].accentGlow}) end) end)
    end
    cBtn.MouseButton1Click:Connect(doApply); apB.MouseButton1Click:Connect(doApply)
end

local uCard=Instance.new("Frame"); uCard.Size=UDim2.new(1,-20,0,64); uCard.BackgroundColor3=T.card; uCard.BorderSizePixel=0; uCard.LayoutOrder=1; uCard.Parent=pgSett; Instance.new("UICorner",uCard).CornerRadius=UDim.new(0,12); reg(uCard,"BackgroundColor3","card")
local uAvSt=Instance.new("UIStroke"); uAvSt.Color=T.stroke; uAvSt.Thickness=1.4; uAvSt.Transparency=0.3; uAvSt.Parent=uCard; reg(uAvSt,"Color","stroke")
local uAv=Instance.new("Frame"); uAv.Size=UDim2.new(0,40,0,40); uAv.Position=UDim2.new(0,10,0.5,-20); uAv.BackgroundColor3=T.accentDark; uAv.BorderSizePixel=0; uAv.Parent=uCard; Instance.new("UICorner",uAv).CornerRadius=UDim.new(1,0); reg(uAv,"BackgroundColor3","accentDark")
local uAvR=Instance.new("UIStroke"); uAvR.Color=T.accent; uAvR.Thickness=2; uAvR.Parent=uAv; reg(uAvR,"Color","accent")
local uAvL=Instance.new("TextLabel"); uAvL.Size=UDim2.new(1,0,1,0); uAvL.BackgroundTransparency=1; uAvL.Text="P"; uAvL.TextSize=20; uAvL.Font=Enum.Font.GothamBlack; uAvL.TextColor3=T.accent; uAvL.Parent=uAv; reg(uAvL,"TextColor3","accent")
local uName=Instance.new("TextLabel"); uName.Size=UDim2.new(1,-62,0,20); uName.Position=UDim2.new(0,58,0,13); uName.BackgroundTransparency=1; uName.Text=LP.Name; uName.Font=Enum.Font.GothamBlack; uName.TextSize=14; uName.TextColor3=T.white; uName.TextXAlignment=Enum.TextXAlignment.Left; uName.Parent=uCard
local uTag=Instance.new("TextLabel"); uTag.Size=UDim2.new(1,-62,0,14); uTag.Position=UDim2.new(0,58,0,35); uTag.BackgroundTransparency=1; uTag.Text="SWEETY HUB v6.4"; uTag.Font=Enum.Font.GothamMedium; uTag.TextSize=9; uTag.TextColor3=T.muted; uTag.TextXAlignment=Enum.TextXAlignment.Left; uTag.Parent=uCard; reg(uTag,"TextColor3","muted")
local function mkInfo(parent,lo,lbl,val)
    local f=Instance.new("Frame"); f.Size=UDim2.new(1,-20,0,34); f.BackgroundColor3=T.card; f.BorderSizePixel=0; f.LayoutOrder=lo; f.Parent=parent; Instance.new("UICorner",f).CornerRadius=UDim.new(0,9); reg(f,"BackgroundColor3","card")
    local kL=Instance.new("TextLabel"); kL.Size=UDim2.new(0.5,0,1,0); kL.Position=UDim2.new(0,10,0,0); kL.BackgroundTransparency=1; kL.Text=lbl; kL.Font=Enum.Font.GothamBold; kL.TextSize=10; kL.TextColor3=T.muted; kL.TextXAlignment=Enum.TextXAlignment.Left; kL.Parent=f; reg(kL,"TextColor3","muted")
    local vL=Instance.new("TextLabel"); vL.Size=UDim2.new(0.5,-10,1,0); vL.Position=UDim2.new(0.5,0,0,0); vL.BackgroundTransparency=1; vL.Text=val; vL.Font=Enum.Font.GothamBold; vL.TextSize=10; vL.TextColor3=T.text; vL.TextXAlignment=Enum.TextXAlignment.Right; vL.Parent=f; reg(vL,"TextColor3","text")
end
mkInfo(pgSett,2,"Game",   game.Name~="" and game.Name or tostring(game.PlaceId))
mkInfo(pgSett,3,"Server", tostring(game.JobId):sub(1,14).."...")
mkInfo(pgSett,4,"Version","v6.4")

mkSec(pgSett,5,"DRAFT")
local dRow=Instance.new("Frame"); dRow.Size=UDim2.new(1,-20,0,42); dRow.BackgroundTransparency=1; dRow.LayoutOrder=6; dRow.Parent=pgSett
local dLL=Instance.new("UIListLayout"); dLL.FillDirection=Enum.FillDirection.Horizontal; dLL.Padding=UDim.new(0,8); dLL.HorizontalAlignment=Enum.HorizontalAlignment.Center; dLL.VerticalAlignment=Enum.VerticalAlignment.Center; dLL.Parent=dRow
local function mkDBtn(lbl,col)
    local f=Instance.new("Frame"); f.Size=UDim2.new(0,114,0,36); f.BackgroundColor3=col; f.BorderSizePixel=0; f.Parent=dRow; Instance.new("UICorner",f).CornerRadius=UDim.new(0,10)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,1,0); b.BackgroundTransparency=1; b.Text=lbl; b.Font=Enum.Font.GothamBold; b.TextSize=11; b.TextColor3=T.white; b.AutoButtonColor=false; b.Parent=f; return b,f
end
local saveBtn,saveBtnF=mkDBtn("Save Draft",T.accentDark); local loadBtn,loadBtnF=mkDBtn("Load Draft",T.redDark)
local dStC=Instance.new("Frame"); dStC.Size=UDim2.new(1,-20,0,26); dStC.BackgroundColor3=T.card; dStC.BorderSizePixel=0; dStC.LayoutOrder=7; dStC.Parent=pgSett; Instance.new("UICorner",dStC).CornerRadius=UDim.new(0,8); reg(dStC,"BackgroundColor3","card")
local dStL=Instance.new("TextLabel"); dStL.Size=UDim2.new(1,-12,1,0); dStL.Position=UDim2.new(0,8,0,0); dStL.BackgroundTransparency=1; dStL.Text=DRAFT.saved and "Draft ready!" or "No draft saved"; dStL.Font=Enum.Font.GothamMedium; dStL.TextSize=10; dStL.TextColor3=DRAFT.saved and T.mint or T.dim; dStL.TextXAlignment=Enum.TextXAlignment.Left; dStL.Parent=dStC

-- SAVE: saves toggles + keybinds + config theme
saveBtn.MouseButton1Click:Connect(function()
    DRAFT.saved=true; DRAFT.theme=currentTheme
    DRAFT.keybinds={}; for k,v in pairs(KEYBINDS) do DRAFT.keybinds[k]=v end
    DRAFT.toggles={fov=rFov.isOn(),speed=rSpeed.isOn(),superSpeed=rSuper.isOn(),antiRag=rAnti.isOn(),antiLag=rAntiLag.isOn(),highJump=rHJump.isOn(),infJump=rIJump.isOn(),graphics=rGraphics.isOn(),autoExec=rAutoExec.isOn(),espBrain=rEspBrain.isOn(),espPlayer=rEspPlr.isOn()}
    dStL.Text="Saved! (toggles+keybinds+theme)"; dStL.TextColor3=T.mint
    tw(saveBtnF,TIF,{BackgroundColor3=Color3.fromRGB(10,50,20)})
    task.delay(1.5,function() pcall(function() tw(saveBtnF,TIM,{BackgroundColor3=T.accentDark}); dStL.Text="Draft saved." end) end)
end)

-- LOAD: restores toggles + keybinds + config theme
loadBtn.MouseButton1Click:Connect(function()
    if not DRAFT.saved or not DRAFT.toggles then dStL.Text="No draft!"; dStL.TextColor3=T.pink; task.delay(1.5,function() dStL.Text="No draft saved"; dStL.TextColor3=T.dim end); return end
    -- Restore theme
    if DRAFT.theme and THEMES[DRAFT.theme] then applyTheme(DRAFT.theme); currentTheme=DRAFT.theme; cfgActiveLbl.Text="Active: "..DRAFT.theme; cfgActiveLbl.TextColor3=T.accent end
    -- Restore keybinds
    if DRAFT.keybinds then for k,v in pairs(DRAFT.keybinds) do KEYBINDS[k]=v end; for feat,_ in pairs(KEYBINDS) do updateBindUI(feat) end; rebuildKeybindListener() end
    -- Restore toggles
    local t=DRAFT.toggles
    local function apT(row,val,fn) if val and not row.isOn() then row.setOn(true); fn(true) elseif not val and row.isOn() then row.setOn(false); fn(false) end end
    apT(rFov,t.fov,applyFOV); apT(rAnti,t.antiRag,applyAntiRag); apT(rAntiLag,t.antiLag,applyAntiLag)
    apT(rHJump,t.highJump,applyHighJump); apT(rIJump,t.infJump,applyInfJump)
    apT(rGraphics,t.graphics,applyGraphics); apT(rEspBrain,t.espBrain,applyEspBrain); apT(rEspPlr,t.espPlayer,applyEspPlayer)
    rAutoExec.setOn(t.autoExec or false); STATE.autoExecOn=t.autoExec or false
    if t.superSpeed then if rSpeed.isOn() then rSpeed.setOn(false); applySpeed(false) end; rSuper.setOn(true); applySuperSpeed(true)
    elseif t.speed then if rSuper.isOn() then rSuper.setOn(false); applySuperSpeed(false) end; rSpeed.setOn(true); applySpeed(true)
    else rSpeed.setOn(false); applySpeed(false); rSuper.setOn(false); applySuperSpeed(false) end
    dStL.Text="Loaded! (toggles+keybinds+theme)"; dStL.TextColor3=T.mint
    tw(loadBtnF,TIF,{BackgroundColor3=Color3.fromRGB(10,50,20)}); task.delay(1.5,function() pcall(function() tw(loadBtnF,TIM,{BackgroundColor3=T.redDark}) end) end)
end)

mkSec(pgSett,8,"USER LOG")
local ulCont=Instance.new("Frame"); ulCont.Size=UDim2.new(1,-20,0,0); ulCont.BackgroundTransparency=1; ulCont.AutomaticSize=Enum.AutomaticSize.Y; ulCont.LayoutOrder=9; ulCont.Parent=pgSett
local ulLL=Instance.new("UIListLayout"); ulLL.Padding=UDim.new(0,4); ulLL.HorizontalAlignment=Enum.HorizontalAlignment.Center; ulLL.Parent=ulCont
local function rebuildUserLog()
    for _,c in ipairs(ulCont:GetChildren()) do if not c:IsA("UIListLayout") then c:Destroy() end end
    for i,name in ipairs(userLog) do
        local row=Instance.new("Frame"); row.Size=UDim2.new(1,0,0,32); row.BackgroundColor3=T.card; row.BorderSizePixel=0; row.Parent=ulCont; Instance.new("UICorner",row).CornerRadius=UDim.new(0,9); reg(row,"BackgroundColor3","card")
        local badge=Instance.new("Frame"); badge.Size=UDim2.new(0,20,0,20); badge.Position=UDim2.new(0,8,0.5,-10); badge.BackgroundColor3=T.accentDark; badge.BorderSizePixel=0; badge.Parent=row; Instance.new("UICorner",badge).CornerRadius=UDim.new(1,0); reg(badge,"BackgroundColor3","accentDark")
        local bn=Instance.new("TextLabel"); bn.Size=UDim2.new(1,0,1,0); bn.BackgroundTransparency=1; bn.Text=tostring(i); bn.Font=Enum.Font.GothamBold; bn.TextSize=10; bn.TextColor3=T.accent; bn.Parent=badge; reg(bn,"TextColor3","accent")
        local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,-70,0,20); nl.Position=UDim2.new(0,34,0.5,-10); nl.BackgroundTransparency=1; nl.Text=name; nl.Font=Enum.Font.GothamBold; nl.TextSize=11; nl.TextColor3=name==LP.Name and T.accent or T.text; nl.TextXAlignment=Enum.TextXAlignment.Left; nl.Parent=row
        if name==LP.Name then
            local you=Instance.new("TextLabel"); you.Size=UDim2.new(0,28,0,14); you.Position=UDim2.new(1,-34,0.5,-7); you.BackgroundColor3=T.accentDark; you.BorderSizePixel=0; you.Text="YOU"; you.Font=Enum.Font.GothamBold; you.TextSize=7; you.TextColor3=T.accentGlow; you.Parent=row; Instance.new("UICorner",you).CornerRadius=UDim.new(0,4); reg(you,"BackgroundColor3","accentDark"); reg(you,"TextColor3","accentGlow")
        end
    end
end
Players.PlayerAdded:Connect(function() task.wait(0.5); rebuildUserLog() end)
local dSp=Instance.new("Frame"); dSp.Size=UDim2.new(1,-20,0,6); dSp.BackgroundTransparency=1; dSp.LayoutOrder=10; dSp.Parent=pgSett
local dOuter=Instance.new("Frame"); dOuter.Size=UDim2.new(1,-20,0,40); dOuter.BackgroundColor3=Color3.fromRGB(100,8,8); dOuter.BackgroundTransparency=0.4; dOuter.BorderSizePixel=0; dOuter.LayoutOrder=11; dOuter.Parent=pgSett; Instance.new("UICorner",dOuter).CornerRadius=UDim.new(0,12)
local dBtn=Instance.new("TextButton"); dBtn.Size=UDim2.new(1,-2,1,-2); dBtn.Position=UDim2.fromOffset(1,1); dBtn.BackgroundColor3=Color3.fromRGB(160,12,12); dBtn.BorderSizePixel=0; dBtn.AutoButtonColor=false; dBtn.Text="DESTROY SCRIPT"; dBtn.Font=Enum.Font.GothamBold; dBtn.TextSize=13; dBtn.TextColor3=T.white; dBtn.Parent=dOuter; Instance.new("UICorner",dBtn).CornerRadius=UDim.new(0,11)
dBtn.MouseButton1Click:Connect(function()
    pcall(function() if STATE.speedLoop then STATE.speedLoop:Disconnect() end end)
    pcall(function() if STATE.superSpeedLoop then STATE.superSpeedLoop:Disconnect() end end)
    pcall(function() if STATE.antiRagLoop then STATE.antiRagLoop:Disconnect() end end)
    pcall(function() if antiLagConn then antiLagConn:Disconnect() end end)
    pcall(function() if highJumpConn then highJumpConn:Disconnect() end end)
    pcall(function() if infJumpConn then infJumpConn:Disconnect() end end)
    pcall(function() if espDistConn then espDistConn:Disconnect() end end)
    pcall(function() if keybindConn then keybindConn:Disconnect() end end)
    pcall(function() clearAnchorConns() end)
    applyEspBrain(false); applyEspPlayer(false); applyFOV(false)
    tw(Shadow,TIS,{Position=UDim2.new(0.5,-145,1.5,0)}); tw(HUD,TIF,{BackgroundTransparency=1})
    task.delay(0.6,function() pcall(function() Gui:Destroy() end) end)
end)

if DRAFT.saved and DRAFT.keybinds then
    for k,v in pairs(DRAFT.keybinds) do KEYBINDS[k]=v end
    for feat,_ in pairs(KEYBINDS) do updateBindUI(feat) end
end
if DRAFT.saved and DRAFT.theme and THEMES[DRAFT.theme] then
    applyTheme(DRAFT.theme); currentTheme=DRAFT.theme
    if cfgActiveLbl then cfgActiveLbl.Text="Active: "..DRAFT.theme; cfgActiveLbl.TextColor3=T.accent end
end
rebuildKeybindListener()
Shadow.Position=UDim2.new(0.5,-145,0.5,-280)
Panel.BackgroundTransparency=1; Shadow.BackgroundTransparency=1
switchTab(pgMain,tMB,tMU)
task.delay(0.1,rebuildSpam); task.delay(0.1,rebuildUserLog)
task.delay(2.3,function()
    tw(Shadow,TIS,{Position=UDim2.new(0.5,-145,0.5,-240),BackgroundTransparency=0.82})
    tw(Panel,TIS,{BackgroundTransparency=0})
end)
print("[SWEETY HUB v6.4] Loaded! sweetush1234")
end
_buildGUI()
