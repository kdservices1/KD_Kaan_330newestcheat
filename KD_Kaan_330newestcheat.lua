local _kdskey = 229
local function _kdsdc(t)
	local s = {}
	for i = 1, #t do
		s[i] = string.char(bit32.bxor(t[i], _kdskey))
	end
	return table.concat(s)
end
























pcall(function() game:GetService(_kdsdc({182,145,132,151,145,128,151,162,144,140})):SetCore(_kdsdc({182,128,139,129,171,138,145,140,131,140,134,132,145,140,138,139}), {Title = _kdsdc({166,176,174,176,183,197,174,161}), Text = _kdsdc({137,138,132,129,140,139,130,203,203,203}), Duration = 3}) end)
local __CK_ok, __CK_err = xpcall(function()
local UserInputService   = game:GetService(_kdsdc({176,150,128,151,172,139,149,144,145,182,128,151,147,140,134,128}))
local RunService         = game:GetService(_kdsdc({183,144,139,182,128,151,147,140,134,128}))
local Players            = game:GetService(_kdsdc({181,137,132,156,128,151,150}))
local LocalPlayer        = Players.LocalPlayer
local TweenService       = game:GetService(_kdsdc({177,146,128,128,139,182,128,151,147,140,134,128}))
local CoreGui            = game:GetService(_kdsdc({166,138,151,128,162,144,140}))
local ReplicatedStorage  = nil; pcall(function() ReplicatedStorage = game:GetService(_kdsdc({183,128,149,137,140,134,132,145,128,129,182,145,138,151,132,130,128})) end)
local SoundService       = game:GetService(_kdsdc({182,138,144,139,129,182,128,151,147,140,134,128}))
local Lighting           = game:GetService(_kdsdc({169,140,130,141,145,140,139,130}))


local RealColor3 = Color3
local Theme = {hue = nil}
local Color3 = setmetatable({
    fromRGB = function(r, g, b)
        local c = RealColor3.fromRGB(r, g, b)
        local th = Theme.hue
        if th then
            local h, s, v = c:ToHSV()
            if s >= 0.45 and v >= 0.12 and (h < 0.05 or h > 0.95) then return RealColor3.fromHSV(th, s, v) end
        end
        return c
    end,
}, {__index = RealColor3})




local MarketplaceService = nil  
local HttpService        = nil  
local TeleportService    = nil  
local VirtualUser        = nil  
local Stats              = nil  







local function getChar(p)
    if not p then return nil end
    
    local c = p.Character
    if c and c:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) then return c end
    
    
    local chars = workspace:FindFirstChild(_kdsdc({166,141,132,151,132,134,145,128,151,150}))
    if chars then
        local bc = chars:FindFirstChild(p.Name)
        if bc and bc:IsA(_kdsdc({168,138,129,128,137})) then
            
            if bc:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145})) or bc:FindFirstChild(_kdsdc({173,128,132,129})) or bc:FindFirstChild(_kdsdc({177,138,151,150,138})) then
                return bc
            end
            
            if bc:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) then return bc end
        end
    end
    
    local ws = workspace:FindFirstChild(p.Name)
    if ws and ws:IsA(_kdsdc({168,138,129,128,137})) and ws:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) then return ws end
    
    for _, child in ipairs(workspace:GetChildren()) do
        if child:IsA(_kdsdc({168,138,129,128,137})) and child.Name == p.Name then
            if child:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) then return child end
        end
        if child:IsA(_kdsdc({163,138,137,129,128,151})) or child:IsA(_kdsdc({168,138,129,128,137})) then
            for _, sub in ipairs(child:GetChildren()) do
                if sub:IsA(_kdsdc({168,138,129,128,137})) and sub.Name == p.Name then
                    if sub:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) then return sub end
                    if sub:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145})) or sub:FindFirstChild(_kdsdc({173,128,132,129})) then return sub end
                end
            end
        end
    end
    return nil
end


local function getRoot(char)
    if not char then return nil end
    return char:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
        or char:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138}))
        or char:FindFirstChild(_kdsdc({177,138,151,150,138}))
        or char:FindFirstChild(_kdsdc({173,128,132,129}))
        or char.PrimaryPart
end




_G.Aimbot = true
_G.AimKeyType = _kdsdc({168,138,144,150,128})
_G.AimKeyValue = Enum.UserInputType.MouseButton2
_G.AimKeyLabel = _kdsdc({183,140,130,141,145,197,168,138,144,150,128})
_G.AimSmooth = 0.3; _G.AimPart = _kdsdc({173,128,132,129})
_G.AimSticky = true; _G.AimPredict = 0; _G.AimVisibleCheck = false; _G.AimTeamCheck = true
_G.AimMaxDist = 1500; _G.AimFOV = 150; _G.AimJitter = 0; _G.AimHumanize = false
_G.AimMouseMove = false
_G.AutoLock = true; _G.AutoLockFOV = 120; _G.AimMethod = _kdsdc({168,138,144,150,128})
_G.AutoFire = false; _G.FireMode = _kdsdc({166,137,140,134,142}); _G.FireDelay = 0.03; _G.FireRadius = 14
_G.Trigger = false; _G.TriggerDelay = 0
_G.FOV_Visible = true; _G.FOV_Thickness = 2; _G.FOV_Color = Color3.fromRGB(255,0,0); _G.FOV_Filled = false

_G.ESP_Boxes = true; _G.ESP_Tracers = false; _G.ESP_Names = true; _G.ESP_Distance = true
_G.ESP_Skeleton = true; _G.ESP_HealthBar = true; _G.ESP_HealthText = false; _G.ESP_HeadDot = true
_G.ESP_Thickness = 1; _G.Tracer_Thickness = 1; _G.ESP_TeamCheck = false
_G.ESP_Enabled = true; _G.ESP_BoxStyle = _kdsdc({166,138,151,139,128,151}); _G.ESP_MaxDist = 2500; _G.ESP_TextSize = 14
_G.ESP_Weapon = false; _G.ESP_Arrows = false; _G.ESP_ArrowRadius = 220
_G.ESP_TeamColors = false; _G.ESP_MateColor = Color3.fromRGB(70,160,255)
_G.ESP_VisCheck = false; _G.ESP_VisColor = Color3.fromRGB(80,255,120)
_G.SnaplineOrigin = _kdsdc({167,138,145,145,138,136})
_G.ESP_Color = Color3.fromRGB(255,140,0); _G.Name_Color = Color3.fromRGB(255,235,0); _G.Dist_Color = Color3.fromRGB(255,255,255); _G.Skeleton_Color = Color3.fromRGB(0,140,255)
_G.BoxFill = false; _G.RainbowESP = false; _G.RainbowSpeed = 1
_G.Watermark = false; _G.Crosshair = false; _G.CrosshairColor = Color3.fromRGB(255,50,50)

_G.ChamsEnabled = false; _G.ChamsFill = Color3.fromRGB(180,0,0); _G.ChamsOutline = Color3.fromRGB(255,255,255)
_G.ChamsFillTrans = 0.5; _G.ChamsOutlineTrans = 0; _G.ChamsDepth = true

_G.SkinChangerEnabled = false; _G.SelectedSkinAssetID = 0
_G.LocalBodyColor = Color3.fromRGB(240,200,155); _G.TargetCloneUsername = _kdsdc({}); _G.ServerReplicate = true

_G.SpeedEnabled = false; _G.SpeedValue = 85
_G.JumpPower = 50; _G.InfiniteJump = false; _G.Gravity = 196.2; _G.GravityOverride = false
_G.FlyEnabled = false; _G.FlySpeed = 50; _G.FlyNoclip = false; _G.Noclip = false
_G.Transparency = 0; _G.TransparencyOverride = false

_G.RapidFire = false; _G.RapidFireDelay = 0
_G.HitboxEnabled = false; _G.HitboxSize = 50

_G.GodMode = false; _G.GodModeBypass = true
_G.AntiAFK = false

_G.ServerLagAttack = false; _G.LagRate = 6; _G.LagTickMs = 100

_G.CustomCukurName = false; _G.CustomTagNameText = _kdsdc({166,176,174,176,183,197,164,172,169,160})

_G.Fullbright = false; _G.WorldBrightness = 2
_G.WorldAmbient = Color3.fromRGB(70,70,70); _G.WorldOutdoorAmbient = Color3.fromRGB(128,128,128)
_G.WorldFogEnd = 100000; _G.WorldFogColor = Color3.fromRGB(192,192,192); _G.WorldClockTime = 14
_G.WorldCC_Enabled = false; _G.WorldCC_Brightness = 0; _G.WorldCC_Contrast = 0; _G.WorldCC_Saturation = 0
_G.WorldOverrides = false
_G.NoFog = false; _G.NoPostFX = false; _G.NoParticles = false; _G.NoDecals = false

_G.ClickTP = false; _G.AutoClicker = false; _G.AutoClickerDelay = 0.1
_G.FovOn = false; _G.FovValue = 90; _G.Stretch = false; _G.StretchRes = _kdsdc({212,209,215,213,157,212,213,221,213}); _G.StretchCustom = 0.75
_G.DanceSpeed = 1; _G.DanceStopOnMove = true
_G.UI_Hue = 0; _G.UI_Rain = true; _G.UI_Scale = 100; _G.UI_Opacity = 0
_G.ShowFPS = false; _G.ShowPing = false; _G.HidePlayers = false; _G.Desync = false

local BodyParts = {_kdsdc({173,128,132,129}), _kdsdc({176,149,149,128,151,177,138,151,150,138}), _kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}), _kdsdc({164,144,145,138})}
local TitleLabel, TrackNum, PlayPause, updateTrackNum, applyHitbox, removeHitbox
local partIdx = 1




local WorldBackup = {
    Brightness    = Lighting.Brightness,
    Ambient       = Lighting.Ambient,
    OutdoorAmbient= Lighting.OutdoorAmbient,
    FogEnd        = Lighting.FogEnd,
    FogColor      = Lighting.FogColor,
    ClockTime     = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows,
    Gravity       = workspace.Gravity,
}
local PostFXBackup  = {}
local ParticleBackup= {}
local DecalBackup   = {}
local HitboxBackup      = {}  
local HitboxAppliedChar = {}
local NoclipBackup  = {}
local HideBackup    = {}
local WorldTouched  = false


local lastLightingState = {}

local function restoreWorld()
    Lighting.Brightness     = WorldBackup.Brightness
    Lighting.Ambient        = WorldBackup.Ambient
    Lighting.OutdoorAmbient = WorldBackup.OutdoorAmbient
    Lighting.FogEnd         = WorldBackup.FogEnd
    Lighting.FogColor       = WorldBackup.FogColor
    Lighting.GlobalShadows  = WorldBackup.GlobalShadows
    pcall(function() Lighting.ClockTime = WorldBackup.ClockTime end)
    local cc = Lighting:FindFirstChild(_kdsdc({166,144,142,144,151,166,166})); if cc then cc:Destroy() end
    lastLightingState = {}  
end

local function restorePostFX()
    for fx, enabled in pairs(PostFXBackup) do
        if fx and fx.Parent then pcall(function() fx.Enabled = enabled end) end
    end
    PostFXBackup = {}
end

local function restoreParticles()
    for inst, enabled in pairs(ParticleBackup) do
        if inst and inst.Parent then pcall(function() inst.Enabled = enabled end) end
    end
    ParticleBackup = {}
end

local function restoreDecals()
    for inst, trans in pairs(DecalBackup) do
        if inst and inst.Parent then pcall(function() inst.Transparency = trans end) end
    end
    DecalBackup = {}
end




local SndLib = {
    hover  = {id = _kdsdc({151,135,157,132,150,150,128,145,223,202,202,150,138,144,139,129,150,202,128,137,128,134,145,151,138,139,140,134,149,140,139,130,150,141,138,151,145,203,146,132,147}), vol = 0.05, pitch = 2.0},
    click  = {id = _kdsdc({151,135,157,132,150,150,128,145,223,202,202,150,138,144,139,129,150,202,134,137,140,134,142,131,132,150,145,203,146,132,147}),          vol = 0.25, pitch = 1.0},
    toggle = {id = _kdsdc({151,135,157,132,150,150,128,145,223,202,202,150,138,144,139,129,150,202,150,146,140,145,134,141,214,203,146,132,147}),            vol = 0.35, pitch = 1.2},
    tab    = {id = _kdsdc({151,135,157,132,150,150,128,145,223,202,202,150,138,144,139,129,150,202,150,139,132,149,203,146,132,147}),               vol = 0.25, pitch = 1.5},
    slider = {id = _kdsdc({151,135,157,132,150,150,128,145,223,202,202,150,138,144,139,129,150,202,134,137,140,134,142,131,132,150,145,203,146,132,147}),          vol = 0.05, pitch = 2.6},
    color  = {id = _kdsdc({151,135,157,132,150,150,128,145,223,202,202,150,138,144,139,129,150,202,150,146,140,145,134,141,214,203,146,132,147}),            vol = 0.30, pitch = 1.6},
}
local function playSnd(k)
    local e = SndLib[k]; if not e then return end
    local s = Instance.new(_kdsdc({182,138,144,139,129})); s.SoundId = e.id; s.Volume = e.vol; s.PlaybackSpeed = e.pitch
    s.Parent = SoundService; s:Play()
    task.delay(2, function() if s then s:Destroy() end end)
end
local sndHover  = function() playSnd(_kdsdc({141,138,147,128,151}))  end
local sndClick  = function() playSnd(_kdsdc({134,137,140,134,142}))  end
local sndToggle = function() playSnd(_kdsdc({145,138,130,130,137,128})) end
local sndTab    = function() playSnd(_kdsdc({145,132,135}))    end
local sndSlider = function() playSnd(_kdsdc({150,137,140,129,128,151})) end
local sndColor  = function() playSnd(_kdsdc({134,138,137,138,151}))  end




local ScreenGui = Instance.new(_kdsdc({182,134,151,128,128,139,162,144,140}))
ScreenGui.Name = _kdsdc({166,176,174,176,183,186,174,161,186,176,169,177,172,168,164,177,160})
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local function getProtectedParent()
    if gethui then local ok, hui = pcall(gethui); if ok and hui then return hui end end
    if protectgui then pcall(protectgui, ScreenGui) end
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then
        local ok2 = pcall(function() ScreenGui.Parent = cg end)
        if ok2 then return cg end
    end
    return LocalPlayer:WaitForChild(_kdsdc({181,137,132,156,128,151,162,144,140}))
end
ScreenGui.Parent = getProtectedParent()

local Main = Instance.new(_kdsdc({163,151,132,136,128}))
Main.Size = UDim2.new(0, 800, 0, 540)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(11, 9, 11)
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true
Main.Parent = ScreenGui
local MainScale = Instance.new(_kdsdc({176,172,182,134,132,137,128}), Main)
MainScale.Scale = 0.88
TweenService:Create(MainScale, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
Main:SetAttribute(_kdsdc({170,149,128,139}), true)
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), Main).CornerRadius = UDim.new(0, 8)

local MainStroke = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), Main)
MainStroke.Color = Color3.fromRGB(180, 25, 25); MainStroke.Thickness = 1.5; MainStroke.Transparency = 0.1
task.spawn(function()
    while true do
        while not Main.Visible do task.wait(0.3) end
        TweenService:Create(MainStroke, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.4}):Play()
        task.wait(2.4)
        TweenService:Create(MainStroke, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.1}):Play()
        task.wait(2.4)
    end
end)

for _, p in ipairs({{0,4,0,4},{1,-14,0,4},{0,4,1,-14},{1,-14,1,-14}}) do
    local ch = Instance.new(_kdsdc({163,151,132,136,128}))
    ch.Size = UDim2.new(0, 10, 0, 10)
    ch.Position = UDim2.new(p[1], p[2], p[3], p[4])
    ch.BackgroundTransparency = 1; ch.ZIndex = 26; ch.Parent = Main
    local h = Instance.new(_kdsdc({163,151,132,136,128}), ch); h.Size = UDim2.new(1,0,0,1); h.Position = UDim2.new(0,0,0.5,0)
    h.BackgroundColor3 = Color3.fromRGB(220,30,30); h.BorderSizePixel = 0
    local v = Instance.new(_kdsdc({163,151,132,136,128}), ch); v.Size = UDim2.new(0,1,1,0); v.Position = UDim2.new(0.5,0,0,0)
    v.BackgroundColor3 = Color3.fromRGB(220,30,30); v.BorderSizePixel = 0
end




local RainLayer = Instance.new(_kdsdc({163,151,132,136,128}))
RainLayer.Name = _kdsdc({183,132,140,139,169,132,156,128,151})
RainLayer.Size = UDim2.new(1, 0, 1, 0)
RainLayer.BackgroundTransparency = 1
RainLayer.ClipsDescendants = true
RainLayer.ZIndex = 0
RainLayer.Parent = Main

for i = 1, 40 do
    local drop = Instance.new(_kdsdc({163,151,132,136,128}))
    local width = math.random(1, 2)
    local len = math.random(10, 55)
    local isFlash = math.random() < 0.06
    local isBlood = math.random() < 0.10
    drop.Size = UDim2.new(0, isFlash and 2 or width, 0, isFlash and math.random(35, 65) or len)
    drop.BorderSizePixel = 0
    drop.ZIndex = 0
    drop.Parent = RainLayer

    local g = Instance.new(_kdsdc({176,172,162,151,132,129,140,128,139,145}), drop)
    g.Rotation = 90
    g.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, isFlash and 0 or 0.1),
        NumberSequenceKeypoint.new(1, isFlash and 0.4 or 0.85),
    })

    task.spawn(function()
        while true do
            while not (Main.Visible and RainLayer.Visible) do task.wait(0.3) end
            local xScale = math.random()
            local dur = math.random(6, 16) / 10
            drop.Position = UDim2.new(xScale, 0, -0.08, 0)
            if isBlood then
                drop.BackgroundColor3 = Color3.fromRGB(math.random(180, 235), math.random(20, 70), math.random(40, 90))
            elseif isFlash then
                drop.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            else
                drop.BackgroundColor3 = Color3.fromRGB(math.random(150, 200), math.random(190, 235), 255)
            end
            drop.BackgroundTransparency = isFlash and 0.15 or (math.random(28, 72) / 100)
            TweenService:Create(drop, TweenInfo.new(dur, Enum.EasingStyle.Linear), {
                Position = UDim2.new(xScale, 0, 1.06, 0)
            }):Play()
            task.wait(dur + math.random(2, 18) / 10)
        end
    end)
end

local SplashLayer = Instance.new(_kdsdc({163,151,132,136,128}))
SplashLayer.Size = UDim2.new(1, 0, 0, 20)
SplashLayer.Position = UDim2.new(0, 0, 1, -20)
SplashLayer.BackgroundTransparency = 1
SplashLayer.ClipsDescendants = true
SplashLayer.ZIndex = 0
SplashLayer.Parent = RainLayer

for i = 1, 2 do
    task.spawn(function()
        while true do
            while not (Main.Visible and RainLayer.Visible) do task.wait(0.3) end
            local splash = Instance.new(_kdsdc({163,151,132,136,128}))
            splash.Size = UDim2.new(0, math.random(8, 22), 0, 1)
            splash.Position = UDim2.new(math.random(), 0, 0.5, 0)
            splash.BackgroundColor3 = Color3.fromRGB(180, 210, 255)
            splash.BackgroundTransparency = 0.3
            splash.BorderSizePixel = 0
            splash.ZIndex = 0
            splash.Parent = SplashLayer
            TweenService:Create(splash, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, math.random(18, 40), 0, 1),
                BackgroundTransparency = 1
            }):Play()
            task.delay(0.6, function() if splash then splash:Destroy() end end)
            task.wait(math.random(20, 80) / 100)
        end
    end)
end


local Header = Instance.new(_kdsdc({163,151,132,136,128}))
Header.Size = UDim2.new(1, 0, 0, 56); Header.BackgroundColor3 = Color3.fromRGB(17,14,15)
Header.BorderSizePixel = 0; Header.ZIndex = 2; Header.Parent = Main
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), Header).CornerRadius = UDim.new(0, 8)
local hGrad = Instance.new(_kdsdc({176,172,162,151,132,129,140,128,139,145}), Header)
hGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(58, 12, 14)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(17, 14, 15)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 8, 10)),
})
local HeaderLine = Instance.new(_kdsdc({163,151,132,136,128}))
HeaderLine.Size = UDim2.new(1, -24, 0, 2); HeaderLine.Position = UDim2.new(0, 12, 1, -2)
HeaderLine.BackgroundColor3 = Color3.fromRGB(200, 20, 20); HeaderLine.BorderSizePixel = 0; HeaderLine.ZIndex = 4; HeaderLine.Parent = Header
local hlGrad = Instance.new(_kdsdc({176,172,162,151,132,129,140,128,139,145}), HeaderLine)
hlGrad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})
task.spawn(function()
    while true do
        while not Main.Visible do task.wait(0.3) end
        hlGrad.Offset = Vector2.new(-1, 0)
        TweenService:Create(hlGrad, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Offset = Vector2.new(1, 0)}):Play()
        task.wait(3.2)
    end
end)

local Logo = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
Logo.Size = UDim2.new(0, 320, 0, 30); Logo.Position = UDim2.new(0, 16, 0, 5)
Logo.Text = _kdsdc({166,176,174,176,183,197,174,161,197,217,7,101,71,7,101,71,7,101,71,219}); Logo.Font = Enum.Font.GothamBold; Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.TextColor3 = Color3.fromRGB(245,245,245); Logo.TextSize = 24
Logo.BackgroundTransparency = 1; Logo.TextStrokeTransparency = 0.5
Logo.TextStrokeColor3 = Color3.fromRGB(140,0,0); Logo.ZIndex = 5; Logo.Parent = Header

local CreditsLabel = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
CreditsLabel.Size = UDim2.new(1, -230, 0, 16); CreditsLabel.Position = UDim2.new(0, 16, 0, 34)
CreditsLabel.Text = _kdsdc({166,151,128,132,145,128,129,197,135,156,197,174,161,197,161,176,183,164,171,197,197,197,7,101,71,197,197,197,170,146,139,128,151,197,138,131,197,166,176,174,176,183,197,164,172,169,160,197,197,197,7,101,71,197,197,197,174,161,197,197,195,197,197,174,164,164,171,186,214,214,213})
CreditsLabel.Font = Enum.Font.GothamBold; CreditsLabel.TextColor3 = Color3.fromRGB(240, 50, 50)
CreditsLabel.TextSize = 11; CreditsLabel.TextXAlignment = Enum.TextXAlignment.Left
CreditsLabel.BackgroundTransparency = 1; CreditsLabel.ZIndex = 5; CreditsLabel.Parent = Header

local VerTag = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
VerTag.Size = UDim2.new(0, 150, 0, 16); VerTag.Position = UDim2.new(1, -206, 0, 20)
VerTag.Text = _kdsdc({147,214,215,197,197,7,101,71,197,197,176,171,172,179,160,183,182,164,169}); VerTag.Font = Enum.Font.GothamBold; VerTag.TextSize = 11
VerTag.TextColor3 = Color3.fromRGB(190, 120, 120); VerTag.TextXAlignment = Enum.TextXAlignment.Right
VerTag.BackgroundTransparency = 1; VerTag.ZIndex = 5; VerTag.Parent = Header

local CloseBtn = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
CloseBtn.Size = UDim2.new(0, 32, 0, 32); CloseBtn.Position = UDim2.new(1, -46, 0, 12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(120, 10, 10); CloseBtn.Text = _kdsdc({7,121,112})
CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.TextSize = 15; CloseBtn.ZIndex = 6; CloseBtn.AutoButtonColor = false; CloseBtn.Parent = Header
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), CloseBtn).CornerRadius = UDim.new(0, 8)
CloseBtn.MouseEnter:Connect(function()
    sndHover(); TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(230,25,25), Rotation = 90}):Play()
end)
CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(120,10,10), Rotation = 0}):Play()
end)

local TabScroller = Instance.new(_kdsdc({182,134,151,138,137,137,140,139,130,163,151,132,136,128}))
TabScroller.Size = UDim2.new(1, -24, 0, 36); TabScroller.Position = UDim2.new(0, 12, 0, 60)
TabScroller.BackgroundTransparency = 1; TabScroller.BorderSizePixel = 0
TabScroller.CanvasSize = UDim2.new(0,0,0,0); TabScroller.AutomaticCanvasSize = Enum.AutomaticSize.X
TabScroller.ScrollingDirection = Enum.ScrollingDirection.X
TabScroller.ScrollBarThickness = 2; TabScroller.ScrollBarImageColor3 = Color3.fromRGB(170,0,0)
TabScroller.ZIndex = 5; TabScroller.Parent = Main
local tabLayout = Instance.new(_kdsdc({176,172,169,140,150,145,169,132,156,138,144,145}), TabScroller)
tabLayout.FillDirection = Enum.FillDirection.Horizontal; tabLayout.Padding = UDim.new(0, 4)
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
TabScroller.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseWheel then
        local mx = math.max(0, TabScroller.AbsoluteCanvasSize.X - TabScroller.AbsoluteSize.X)
        TweenService:Create(TabScroller, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {
            CanvasPosition = Vector2.new(math.clamp(TabScroller.CanvasPosition.X - input.Position.Z * 90, 0, mx), 0)
        }):Play()
    end
end)


local ToastHolder = Instance.new(_kdsdc({163,151,132,136,128}))
ToastHolder.Size = UDim2.new(0, 460, 0, 200); ToastHolder.Position = UDim2.new(0.5, -230, 0, 12)
ToastHolder.BackgroundTransparency = 1; ToastHolder.ZIndex = 100; ToastHolder.Parent = ScreenGui
local tLayout = Instance.new(_kdsdc({176,172,169,140,150,145,169,132,156,138,144,145}), ToastHolder)
tLayout.Padding = UDim.new(0, 6); tLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local function Toast(msg)
    local f = Instance.new(_kdsdc({163,151,132,136,128}))
    f.Size = UDim2.new(0, 10, 0, 34); f.AutomaticSize = Enum.AutomaticSize.X
    f.BackgroundColor3 = Color3.fromRGB(20, 12, 14); f.BackgroundTransparency = 1; f.BorderSizePixel = 0
    f.ZIndex = 101; f.Parent = ToastHolder
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), f).CornerRadius = UDim.new(0, 8)
    local st = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), f); st.Color = Color3.fromRGB(220, 30, 30); st.Thickness = 1.5; st.Transparency = 1
    local pad = Instance.new(_kdsdc({176,172,181,132,129,129,140,139,130}), f); pad.PaddingLeft = UDim.new(0, 14); pad.PaddingRight = UDim.new(0, 14)
    local l = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    l.Size = UDim2.new(0, 10, 1, 0); l.AutomaticSize = Enum.AutomaticSize.X; l.BackgroundTransparency = 1
    l.Text = tostring(msg); l.Font = Enum.Font.GothamBold; l.TextSize = 13; l.TextColor3 = Color3.new(1, 1, 1)
    l.TextTransparency = 1; l.ZIndex = 102; l.Parent = f
    local ti = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TweenService:Create(f, ti, {BackgroundTransparency = 0.05}):Play()
    TweenService:Create(st, ti, {Transparency = 0.2}):Play()
    TweenService:Create(l, ti, {TextTransparency = 0}):Play()
    task.delay(3.2, function()
        local to = TweenInfo.new(0.3, Enum.EasingStyle.Quad)
        TweenService:Create(f, to, {BackgroundTransparency = 1}):Play()
        TweenService:Create(st, to, {Transparency = 1}):Play()
        TweenService:Create(l, to, {TextTransparency = 1}):Play()
        task.wait(0.35); f:Destroy()
    end)
end


local menuToken = 0
local function ToggleMenu(force)
    local open = force
    if open == nil then open = not Main:GetAttribute(_kdsdc({170,149,128,139})) end
    if open == (Main:GetAttribute(_kdsdc({170,149,128,139})) == true) and force ~= nil then return end
    Main:SetAttribute(_kdsdc({170,149,128,139}), open)
    menuToken = menuToken + 1
    local t = menuToken
    local base = (_G.UI_Scale or 100) / 100
    if open then
        Main.Visible = true
        MainScale.Scale = base * 0.92
        TweenService:Create(MainScale, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = base}):Play()
    else
        TweenService:Create(MainScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = base * 0.93}):Play()
        task.delay(0.17, function() if t == menuToken then Main.Visible = false end end)
    end
end
CloseBtn.MouseButton1Click:Connect(function() sndClick(); ToggleMenu(false) end)

local dragging, dragInput, dragStart, startPos
local function updateDrag(input)
    local d = input.Position - dragStart
    Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
end
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = Main.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
Main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input) if input == dragInput and dragging then updateDrag(input) end end)

local Pages = {}
local Widgets = {}
local function CreatePage(name)
    local p = Instance.new(_kdsdc({182,134,151,138,137,137,140,139,130,163,151,132,136,128}))
    p.Size = UDim2.new(1, -30, 1, -212); p.Position = UDim2.new(0, 15, 0, 104)
    p.BackgroundTransparency = 1; p.CanvasSize = UDim2.new(0,0,0,0); p.BorderSizePixel = 0
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y; p.ScrollBarThickness = 3
    p.ScrollBarImageColor3 = Color3.fromRGB(170,0,0); p.Visible = false; p.ZIndex = 2; p.Parent = Main
    local ll = Instance.new(_kdsdc({176,172,169,140,150,145,169,132,156,138,144,145}), p)
    ll.FillDirection = Enum.FillDirection.Horizontal; ll.Wraps = true; ll.Padding = UDim.new(0, 8)
    ll.SortOrder = Enum.SortOrder.LayoutOrder; ll.VerticalAlignment = Enum.VerticalAlignment.Top
    local pd = Instance.new(_kdsdc({176,172,181,132,129,129,140,139,130}), p); pd.PaddingTop = UDim.new(0, 2); pd.PaddingRight = UDim.new(0, 8)
    Pages[name] = p
    return p
end




local function CreateSection(parent, title)
    local f = Instance.new(_kdsdc({163,151,132,136,128})); f.Size = UDim2.new(1, -10, 0, 26); f.BackgroundTransparency = 1; f.ZIndex = 2; f.Parent = parent
    local l = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    l.Text = title; l.Size = UDim2.new(1,0,1,0); l.TextColor3 = Color3.fromRGB(230, 70, 70)
    l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.GothamBold; l.TextSize = 12
    l.BackgroundTransparency = 1; l.TextStrokeTransparency = 0.5; l.ZIndex = 2; l.Parent = f
end

local function CreateToggle(parent, name, defaultState, callback, key)
    local f = Instance.new(_kdsdc({163,151,132,136,128})); f.Size = UDim2.new(0.5, -8, 0, 36); f.BackgroundTransparency = 1; f.ZIndex = 2; f.Parent = parent
    local label = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    label.Text = name; label.Size = UDim2.new(0.8, 0, 1, 0); label.TextColor3 = Color3.new(0.92,0.92,0.92)
    label.TextXAlignment = Enum.TextXAlignment.Left; label.Font = Enum.Font.Gotham; label.TextSize = 15
    label.BackgroundTransparency = 1; label.ZIndex = 2; label.Parent = f

    local tb = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
    tb.Size = UDim2.new(0, 44, 0, 22); tb.Position = UDim2.new(1, -45, 0.5, -11)
    tb.BackgroundColor3 = defaultState and Color3.fromRGB(230, 10, 10) or Color3.fromRGB(42,36,37)
    tb.Text = _kdsdc({}); tb.ZIndex = 2; tb.Parent = f
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), tb).CornerRadius = UDim.new(1, 0)
    local togStroke = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), tb)
    togStroke.Color = Color3.fromRGB(180, 20, 20); togStroke.Thickness = 1
    togStroke.Transparency = defaultState and 0 or 0.6

    local dot = Instance.new(_kdsdc({163,151,132,136,128}))
    dot.Size = UDim2.new(0, 16, 0, 16)
    dot.Position = defaultState and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    dot.BackgroundColor3 = Color3.new(1,1,1); dot.ZIndex = 3; dot.Parent = tb
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), dot).CornerRadius = UDim.new(1, 0)

    local s = defaultState
    tb.MouseEnter:Connect(function()
        sndHover()
        TweenService:Create(label, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255, 130, 130)}):Play()
    end)
    tb.MouseLeave:Connect(function()
        TweenService:Create(label, TweenInfo.new(0.15), {TextColor3 = Color3.new(0.92,0.92,0.92)}):Play()
    end)
    local function visual(on)
        TweenService:Create(dot, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        TweenService:Create(tb, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
            BackgroundColor3 = on and Color3.fromRGB(230,10,10) or Color3.fromRGB(42,36,37)
        }):Play()
        TweenService:Create(togStroke, TweenInfo.new(0.22), {Transparency = on and 0 or 0.6}):Play()
    end
    tb.MouseButton1Click:Connect(function()
        s = not s; sndToggle()
        visual(s)
        callback(s)
    end)
    if key then
        Widgets[key] = function(v)
            s = v and true or false
            visual(s)
            callback(s)
        end
    end
end

local function CreateTextBox(parent, placeholder, callback)
    local f = Instance.new(_kdsdc({163,151,132,136,128})); f.Size = UDim2.new(1, -10, 0, 42); f.BackgroundTransparency = 1; f.ZIndex = 2; f.Parent = parent
    local tb = Instance.new(_kdsdc({177,128,157,145,167,138,157}))
    tb.Size = UDim2.new(1, 0, 1, 0); tb.BackgroundColor3 = Color3.fromRGB(30,25,27)
    tb.PlaceholderText = placeholder; tb.Text = _kdsdc({}); tb.Font = Enum.Font.Gotham; tb.TextSize = 14
    tb.TextColor3 = Color3.new(1,1,1); tb.PlaceholderColor3 = Color3.fromRGB(130,105,105); tb.ZIndex = 2; tb.Parent = f
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), tb).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), tb); stroke.Color = Color3.fromRGB(90,22,22); stroke.Thickness = 1
    tb.Focused:Connect(function()
        sndHover()
        TweenService:Create(stroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(230,45,45), Thickness = 1.6}):Play()
    end)
    tb.FocusLost:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(90,22,22), Thickness = 1}):Play()
        callback(tb.Text)
    end)
end

local ActiveSliderFn = nil
RunService.RenderStepped:Connect(function() if ActiveSliderFn then ActiveSliderFn() end end)
local function CreateSlider(parent, name, min, max, start, callback, key)
    local f = Instance.new(_kdsdc({163,151,132,136,128})); f.Size = UDim2.new(0.5, -8, 0, 42); f.BackgroundTransparency = 1; f.ZIndex = 2; f.Parent = parent
    local label = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    label.Text = name; label.Size = UDim2.new(1, 0, 0, 20); label.TextColor3 = Color3.fromRGB(195,175,175)
    label.TextXAlignment = Enum.TextXAlignment.Left; label.Font = Enum.Font.Gotham; label.TextSize = 13
    label.BackgroundTransparency = 1; label.ZIndex = 2; label.Parent = f

    local valLabel = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    valLabel.Text = tostring(start); valLabel.Size = UDim2.new(1, 0, 0, 20)
    valLabel.TextColor3 = Color3.fromRGB(235,175,175); valLabel.TextXAlignment = Enum.TextXAlignment.Right
    valLabel.Font = Enum.Font.GothamBold; valLabel.TextSize = 13; valLabel.BackgroundTransparency = 1; valLabel.ZIndex = 2; valLabel.Parent = f

    local box = Instance.new(_kdsdc({163,151,132,136,128}))
    box.Size = UDim2.new(1, 0, 0, 6); box.Position = UDim2.new(0, 0, 0, 24)
    box.BackgroundColor3 = Color3.fromRGB(42,36,37); box.ZIndex = 2; box.Parent = f
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), box).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new(_kdsdc({163,151,132,136,128}))
    fill.Size = UDim2.new((start-min)/(max-min), 0, 1, 0); fill.BackgroundColor3 = Color3.fromRGB(230,0,0)
    fill.BorderSizePixel = 0; fill.ZIndex = 3; fill.Parent = box
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), fill).CornerRadius = UDim.new(1, 0)
    local fillGrad = Instance.new(_kdsdc({176,172,162,151,132,129,140,128,139,145}), fill)
    fillGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 70)),
    })

    local trigger = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
    trigger.Size = UDim2.new(1, 0, 1, 10); trigger.BackgroundTransparency = 1; trigger.Text = _kdsdc({}); trigger.ZIndex = 4; trigger.Parent = box

    local wasDragging = false
    local lastNotch = 0
    local function updateVal()
        local input = UserInputService:GetMouseLocation()
        local percent = math.clamp((input.X - box.AbsolutePosition.X) / box.AbsoluteSize.X, 0, 1)
        local raw = min + (max - min) * percent
        local value
        if min % 1 ~= 0 or max <= 2 or start % 1 ~= 0 then value = tonumber(string.format(_kdsdc({192,203,215,131}), raw))
        else value = math.floor(raw + 0.5) end
        fill.Size = UDim2.new(percent, 0, 1, 0)
        valLabel.Text = tostring(value)
        if math.abs(percent - lastNotch) > 0.08 then sndSlider(); lastNotch = percent end
        callback(value)
    end
    if key then
        Widgets[key] = function(v)
            v = math.clamp(tonumber(v) or min, min, max)
            local pct = (max - min) > 0 and (v - min) / (max - min) or 0
            fill.Size = UDim2.new(pct, 0, 1, 0)
            valLabel.Text = tostring(v)
            callback(v)
        end
    end
    trigger.MouseButton1Down:Connect(function() sndHover(); wasDragging = true; ActiveSliderFn = updateVal; updateVal() end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 and ActiveSliderFn == updateVal then wasDragging = false; ActiveSliderFn = nil end
    end)
end

local function CreateColorPicker(parent, name, defaultColor, callback, openUpwards, key)
    local f = Instance.new(_kdsdc({163,151,132,136,128})); f.Size = UDim2.new(0.5, -8, 0, 36); f.BackgroundTransparency = 1; f.ZIndex = 2; f.Parent = parent
    local label = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    label.Text = name; label.Size = UDim2.new(0.6, 0, 1, 0); label.TextColor3 = Color3.new(0.92,0.92,0.92)
    label.TextXAlignment = Enum.TextXAlignment.Left; label.Font = Enum.Font.Gotham; label.TextSize = 15
    label.BackgroundTransparency = 1; label.ZIndex = 2; label.Parent = f

    local cd = Instance.new(_kdsdc({163,151,132,136,128}))
    cd.Size = UDim2.new(0, 26, 0, 26); cd.Position = UDim2.new(1, -35, 0.5, -13)
    cd.Name = _kdsdc({182,146,132,145,134,141}); cd.BackgroundColor3 = defaultColor; cd.BorderSizePixel = 0; cd.ZIndex = 2; cd.Parent = f
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), cd).CornerRadius = UDim.new(0, 6)
    local cdStroke = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), cd); cdStroke.Color = Color3.fromRGB(120,40,40); cdStroke.Thickness = 1.5

    local btn = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}), cd)
    btn.Size = UDim2.new(1,0,1,0); btn.BackgroundTransparency = 1; btn.Text = _kdsdc({}); btn.ZIndex = 3

    local picker = Instance.new(_kdsdc({163,151,132,136,128}))
    picker.Size = UDim2.new(0, 150, 0, 95)
    picker.Position = openUpwards and UDim2.new(1, -160, 0.5, -100) or UDim2.new(1, -160, 0.5, 18)
    picker.BackgroundColor3 = Color3.fromRGB(26,25,32); picker.BorderSizePixel = 1
    picker.BorderColor3 = Color3.fromRGB(230,0,0); picker.Visible = false; picker.ZIndex = 50; picker.Parent = f
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), picker).CornerRadius = UDim.new(0, 6)

    local grid = Instance.new(_kdsdc({176,172,162,151,140,129,169,132,156,138,144,145}), picker)
    grid.CellSize = UDim2.new(0, 24, 0, 24); grid.CellPadding = UDim2.new(0, 5, 0, 5)
    local pad = Instance.new(_kdsdc({176,172,181,132,129,129,140,139,130}), picker)
    pad.PaddingLeft = UDim.new(0, 6); pad.PaddingTop = UDim.new(0, 6)

    for _, color in ipairs({
        Color3.fromRGB(255,0,0), Color3.fromRGB(180,0,0), Color3.fromRGB(100,0,0),
        Color3.fromRGB(0,255,0), Color3.fromRGB(0,180,0), Color3.fromRGB(0,0,255),
        Color3.fromRGB(0,255,255), Color3.fromRGB(255,255,0), Color3.fromRGB(255,0,255),
        Color3.fromRGB(255,128,0), Color3.fromRGB(130,0,255), Color3.fromRGB(255,255,255),
        Color3.fromRGB(150,150,150), Color3.fromRGB(50,50,50), Color3.fromRGB(255,105,180),
    }) do
        local cb = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
        cb.Name = _kdsdc({182,146,132,145,134,141}); cb.Size = UDim2.new(0,24,0,24); cb.BackgroundColor3 = color; cb.Text = _kdsdc({})
        cb.BorderSizePixel = 0; cb.ZIndex = 55; cb.Parent = picker
        Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), cb).CornerRadius = UDim.new(0, 4)
        cb.MouseEnter:Connect(sndHover)
        cb.MouseButton1Click:Connect(function()
            sndColor(); cd.BackgroundColor3 = color; callback(color); picker.Visible = false
        end)
    end
    btn.MouseButton1Click:Connect(function() sndClick(); picker.Visible = not picker.Visible end)
    if key then
        Widgets[key] = function(c) cd.BackgroundColor3 = c; callback(c) end
    end
end

local function CreateButton(parent, text, callback, bgColor)
    local b = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
    b.Size = UDim2.new(0.5, -8, 0, 34); b.BackgroundColor3 = bgColor or Color3.fromRGB(70,28,28)
    b.Text = text; b.Font = Enum.Font.GothamBold; b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 13; b.ZIndex = 2; b.Parent = parent
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), b).CornerRadius = UDim.new(0, 6)
    local st = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), b); st.Color = Color3.fromRGB(180,40,40); st.Thickness = 1; st.Transparency = 0.7
    b.MouseEnter:Connect(function()
        sndHover()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = (bgColor or Color3.fromRGB(70,28,28)):Lerp(Color3.new(1,1,1), 0.18)}):Play()
        TweenService:Create(st, TweenInfo.new(0.12), {Transparency = 0.3}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = bgColor or Color3.fromRGB(70,28,28)}):Play()
        TweenService:Create(st, TweenInfo.new(0.12), {Transparency = 0.7}):Play()
    end)
    b.MouseButton1Click:Connect(function() sndClick(); callback() end)
    return b
end




local TabButtons = {}
local TabUnderline = {}
local currentTab = nil
local TAB_OFF = Color3.fromRGB(150, 105, 105)
local function SelectTab(name, silent)
    if currentTab == name then return end
    local prev = currentTab
    currentTab = name
    if prev then
        Pages[prev].Visible = false
        TweenService:Create(TabButtons[prev], TweenInfo.new(0.2), {TextColor3 = TAB_OFF, BackgroundTransparency = 1}):Play()
        TweenService:Create(TabUnderline[prev], TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 0, 2)}):Play()
    end
    local pg = Pages[name]
    pg.Position = UDim2.new(0, 15, 0, 116); pg.Visible = true
    TweenService:Create(pg, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0, 15, 0, 104)}):Play()
    TweenService:Create(TabButtons[name], TweenInfo.new(0.2), {TextColor3 = Color3.new(1,1,1), BackgroundTransparency = 0.82}):Play()
    TweenService:Create(TabUnderline[name], TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(1, -16, 0, 2)}):Play()
    
    local b = TabButtons[name]
    local rel = b.AbsolutePosition.X - TabScroller.AbsolutePosition.X + TabScroller.CanvasPosition.X
    local want = math.clamp(rel - TabScroller.AbsoluteSize.X / 2 + b.AbsoluteSize.X / 2, 0, math.max(0, TabScroller.AbsoluteCanvasSize.X - TabScroller.AbsoluteSize.X))
    TweenService:Create(TabScroller, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {CanvasPosition = Vector2.new(want, 0)}):Play()
end
local function CreateTab(name, isFirst)
    local b = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
    b.AutomaticSize = Enum.AutomaticSize.X; b.Size = UDim2.new(0, 0, 0, 30)
    b.BackgroundColor3 = Color3.fromRGB(230, 40, 40); b.BackgroundTransparency = 1; b.Text = name
    b.Font = Enum.Font.GothamBold; b.TextColor3 = TAB_OFF; b.TextSize = 12; b.AutoButtonColor = false
    b.ZIndex = 6; b.Parent = TabScroller
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), b).CornerRadius = UDim.new(0, 7)
    local pd = Instance.new(_kdsdc({176,172,181,132,129,129,140,139,130}), b); pd.PaddingLeft = UDim.new(0, 12); pd.PaddingRight = UDim.new(0, 12)
    local ul = Instance.new(_kdsdc({163,151,132,136,128}))
    ul.AnchorPoint = Vector2.new(0.5, 1); ul.Position = UDim2.new(0.5, 0, 1, 0); ul.Size = UDim2.new(0, 0, 0, 2)
    ul.BackgroundColor3 = Color3.fromRGB(235, 25, 25); ul.BorderSizePixel = 0; ul.ZIndex = 7; ul.Parent = b
    TabButtons[name] = b; TabUnderline[name] = ul

    b.MouseEnter:Connect(function()
        sndHover()
        if currentTab ~= name then
            TweenService:Create(b, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(235,160,160), BackgroundTransparency = 0.92}):Play()
        end
    end)
    b.MouseLeave:Connect(function()
        if currentTab ~= name then
            TweenService:Create(b, TweenInfo.new(0.15), {TextColor3 = TAB_OFF, BackgroundTransparency = 1}):Play()
        end
    end)
    b.MouseButton1Click:Connect(function() sndTab(); SelectTab(name) end)
end

local TabOrder = {_kdsdc({164,172,168,167,170,177}),_kdsdc({179,172,182,176,164,169,182}),_kdsdc({181,169,164,188,160,183}),_kdsdc({168,172,182,166}),_kdsdc({178,170,183,169,161}),_kdsdc({162,164,168,160,182}),_kdsdc({161,164,171,166,160,182}),_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183}),_kdsdc({169,164,162,162,160,183}),_kdsdc({162,170,161,168,170,161,160}),_kdsdc({171,164,168,160,197,177,164,162}),_kdsdc({177,173,160,168,160})}
for i, name in ipairs(TabOrder) do
    CreatePage(name)
    CreateTab(name, i == 1)
end
task.defer(function() SelectTab(_kdsdc({164,172,168,167,170,177})) end)
local P = Pages




CreateSection(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({7,113,101,7,113,101,197,177,164,183,162,160,177,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({164,140,136,135,138,145,197,160,139,132,135,137,128,129}), true, function(v) _G.Aimbot = v end, _kdsdc({164,140,136,135,138,145}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({164,144,145,138,197,169,138,134,142,197,205,137,138,134,142,150,197,135,156,197,140,145,150,128,137,131,197,140,139,197,163,170,179,204}), true, function(v) _G.AutoLock = v end, _kdsdc({164,144,145,138,169,138,134,142}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({164,144,145,138,197,169,138,134,142,197,163,170,179}), 10, 800, 120, function(v) _G.AutoLockFOV = v end, _kdsdc({164,144,145,138,169,138,134,142,163,170,179}))

local capturingKey = false
local aimKeyBtn
aimKeyBtn = CreateButton(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({168,132,139,144,132,137,197,169,138,134,142,197,174,128,156,223,197,183,140,130,141,145,197,168,138,144,150,128,197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204}), function()
    capturingKey = true
    aimKeyBtn.Text = _kdsdc({7,114,108,197,197,181,151,128,150,150,197,132,139,156,197,142,128,156,197,138,151,197,136,138,144,150,128,197,135,144,145,145,138,139,203,203,203})
end, Color3.fromRGB(80,32,32))

local function inputLabel(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then return _kdsdc({169,128,131,145,197,168,138,144,150,128}) end
    if input.UserInputType == Enum.UserInputType.MouseButton2 then return _kdsdc({183,140,130,141,145,197,168,138,144,150,128}) end
    if input.UserInputType == Enum.UserInputType.MouseButton3 then return _kdsdc({168,140,129,129,137,128,197,168,138,144,150,128}) end
    if input.UserInputType == Enum.UserInputType.Keyboard then return input.KeyCode.Name end
    return input.UserInputType.Name
end

UserInputService.InputBegan:Connect(function(input, gpe)
    if not capturingKey then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement then return end
    if input.UserInputType == Enum.UserInputType.MouseWheel then return end
    if input.UserInputType == Enum.UserInputType.Focus then return end
    capturingKey = false
    if input.UserInputType == Enum.UserInputType.Keyboard then
        _G.AimKeyType = _kdsdc({174,128,156}); _G.AimKeyValue = input.KeyCode
    else
        _G.AimKeyType = _kdsdc({168,138,144,150,128}); _G.AimKeyValue = input.UserInputType
    end
    _G.AimKeyLabel = inputLabel(input)
    aimKeyBtn.Text = _kdsdc({168,132,139,144,132,137,197,169,138,134,142,197,174,128,156,223,197}) .. _G.AimKeyLabel .. _kdsdc({197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204})
    sndColor()
end)

local partBtn
partBtn = CreateButton(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({177,132,151,130,128,145,197,181,132,151,145,223,197,173,128,132,129,197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204}), function()
    partIdx = partIdx + 1; if partIdx > #BodyParts then partIdx = 1 end
    _G.AimPart = BodyParts[partIdx]; partBtn.Text = _kdsdc({177,132,151,130,128,145,197,181,132,151,145,223,197}) .. _G.AimPart .. _kdsdc({197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204})
end, Color3.fromRGB(80,32,32))

CreateSection(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({7,113,101,7,113,101,197,163,170,179,197,7,113,101,7,113,101}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({168,132,139,144,132,137,197,174,128,156,197,163,170,179}), 10, 800, 150, function(v) _G.AimFOV = v end, _kdsdc({164,140,136,163,170,179}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({182,141,138,146,197,163,170,179,197,166,140,151,134,137,128}), true, function(v) _G.FOV_Visible = v end, _kdsdc({163,170,179,186,179,140,150,140,135,137,128}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({163,170,179,197,163,140,137,137,128,129}), false, function(v) _G.FOV_Filled = v end, _kdsdc({163,170,179,186,163,140,137,137,128,129}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({163,170,179,197,177,141,140,134,142,139,128,150,150}), 1, 6, 2, function(v) _G.FOV_Thickness = v end, _kdsdc({163,170,179,186,177,141,140,134,142,139,128,150,150}))
CreateColorPicker(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({163,170,179,197,166,138,137,138,151}), _G.FOV_Color, function(v) _G.FOV_Color = v end, false, _kdsdc({163,170,179,186,166,138,137,138,151}))

CreateSection(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({7,113,101,7,113,101,197,167,160,173,164,179,172,170,183,197,7,113,101,7,113,101}))
local methBtn
methBtn = CreateButton(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({164,140,136,197,168,128,145,141,138,129,223,197,168,138,144,150,128,197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204}), function()
    _G.AimMethod = (_G.AimMethod == _kdsdc({168,138,144,150,128})) and _kdsdc({166,132,136,128,151,132}) or _kdsdc({168,138,144,150,128})
    methBtn.Text = _kdsdc({164,140,136,197,168,128,145,141,138,129,223,197}) .. _G.AimMethod .. _kdsdc({197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204})
end, Color3.fromRGB(80,32,32))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({182,136,138,138,145,141,139,128,150,150,197,205,212,197,216,197,140,139,150,145,132,139,145,197,137,138,134,142,204}), 0.02, 1, 0.3, function(v) _G.AimSmooth = v end, _kdsdc({164,140,136,182,136,138,138,145,141}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({182,145,140,134,142,156,197,177,132,151,130,128,145}), true, function(v) _G.AimSticky = v end, _kdsdc({164,140,136,182,145,140,134,142,156}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({181,151,128,129,140,134,145,140,138,139,197,169,128,132,129}), 0, 1, 0, function(v) _G.AimPredict = v end, _kdsdc({164,140,136,181,151,128,129,140,134,145}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({168,132,157,197,161,140,150,145,132,139,134,128}), 100, 5000, 1500, function(v) _G.AimMaxDist = v end, _kdsdc({164,140,136,168,132,157,161,140,150,145}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({179,140,150,140,135,137,128,197,166,141,128,134,142,197,205,151,132,156,134,132,150,145,204}), false, function(v) _G.AimVisibleCheck = v end, _kdsdc({164,140,136,179,140,150,140,135,137,128,166,141,128,134,142}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({177,128,132,136,197,166,141,128,134,142}), true, function(v) _G.AimTeamCheck = v end, _kdsdc({164,140,136,177,128,132,136,166,141,128,134,142}))

CreateSection(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({7,113,101,7,113,101,197,164,176,177,170,197,182,173,170,177,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({164,144,145,138,197,163,140,151,128,197,205,146,141,128,139,197,137,138,134,142,128,129,197,138,139,197,145,132,151,130,128,145,204}), false, function(v) _G.AutoFire = v end, _kdsdc({164,144,145,138,163,140,151,128}))
CreateToggle(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({177,151,140,130,130,128,151,135,138,145,197,205,150,141,138,138,145,197,146,141,128,139,197,134,151,138,150,150,141,132,140,151,197,140,150,197,138,139,197,128,139,128,136,156,204}), false, function(v) _G.Trigger = v end, _kdsdc({177,151,140,130,130,128,151}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({177,151,140,130,130,128,151,197,161,128,137,132,156,197,205,150,204}), 0, 0.5, 0, function(v) _G.TriggerDelay = v end, _kdsdc({177,151,140,130,130,128,151,161,128,137,132,156}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({163,140,151,128,197,183,132,129,140,144,150,197,205,149,157,197,131,151,138,136,197,134,151,138,150,150,141,132,140,151,204}), 2, 60, 14, function(v) _G.FireRadius = v end, _kdsdc({163,140,151,128,183,132,129,140,144,150}))
CreateSlider(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({163,140,151,128,197,161,128,137,132,156,197,205,150,204}), 0.01, 0.5, 0.03, function(v) _G.FireDelay = v end, _kdsdc({163,140,151,128,161,128,137,132,156}))
local fireBtn
fireBtn = CreateButton(P[_kdsdc({164,172,168,167,170,177})], _kdsdc({163,140,151,128,197,168,138,129,128,223,197,166,137,140,134,142,197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204}), function()
    _G.FireMode = (_G.FireMode == _kdsdc({166,137,140,134,142})) and _kdsdc({173,138,137,129}) or _kdsdc({166,137,140,134,142})
    fireBtn.Text = _kdsdc({163,140,151,128,197,168,138,129,128,223,197}) .. _G.FireMode .. _kdsdc({197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204})
end, Color3.fromRGB(80,32,32))




CreateSection(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({7,113,101,7,113,101,197,168,164,172,171,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({160,139,132,135,137,128,197,182,142,140,139,197,166,141,132,139,130,128,151}), false, function(v)
    _G.SkinChangerEnabled = v; ApplySkinChanger()
end)
CreateToggle(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({182,128,151,147,128,151,200,183,128,149,137,140,134,132,145,128,197,205,135,128,150,145,197,128,131,131,138,151,145,204}), true, function(v) _G.ServerReplicate = v end, _kdsdc({182,128,151,147,128,151,183,128,149,137,140,134,132,145,128}))
CreateColorPicker(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({169,138,134,132,137,197,167,138,129,156,197,166,138,137,138,151}), _G.LocalBodyColor, function(c)
    _G.LocalBodyColor = c
    if _G.TargetCloneUsername == _kdsdc({}) then ApplySkinChanger() end
end, false)

CreateSection(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({7,113,101,7,113,101,197,166,169,170,171,160,197,181,169,164,188,160,183,197,7,113,101,7,113,101}))
local nearestBtn
nearestBtn = CreateButton(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({21,122,122,71,197,166,137,138,139,128,197,171,128,132,151,128,150,145,197,181,137,132,156,128,151}), function()
    local myHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
    if not myHrp then return end
    local nearest, shortest = nil, math.huge
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local pc = getChar(p)
            local pr = pc and getRoot(pc)
            if pc and pr then
                local ph = pc:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
                if ph and ph.Health > 0 then
                    local d = (pr.Position - myHrp.Position).Magnitude
                    if d < shortest then shortest = d; nearest = p end
                end
            end
        end
    end
    if nearest then
        _G.TargetCloneUsername = nearest.Name; _G.SkinChangerEnabled = true
        ApplySkinChanger()
        nearestBtn.Text = _kdsdc({21,122,122,71,197,166,137,138,139,128,129,223,197}) .. nearest.Name
        task.delay(2, function() nearestBtn.Text = _kdsdc({21,122,122,71,197,166,137,138,139,128,197,171,128,132,151,128,150,145,197,181,137,132,156,128,151}) end)
    end
end, Color3.fromRGB(60,35,35))

local DropdownContainer = Instance.new(_kdsdc({163,151,132,136,128}))
DropdownContainer.Size = UDim2.new(1, -10, 0, 150); DropdownContainer.BackgroundColor3 = Color3.fromRGB(24,22,22)
DropdownContainer.BorderSizePixel = 1; DropdownContainer.BorderColor3 = Color3.fromRGB(90,22,22)
DropdownContainer.ZIndex = 2; DropdownContainer.Parent = P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})]
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), DropdownContainer).CornerRadius = UDim.new(0, 6)

local dLabel = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
dLabel.Size = UDim2.new(1, 0, 0, 25); dLabel.BackgroundTransparency = 1
dLabel.Text = _kdsdc({197,21,122,122,71,197,182,128,137,128,134,145,197,170,139,137,140,139,128,197,176,150,128,151,197,145,138,197,166,137,138,139,128,223})
dLabel.Font = Enum.Font.GothamBold; dLabel.TextColor3 = Color3.fromRGB(230,170,170)
dLabel.TextSize = 12; dLabel.TextXAlignment = Enum.TextXAlignment.Left; dLabel.ZIndex = 2; dLabel.Parent = DropdownContainer

local scrollList = Instance.new(_kdsdc({182,134,151,138,137,137,140,139,130,163,151,132,136,128}))
scrollList.Size = UDim2.new(1, -6, 1, -30); scrollList.Position = UDim2.new(0, 3, 0, 28)
scrollList.BackgroundTransparency = 1; scrollList.CanvasSize = UDim2.new(0,0,0,0)
scrollList.AutomaticCanvasSize = Enum.AutomaticSize.Y; scrollList.ScrollBarThickness = 4
scrollList.ScrollBarImageColor3 = Color3.fromRGB(170,0,0); scrollList.ZIndex = 2; scrollList.Parent = DropdownContainer
Instance.new(_kdsdc({176,172,169,140,150,145,169,132,156,138,144,145}), scrollList).Padding = UDim.new(0, 3)

local function RefreshUserList()
    for _, c in ipairs(scrollList:GetChildren()) do
        if c:IsA(_kdsdc({177,128,157,145,167,144,145,145,138,139})) then c:Destroy() end
    end
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local ub = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
            ub.Size = UDim2.new(1, -4, 0, 30); ub.BackgroundColor3 = Color3.fromRGB(38,30,30)
            ub.Text = _kdsdc({197,197,21,122,122,71,197}) .. p.Name .. _kdsdc({197,205,165}) .. p.DisplayName .. _kdsdc({204})
            ub.Font = Enum.Font.Gotham; ub.TextSize = 12; ub.TextColor3 = Color3.new(1,1,1)
            ub.TextXAlignment = Enum.TextXAlignment.Left; ub.ZIndex = 2; ub.Parent = scrollList
            Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), ub).CornerRadius = UDim.new(0, 4)
            ub.MouseEnter:Connect(function()
                sndHover()
                TweenService:Create(ub, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(60,42,42)}):Play()
            end)
            ub.MouseLeave:Connect(function()
                TweenService:Create(ub, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(38,30,30)}):Play()
            end)
            ub.MouseButton1Click:Connect(function()
                sndClick()
                _G.TargetCloneUsername = p.Name; _G.SkinChangerEnabled = true
                ApplySkinChanger()
                ub.BackgroundColor3 = Color3.fromRGB(160,22,22)
                task.delay(0.4, function() if ub.Parent then ub.BackgroundColor3 = Color3.fromRGB(38,30,30) end end)
            end)
        end
    end
end
Players.PlayerAdded:Connect(RefreshUserList)
Players.PlayerRemoving:Connect(RefreshUserList)
task.spawn(RefreshUserList)

CreateSection(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({7,113,101,7,113,101,197,170,183,197,164,182,182,160,177,197,172,161,197,7,113,101,7,113,101}))
CreateTextBox(P[_kdsdc({182,174,172,171,197,166,173,164,171,162,160,183})], _kdsdc({182,141,140,151,145,202,181,132,139,145,150,197,164,150,150,128,145,197,172,161,197,205,139,144,136,135,128,151,150,197,138,139,137,156,204}), function(text)
    local id = tonumber(text)
    if id then
        _G.SelectedSkinAssetID = id; _G.TargetCloneUsername = _kdsdc({}); _G.SkinChangerEnabled = true
        ApplySkinChanger()
    end
end)




CreateSection(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({7,113,101,7,113,101,197,160,182,181,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,168,132,150,145,128,151,197,182,146,140,145,134,141}), true, function(v) _G.ESP_Enabled = v end, _kdsdc({160,182,181,186,160,139,132,135,137,128,129}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,167,138,157,128,150}), true, function(v) _G.ESP_Boxes = v end, _kdsdc({160,182,181,186,167,138,157,128,150}))
local boxBtn
boxBtn = CreateButton(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({167,138,157,197,182,145,156,137,128,223,197,166,138,151,139,128,151,197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204}), function()
    _G.ESP_BoxStyle = (_G.ESP_BoxStyle == _kdsdc({166,138,151,139,128,151})) and _kdsdc({163,144,137,137}) or _kdsdc({166,138,151,139,128,151})
    boxBtn.Text = _kdsdc({167,138,157,197,182,145,156,137,128,223,197}) .. _G.ESP_BoxStyle .. _kdsdc({197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204})
end, Color3.fromRGB(80,32,32))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({167,138,157,197,202,197,160,182,181,197,166,138,137,138,151}), _G.ESP_Color, function(v) _G.ESP_Color = v end, false, _kdsdc({160,182,181,186,166,138,137,138,151}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({169,140,139,128,197,177,141,140,134,142,139,128,150,150}), 1, 6, 1, function(v) _G.ESP_Thickness = v end, _kdsdc({160,182,181,186,177,141,140,134,142,139,128,150,150}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({167,138,157,197,163,140,137,137}), false, function(v) _G.BoxFill = v end, _kdsdc({167,138,157,163,140,137,137}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,177,151,132,134,128,151,150}), false, function(v) _G.ESP_Tracers = v end, _kdsdc({160,182,181,186,177,151,132,134,128,151,150}))
local snapBtn
snapBtn = CreateButton(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({182,139,132,149,137,140,139,128,197,170,151,140,130,140,139,223,197,167,138,145,145,138,136}), function()
    if _G.SnaplineOrigin == _kdsdc({167,138,145,145,138,136}) then _G.SnaplineOrigin = _kdsdc({177,138,149}); snapBtn.Text = _kdsdc({182,139,132,149,137,140,139,128,197,170,151,140,130,140,139,223,197,177,138,149})
    elseif _G.SnaplineOrigin == _kdsdc({177,138,149}) then _G.SnaplineOrigin = _kdsdc({168,138,144,150,128}); snapBtn.Text = _kdsdc({182,139,132,149,137,140,139,128,197,170,151,140,130,140,139,223,197,168,138,144,150,128})
    else _G.SnaplineOrigin = _kdsdc({167,138,145,145,138,136}); snapBtn.Text = _kdsdc({182,139,132,149,137,140,139,128,197,170,151,140,130,140,139,223,197,167,138,145,145,138,136}) end
end, Color3.fromRGB(80,32,32))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,171,132,136,128,150}), true, function(v) _G.ESP_Names = v end, _kdsdc({160,182,181,186,171,132,136,128,150}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,161,140,150,145,132,139,134,128}), true, function(v) _G.ESP_Distance = v end, _kdsdc({160,182,181,186,161,140,150,145,132,139,134,128}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,173,128,132,137,145,141,197,167,132,151}), true, function(v) _G.ESP_HealthBar = v end, _kdsdc({160,182,181,186,173,128,132,137,145,141,167,132,151}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,173,128,132,137,145,141,197,177,128,157,145}), false, function(v) _G.ESP_HealthText = v end, _kdsdc({160,182,181,186,173,128,132,137,145,141,177,128,157,145}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,182,142,128,137,128,145,138,139}), true, function(v) _G.ESP_Skeleton = v end, _kdsdc({160,182,181,186,182,142,128,137,128,145,138,139}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,173,128,132,129,197,161,138,145}), true, function(v) _G.ESP_HeadDot = v end, _kdsdc({160,182,181,186,173,128,132,129,161,138,145}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,173,128,137,129,197,178,128,132,149,138,139}), false, function(v) _G.ESP_Weapon = v end, _kdsdc({160,182,181,186,178,128,132,149,138,139}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({170,131,131,200,150,134,151,128,128,139,197,164,151,151,138,146,150}), false, function(v) _G.ESP_Arrows = v end, _kdsdc({160,182,181,186,164,151,151,138,146,150}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({179,140,150,140,135,137,128,197,166,141,128,134,142,197,166,138,137,138,151}), false, function(v) _G.ESP_VisCheck = v end, _kdsdc({160,182,181,186,179,140,150,166,141,128,134,142}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({179,140,150,140,135,137,128,197,166,138,137,138,151}), _G.ESP_VisColor, function(v) _G.ESP_VisColor = v end, false, _kdsdc({160,182,181,186,179,140,150,166,138,137,138,151}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({173,140,129,128,197,177,128,132,136,136,132,145,128,150}), false, function(v) _G.ESP_TeamCheck = v end, _kdsdc({160,182,181,186,177,128,132,136,166,141,128,134,142}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({182,128,149,132,151,132,145,128,197,177,128,132,136,136,132,145,128,197,166,138,137,138,151}), false, function(v) _G.ESP_TeamColors = v end, _kdsdc({160,182,181,186,177,128,132,136,166,138,137,138,151,150}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({177,128,132,136,136,132,145,128,197,166,138,137,138,151}), _G.ESP_MateColor, function(v) _G.ESP_MateColor = v end, false, _kdsdc({160,182,181,186,168,132,145,128,166,138,137,138,151}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({160,182,181,197,168,132,157,197,161,140,150,145,132,139,134,128}), 100, 5000, 2500, function(v) _G.ESP_MaxDist = v end, _kdsdc({160,182,181,186,168,132,157,161,140,150,145}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({177,128,157,145,197,182,140,159,128}), 10, 22, 14, function(v) _G.ESP_TextSize = v end, _kdsdc({160,182,181,186,177,128,157,145,182,140,159,128}))

CreateSection(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({7,113,101,7,113,101,197,182,166,183,160,160,171,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({178,132,145,128,151,136,132,151,142}), false, function(v) _G.Watermark = v end, _kdsdc({178,132,145,128,151,136,132,151,142}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,151,138,150,150,141,132,140,151}), false, function(v) _G.Crosshair = v end, _kdsdc({166,151,138,150,150,141,132,140,151}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,151,138,150,150,141,132,140,151,197,166,138,137,138,151}), _G.CrosshairColor, function(v) _G.CrosshairColor = v end, false, _kdsdc({166,151,138,150,150,141,132,140,151,166,138,137,138,151}))

CreateSection(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({7,113,101,7,113,101,197,183,164,172,171,167,170,178,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({183,132,140,139,135,138,146,197,160,182,181}), false, function(v) _G.RainbowESP = v end, _kdsdc({183,132,140,139,135,138,146,160,182,181}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({183,132,140,139,135,138,146,197,182,149,128,128,129}), 0.2, 5, 1, function(v) _G.RainbowSpeed = v end, _kdsdc({183,132,140,139,135,138,146,182,149,128,128,129}))

CreateSection(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({7,113,101,7,113,101,197,166,173,164,168,182,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,141,132,136,150,197,160,139,132,135,137,128,129}), false, function(v) _G.ChamsEnabled = v end, _kdsdc({166,141,132,136,150,160,139,132,135,137,128,129}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,141,132,136,150,197,163,140,137,137}), _G.ChamsFill, function(v) _G.ChamsFill = v end, false, _kdsdc({166,141,132,136,150,163,140,137,137}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,141,132,136,150,197,170,144,145,137,140,139,128}), _G.ChamsOutline, function(v) _G.ChamsOutline = v end, false, _kdsdc({166,141,132,136,150,170,144,145,137,140,139,128}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({163,140,137,137,197,177,151,132,139,150,149,132,151,128,139,134,156}), 0, 1, 0.5, function(v) _G.ChamsFillTrans = v end, _kdsdc({166,141,132,136,150,163,140,137,137,177,151,132,139,150}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({170,144,145,137,140,139,128,197,177,151,132,139,150,149,132,151,128,139,134,156}), 0, 1, 0, function(v) _G.ChamsOutlineTrans = v end, _kdsdc({166,141,132,136,150,170,144,145,137,140,139,128,177,151,132,139,150}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,141,132,136,150,197,164,137,146,132,156,150,200,170,139,200,177,138,149}), true, function(v) _G.ChamsDepth = v end, _kdsdc({166,141,132,136,150,161,128,149,145,141}))

CreateSection(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({7,113,101,7,113,101,197,166,170,169,170,183,182,197,7,113,101,7,113,101}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({171,132,136,128,197,166,138,137,138,151}), _G.Name_Color, function(v) _G.Name_Color = v end, true, _kdsdc({171,132,136,128,186,166,138,137,138,151}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({182,142,128,137,128,145,138,139,197,166,138,137,138,151}), _G.Skeleton_Color, function(v) _G.Skeleton_Color = v end, true, _kdsdc({182,142,128,137,128,145,138,139,186,166,138,137,138,151}))
CreateColorPicker(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({161,140,150,145,132,139,134,128,197,166,138,137,138,151}), _G.Dist_Color, function(v) _G.Dist_Color = v end, true, _kdsdc({161,140,150,145,186,166,138,137,138,151}))




CreateSection(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({7,113,101,7,113,101,197,182,181,160,160,161,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({182,149,128,128,129,197,173,132,134,142}), false, function(v) _G.SpeedEnabled = v end, _kdsdc({182,149,128,128,129,160,139,132,135,137,128,129}))
CreateSlider(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({182,149,128,128,129,197,179,132,137,144,128}), 16, 500, 85, function(v) _G.SpeedValue = v end, _kdsdc({182,149,128,128,129,179,132,137,144,128}))

CreateSection(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({7,113,101,7,113,101,197,163,169,188,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({167,156,149,132,150,150,197,163,137,156}), false, function(v) _G.FlyEnabled = v end, _kdsdc({163,137,156,160,139,132,135,137,128,129}))
CreateSlider(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({163,137,156,197,182,149,128,128,129}), 10, 500, 50, function(v) _G.FlySpeed = v end, _kdsdc({163,137,156,182,149,128,128,129}))
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({163,137,156,197,171,138,134,137,140,149}), false, function(v) _G.FlyNoclip = v end, _kdsdc({163,137,156,171,138,134,137,140,149}))

CreateSection(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({7,113,101,7,113,101,197,175,176,168,181,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({172,139,131,140,139,140,145,128,197,175,144,136,149}), false, function(v) _G.InfiniteJump = v end, _kdsdc({172,139,131,140,139,140,145,128,175,144,136,149}))
CreateSlider(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({175,144,136,149,197,181,138,146,128,151}), 50, 500, 50, function(v) _G.JumpPower = v end, _kdsdc({175,144,136,149,181,138,146,128,151}))

CreateSection(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({7,113,101,7,113,101,197,181,173,188,182,172,166,182,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({171,138,134,137,140,149}), false, function(v)
    _G.Noclip = v
    if not v then
        for part, orig in pairs(NoclipBackup) do
            if part and part.Parent then pcall(function() part.CanCollide = orig end) end
        end
        NoclipBackup = {}
    end
end)
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({162,151,132,147,140,145,156,197,170,147,128,151,151,140,129,128}), false, function(v)
    _G.GravityOverride = v
    if not v then pcall(function() workspace.Gravity = WorldBackup.Gravity end) end
end)
CreateSlider(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({162,151,132,147,140,145,156}), 0, 500, 196, function(v) _G.Gravity = v end, _kdsdc({162,151,132,147,140,145,156}))
CreateToggle(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({167,138,129,156,197,177,151,132,139,150,149,132,151,128,139,134,156}), false, function(v)
    _G.TransparencyOverride = v
    if not v then
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then pcall(function() part.LocalTransparencyModifier = 0 end) end
            end
        end
    end
end)
CreateSlider(P[_kdsdc({181,169,164,188,160,183})], _kdsdc({177,151,132,139,150,149,132,151,128,139,134,156,197,179,132,137,144,128}), 0, 1, 0, function(v) _G.Transparency = v end, _kdsdc({177,151,132,139,150,149,132,151,128,139,134,156}))




CreateSection(P[_kdsdc({168,172,182,166})], _kdsdc({7,113,101,7,113,101,197,166,170,168,167,164,177,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({173,140,145,135,138,157,197,160,157,149,132,139,129,128,151}), false, function(v)
    _G.HitboxEnabled = v
    if not v then
        for _, p in pairs(Players:GetPlayers()) do removeHitbox(p) end
    end
end)
CreateSlider(P[_kdsdc({168,172,182,166})], _kdsdc({173,140,145,135,138,157,197,182,140,159,128}), 5, 100, 50, function(v) _G.HitboxSize = v end, _kdsdc({173,140,145,135,138,157,182,140,159,128}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({183,132,149,140,129,197,163,140,151,128}), false, function(v) _G.RapidFire = v end, _kdsdc({183,132,149,140,129,163,140,151,128}))
CreateSlider(P[_kdsdc({168,172,182,166})], _kdsdc({183,132,149,140,129,197,163,140,151,128,197,161,128,137,132,156}), 0, 0.5, 0, function(v) _G.RapidFireDelay = v end, _kdsdc({183,132,149,140,129,163,140,151,128,161,128,137,132,156}))

CreateSection(P[_kdsdc({168,172,182,166})], _kdsdc({7,113,101,7,113,101,197,164,176,177,170,168,164,177,172,170,171,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({164,144,145,138,200,166,137,140,134,142,128,151}), false, function(v) _G.AutoClicker = v end, _kdsdc({164,144,145,138,166,137,140,134,142,128,151}))
CreateSlider(P[_kdsdc({168,172,182,166})], _kdsdc({164,144,145,138,200,166,137,140,134,142,197,161,128,137,132,156}), 0.02, 1, 0.1, function(v) _G.AutoClickerDelay = v end, _kdsdc({164,144,145,138,166,137,140,134,142,128,151,161,128,137,132,156}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({166,137,140,134,142,197,177,128,137,128,149,138,151,145}), false, function(v) _G.ClickTP = v end, _kdsdc({166,137,140,134,142,177,181}))

CreateSection(P[_kdsdc({168,172,182,166})], _kdsdc({7,113,101,7,113,101,197,173,176,161,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({182,141,138,146,197,163,181,182}), false, function(v) _G.ShowFPS = v end, _kdsdc({182,141,138,146,163,181,182}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({182,141,138,146,197,181,140,139,130}), false, function(v) _G.ShowPing = v end, _kdsdc({182,141,138,146,181,140,139,130}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({173,140,129,128,197,170,145,141,128,151,197,181,137,132,156,128,151,150}), false, function(v)
    _G.HidePlayers = v
    if not v then
        for decal, trans in pairs(HideBackup) do
            if decal and decal.Parent then pcall(function() decal.Transparency = trans end) end
        end
        HideBackup = {}
    end
end)
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({161,128,150,156,139,134,197,205,131,151,128,128,159,128,197,149,138,150,204}), false, function(v) _G.Desync = v end, _kdsdc({161,128,150,156,139,134}))

CreateSection(P[_kdsdc({168,172,182,166})], _kdsdc({7,113,101,7,113,101,197,168,170,179,160,168,160,171,177,197,7,113,101,7,113,101}))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({177,128,137,128,149,138,151,145,197,177,138,197,168,138,144,150,128,197,205,177,197,142,128,156,204}), function()
    local mouse = LocalPlayer:GetMouse()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
    if hrp and mouse.Hit then hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0)) end
end, Color3.fromRGB(60,35,35))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({183,128,150,128,145,197,166,141,132,151,132,134,145,128,151}), function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
    if hum then hum.Health = 0 end
end, Color3.fromRGB(90,22,22))

CreateSection(P[_kdsdc({168,172,182,166})], _kdsdc({7,113,101,7,113,101,197,176,177,172,169,172,177,188,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({164,139,145,140,200,164,163,174}), false, function(v) _G.AntiAFK = v end, _kdsdc({164,139,145,140,164,163,174}))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({183,128,143,138,140,139,197,182,128,151,147,128,151}), function()
    
    task.spawn(function()
        local ok, ts = pcall(function() return game:GetService(_kdsdc({177,128,137,128,149,138,151,145,182,128,151,147,140,134,128})) end)
        if ok and ts then
            pcall(function() ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
        end
    end)
end, Color3.fromRGB(60,30,30))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({182,128,151,147,128,151,197,173,138,149}), function()
    task.spawn(function()
        local ok1, ts = pcall(function() return game:GetService(_kdsdc({177,128,137,128,149,138,151,145,182,128,151,147,140,134,128})) end)
        local ok2, hs = pcall(function() return game:GetService(_kdsdc({173,145,145,149,182,128,151,147,140,134,128})) end)
        if not ok1 or not ok2 then return end
        local ok3, result = pcall(function()
            return hs:JSONDecode(game:HttpGet(_kdsdc({141,145,145,149,150,223,202,202,130,132,136,128,150,203,151,138,135,137,138,157,203,134,138,136,202,147,212,202,130,132,136,128,150,202})..game.PlaceId.._kdsdc({202,150,128,151,147,128,151,150,202,181,144,135,137,140,134,218,150,138,151,145,170,151,129,128,151,216,164,150,134,195,137,140,136,140,145,216,212,213,213})))
        end)
        if ok3 and result and result.data then
            for _, s in ipairs(result.data) do
                if s.id ~= game.JobId and s.playing < s.maxPlayers then
                    pcall(function() ts:TeleportToPlaceInstance(game.PlaceId, s.id, LocalPlayer) end); return
                end
            end
        end
    end)
end, Color3.fromRGB(60,30,30))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({166,138,149,156,197,162,132,136,128,197,169,140,139,142}), function()
    if setclipboard then setclipboard(_kdsdc({141,145,145,149,150,223,202,202,146,146,146,203,151,138,135,137,138,157,203,134,138,136,202,130,132,136,128,150,202}) .. game.PlaceId) end
end, Color3.fromRGB(60,30,30))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({166,138,149,156,197,178,128,135,150,140,145,128,197,169,140,139,142}), function()
    if setclipboard then setclipboard(_kdsdc({141,145,145,149,150,223,202,202,142,129,150,128,151,147,140,134,128,150,212,203,130,140,145,141,144,135,203,140,138,202,166,176,174,176,183,200,174,161,202})) end
end, Color3.fromRGB(130,22,22))
CreateButton(P[_kdsdc({168,172,182,166})], _kdsdc({166,138,149,156,197,161,140,150,134,138,151,129,197,169,140,139,142}), function()
    if setclipboard then setclipboard(_kdsdc({141,145,145,149,150,223,202,202,129,140,150,134,138,151,129,203,130,130,202,159,151,168,149,221,159,146,141,166,178})) end
end, Color3.fromRGB(100,22,22))




CreateSection(P[_kdsdc({178,170,183,169,161})], _kdsdc({7,113,101,7,113,101,197,169,172,162,173,177,172,171,162,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({163,144,137,137,135,151,140,130,141,145}), false, function(v)
    _G.Fullbright = v
    if not v and not _G.WorldOverrides then restoreWorld() end
end)
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({160,139,132,135,137,128,197,178,138,151,137,129,197,170,147,128,151,151,140,129,128,150}), false, function(v)
    _G.WorldOverrides = v
    if not v then restoreWorld() end
end)
CreateSlider(P[_kdsdc({178,170,183,169,161})], _kdsdc({167,151,140,130,141,145,139,128,150,150}), 0, 5, 2, function(v) _G.WorldBrightness = v end, _kdsdc({178,138,151,137,129,167,151,140,130,141,145,139,128,150,150}))
CreateColorPicker(P[_kdsdc({178,170,183,169,161})], _kdsdc({164,136,135,140,128,139,145}), _G.WorldAmbient, function(v) _G.WorldAmbient = v end, false, _kdsdc({178,138,151,137,129,164,136,135,140,128,139,145}))
CreateColorPicker(P[_kdsdc({178,170,183,169,161})], _kdsdc({170,144,145,129,138,138,151,197,164,136,135,140,128,139,145}), _G.WorldOutdoorAmbient, function(v) _G.WorldOutdoorAmbient = v end, false, _kdsdc({178,138,151,137,129,170,144,145,129,138,138,151,164,136,135,140,128,139,145}))
CreateSlider(P[_kdsdc({178,170,183,169,161})], _kdsdc({166,137,138,134,142,197,177,140,136,128}), 0, 24, 14, function(v) _G.WorldClockTime = v end, _kdsdc({178,138,151,137,129,166,137,138,134,142,177,140,136,128}))

CreateSection(P[_kdsdc({178,170,183,169,161})], _kdsdc({7,113,101,7,113,101,197,163,170,162,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({183,128,136,138,147,128,197,163,138,130}), false, function(v)
    _G.NoFog = v
    if not v then
        Lighting.FogEnd = WorldBackup.FogEnd
        Lighting.FogColor = WorldBackup.FogColor
    end
end)
CreateSlider(P[_kdsdc({178,170,183,169,161})], _kdsdc({163,138,130,197,160,139,129}), 0, 100000, 100000, function(v) _G.WorldFogEnd = v end, _kdsdc({178,138,151,137,129,163,138,130,160,139,129}))
CreateColorPicker(P[_kdsdc({178,170,183,169,161})], _kdsdc({163,138,130,197,166,138,137,138,151}), _G.WorldFogColor, function(v) _G.WorldFogColor = v end, false, _kdsdc({178,138,151,137,129,163,138,130,166,138,137,138,151}))

CreateSection(P[_kdsdc({178,170,183,169,161})], _kdsdc({7,113,101,7,113,101,197,160,163,163,160,166,177,182,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({183,128,136,138,147,128,197,181,138,150,145,200,181,151,138,134,128,150,150,140,139,130}), false, function(v)
    _G.NoPostFX = v
    if not v then restorePostFX() end
end)
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({161,140,150,132,135,137,128,197,181,132,151,145,140,134,137,128,150}), false, function(v)
    _G.NoParticles = v
    if not v then restoreParticles() end
end)
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({161,140,150,132,135,137,128,197,161,128,134,132,137,150,202,177,128,157,145,144,151,128,150}), false, function(v)
    _G.NoDecals = v
    if not v then restoreDecals() end
end)

CreateSection(P[_kdsdc({178,170,183,169,161})], _kdsdc({7,113,101,7,113,101,197,166,170,169,170,183,197,166,170,183,183,160,166,177,172,170,171,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({178,170,183,169,161})], _kdsdc({166,166,197,160,139,132,135,137,128,129}), false, function(v)
    _G.WorldCC_Enabled = v
    if not v then
        local cc = Lighting:FindFirstChild(_kdsdc({166,144,142,144,151,166,166})); if cc then cc:Destroy() end
    end
end)
CreateSlider(P[_kdsdc({178,170,183,169,161})], _kdsdc({166,166,197,167,151,140,130,141,145,139,128,150,150}), -1, 1, 0, function(v) _G.WorldCC_Brightness = v end, _kdsdc({178,138,151,137,129,166,166,186,167,151,140,130,141,145,139,128,150,150}))
CreateSlider(P[_kdsdc({178,170,183,169,161})], _kdsdc({166,166,197,166,138,139,145,151,132,150,145}), -1, 1, 0, function(v) _G.WorldCC_Contrast = v end, _kdsdc({178,138,151,137,129,166,166,186,166,138,139,145,151,132,150,145}))
CreateSlider(P[_kdsdc({178,170,183,169,161})], _kdsdc({166,166,197,182,132,145,144,151,132,145,140,138,139}), -1, 1, 0, function(v) _G.WorldCC_Saturation = v end, _kdsdc({178,138,151,137,129,166,166,186,182,132,145,144,151,132,145,140,138,139}))








local GameName = tostring(game.PlaceId)

local sInfo = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
sInfo.Size = UDim2.new(1,-10,0,60); sInfo.Text = _kdsdc({182,160,183,179,160,183,223,197}) .. GameName .. _kdsdc({239,172,161,223,197}) .. game.JobId
sInfo.TextColor3 = Color3.fromRGB(255,110,110); sInfo.BackgroundTransparency = 1
sInfo.Font = Enum.Font.Gotham; sInfo.TextSize = 12; sInfo.TextWrapped = true; sInfo.ZIndex = 2; sInfo.Parent = P[_kdsdc({169,164,162,162,160,183})]

local lagStatus = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
lagStatus.Size = UDim2.new(1,-10,0,30); lagStatus.Text = _kdsdc({182,177,164,177,176,182,223,197,172,161,169,160})
lagStatus.TextColor3 = Color3.new(1,1,1); lagStatus.BackgroundTransparency = 1
lagStatus.Font = Enum.Font.GothamBold; lagStatus.TextSize = 15; lagStatus.ZIndex = 2; lagStatus.Parent = P[_kdsdc({169,164,162,162,160,183})]

local lagNote = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
lagNote.Size = UDim2.new(1,-10,0,36); lagNote.Text = _kdsdc({7,127,69,197,169,138,134,132,137,200,138,139,137,156,197,136,138,129,128})
lagNote.TextColor3 = Color3.fromRGB(255,200,80); lagNote.BackgroundTransparency = 1
lagNote.Font = Enum.Font.Gotham; lagNote.TextSize = 11; lagNote.TextWrapped = true; lagNote.ZIndex = 2; lagNote.Parent = P[_kdsdc({169,164,162,162,160,183})]

CreateButton(P[_kdsdc({169,164,162,162,160,183})], _kdsdc({182,177,164,183,177,197,182,160,183,179,160,183,197,169,164,162}), function()
    _G.ServerLagAttack = true; lagStatus.Text = _kdsdc({182,177,164,177,176,182,223,197,169,164,162,162,172,171,162}); lagStatus.TextColor3 = Color3.new(1,0,0)
end, Color3.fromRGB(170,0,0))
CreateButton(P[_kdsdc({169,164,162,162,160,183})], _kdsdc({182,177,170,181,197,182,160,183,179,160,183,197,169,164,162}), function()
    _G.ServerLagAttack = false; lagStatus.Text = _kdsdc({182,177,164,177,176,182,223,197,172,161,169,160}); lagStatus.TextColor3 = Color3.new(1,1,1)
end, Color3.fromRGB(60,22,22))
CreateSlider(P[_kdsdc({169,164,162,162,160,183})], _kdsdc({172,139,145,128,139,150,140,145,156}), 1, 15, 6, function(v) _G.LagRate = v end, _kdsdc({169,132,130,183,132,145,128}))
CreateSlider(P[_kdsdc({169,164,162,162,160,183})], _kdsdc({177,140,134,142,197,151,132,145,128,197,205,136,150,204}), 30, 500, 100, function(v) _G.LagTickMs = v end, _kdsdc({169,132,130,177,140,134,142,168,150}))




CreateSection(P[_kdsdc({162,170,161,168,170,161,160})], _kdsdc({7,113,101,7,113,101,197,162,170,161,168,170,161,160,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({162,170,161,168,170,161,160})], _kdsdc({162,138,129,197,168,138,129,128}), false, function(v) _G.GodMode = v end, _kdsdc({162,138,129,168,138,129,128}))
CreateToggle(P[_kdsdc({162,170,161,168,170,161,160})], _kdsdc({164,139,145,140,200,166,141,128,132,145,197,167,156,149,132,150,150}), true, function(v) _G.GodModeBypass = v end, _kdsdc({162,138,129,168,138,129,128,167,156,149,132,150,150}))




CreateSection(P[_kdsdc({171,164,168,160,197,177,164,162})], _kdsdc({7,113,101,7,113,101,197,166,176,182,177,170,168,197,177,164,162,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({171,164,168,160,197,177,164,162})], _kdsdc({166,144,150,145,138,136,197,166,176,174,176,183,197,164,172,169,160,197,177,132,130}), false, function(v)
    _G.CustomCukurName = v; UpdateClientNameTag(LocalPlayer, _G.CustomCukurName, _G.CustomTagNameText)
end)
CreateTextBox(P[_kdsdc({171,164,168,160,197,177,164,162})], _kdsdc({177,156,149,128,197,139,128,146,197,139,132,136,128,197,195,197,149,151,128,150,150,197,160,139,145,128,151}), function(text)
    _G.CustomTagNameText = text; UpdateClientNameTag(LocalPlayer, _G.CustomCukurName, _G.CustomTagNameText)
end)






local PLAYLIST = {
    { url = _kdsdc({141,145,145,149,150,223,202,202,131,140,137,128,150,203,134,132,145,135,138,157,203,136,138,128,202,148,147,159,149,151,145,203,138,130,130}), file = _kdsdc({142,129,186,150,138,139,130,212,203,138,130,130}), name = _kdsdc({179,172,160,169,197,181,164,183,164,197,160,168,170,214,214,197,189,197,174,170,169,175,164,162,170,169,161,182,177,160,172,171}) },
    { url = _kdsdc({141,145,145,149,150,223,202,202,131,140,137,128,150,203,134,132,145,135,138,157,203,136,138,128,202,211,130,131,132,150,136,203,138,130,130}), file = _kdsdc({142,129,186,150,138,139,130,215,203,138,130,130}), name = _kdsdc({178,172,160,197,168,164,166,173,160,197,172,166,173,197,181,164,183,164,197,174,169,164,183,197,162,173,170,182,177,197,211,212}) },
    { url = _kdsdc({141,145,145,149,150,223,202,202,131,140,137,128,150,203,134,132,145,135,138,157,203,136,138,128,202,137,132,146,209,214,146,203,138,130,130}), file = _kdsdc({142,129,186,150,138,139,130,214,203,138,130,130}), name = _kdsdc({174,164,169,167,33,85,168,197,38,98,176,174,176,183,194,161,164})                  },
    { url = _kdsdc({141,145,145,149,150,223,202,202,131,140,137,128,150,203,134,132,145,135,138,157,203,136,138,128,202,149,214,151,138,143,220,203,138,130,130}), file = _kdsdc({142,129,186,150,138,139,130,209,203,138,130,130}), name = _kdsdc({173,160,188,160,166,164,171,172,197,188,170,174})                     },
}
local cachedAssets   = {}   
local currentTrack   = 1
local musicPlaying   = false   
local scrubDragging  = false

local musicSound = Instance.new(_kdsdc({182,138,144,139,129}))
musicSound.Volume = 0.5
musicSound.Looped = false
musicSound.Parent = SoundService


task.spawn(function()
    for i, track in ipairs(PLAYLIST) do
        if not isfile(track.file) then
            local ok, data = pcall(function() return game:HttpGet(track.url) end)
            if ok and data and #data > 1000 then
                writefile(track.file, data)
            end
        end
        local ok2, asset = pcall(function() return getcustomasset(track.file) end)
        if ok2 and asset then cachedAssets[i] = asset end
        task.wait(0.1)
    end
end)

local function loadAndPlay(idx)
    currentTrack = ((idx - 1) % #PLAYLIST) + 1
    local track  = PLAYLIST[currentTrack]
    
    pcall(function()
        if TitleLabel then TitleLabel.Text = track.name; TitleLabel.Position = UDim2.new(0,0,0,0) end
        if TrackNum   then TrackNum.Text   = currentTrack .. _kdsdc({202}) .. #PLAYLIST end
    end)
    local wasPlaying = musicPlaying  
    if cachedAssets[currentTrack] then
        musicSound.SoundId = cachedAssets[currentTrack]
        musicSound.TimePosition = 0
        if wasPlaying then
            pcall(function() musicSound:Play() end)
        end
    else
        task.spawn(function()
            for _ = 1, 60 do
                task.wait(0.5)
                if cachedAssets[currentTrack] then
                    musicSound.SoundId = cachedAssets[currentTrack]
                    musicSound.TimePosition = 0
                    if wasPlaying then
                        pcall(function() musicSound:Play() end)
                    end
                    pcall(function()
                        if TitleLabel then TitleLabel.Text = track.name; TitleLabel.Position = UDim2.new(0,0,0,0) end
                        if TrackNum   then TrackNum.Text   = currentTrack .. _kdsdc({202}) .. #PLAYLIST end
                    end)
                    break
                end
            end
        end)
    end
    return track
end


local _pendingAutoAdvance = false
musicSound.Ended:Connect(function()
    _pendingAutoAdvance = true
end)


task.spawn(function()
    
    local ok, asset
    for _ = 1, 60 do
        if isfile(PLAYLIST[1].file) then
            ok, asset = pcall(function() return getcustomasset(PLAYLIST[1].file) end)
            if ok and asset then
                cachedAssets[1] = asset
                break
            end
        else
            local ok2, data = pcall(function() return game:HttpGet(PLAYLIST[1].url) end)
            if ok2 and data and #data > 1000 then
                writefile(PLAYLIST[1].file, data)
            end
        end
        task.wait(0.5)
    end
    
    if cachedAssets[1] then
        currentTrack = 1
        musicSound.SoundId = cachedAssets[1]
        musicSound.TimePosition = 0
        pcall(function()
            if TitleLabel then TitleLabel.Text = PLAYLIST[1].name; TitleLabel.Position = UDim2.new(0,0,0,0) end
            if TrackNum   then TrackNum.Text   = _kdsdc({212,202}) .. #PLAYLIST end
            if PlayPause  then PlayPause.Text  = _kdsdc({7,115,83}) end
        end)
    end
end)


local MusicBar = Instance.new(_kdsdc({163,151,132,136,128}))
MusicBar.Size             = UDim2.new(1, -30, 0, 92)
MusicBar.Position         = UDim2.new(0, 15, 1, -102)
MusicBar.BackgroundColor3 = Color3.fromRGB(14, 4, 4)
MusicBar.BorderSizePixel  = 0
MusicBar.ZIndex           = 8
MusicBar.Parent           = Main
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), MusicBar).CornerRadius = UDim.new(0, 8)

local mbStroke = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), MusicBar)
mbStroke.Color       = Color3.fromRGB(180, 15, 15)
mbStroke.Thickness   = 1.5
mbStroke.Transparency = 0.1


task.spawn(function()
    while MusicBar.Parent do
        TweenService:Create(mbStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.6}):Play()
        task.wait(1.2)
        TweenService:Create(mbStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.05}):Play()
        task.wait(1.2)
    end
end)


local MusicIcon = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
MusicIcon.Size               = UDim2.new(0, 28, 0, 28)
MusicIcon.Position           = UDim2.new(0, 8, 0, 8)
MusicIcon.Text               = _kdsdc({7,124,79})
MusicIcon.Font               = Enum.Font.GothamBold
MusicIcon.TextSize           = 20
MusicIcon.TextColor3         = Color3.fromRGB(240, 35, 35)
MusicIcon.BackgroundTransparency = 1
MusicIcon.ZIndex             = 9
MusicIcon.Parent             = MusicBar

task.spawn(function()
    while MusicBar.Parent do
        if musicPlaying then
            TweenService:Create(MusicIcon, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {TextColor3 = Color3.fromRGB(255,80,80)}):Play()
            task.wait(0.4)
            TweenService:Create(MusicIcon, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {TextColor3 = Color3.fromRGB(180,15,15)}):Play()
            task.wait(0.4)
        else
            task.wait(0.3)
        end
    end
end)


TitleLabel = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
TitleLabel.Size               = UDim2.new(1, -44, 0, 22)
TitleLabel.Position           = UDim2.new(0, 38, 0, 6)
TitleLabel.Text               = PLAYLIST[1].name
TitleLabel.Font               = Enum.Font.GothamBold
TitleLabel.TextSize           = 12
TitleLabel.TextColor3         = Color3.fromRGB(240, 60, 60)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextXAlignment     = Enum.TextXAlignment.Left
TitleLabel.ClipsDescendants   = true
TitleLabel.ZIndex             = 9
TitleLabel.Parent             = MusicBar


local MarqueeClip = Instance.new(_kdsdc({163,151,132,136,128}))
MarqueeClip.Size             = UDim2.new(1, -44, 0, 22)
MarqueeClip.Position         = UDim2.new(0, 38, 0, 6)
MarqueeClip.BackgroundTransparency = 1
MarqueeClip.ClipsDescendants = true
MarqueeClip.ZIndex           = 9
MarqueeClip.Parent           = MusicBar
TitleLabel.Parent            = MarqueeClip
TitleLabel.Position          = UDim2.new(0, 0, 0, 0)
TitleLabel.Size              = UDim2.new(0, 300, 1, 0)

task.spawn(function()
    while MarqueeClip.Parent do
        if musicPlaying then
            local tw = TweenService:Create(TitleLabel, TweenInfo.new(5, Enum.EasingStyle.Linear), {Position = UDim2.new(0,-200,0,0)})
            tw:Play(); tw.Completed:Wait()
            TitleLabel.Position = UDim2.new(0,0,0,0)
        end
        task.wait(0.5)
    end
end)

local function updateTitle()
    TitleLabel.Text     = PLAYLIST[currentTrack].name
    TitleLabel.Position = UDim2.new(0, 0, 0, 0)
end


local ScrubBg = Instance.new(_kdsdc({163,151,132,136,128}))
ScrubBg.Size             = UDim2.new(1, -16, 0, 6)
ScrubBg.Position         = UDim2.new(0, 8, 0, 32)
ScrubBg.BackgroundColor3 = Color3.fromRGB(50, 10, 10)
ScrubBg.BorderSizePixel  = 0
ScrubBg.ZIndex           = 9
ScrubBg.Parent           = MusicBar
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), ScrubBg).CornerRadius = UDim.new(1, 0)

local ScrubFill = Instance.new(_kdsdc({163,151,132,136,128}))
ScrubFill.Size             = UDim2.new(0, 0, 1, 0)
ScrubFill.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
ScrubFill.BorderSizePixel  = 0
ScrubFill.ZIndex           = 10
ScrubFill.Parent           = ScrubBg
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), ScrubFill).CornerRadius = UDim.new(1, 0)


local ScrubBtn = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
ScrubBtn.Size             = UDim2.new(1, 0, 1, 10)
ScrubBtn.Position         = UDim2.new(0, 0, 0, -5)
ScrubBtn.BackgroundTransparency = 1
ScrubBtn.Text             = _kdsdc({})
ScrubBtn.ZIndex           = 11
ScrubBtn.Parent           = ScrubBg

local function seekFromMouse(x)
    local abs = ScrubBg.AbsoluteSize.X
    if abs <= 0 then return end
    local rel = math.clamp((x - ScrubBg.AbsolutePosition.X) / abs, 0, 1)
    if musicSound.TimeLength and musicSound.TimeLength > 0 then
        pcall(function() musicSound.TimePosition = rel * musicSound.TimeLength end)
    end
end


ScrubBtn.MouseButton1Down:Connect(function(x, _)
    scrubDragging = true; seekFromMouse(x)
end)
ScrubBtn.MouseButton1Up:Connect(function(_, _)
    scrubDragging = false
end)

UserInputService.InputChanged:Connect(function(input)
    if scrubDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        seekFromMouse(input.Position.X)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        scrubDragging = false
    end
end)


local ctrlY   = 46   
local ctrlH   = 28


local BtnPrev = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
BtnPrev.Size             = UDim2.new(0, 30, 0, ctrlH)
BtnPrev.Position         = UDim2.new(0, 8, 0, ctrlY)
BtnPrev.Text             = _kdsdc({7,114,101})
BtnPrev.Font             = Enum.Font.GothamBold
BtnPrev.TextSize         = 14
BtnPrev.TextColor3       = Color3.new(1,1,1)
BtnPrev.BackgroundColor3 = Color3.fromRGB(50,8,8)
BtnPrev.BorderSizePixel  = 0
BtnPrev.ZIndex           = 9
BtnPrev.Parent           = MusicBar
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), BtnPrev).CornerRadius = UDim.new(0, 6)
BtnPrev.MouseButton1Click:Connect(function()
    sndClick(); loadAndPlay(currentTrack - 1); updateTitle(); updateTrackNum()
end)
BtnPrev.MouseEnter:Connect(function() TweenService:Create(BtnPrev,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(120,15,15)}):Play() end)
BtnPrev.MouseLeave:Connect(function() TweenService:Create(BtnPrev,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(50,8,8)}):Play() end)


PlayPause = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
PlayPause.Size             = UDim2.new(0, 36, 0, ctrlH)
PlayPause.Position         = UDim2.new(0, 44, 0, ctrlY)
PlayPause.Text             = _kdsdc({7,106,93})
PlayPause.Font             = Enum.Font.GothamBold
PlayPause.TextSize         = 16
PlayPause.TextColor3       = Color3.new(1,1,1)
PlayPause.BackgroundColor3 = Color3.fromRGB(180,12,12)
PlayPause.BorderSizePixel  = 0
PlayPause.ZIndex           = 9
PlayPause.Parent           = MusicBar
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), PlayPause).CornerRadius = UDim.new(0, 6)
PlayPause.MouseButton1Click:Connect(function()
    sndClick()
    if musicPlaying then
        pcall(function() musicSound:Pause() end)
        PlayPause.Text = _kdsdc({7,115,83}); musicPlaying = false
    else
        
        if musicSound.IsPaused then
            pcall(function() musicSound:Resume() end)
        else
            pcall(function() musicSound:Play() end)
        end
        PlayPause.Text = _kdsdc({7,106,93}); musicPlaying = true
    end
end)
PlayPause.MouseEnter:Connect(function() TweenService:Create(PlayPause,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(240,25,25)}):Play() end)
PlayPause.MouseLeave:Connect(function() TweenService:Create(PlayPause,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(180,12,12)}):Play() end)


local BtnNext = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
BtnNext.Size             = UDim2.new(0, 30, 0, ctrlH)
BtnNext.Position         = UDim2.new(0, 86, 0, ctrlY)
BtnNext.Text             = _kdsdc({7,115,83})
BtnNext.Font             = Enum.Font.GothamBold
BtnNext.TextSize         = 14
BtnNext.TextColor3       = Color3.new(1,1,1)
BtnNext.BackgroundColor3 = Color3.fromRGB(50,8,8)
BtnNext.BorderSizePixel  = 0
BtnNext.ZIndex           = 9
BtnNext.Parent           = MusicBar
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), BtnNext).CornerRadius = UDim.new(0, 6)
BtnNext.MouseButton1Click:Connect(function()
    sndClick(); loadAndPlay(currentTrack + 1); updateTitle(); updateTrackNum()
end)
BtnNext.MouseEnter:Connect(function() TweenService:Create(BtnNext,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(120,15,15)}):Play() end)
BtnNext.MouseLeave:Connect(function() TweenService:Create(BtnNext,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(50,8,8)}):Play() end)


TrackNum = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
TrackNum.Size               = UDim2.new(0, 28, 0, ctrlH)
TrackNum.Position           = UDim2.new(0, 122, 0, ctrlY)
TrackNum.Text               = _kdsdc({212,202,209})
TrackNum.Font               = Enum.Font.GothamBold
TrackNum.TextSize           = 10
TrackNum.TextColor3         = Color3.fromRGB(160, 40, 40)
TrackNum.BackgroundTransparency = 1
TrackNum.ZIndex             = 9
TrackNum.Parent             = MusicBar

function updateTrackNum()
    TrackNum.Text = currentTrack .. _kdsdc({202}) .. #PLAYLIST
end


local VolLabel = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
VolLabel.Size               = UDim2.new(0, 24, 0, 14)
VolLabel.Position           = UDim2.new(1, -134, 0, ctrlY + 1)
VolLabel.Text               = _kdsdc({179,170,169})
VolLabel.Font               = Enum.Font.GothamBold
VolLabel.TextSize           = 9
VolLabel.TextColor3         = Color3.fromRGB(160,40,40)
VolLabel.BackgroundTransparency = 1
VolLabel.ZIndex             = 9
VolLabel.Parent             = MusicBar

local VolTrack = Instance.new(_kdsdc({163,151,132,136,128}))
VolTrack.Size             = UDim2.new(0, 90, 0, 6)
VolTrack.Position         = UDim2.new(1, -108, 0, ctrlY + 11)
VolTrack.BackgroundColor3 = Color3.fromRGB(50,10,10)
VolTrack.BorderSizePixel  = 0
VolTrack.ZIndex           = 9
VolTrack.Parent           = MusicBar
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), VolTrack).CornerRadius = UDim.new(1,0)

local VolFill = Instance.new(_kdsdc({163,151,132,136,128}))
VolFill.Size             = UDim2.new(0.5, 0, 1, 0)   
VolFill.BackgroundColor3 = Color3.fromRGB(210,20,20)
VolFill.BorderSizePixel  = 0
VolFill.ZIndex           = 10
VolFill.Parent           = VolTrack
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), VolFill).CornerRadius = UDim.new(1,0)


local VolKnob = Instance.new(_kdsdc({163,151,132,136,128}))
VolKnob.Size             = UDim2.new(0,12,0,12)
VolKnob.AnchorPoint      = Vector2.new(0.5,0.5)
VolKnob.Position         = UDim2.new(0.5,0,0.5,0)
VolKnob.BackgroundColor3 = Color3.fromRGB(255,60,60)
VolKnob.BorderSizePixel  = 0
VolKnob.ZIndex           = 11
VolKnob.Parent           = VolTrack
Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), VolKnob).CornerRadius = UDim.new(1,0)

local volDragging = false
local VOL_MAX = 5  
local function setVolFromX(x)
    local abs = VolTrack.AbsoluteSize.X
    if abs <= 0 then return end
    local rel = math.clamp((x - VolTrack.AbsolutePosition.X) / abs, 0, 1)
    musicSound.Volume = rel * VOL_MAX
    VolFill.Size      = UDim2.new(rel, 0, 1, 0)
    VolKnob.Position  = UDim2.new(rel, 0, 0.5, 0)
end

VolFill.Size     = UDim2.new(0.1, 0, 1, 0)
VolKnob.Position = UDim2.new(0.1, 0, 0.5, 0)
musicSound.Volume = 0.5

local VolBtn = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
VolBtn.Size             = UDim2.new(1, 0, 1, 14)
VolBtn.Position         = UDim2.new(0, 0, 0, -7)
VolBtn.BackgroundTransparency = 1
VolBtn.Text             = _kdsdc({})
VolBtn.ZIndex           = 12
VolBtn.Parent           = VolTrack

VolBtn.MouseButton1Down:Connect(function(x,_) volDragging=true; setVolFromX(x) end)
VolBtn.MouseButton1Up:Connect(function(_,_)   volDragging=false end)

UserInputService.InputChanged:Connect(function(input)
    if volDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        setVolFromX(input.Position.X)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        volDragging = false
    end
end)


task.spawn(function()
    while true do
        task.wait(0.1)
        
        if not scrubDragging and musicSound.TimeLength and musicSound.TimeLength > 0 then
            local pct = musicSound.TimePosition / musicSound.TimeLength
            ScrubFill.Size = UDim2.new(math.clamp(pct,0,1), 0, 1, 0)
        end
        
        if _pendingAutoAdvance then
            _pendingAutoAdvance = false
            task.defer(function()
                loadAndPlay(currentTrack + 1)
            end)
        end
        
        if musicSound.IsPlaying and PlayPause.Text == _kdsdc({7,115,83}) then
            PlayPause.Text = _kdsdc({7,106,93}); musicPlaying = true
        end
    end
end)






function UpdateClientNameTag(player, enabled, text)
    if not player then return end
    local pc = getChar(player)
    if not pc then return end
    local head = pc:FindFirstChild(_kdsdc({173,128,132,129})); if not head then return end
    if head:FindFirstChild(_kdsdc({166,144,142,144,151,176,139,140,147,128,151,150,132,137,177,132,130})) then head.CukurUniversalTag:Destroy() end
    if enabled then
        local bb = Instance.new(_kdsdc({167,140,137,137,135,138,132,151,129,162,144,140}))
        bb.Name = _kdsdc({166,144,142,144,151,176,139,140,147,128,151,150,132,137,177,132,130}); bb.Size = UDim2.new(0,220,0,60)
        bb.AlwaysOnTop = true; bb.StudsOffset = Vector3.new(0,2.8,0); bb.Parent = head
        local tl = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
        tl.Size = UDim2.new(1,0,1,0); tl.BackgroundTransparency = 1
        tl.Text = text .. _kdsdc({197,217,7,101,71,7,101,71,7,101,71,219}); tl.Font = Enum.Font.GothamBold; tl.TextSize = 21
        tl.TextColor3 = Color3.fromRGB(255,0,0); tl.TextStrokeTransparency = 0
        tl.TextStrokeColor3 = Color3.new(0,0,0); tl.Parent = bb
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.8)
    if _G.CustomCukurName then UpdateClientNameTag(LocalPlayer, true, _G.CustomTagNameText) end
end)







local OriginalBackup = { accessories = {}, colors = {}, shirt = _kdsdc({}), pants = _kdsdc({}), face = _kdsdc({}), description = nil }
local OriginalCaptured = false
local ApplyingSkin = false

local function isAccessoryLike(item) return item:IsA(_kdsdc({164,134,134,128,150,150,138,151,156})) or item:IsA(_kdsdc({173,132,145})) end

local function snapshotAccessories(char)
    local out = {}
    if not char then return out end
    for _, item in ipairs(char:GetChildren()) do
        if isAccessoryLike(item) then
            local clone = item:Clone()
            if clone:FindFirstChild(_kdsdc({173,132,139,129,137,128})) then table.insert(out, { template = clone, name = item.Name }) end
        end
    end
    return out
end

local function clearAccessories(char)
    if not char then return end
    for _, item in ipairs(char:GetChildren()) do
        if isAccessoryLike(item) then item:Destroy() end
    end
end





local AttachmentToPartMap = {
    HairAttachment    = {_kdsdc({173,128,132,129})},
    HatAttachment     = {_kdsdc({173,128,132,129})},
    FaceFrontAttachment = {_kdsdc({173,128,132,129})},
    FaceCenterAttachment= {_kdsdc({173,128,132,129})},
    NeckAttachment    = {_kdsdc({173,128,132,129}),_kdsdc({176,149,149,128,151,177,138,151,150,138})},
    BodyFrontAttachment = {_kdsdc({176,149,149,128,151,177,138,151,150,138}),_kdsdc({177,138,151,150,138})},
    BodyBackAttachment  = {_kdsdc({176,149,149,128,151,177,138,151,150,138}),_kdsdc({177,138,151,150,138})},
    WaistFrontAttachment= {_kdsdc({169,138,146,128,151,177,138,151,150,138}),_kdsdc({177,138,151,150,138})},
    WaistBackAttachment = {_kdsdc({169,138,146,128,151,177,138,151,150,138}),_kdsdc({177,138,151,150,138})},
    WaistCenterAttachment={_kdsdc({169,138,146,128,151,177,138,151,150,138}),_kdsdc({177,138,151,150,138})},
    LeftShoulderAttachment={_kdsdc({169,128,131,145,176,149,149,128,151,164,151,136}),_kdsdc({169,128,131,145,197,164,151,136})},
    RightShoulderAttachment={_kdsdc({183,140,130,141,145,176,149,149,128,151,164,151,136}),_kdsdc({183,140,130,141,145,197,164,151,136})},
}

local function weldAccessoryProper(char, accClone)
    
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
    if hum then
        local ok = pcall(function() hum:AddAccessory(accClone) end)
        if ok and accClone.Parent == char then return true end
    end

    
    local handle = accClone:FindFirstChild(_kdsdc({173,132,139,129,137,128}))
    if not handle then accClone.Parent = char; return false end

    
    local accAtt = nil
    for _, child in ipairs(handle:GetChildren()) do
        if child:IsA(_kdsdc({164,145,145,132,134,141,136,128,139,145})) then accAtt = child; break end
    end

    local welded = false
    if accAtt then
        local partNames = AttachmentToPartMap[accAtt.Name]
        if partNames then
            for _, partName in ipairs(partNames) do
                local bodyPart = char:FindFirstChild(partName)
                if bodyPart then
                    
                    local bodyAtt = bodyPart:FindFirstChild(accAtt.Name)
                    if bodyAtt then
                        accClone.Parent = char
                        local weld = Instance.new(_kdsdc({178,128,137,129}))
                        weld.Part0 = bodyPart
                        weld.Part1 = handle
                        
                        weld.C0 = bodyAtt.CFrame
                        weld.C1 = accAtt.CFrame
                        weld.Parent = handle
                        welded = true
                        break
                    end
                end
            end
        end
    end

    
    if not welded then
        local head = char:FindFirstChild(_kdsdc({173,128,132,129}))
        if head then
            accClone.Parent = char
            local weld = Instance.new(_kdsdc({178,128,137,129}))
            weld.Part0 = head
            weld.Part1 = handle
            weld.C0 = CFrame.new(0, head.Size.Y / 2, 0)
            weld.C1 = CFrame.new()
            weld.Parent = handle
            welded = true
        else
            accClone.Parent = char
        end
    end
    return welded
end

local function captureBackup()
    if OriginalCaptured then return end
    local char = LocalPlayer.Character; if not char then return end
    OriginalBackup.accessories = snapshotAccessories(char)
    OriginalBackup.colors = {}
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then OriginalBackup.colors[part.Name] = part.Color end
    end
    local sh = char:FindFirstChildOfClass(_kdsdc({182,141,140,151,145})); OriginalBackup.shirt = sh and sh.ShirtTemplate or _kdsdc({})
    local pa = char:FindFirstChildOfClass(_kdsdc({181,132,139,145,150})); OriginalBackup.pants = pa and pa.PantsTemplate or _kdsdc({})
    local head = char:FindFirstChild(_kdsdc({173,128,132,129}))
    local face = head and head:FindFirstChildOfClass(_kdsdc({161,128,134,132,137})); OriginalBackup.face = face and face.Texture or _kdsdc({})
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
    if hum then
        local ok, desc = pcall(function() return hum:GetAppliedDescription() end)
        if ok then OriginalBackup.description = desc end
    end
    OriginalCaptured = true
end

local function restoreBackup()
    local char = LocalPlayer.Character; if not char then return end
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
    if hum and OriginalBackup.description then
        local ok = pcall(function() hum:ApplyDescription(OriginalBackup.description) end)
        if ok then return end
    end
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) and OriginalBackup.colors[part.Name] then
            part.Color = OriginalBackup.colors[part.Name]
        end
    end
    local sh = char:FindFirstChildOfClass(_kdsdc({182,141,140,151,145})); if sh then sh.ShirtTemplate = OriginalBackup.shirt end
    local pa = char:FindFirstChildOfClass(_kdsdc({181,132,139,145,150})); if pa then pa.PantsTemplate = OriginalBackup.pants end
    local head = char:FindFirstChild(_kdsdc({173,128,132,129}))
    if head then
        local face = head:FindFirstChildOfClass(_kdsdc({161,128,134,132,137})) or Instance.new(_kdsdc({161,128,134,132,137}), head)
        face.Texture = OriginalBackup.face
    end
    if #OriginalBackup.accessories > 0 then
        clearAccessories(char)
        for _, e in ipairs(OriginalBackup.accessories) do weldAccessoryProper(char, e.template:Clone()) end
    end
end

function ApplySkinChanger()
    if ApplyingSkin then return end
    ApplyingSkin = true
    pcall(function()
        local char = LocalPlayer.Character; if not char then return end
        local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})); if not hum then return end
        captureBackup()

        if not _G.SkinChangerEnabled then restoreBackup(); return end

        local targetPlayer = nil
        if _G.TargetCloneUsername ~= _kdsdc({}) then
            for _, p in pairs(Players:GetPlayers()) do
                if string.lower(p.Name) == string.lower(_G.TargetCloneUsername)
                   or string.lower(p.DisplayName) == string.lower(_G.TargetCloneUsername) then
                    targetPlayer = p; break
                end
            end
        end

        if targetPlayer then
            local tChar = targetPlayer.Character
            if not tChar then return end
            local tHum = tChar:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
            if not tHum then return end

            
            local targetAcc = snapshotAccessories(tChar)

            local desc = nil
            local ok, d = pcall(function() return tHum:GetAppliedDescription() end)
            if ok then desc = d end

            local gotDesc = false
            if desc then
                gotDesc = pcall(function() hum:ApplyDescription(desc) end)
            end

            if not gotDesc then
                
                
                for _, part in ipairs(char:GetChildren()) do
                    if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then
                        local tp = tChar:FindFirstChild(part.Name)
                        if tp and tp:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then part.Color = tp.Color end
                    end
                end
                
                local ts = tChar:FindFirstChildOfClass(_kdsdc({182,141,140,151,145}))
                local ls = char:FindFirstChildOfClass(_kdsdc({182,141,140,151,145})) or Instance.new(_kdsdc({182,141,140,151,145}), char)
                if ts then ls.ShirtTemplate = ts.ShirtTemplate end
                local tp2 = tChar:FindFirstChildOfClass(_kdsdc({181,132,139,145,150}))
                local lp2 = char:FindFirstChildOfClass(_kdsdc({181,132,139,145,150})) or Instance.new(_kdsdc({181,132,139,145,150}), char)
                if tp2 then lp2.PantsTemplate = tp2.PantsTemplate end
                
                local tHead = tChar:FindFirstChild(_kdsdc({173,128,132,129}))
                local lHead = char:FindFirstChild(_kdsdc({173,128,132,129}))
                if tHead and lHead then
                    local tFace = tHead:FindFirstChildOfClass(_kdsdc({161,128,134,132,137}))
                    if tFace then
                        local lFace = lHead:FindFirstChildOfClass(_kdsdc({161,128,134,132,137})) or Instance.new(_kdsdc({161,128,134,132,137}), lHead)
                        lFace.Texture = tFace.Texture
                    end
                end
            end

            
            
            if #targetAcc > 0 then
                clearAccessories(char)
                for _, e in ipairs(targetAcc) do
                    local c = e.template:Clone()
                    weldAccessoryProper(char, c)
                end
            end

        else
            
            for _, part in ipairs(char:GetChildren()) do
                if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then part.Color = _G.LocalBodyColor end
            end
            if _G.SelectedSkinAssetID > 0 then
                local s = char:FindFirstChildOfClass(_kdsdc({182,141,140,151,145})) or Instance.new(_kdsdc({182,141,140,151,145}), char)
                s.ShirtTemplate = _kdsdc({151,135,157,132,150,150,128,145,140,129,223,202,202}) .. tostring(_G.SelectedSkinAssetID)
                local p = char:FindFirstChildOfClass(_kdsdc({181,132,139,145,150})) or Instance.new(_kdsdc({181,132,139,145,150}), char)
                p.PantsTemplate = _kdsdc({151,135,157,132,150,150,128,145,140,129,223,202,202}) .. tostring(_G.SelectedSkinAssetID)
            end
        end
    end)
    ApplyingSkin = false
end

LocalPlayer.CharacterAdded:Connect(function()
    OriginalCaptured = false
    HitboxBackup = {}
    HitboxAppliedChar = {}
    
    if _G.HitboxEnabled then
        task.wait(0.5)
        for _, p in pairs(Players:GetPlayers()) do applyHitbox(p) end
    end
    NoclipBackup = {}
    task.wait(1)
    if _G.SkinChangerEnabled then ApplySkinChanger() end
end)






local localLagObjects = {}

local function doLocalLag()
    
    
    for _ = 1, _G.LagRate do
        pcall(function()
            local p = Instance.new(_kdsdc({181,132,151,145}))
            p.Size = Vector3.new(0.1, 0.1, 0.1)
            p.CFrame = workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -5)
            p.Anchored = true
            p.CanCollide = false
            p.Transparency = 1
            p.Parent = workspace
            task.defer(function() if p and p.Parent then p:Destroy() end end)
        end)
    end
end

task.spawn(function()
    while true do
        if _G.ServerLagAttack then
            doLocalLag()
            task.wait((_G.LagTickMs or 100) / 1000)
        else
            task.wait(0.2)
        end
    end
end)




local function GodModeLogic()
    local char = LocalPlayer.Character; if not char then return end
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})); if not hum then return end
    if _G.GodMode then
        if hum.Health < hum.MaxHealth then pcall(function() hum.Health = hum.MaxHealth end) end
        if not hum:GetAttribute(_kdsdc({166,144,142,144,151,162,138,129,173,138,138,142,128,129})) then
            hum:SetAttribute(_kdsdc({166,144,142,144,151,162,138,129,173,138,138,142,128,129}), true)
            hum.HealthChanged:Connect(function(h)
                if _G.GodMode and h < hum.MaxHealth then pcall(function() hum.Health = hum.MaxHealth end) end
            end)
        end
        if _G.GodModeBypass and hum:GetStateEnabled(Enum.HumanoidStateType.Dead) then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            end)
        end
    elseif not hum:GetStateEnabled(Enum.HumanoidStateType.Dead) then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        end)
    end
end




local desyncBackupCF = nil

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if _G.ClickTP and input.UserInputType == Enum.UserInputType.MouseButton1 then
        local mouse = LocalPlayer:GetMouse()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
        if hrp and mouse.Hit then hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0)) end
    end
end)

task.spawn(function()
    while true do
        if _G.AutoClicker then
            pcall(function()
                local vim = game:GetService(_kdsdc({179,140,151,145,144,132,137,172,139,149,144,145,168,132,139,132,130,128,151}))
                vim:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                task.wait(0.02)
                vim:SendMouseButtonEvent(0, 0, 0, false, game, 1)
            end)
            task.wait(_G.AutoClickerDelay)
        else
            task.wait(0.1)
        end
    end
end)

task.spawn(function()
    while true do
        if _G.HidePlayers then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    for _, part in ipairs(p.Character:GetDescendants()) do
                        if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then part.LocalTransparencyModifier = 1 end
                        if part:IsA(_kdsdc({161,128,134,132,137})) then
                            if HideBackup[part] == nil then HideBackup[part] = part.Transparency end
                            part.Transparency = 1
                        end
                    end
                end
            end
        end
        task.wait(0.3)
    end
end)

local FPSText = Drawing.new(_kdsdc({177,128,157,145})); FPSText.Visible = false; FPSText.Size = 16
FPSText.Color = Color3.fromRGB(255, 110, 110); FPSText.Outline = true; FPSText.OutlineColor = Color3.new(0,0,0)
FPSText.Position = Vector2.new(15, 40)

local PingText = Drawing.new(_kdsdc({177,128,157,145})); PingText.Visible = false; PingText.Size = 16
PingText.Color = Color3.fromRGB(110, 200, 255); PingText.Outline = true; PingText.OutlineColor = Color3.new(0,0,0)
PingText.Position = Vector2.new(15, 60)

local WatermarkDraw = Drawing.new(_kdsdc({177,128,157,145})); WatermarkDraw.Visible = false; WatermarkDraw.Size = 18
WatermarkDraw.Color = Color3.fromRGB(255, 60, 60); WatermarkDraw.Outline = true; WatermarkDraw.OutlineColor = Color3.new(0,0,0)
WatermarkDraw.Position = Vector2.new(15, 15)
WatermarkDraw.Text = _kdsdc({166,176,174,176,183,197,174,161,197,217,7,101,71,7,101,71,7,101,71,219})

local CrosshairH = Drawing.new(_kdsdc({182,148,144,132,151,128})); CrosshairH.Visible = false
CrosshairH.Filled = false; CrosshairH.Thickness = 2; CrosshairH.Color = _G.CrosshairColor
CrosshairH.Size = Vector2.new(14, 2)

local CrosshairV = Drawing.new(_kdsdc({182,148,144,132,151,128})); CrosshairV.Visible = false
CrosshairV.Filled = false; CrosshairV.Thickness = 2; CrosshairV.Color = _G.CrosshairColor
CrosshairV.Size = Vector2.new(2, 14)

local frameTimes = {}
RunService.RenderStepped:Connect(function(dt)
    table.insert(frameTimes, dt)
    if #frameTimes > 60 then table.remove(frameTimes, 1) end
end)

task.spawn(function()
    while true do
        local cam = workspace.CurrentCamera
        if cam then
            local cx, cy = cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2
            if _G.ShowFPS then
                local sum = 0
                for _, t in ipairs(frameTimes) do sum = sum + t end
                local avg = sum / math.max(1, #frameTimes)
                FPSText.Text = string.format(_kdsdc({163,181,182,223,197,192,129}), math.floor(1 / math.max(avg, 0.0001)))
                FPSText.Visible = true
            else FPSText.Visible = false end

            if _G.ShowPing then
                
                if not Stats then pcall(function() Stats = game:GetService(_kdsdc({182,145,132,145,150})) end) end
                if Stats then
                    local ok, ping = pcall(function() return Stats.Network.ServerStatsItem[_kdsdc({161,132,145,132,197,181,140,139,130})]:GetValue() end)
                    if ok and ping then PingText.Text = string.format(_kdsdc({181,172,171,162,223,197,192,129,197,136,150}), math.floor(ping)) end
                    PingText.Visible = true
                end
            else PingText.Visible = false end

            if _G.Watermark then
                WatermarkDraw.Visible = true
                WatermarkDraw.Text = string.format(_kdsdc({166,176,174,176,183,197,174,161,197,217,7,101,71,7,101,71,7,101,71,219,197,197,153,197,197,192,129,197,149,137,132,156,128,151,150}), #Players:GetPlayers())
                WatermarkDraw.Position = Vector2.new(15, 15)
            else WatermarkDraw.Visible = false end

            if _G.Crosshair then
                CrosshairH.Visible = true; CrosshairV.Visible = true
                CrosshairH.Color = _G.CrosshairColor; CrosshairV.Color = _G.CrosshairColor
                CrosshairH.Position = Vector2.new(cx - 7, cy - 1)
                CrosshairV.Position = Vector2.new(cx - 1, cy - 7)
            else CrosshairH.Visible = false; CrosshairV.Visible = false end
        end
        task.wait(0.1)
    end
end)

task.spawn(function()
    while true do
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
        if _G.Desync and hrp then
            if not desyncBackupCF then desyncBackupCF = hrp.CFrame end
            hrp.CFrame = desyncBackupCF
        elseif not _G.Desync then
            desyncBackupCF = nil
        end
        task.wait()
    end
end)


task.spawn(function()
    while true do
        if _G.NoPostFX then
            for _, fx in ipairs(Lighting:GetChildren()) do
                if fx:IsA(_kdsdc({181,138,150,145,160,131,131,128,134,145})) then
                    if PostFXBackup[fx] == nil then PostFXBackup[fx] = fx.Enabled end
                    if fx.Enabled then fx.Enabled = false end
                end
            end
        end
        task.wait(1)
    end
end)




local function disableParticleInst(v)
    if not (v:IsA(_kdsdc({181,132,151,145,140,134,137,128,160,136,140,145,145,128,151})) or v:IsA(_kdsdc({177,151,132,140,137})) or v:IsA(_kdsdc({163,140,151,128})) or v:IsA(_kdsdc({182,136,138,142,128})) or v:IsA(_kdsdc({182,149,132,151,142,137,128,150}))) then return end
    if ParticleBackup[v] == nil then ParticleBackup[v] = v.Enabled end
    if v.Enabled then pcall(function() v.Enabled = false end) end
end

local function disableDecalInst(v)
    if not (v:IsA(_kdsdc({161,128,134,132,137})) or v:IsA(_kdsdc({177,128,157,145,144,151,128}))) then return end
    if DecalBackup[v] == nil then DecalBackup[v] = v.Transparency end
    if v.Transparency ~= 1 then pcall(function() v.Transparency = 1 end) end
end

workspace.DescendantAdded:Connect(function(v)
    task.defer(function()
        if _G.NoParticles then disableParticleInst(v) end
        if _G.NoDecals then disableDecalInst(v) end
    end)
end)

task.spawn(function()
    while true do
        if _G.NoParticles or _G.NoDecals then
            local descs = workspace:GetDescendants()
            for i = 1, #descs do
                if _G.NoParticles then disableParticleInst(descs[i]) end
                if _G.NoDecals   then disableDecalInst(descs[i])    end
                if i % 150 == 0 then task.wait() end
            end
        end
        task.wait(5)
    end
end)





local localCharPartsCache = {}
local function refreshCharPartCache()
    localCharPartsCache = {}
    local char = LocalPlayer.Character
    if not char then return end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA(_kdsdc({167,132,150,128,181,132,151,145})) and p.Name ~= _kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}) and p.Name ~= _kdsdc({173,132,139,129,137,128}) then
            localCharPartsCache[#localCharPartsCache + 1] = p
        end
    end
end
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.6); refreshCharPartCache()
end)
refreshCharPartCache()







local function lightingSet(prop, value)
    
    local last = lastLightingState[prop]
    if prop == _kdsdc({166,137,138,134,142,177,140,136,128}) then
        
        if last == nil or math.abs(value - last) > 0.1 then
            pcall(function() Lighting[prop] = value end)
            lastLightingState[prop] = value
        end
    elseif prop == _kdsdc({164,136,135,140,128,139,145}) or prop == _kdsdc({170,144,145,129,138,138,151,164,136,135,140,128,139,145}) or prop == _kdsdc({163,138,130,166,138,137,138,151}) then
        
        if last == nil or last ~= value then
            pcall(function() Lighting[prop] = value end)
            lastLightingState[prop] = value
        end
    else
        
        if last == nil or last ~= value then
            pcall(function() Lighting[prop] = value end)
            lastLightingState[prop] = value
        end
    end
end

task.spawn(function()
    while true do
        local worldActive = _G.Fullbright or _G.WorldOverrides or _G.NoFog or _G.WorldCC_Enabled
        if worldActive then
            if _G.Fullbright then
                lightingSet(_kdsdc({167,151,140,130,141,145,139,128,150,150}), 3)
                lightingSet(_kdsdc({162,137,138,135,132,137,182,141,132,129,138,146,150}), false)
                lightingSet(_kdsdc({163,138,130,160,139,129}), 1e6)
                lightingSet(_kdsdc({164,136,135,140,128,139,145}), Color3.fromRGB(178, 178, 178))
                lightingSet(_kdsdc({170,144,145,129,138,138,151,164,136,135,140,128,139,145}), Color3.fromRGB(178, 178, 178))
            elseif _G.WorldOverrides then
                lightingSet(_kdsdc({167,151,140,130,141,145,139,128,150,150}), _G.WorldBrightness)
                lightingSet(_kdsdc({164,136,135,140,128,139,145}), _G.WorldAmbient)
                lightingSet(_kdsdc({170,144,145,129,138,138,151,164,136,135,140,128,139,145}), _G.WorldOutdoorAmbient)
                lightingSet(_kdsdc({163,138,130,160,139,129}), _G.NoFog and 1e6 or _G.WorldFogEnd)
                lightingSet(_kdsdc({163,138,130,166,138,137,138,151}), _G.WorldFogColor)
                lightingSet(_kdsdc({166,137,138,134,142,177,140,136,128}), _G.WorldClockTime)
            elseif _G.NoFog then
                lightingSet(_kdsdc({163,138,130,160,139,129}), 1e6)
            end

            if _G.WorldCC_Enabled then
                local cc = Lighting:FindFirstChild(_kdsdc({166,144,142,144,151,166,166})) or Instance.new(_kdsdc({166,138,137,138,151,166,138,151,151,128,134,145,140,138,139,160,131,131,128,134,145}), Lighting)
                cc.Name = _kdsdc({166,144,142,144,151,166,166})
                
                if cc.Brightness ~= _G.WorldCC_Brightness then cc.Brightness = _G.WorldCC_Brightness end
                if cc.Contrast   ~= _G.WorldCC_Contrast   then cc.Contrast   = _G.WorldCC_Contrast   end
                if cc.Saturation ~= _G.WorldCC_Saturation then cc.Saturation = _G.WorldCC_Saturation end
            end
            WorldTouched = true
        elseif WorldTouched then
            restoreWorld()
            WorldTouched = false
        end
        task.wait(0.05)   
    end
end)







local flyBV, flyGyro  = nil, nil
local steppedFrameCount = 0

local _flyKeys = {W=false,S=false,A=false,D=false,Up=false,Down=false}
local _flyAnyKey   = false   
local _flyLastVelWritten = Vector3.new(0,0,0)
local _flyLastSpeed      = 0
local _flyLastYaw        = nil
local _flyWalkRestored   = true   


local _flyKeyMap = {
    [Enum.KeyCode.W]=_kdsdc({178}), [Enum.KeyCode.S]=_kdsdc({182}),
    [Enum.KeyCode.A]=_kdsdc({164}), [Enum.KeyCode.D]=_kdsdc({161}),
    [Enum.KeyCode.Space]=_kdsdc({176,149}), [Enum.KeyCode.LeftControl]=_kdsdc({161,138,146,139}),
}
UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    local k = _flyKeyMap[inp.KeyCode]
    if k then _flyKeys[k] = true; _flyAnyKey = true end
end)
UserInputService.InputEnded:Connect(function(inp)
    local k = _flyKeyMap[inp.KeyCode]
    if k then
        _flyKeys[k] = false
        _flyAnyKey = _flyKeys.W or _flyKeys.S or _flyKeys.A or _flyKeys.D or _flyKeys.Up or _flyKeys.Down
    end
end)


RunService.Heartbeat:Connect(function(dt)
    local cam = workspace.CurrentCamera; if not cam then return end
    local char = LocalPlayer.Character or getChar(LocalPlayer); if not char then return end
    local hrp = char:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145})) or char:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138})) or char:FindFirstChild(_kdsdc({177,138,151,150,138}))
    if not hrp then return end
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))

    if _G.FlyEnabled then
        
        if not flyBV then
            flyBV = Instance.new(_kdsdc({167,138,129,156,179,128,137,138,134,140,145,156}))
            flyBV.MaxForce = Vector3.new(1e6, 1e6, 1e6)
            flyBV.Velocity = Vector3.new(0,0,0)
            flyBV.P = 1e5
            flyBV.Parent = hrp
            flyGyro = Instance.new(_kdsdc({167,138,129,156,162,156,151,138}))
            flyGyro.MaxTorque = Vector3.new(4e5, 4e5, 4e5)
            flyGyro.D = 100
            flyGyro.P = 2e4
            flyGyro.CFrame = hrp.CFrame
            flyGyro.Parent = hrp
            _flyLastYaw = nil
        end

        
        local look = cam.CFrame.LookVector
        local yaw  = math.atan2(-look.X, -look.Z)
        if not _flyLastYaw or math.abs(yaw - _flyLastYaw) > 0.052 then  
            _flyLastYaw = yaw
            flyGyro.CFrame = CFrame.fromEulerAnglesYXZ(0, yaw, 0) + hrp.Position
        end

        
        local spd = _G.FlySpeed
        local dir = Vector3.new(0,0,0)
        if _flyAnyKey then
            if _flyKeys.W   then dir = dir + cam.CFrame.LookVector  end
            if _flyKeys.S   then dir = dir - cam.CFrame.LookVector  end
            if _flyKeys.A   then dir = dir - cam.CFrame.RightVector end
            if _flyKeys.D   then dir = dir + cam.CFrame.RightVector end
            if _flyKeys.Up  then dir = dir + Vector3.new(0,1,0) end
            if _flyKeys.Down then dir = dir - Vector3.new(0,1,0) end
        end
        local targetVel = dir.Magnitude > 0 and (dir.Unit * spd) or Vector3.new(0,0,0)
        
        if (targetVel - _flyLastVelWritten).Magnitude > 0.5 or spd ~= _flyLastSpeed then
            _flyLastVelWritten = targetVel
            _flyLastSpeed      = spd
            flyBV.Velocity     = targetVel
        end

        
        if hum and not hum.PlatformStand then
            hum.PlatformStand = true
        end

    elseif _G.SpeedEnabled then
        _flyWalkRestored = false  
        
        local moveDir = Vector3.new(0,0,0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z) end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z) end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z) end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z) end

        if hum then
            
            pcall(function() hum.WalkSpeed = _G.SpeedValue end)
            
            if moveDir.Magnitude > 0 then
                local boost = moveDir.Unit * _G.SpeedValue
                pcall(function() hrp.AssemblyLinearVelocity = Vector3.new(boost.X, hrp.AssemblyLinearVelocity.Y, boost.Z) end)
                pcall(function() hrp.Velocity = Vector3.new(boost.X, hrp.Velocity.Y, boost.Z) end)
            end
        else
            
            if moveDir.Magnitude > 0 then
                pcall(function() hrp.CFrame = hrp.CFrame + moveDir.Unit * _G.SpeedValue * dt end)
            end
        end
    else
        
        if hum and not _flyWalkRestored then
            _flyWalkRestored = true
            hum.WalkSpeed = 16
        end
    end
end)

RunService.Stepped:Connect(function(_, dt)
    steppedFrameCount = steppedFrameCount + 1
    local cam = workspace.CurrentCamera; if not cam then return end
    local char = LocalPlayer.Character or getChar(LocalPlayer)
    local hrp = char and (char:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145})) or char:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138})) or char:FindFirstChild(_kdsdc({177,138,151,150,138})))
    local hum = char and char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))

    GodModeLogic()

    if char and _G.TransparencyOverride and #localCharPartsCache > 0 then
        for _, part in ipairs(localCharPartsCache) do
            if part and part.Parent then
                pcall(function() part.LocalTransparencyModifier = _G.Transparency end)
            end
        end
    end

    if hrp then
        
        if not _G.FlyEnabled and flyBV then
            flyBV:Destroy();  flyBV = nil
            if flyGyro then flyGyro:Destroy(); flyGyro = nil end
            _flyLastVelWritten = Vector3.new(0,0,0)
            _flyLastSpeed      = 0
            _flyLastYaw        = nil
            _flyAnyKey         = false
            for k in pairs(_flyKeys) do _flyKeys[k] = false end
            if hum then hum.PlatformStand = false end
        end

        
        if (_G.FlyNoclip or _G.Noclip) and steppedFrameCount % 2 == 0 then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then
                    if NoclipBackup[part] == nil then NoclipBackup[part] = part.CanCollide end
                    pcall(function() part.CanCollide = false end)
                end
            end
        elseif not _G.FlyNoclip and not _G.Noclip and next(NoclipBackup) ~= nil then
            for part, orig in pairs(NoclipBackup) do
                if part and part.Parent then pcall(function() part.CanCollide = orig end) end
            end
            NoclipBackup = {}
        end

        if hum and _G.JumpPower ~= 50 then
            pcall(function()
                if hum.UseJumpPower then hum.JumpPower = _G.JumpPower
                else hum.JumpHeight = _G.JumpPower / 7.5 end
            end)
        end
    else
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyGyro then flyGyro:Destroy(); flyGyro = nil end
        _flyLastVelWritten = Vector3.new(0,0,0); _flyLastSpeed = 0; _flyLastYaw = nil
        _flyAnyKey = false; for k in pairs(_flyKeys) do _flyKeys[k] = false end
    end

    
    if _G.GravityOverride and workspace.Gravity ~= _G.Gravity then
        workspace.Gravity = _G.Gravity
    end

    if _G.RapidFire and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        local tool = char and char:FindFirstChildOfClass(_kdsdc({177,138,138,137}))
        if tool then
            pcall(function() tool:Activate() end)
            if _G.RapidFireDelay > 0 then task.wait(_G.RapidFireDelay) end
        end
    end

end)


















local HitboxParts = {}  

local function getCharRoot(p)
    local char = getChar(p); if not char then return nil, nil end
    local root = char:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
             or char:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138}))
             or char:FindFirstChild(_kdsdc({177,138,151,150,138}))
             or char:FindFirstChild(_kdsdc({173,128,132,129}))
    if not root then
        for _, v in ipairs(char:GetChildren()) do
            if v:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then root = v; break end
        end
    end
    return char, root
end

function applyHitbox(p)
    if p == LocalPlayer then return end
    local old = HitboxParts[p]
    if old then pcall(function() old:Destroy() end) HitboxParts[p] = nil end

    local char, root = getCharRoot(p)
    if not char or not root then return end

    local sz = _G.HitboxSize or 50
    local ok, hb = pcall(function()
        
        local part = Instance.new(_kdsdc({181,132,151,145}), char)
        part.Name        = _kdsdc({173,140,145,135,138,157,160,157,149,132,139,129})
        part.Anchored    = false
        part.CanCollide  = false
        part.Transparency = 1
        part.Size        = Vector3.new(sz, sz, sz)
        part.CFrame      = root.CFrame
        
        pcall(function() part.CanQuery  = true  end)
        pcall(function() part.CanTouch  = false end)
        pcall(function() part.CastShadow = false end)
        pcall(function() part.Massless  = true  end)
        
        local w = Instance.new(_kdsdc({178,128,137,129,166,138,139,150,145,151,132,140,139,145}), part)
        w.Part0 = part
        w.Part1 = root
        return part
    end)
    if ok and hb then
        HitboxParts[p] = hb
    end
end

function removeHitbox(p)
    local hb = HitboxParts[p]
    if hb then pcall(function() hb:Destroy() end); HitboxParts[p] = nil end
end


task.spawn(function()
    local wasEnabled = false
    while true do
        task.wait(0.5)
        if _G.HitboxEnabled then
            wasEnabled = true
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    local hb = HitboxParts[p]
                    local sz = _G.HitboxSize or 50
                    
                    if not hb or not hb.Parent then
                        applyHitbox(p)
                    elseif math.abs(hb.Size.X - sz) > 0.5 then
                        applyHitbox(p)  
                    end
                end
            end
        elseif wasEnabled then
            wasEnabled = false
            for _, p in pairs(Players:GetPlayers()) do removeHitbox(p) end
        end
    end
end)

Players.PlayerRemoving:Connect(function(p)
    removeHitbox(p)
end)

UserInputService.JumpRequest:Connect(function()
    if _G.InfiniteJump then
        local c = LocalPlayer.Character or getChar(LocalPlayer)
        local hum = c and c:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
        if hum then
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
        elseif c then
            
            local hrp2 = c:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145})) or c:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138})) or c:FindFirstChild(_kdsdc({177,138,151,150,138}))
            if hrp2 then pcall(function() hrp2.AssemblyLinearVelocity = Vector3.new(hrp2.AssemblyLinearVelocity.X, 50, hrp2.AssemblyLinearVelocity.Z) end) end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.T then
        local mouse = LocalPlayer:GetMouse()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}))
        if hrp and mouse.Hit then hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0)) end
    end
    
    if input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.Delete then
        ToggleMenu()
    end
end)

LocalPlayer.Idled:Connect(function()
    if not _G.AntiAFK then return end
    
    if not VirtualUser then
        pcall(function() VirtualUser = game:GetService(_kdsdc({179,140,151,145,144,132,137,176,150,128,151})) end)
    end
    if VirtualUser then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)





;(function()
local RC = RealColor3
local HttpService = game:GetService(_kdsdc({173,145,145,149,182,128,151,147,140,134,128}))
local genv2 = (getgenv and getgenv()) or _G
local rebuildCustomDances

local function Info(parent, text, h)
    local l = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    l.Size = UDim2.new(1, -10, 0, h or 34); l.BackgroundTransparency = 1
    l.Text = text; l.TextWrapped = true; l.Font = Enum.Font.Gotham; l.TextSize = 12
    l.TextColor3 = RC.fromRGB(165, 140, 140); l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Top; l.ZIndex = 2; l.Parent = parent
    return l
end




CreateSection(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({7,113,101,7,113,101,197,179,172,160,178,197,197,205,138,131,131,197,135,156,197,129,128,131,132,144,137,145,201,197,138,139,137,156,197,156,138,144,197,150,128,128,197,140,145,204,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({163,170,179,197,166,141,132,139,130,128,151}), false, function(v) _G.FovOn = v end, _kdsdc({163,138,147,170,139}))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({163,170,179,197,179,132,137,144,128}), 30, 120, 90, function(v) _G.FovValue = v end, _kdsdc({163,138,147,179,132,137,144,128}))
CreateToggle(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({182,145,151,128,145,134,141,128,129,197,183,128,150,138,137,144,145,140,138,139}), false, function(v) _G.Stretch = v end, _kdsdc({182,145,151,128,145,134,141}))
local RES_LIST = {_kdsdc({212,209,215,213,157,212,213,221,213}), _kdsdc({212,209,209,213,157,212,213,221,213}), _kdsdc({212,215,221,213,157,212,213,215,209}), _kdsdc({212,215,221,213,157,220,211,213}), _kdsdc({212,213,215,209,157,210,211,221}), _kdsdc({212,211,221,213,157,212,213,208,213}), _kdsdc({166,144,150,145,138,136})}
local resBtn
resBtn = CreateButton(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({183,128,150,138,137,144,145,140,138,139,223,197,212,209,215,213,157,212,213,221,213,197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204}), function()
    local i = 1
    for n, r in ipairs(RES_LIST) do if r == _G.StretchRes then i = n end end
    _G.StretchRes = RES_LIST[i % #RES_LIST + 1]
    resBtn.Text = _kdsdc({183,128,150,138,137,144,145,140,138,139,223,197}) .. _G.StretchRes .. _kdsdc({197,197,205,134,137,140,134,142,197,145,138,197,134,141,132,139,130,128,204})
end, RC.fromRGB(80, 32, 32))
CreateSlider(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({166,144,150,145,138,136,197,182,145,151,128,145,134,141,197,205,183,128,150,138,137,144,145,140,138,139,197,216,197,166,144,150,145,138,136,204}), 0.4, 1.5, 0.75, function(v) _G.StretchCustom = v end, _kdsdc({182,145,151,128,145,134,141,166,144,150,145,138,136}))
Info(P[_kdsdc({179,172,182,176,164,169,182})], _kdsdc({182,145,151,128,145,134,141,197,150,148,144,128,128,159,128,150,197,145,141,128,197,149,140,134,145,144,151,128,197,145,141,128,197,146,132,156,197,132,197,209,223,214,197,130,132,136,128,197,151,128,150,138,137,144,145,140,138,139,197,129,138,128,150,201,197,150,138,197,128,139,128,136,140,128,150,197,137,138,138,142,197,146,140,129,128,151,203,197,171,138,145,141,140,139,130,197,140,139,197,178,140,139,129,138,146,150,197,134,141,132,139,130,128,150,203,197,172,131,197,140,145,197,137,138,138,142,150,197,150,148,144,128,128,159,128,129,197,140,139,150,145,128,132,129,197,138,131,197,146,140,129,128,201,197,149,140,134,142,197,166,144,150,145,138,136,197,132,139,129,197,144,150,128,197,132,197,147,132,137,144,128,197,132,135,138,147,128,197,212,203,197,164,140,136,201,197,160,182,181,197,132,139,129,197,145,141,128,197,145,151,140,130,130,128,151,135,138,145,197,144,150,128,197,145,141,128,197,150,145,151,128,145,134,141,128,129,197,147,140,128,146,203}), 48)




local function hueDist(a, b) local d = math.abs(a - b); return math.min(d, 1 - d) end
local function isAccent(c, ref)
    local h, s, v = c:ToHSV()
    return s >= 0.45 and v >= 0.12 and hueDist(h, ref) < 0.05, s, v
end

local function recolor(newHue)
    local ref = Theme.hue or 0
    if math.abs(newHue - ref) < 1e-4 then return end
    local fromHSV = RC.fromHSV
    for _, d in ipairs(ScreenGui:GetDescendants()) do
        if d.Name ~= _kdsdc({182,146,132,145,134,141}) then
            if d:IsA(_kdsdc({162,144,140,170,135,143,128,134,145})) then
                local ok, s, v = isAccent(d.BackgroundColor3, ref)
                if ok then d.BackgroundColor3 = fromHSV(newHue, s, v) end
                ok, s, v = isAccent(d.BorderColor3, ref)
                if ok then d.BorderColor3 = fromHSV(newHue, s, v) end
                if d:IsA(_kdsdc({177,128,157,145,169,132,135,128,137})) or d:IsA(_kdsdc({177,128,157,145,167,144,145,145,138,139})) or d:IsA(_kdsdc({177,128,157,145,167,138,157})) then
                    ok, s, v = isAccent(d.TextColor3, ref)
                    if ok then d.TextColor3 = fromHSV(newHue, s, v) end
                    ok, s, v = isAccent(d.TextStrokeColor3, ref)
                    if ok then d.TextStrokeColor3 = fromHSV(newHue, s, v) end
                elseif d:IsA(_kdsdc({182,134,151,138,137,137,140,139,130,163,151,132,136,128})) then
                    ok, s, v = isAccent(d.ScrollBarImageColor3, ref)
                    if ok then d.ScrollBarImageColor3 = fromHSV(newHue, s, v) end
                elseif d:IsA(_kdsdc({172,136,132,130,128,169,132,135,128,137})) or d:IsA(_kdsdc({172,136,132,130,128,167,144,145,145,138,139})) then
                    ok, s, v = isAccent(d.ImageColor3, ref)
                    if ok then d.ImageColor3 = fromHSV(newHue, s, v) end
                end
            elseif d:IsA(_kdsdc({176,172,182,145,151,138,142,128})) then
                local ok, s, v = isAccent(d.Color, ref)
                if ok then d.Color = fromHSV(newHue, s, v) end
            elseif d:IsA(_kdsdc({176,172,162,151,132,129,140,128,139,145})) then
                local kps, changed = d.Color.Keypoints, false
                local out = {}
                for i, kp in ipairs(kps) do
                    local ok, s, v = isAccent(kp.Value, ref)
                    if ok then changed = true; out[i] = ColorSequenceKeypoint.new(kp.Time, fromHSV(newHue, s, v))
                    else out[i] = kp end
                end
                if changed then d.Color = ColorSequence.new(out) end
            end
        end
    end
    if newHue < 0.004 then Theme.hue = nil else Theme.hue = newHue end
end

local hueToken = 0
local function scheduleHue(deg)
    hueToken = hueToken + 1
    local t = hueToken
    task.delay(0.08, function()
        if t ~= hueToken then return end
        local h = (deg % 360) / 360
        if h > 0.996 then h = 0 end
        pcall(recolor, h)
    end)
end

CreateSection(P[_kdsdc({177,173,160,168,160})], _kdsdc({7,113,101,7,113,101,197,164,166,166,160,171,177,197,166,170,169,170,183,197,7,113,101,7,113,101}))
local PRESETS = {
    {_kdsdc({166,151,140,136,150,138,139}), 0}, {_kdsdc({182,144,139,150,128,145}), 0.05}, {_kdsdc({162,138,137,129}), 0.12}, {_kdsdc({177,138,157,140,134}), 0.28}, {_kdsdc({168,140,139,145}), 0.42},
    {_kdsdc({172,134,128}), 0.52}, {_kdsdc({170,134,128,132,139}), 0.6}, {_kdsdc({183,138,156,132,137}), 0.68}, {_kdsdc({179,140,138,137,128,145}), 0.76}, {_kdsdc({183,138,150,128}), 0.9},
}
for _, pr in ipairs(PRESETS) do
    local b = CreateButton(P[_kdsdc({177,173,160,168,160})], pr[1], function()
        _G.UI_Hue = math.floor(pr[2] * 360 + 0.5)
        if Widgets.UI_Hue then Widgets.UI_Hue(_G.UI_Hue) else scheduleHue(_G.UI_Hue) end
        Toast(_kdsdc({177,141,128,136,128,223,197}) .. pr[1])
    end, RC.fromHSV(pr[2], 0.7, 0.45))
    b.Name = _kdsdc({182,146,132,145,134,141})
end
CreateSlider(P[_kdsdc({177,173,160,168,160})], _kdsdc({166,144,150,145,138,136,197,164,134,134,128,139,145,197,173,144,128,197,205,213,200,214,211,213,204}), 0, 360, 0, function(v) _G.UI_Hue = v; scheduleHue(v) end, _kdsdc({176,172,186,173,144,128}))

CreateSection(P[_kdsdc({177,173,160,168,160})], _kdsdc({7,113,101,7,113,101,197,178,172,171,161,170,178,197,195,197,164,171,172,168,164,177,172,170,171,197,7,113,101,7,113,101}))
CreateToggle(P[_kdsdc({177,173,160,168,160})], _kdsdc({183,132,140,139,197,164,139,140,136,132,145,140,138,139}), true, function(v) _G.UI_Rain = v; RainLayer.Visible = v end, _kdsdc({176,172,186,183,132,140,139}))
CreateSlider(P[_kdsdc({177,173,160,168,160})], _kdsdc({168,128,139,144,197,182,140,159,128,197,205,192,204}), 70, 130, 100, function(v)
    _G.UI_Scale = v
    TweenService:Create(MainScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {Scale = v / 100}):Play()
end, _kdsdc({176,172,186,182,134,132,137,128}))
CreateSlider(P[_kdsdc({177,173,160,168,160})], _kdsdc({178,140,139,129,138,146,197,177,151,132,139,150,149,132,151,128,139,134,156,197,205,192,204}), 0, 40, 0, function(v)
    _G.UI_Opacity = v; Main.BackgroundTransparency = v / 100
end, _kdsdc({176,172,186,170,149,132,134,140,145,156}))






local function KDS_b64(s)
    local unp = table.unpack or unpack
    local T = {}
    local A = _kdsdc({164,167,166,161,160,163,162,173,172,175,174,169,168,171,170,181,180,183,182,177,176,179,178,189,188,191,132,135,134,129,128,131,130,141,140,143,142,137,136,139,138,149,148,151,150,145,144,147,146,157,156,159,213,212,215,214,209,208,211,210,221,220,206,202})
    for i = 1, 64 do T[A:byte(i)] = i - 1 end
    local out, n = {}, 0
    local buf, bits = 0, 0
    local chunk, cn = {}, 0
    for i = 1, #s do
        local v = T[s:byte(i)]
        if v then
            buf = buf * 64 + v; bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                local p = 2 ^ bits
                local b = math.floor(buf / p)
                buf = buf - b * p
                cn = cn + 1; chunk[cn] = b
                if cn == 4000 then n = n + 1; out[n] = string.char(unp(chunk, 1, cn)); cn = 0 end
            end
        end
    end
    if cn > 0 then n = n + 1; out[n] = string.char(unp(chunk, 1, cn)) end
    return table.concat(out)
end

local function KDS_inflate(data)
    local pos, bitbuf, bitcnt, len = 1, 0, 0, #data
    local function bits(n)
        while bitcnt < n do
            bitbuf = bitbuf + (data:byte(pos) or 0) * 2 ^ bitcnt
            pos = pos + 1; bitcnt = bitcnt + 8
        end
        local p = 2 ^ n
        local v = bitbuf % p
        bitbuf = (bitbuf - v) / p; bitcnt = bitcnt - n
        return v
    end
    local function build(lengths, n)
        local count, offs, symbol = {}, {}, {}
        for i = 0, 15 do count[i] = 0 end
        for i = 0, n - 1 do count[lengths[i]] = count[lengths[i]] + 1 end
        offs[1] = 0
        for i = 1, 14 do offs[i + 1] = offs[i] + count[i] end
        for i = 0, n - 1 do
            local l = lengths[i]
            if l ~= 0 then symbol[offs[l]] = i; offs[l] = offs[l] + 1 end
        end
        return {count = count, symbol = symbol}
    end
    local function decode(h)
        local code, first, index = 0, 0, 0
        local count, symbol = h.count, h.symbol
        for l = 1, 15 do
            code = code + bits(1)
            local c = count[l]
            if code - c < first then return symbol[index + (code - first)] end
            index = index + c; first = (first + c) * 2; code = code * 2
        end
        error(_kdsdc({135,132,129,197,141,144,131,131,136,132,139,197,134,138,129,128}))
    end
    local LB = {3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}
    local LE = {0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}
    local DB = {1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577}
    local DE = {0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13}
    local out, on = {}, 0
    local fixedL, fixedD
    local function codes(hl, hd)
        while true do
            local sym = decode(hl)
            if sym < 256 then on = on + 1; out[on] = sym
            elseif sym == 256 then return
            else
                sym = sym - 256
                local l = LB[sym] + bits(LE[sym])
                local ds = decode(hd) + 1
                local d = DB[ds] + bits(DE[ds])
                for _ = 1, l do on = on + 1; out[on] = out[on - d] end
            end
        end
    end
    repeat
        local last = bits(1)
        local typ = bits(2)
        if typ == 0 then
            bitbuf, bitcnt = 0, 0
            local l = (data:byte(pos) or 0) + (data:byte(pos + 1) or 0) * 256
            pos = pos + 4
            for i = 0, l - 1 do on = on + 1; out[on] = data:byte(pos + i) end
            pos = pos + l
        elseif typ == 1 then
            if not fixedL then
                local lens = {}
                for i = 0, 143 do lens[i] = 8 end
                for i = 144, 255 do lens[i] = 9 end
                for i = 256, 279 do lens[i] = 7 end
                for i = 280, 287 do lens[i] = 8 end
                fixedL = build(lens, 288)
                local dl = {}
                for i = 0, 29 do dl[i] = 5 end
                fixedD = build(dl, 30)
            end
            codes(fixedL, fixedD)
        elseif typ == 2 then
            local nlen, ndist, ncode = bits(5) + 257, bits(5) + 1, bits(4) + 4
            local ORD = {16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15}
            local lens = {}
            for i = 0, 18 do lens[i] = 0 end
            for i = 1, ncode do lens[ORD[i]] = bits(3) end
            local hc = build(lens, 19)
            local ll, idx = {}, 0
            while idx < nlen + ndist do
                local sym = decode(hc)
                if sym < 16 then ll[idx] = sym; idx = idx + 1
                else
                    local prev, rep = 0, 0
                    if sym == 16 then prev = ll[idx - 1]; rep = 3 + bits(2)
                    elseif sym == 17 then rep = 3 + bits(3)
                    else rep = 11 + bits(7) end
                    for _ = 1, rep do ll[idx] = prev; idx = idx + 1 end
                end
            end
            local l1, d1 = {}, {}
            for i = 0, nlen - 1 do l1[i] = ll[i] end
            for i = 0, ndist - 1 do d1[i] = ll[nlen + i] end
            codes(build(l1, nlen), build(d1, ndist))
        else
            error(_kdsdc({135,132,129,197,135,137,138,134,142,197,145,156,149,128}))
        end
    until last == 1
    local parts, np = {}, 0
    local unp = table.unpack or unpack
    for i = 1, on, 4000 do
        np = np + 1
        parts[np] = string.char(unp(out, i, math.min(i + 3999, on)))
    end
    return table.concat(parts)
end

local GAMES = {
  {key=_kdsdc({136,136,215}), name=_kdsdc({168,144,151,129,128,151,197,168,156,150,145,128,151,156,197,215}), ids={142823291}, note=_kdsdc({174,161,182,197,168,168,215,197,166,173,160,164,177}), z=[=====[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]=====]},
  {key=_kdsdc({150,138,134,134,128,151}), name=_kdsdc({177,144,151,135,138,197,182,138,134,134,128,151}), ids={101880234193261}, note=_kdsdc({164,144,145,138,197,206,197,135,132,137,137,197,160,182,181,201,197,135,132,137,137,197,149,151,128,129,140,134,145,140,138,139,201,197,135,138,145}), z=[=====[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]=====]},
  {key=_kdsdc({150,140,129,128,150,145,151,140,142,128}), name=_kdsdc({182,140,129,128,150,145,151,140,142,128,197,182,138,134,134,128,151}), ids={72198716631731}, note=_kdsdc({167,132,137,137,197,160,182,181,201,197,132,140,136,201,197,132,144,145,138,197,131,128,132,145,144,151,128,150}), z=[=====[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]=====]},
  {key=_kdsdc({147,132,139,145,132,130,128}), name=_kdsdc({179,132,139,145,132,130,128}), ids={9818227981}, note=_kdsdc({174,161,182,197,179,164,171,177,164,162,160,197,166,173,160,164,177}), z=[=====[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]=====]},
  {key=_kdsdc({147,132,137,138,151,132,139,145}), name=_kdsdc({163,128,132,151,137,128,150,150,197,166,138,139,145,151,132,134,145,197,205,179,132,137,138,151,132,139,145,197,150,145,156,137,128,204}), ids={131088854031226}, note=_kdsdc({174,161,197,182,160,183,179,172,166,160,182,197,179,164,169,170,183,164,171,177,197,166,173,160,164,177}), z=[=====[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]=====]},
  {key=_kdsdc({151,140,147,132,137,150}), name=_kdsdc({183,172,179,164,169,182}), ids={17625359962}, note=_kdsdc({164,144,145,138,200,137,138,134,142,201,197,132,144,145,138,200,150,141,138,145,201,197,129,144,128,137,197,160,182,181}), z=[=====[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]=====]},
  {key=_kdsdc({135,137,138,157,150,145,151,140,142,128}), name=_kdsdc({167,137,138,157,182,145,151,140,142,128}), ids={114234929420007}, note=_kdsdc({174,161,182,197,167,169,170,189,182,177,183,172,174,160,197,166,173,160,164,177}), z=[=====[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]=====]},
  {key=_kdsdc({134,138,137,129,146,132,151}), name=_kdsdc({166,138,137,129,197,178,132,151}), ids={13687899540}, note=_kdsdc({174,161,182,197,166,138,137,129,197,178,132,151,197,134,141,128,132,145}), z=[=====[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]=====]},
  {key=_kdsdc({147,138,137,137,128,156,135,132,137,137}), name=_kdsdc({179,138,137,137,128,156,135,132,137,137,197,169,128,130,128,139,129,150}), ids={85395484560711}, note=_kdsdc({174,161,182,197,179,170,169,169,160,188,167,164,169,169,197,166,173,160,164,177}), z=[=====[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]=====]},
  {key=_kdsdc({150,138,144,145,141,137,138,139,129,138,139}), name=_kdsdc({182,138,144,145,141,197,169,138,139,129,138,139,197,183,128,136,132,150,145,128,151,128,129}), ids={}, note=_kdsdc({145,151,140,150,145,132,139,140,144,150,151,128,157,197,134,141,128,132,145,197,205,149,137,132,134,128,197,140,129,197,139,138,145,197,142,139,138,146,139,201,197,139,138,197,132,144,145,138,200,129,128,145,128,134,145,204}), z=[=====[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]=====]}
}


local function setW(key, v)
    local w = Widgets[key]
    if w then pcall(w, v) else _G[key] = v end
end
GAMES[#GAMES + 1] = {key = _kdsdc({131,151,132,136,128,135,151,128,132,142}), name = _kdsdc({163,183,164,168,160,167,183,160,164,174,197,166,141,132,149,145,128,151,197,215}), ids = {134088739922674},
    note = _kdsdc({173,140,129,129,128,139,200,149,137,132,156,128,151,197,150,134,132,139,201,197,132,140,136,135,138,145,197,206,197,160,182,181,197,149,151,128,150,128,145}),
    run = function()
        setW(_kdsdc({170,151,149,141,132,139,182,134,132,139}), true)
        setW(_kdsdc({164,140,136,135,138,145}), true); setW(_kdsdc({164,144,145,138,169,138,134,142}), true); setW(_kdsdc({164,140,136,182,145,140,134,142,156}), true); setW(_kdsdc({164,140,136,177,128,132,136,166,141,128,134,142}), true)
        setW(_kdsdc({164,144,145,138,163,140,151,128}), false)
        _G.AimMethod = _kdsdc({168,138,144,150,128})
        setW(_kdsdc({160,182,181,186,160,139,132,135,137,128,129}), true); setW(_kdsdc({160,182,181,186,167,138,157,128,150}), true); setW(_kdsdc({160,182,181,186,171,132,136,128,150}), true); setW(_kdsdc({160,182,181,186,161,140,150,145,132,139,134,128}), true)
        setW(_kdsdc({160,182,181,186,173,128,132,137,145,141,167,132,151}), true); setW(_kdsdc({160,182,181,186,182,142,128,137,128,145,138,139}), true); setW(_kdsdc({160,182,181,186,173,128,132,129,161,138,145}), true)
        setW(_kdsdc({160,182,181,186,177,128,132,136,166,141,128,134,142}), false)
    end}
local activeGame = {}
local function activateGame(g)
    if activeGame[g.key] then Toast(g.name .. _kdsdc({197,140,150,197,132,137,151,128,132,129,156,197,132,134,145,140,147,128})); return end
    if g.run then
        activeGame[g.key] = true
        local ok, err = pcall(g.run)
        if not ok then activeGame[g.key] = nil; Toast(g.name .. _kdsdc({197,128,151,151,138,151,223,197}) .. tostring(err):sub(1, 90)); return end
        Toast(g.name .. _kdsdc({197,149,151,128,150,128,145,197,132,149,149,137,140,128,129}))
        return
    end
    if not loadstring then Toast(_kdsdc({177,141,140,150,197,128,157,128,134,144,145,138,151,197,141,132,150,197,139,138,197,137,138,132,129,150,145,151,140,139,130})); return end
    local okU, srcText = pcall(function() return g.src or KDS_inflate(KDS_b64(g.z)) end)
    if not okU or type(srcText) ~= _kdsdc({150,145,151,140,139,130}) then Toast(_kdsdc({166,138,144,137,129,197,139,138,145,197,144,139,149,132,134,142,197}) .. g.name); return end
    local fn, err = loadstring(srcText, _kdsdc({216,174,161,182,186}) .. g.key)
    if not fn then Toast(_kdsdc({166,138,144,137,129,197,139,138,145,197,134,138,136,149,140,137,128,197}) .. g.name .. _kdsdc({223,197}) .. tostring(err):sub(1, 80)); return end
    activeGame[g.key] = true
    task.spawn(function()
        local ok, e = pcall(fn)
        if not ok then activeGame[g.key] = nil; Toast(g.name .. _kdsdc({197,128,151,151,138,151,223,197}) .. tostring(e):sub(1, 90)) end
    end)
    Toast(g.name .. _kdsdc({197,132,134,145,140,147,132,145,128,129}))
end

CreateSection(P[_kdsdc({162,164,168,160,182})], _kdsdc({7,113,101,7,113,101,197,162,164,168,160,197,182,166,183,172,181,177,182,197,7,113,101,7,113,101}))
Info(P[_kdsdc({162,164,168,160,182})], _kdsdc({177,141,140,150,197,144,139,140,147,128,151,150,132,137,197,136,128,139,144,197,140,150,197,145,141,128,197,129,128,131,132,144,137,145,197,132,139,129,197,146,138,151,142,150,197,140,139,197,128,147,128,151,156,197,130,132,136,128,203,197,172,131,197,156,138,144,197,132,151,128,197,140,139,197,138,139,128,197,138,131,197,145,141,128,150,128,197,130,132,136,128,150,201,197,149,151,128,150,150,197,164,134,145,140,147,132,145,128,197,145,138,197,150,146,140,145,134,141,197,138,139,197,140,145,150,197,129,128,129,140,134,132,145,128,129,197,134,141,128,132,145,197,205,140,145,197,138,149,128,139,150,197,140,145,150,197,138,146,139,197,136,128,139,144,201,197,144,150,144,132,137,137,156,197,183,140,130,141,145,182,141,140,131,145,204,203,197,162,132,136,128,150,197,129,128,145,128,134,145,128,129,197,131,151,138,136,197,156,138,144,151,197,134,144,151,151,128,139,145,197,149,137,132,134,128,197,132,151,128,197,136,132,151,142,128,129,203}), 48)
local ordered = {}
for _, g in ipairs(GAMES) do
    local det = false
    for _, id in ipairs(g.ids) do if game.PlaceId == id or game.GameId == id then det = true end end
    g.detected = det
    ordered[#ordered + 1] = g
end
table.sort(ordered, function(a, b) if a.detected ~= b.detected then return a.detected end return a.name < b.name end)
for _, g in ipairs(ordered) do
    local row = Instance.new(_kdsdc({163,151,132,136,128}))
    row.Size = UDim2.new(1, -10, 0, 50); row.BackgroundColor3 = Color3.fromRGB(24, 18, 20); row.BorderSizePixel = 0
    row.ZIndex = 2; row.Parent = P[_kdsdc({162,164,168,160,182})]
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), row).CornerRadius = UDim.new(0, 8)
    local st = Instance.new(_kdsdc({176,172,182,145,151,138,142,128}), row); st.Color = Color3.fromRGB(180, 40, 40); st.Thickness = 1; st.Transparency = g.detected and 0.1 or 0.75
    local nm = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    nm.Size = UDim2.new(1, -150, 0, 24); nm.Position = UDim2.new(0, 14, 0, 6); nm.BackgroundTransparency = 1
    nm.Text = g.name; nm.Font = Enum.Font.GothamBold; nm.TextSize = 15; nm.TextColor3 = RC.new(1, 1, 1)
    nm.TextXAlignment = Enum.TextXAlignment.Left; nm.ZIndex = 3; nm.Parent = row
    local sub = Instance.new(_kdsdc({177,128,157,145,169,132,135,128,137}))
    sub.Size = UDim2.new(1, -150, 0, 16); sub.Position = UDim2.new(0, 14, 0, 28); sub.BackgroundTransparency = 1
    sub.Text = g.detected and _kdsdc({7,114,106,197,161,160,177,160,166,177,160,161,197,200,197,156,138,144,197,132,151,128,197,140,139,197,145,141,140,150,197,130,132,136,128}) or g.note
    sub.Font = Enum.Font.Gotham; sub.TextSize = 11; sub.TextXAlignment = Enum.TextXAlignment.Left; sub.ZIndex = 3
    sub.TextColor3 = g.detected and RC.fromRGB(90, 255, 130) or RC.fromRGB(150, 125, 125); sub.Parent = row
    local ab = Instance.new(_kdsdc({177,128,157,145,167,144,145,145,138,139}))
    ab.Size = UDim2.new(0, 120, 0, 32); ab.Position = UDim2.new(1, -132, 0.5, -16)
    ab.BackgroundColor3 = Color3.fromRGB(190, 20, 20); ab.Text = _kdsdc({164,166,177,172,179,164,177,160}); ab.Font = Enum.Font.GothamBold
    ab.TextSize = 13; ab.TextColor3 = RC.new(1, 1, 1); ab.ZIndex = 3; ab.Parent = row
    Instance.new(_kdsdc({176,172,166,138,151,139,128,151}), ab).CornerRadius = UDim.new(0, 6)
    ab.MouseEnter:Connect(function() TweenService:Create(ab, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(240, 40, 40)}):Play() end)
    ab.MouseLeave:Connect(function() TweenService:Create(ab, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(190, 20, 20)}):Play() end)
    ab.MouseButton1Click:Connect(function()
        activateGame(g)
        if activeGame[g.key] then ab.Text = _kdsdc({164,166,177,172,179,160}); ab.BackgroundColor3 = RC.fromRGB(30, 130, 60) end
    end)
end






local rad, sin, cos, abs, max, min, pi = math.rad, math.sin, math.cos, math.abs, math.max, math.min, math.pi
local function ang(x, y, z) return CFrame.Angles(rad(x), rad(y), rad(z)) end
local function pos(x, y, z) return CFrame.new(x, y, z) end


local DANCES = {
    {_kdsdc({163,137,138,150,150}), function(t)
        local sw = sin(t * 10)
        local k = 15 + 10 * abs(sw)
        return {
            root = pos(sw * 0.45, -0.1, 0) * ang(0, sw * 14, 0),
            waist = ang(0, -sw * 10, 0),
            ls = ang(-25, 0, -sw * 42 - 5), rs = ang(-25, 0, -sw * 42 + 5),
            le = ang(30, 0, 0), re = ang(30, 0, 0),
            lh = ang(0, 0, 0), rh = ang(0, 0, 0),
            lk = ang(-k, 0, 0), rk = ang(-k, 0, 0),
        }
    end},
    {_kdsdc({161,128,131,132,144,137,145,197,161,132,139,134,128}), function(t)
        local p = sin(t * 7)
        local u, v = max(p, 0), max(-p, 0)
        local b = abs(p)
        return {
            root = pos(0, -0.18 * b, 0) * ang(0, 14 * sin(t * 3.5), 0),
            waist = ang(-6, -10 * sin(t * 3.5), 0),
            rs = ang(150 * u + 15, 0, 12), re = ang(70 * u + 20, 0, 0),
            ls = ang(150 * v + 15, 0, -12), le = ang(70 * v + 20, 0, 0),
            lk = ang(-30 * b, 0, 0), rk = ang(-30 * b, 0, 0),
            lh = ang(12 * b, 0, 0), rh = ang(12 * b, 0, 0),
        }
    end},
    {_kdsdc({170,151,132,139,130,128,197,175,144,150,145,140,134,128}), function(t)
        local a = sin(t * 8)
        local h = sin(t * 4)
        return {
            root = pos(0, -0.12 * abs(a), 0) * ang(0, 26 * h, 0),
            waist = ang(0, -14 * h, 0),
            rs = ang(85 * a, 0, 14), ls = ang(-85 * a, 0, -14),
            re = ang(75, 0, 0), le = ang(75, 0, 0),
            lh = ang(28 * max(0, h), 0, 0), rh = ang(28 * max(0, -h), 0, 0),
            lk = ang(-30 * max(0, h), 0, 0), rk = ang(-30 * max(0, -h), 0, 0),
        }
    end},
    {_kdsdc({161,132,135}), function(t)
        local e = min(1, t / 0.18)
        local bob = 1 + 0.06 * sin(t * 6)
        local function L(a) return CFrame.new():Lerp(a, e) end
        return {
            waist = L(ang(-14, -16, 0)),
            neck = L(ang(-38, -22, 0)),
            rs = L(ang(0, 0, 150 * bob)), re = L(ang(5, 0, 0)),
            ls = L(ang(105, 0, 38)), le = L(ang(125, 0, 0)),
            lk = L(ang(-12, 0, 0)), rk = L(ang(-6, 0, 0)),
        }
    end},
    {_kdsdc({177,132,142,128,197,177,141,128,197,169}), function(t)
        local s = sin(t * 6)
        return {
            root = pos(0.28 * s, -0.12, 0) * ang(0, 18 * s, 0),
            waist = ang(0, -8 * s, 0),
            ls = ang(125, 0, 12), rs = ang(125, 0, -12),
            le = ang(115, 0, 0), re = ang(115, 0, 0),
            lk = ang(-22, 0, 0), rk = ang(-22, 0, 0),
            lh = ang(10, 0, 0), rh = ang(10, 0, 0),
        }
    end},
    {_kdsdc({173,156,149,128,197,175,144,136,149,150}), function(t)
        local u = (sin(t * 8) + 1) * 0.5
        return {
            root = pos(0, 0.45 * u, 0),
            ls = ang(0, 0, -(30 + 135 * u)), rs = ang(0, 0, 30 + 135 * u),
            lk = ang(-35 * (1 - u), 0, 0), rk = ang(-35 * (1 - u), 0, 0),
            lh = ang(15 * (1 - u), 0, 0), rh = ang(15 * (1 - u), 0, 0),
        }
    end},
    {_kdsdc({182,149,140,139}), function(t)
        return {
            root = ang(0, (t * 420) % 360, 0),
            ls = ang(0, 0, -80), rs = ang(0, 0, 80),
            lk = ang(-10, 0, 0), rk = ang(-10, 0, 0),
        }
    end},
}

local R15_JOINTS = {
    root = {_kdsdc({169,138,146,128,151,177,138,151,150,138}), _kdsdc({183,138,138,145})}, waist = {_kdsdc({176,149,149,128,151,177,138,151,150,138}), _kdsdc({178,132,140,150,145})}, neck = {_kdsdc({173,128,132,129}), _kdsdc({171,128,134,142})},
    ls = {_kdsdc({169,128,131,145,176,149,149,128,151,164,151,136}), _kdsdc({169,128,131,145,182,141,138,144,137,129,128,151})}, rs = {_kdsdc({183,140,130,141,145,176,149,149,128,151,164,151,136}), _kdsdc({183,140,130,141,145,182,141,138,144,137,129,128,151})},
    le = {_kdsdc({169,128,131,145,169,138,146,128,151,164,151,136}), _kdsdc({169,128,131,145,160,137,135,138,146})}, re = {_kdsdc({183,140,130,141,145,169,138,146,128,151,164,151,136}), _kdsdc({183,140,130,141,145,160,137,135,138,146})},
    lh = {_kdsdc({169,128,131,145,176,149,149,128,151,169,128,130}), _kdsdc({169,128,131,145,173,140,149})}, rh = {_kdsdc({183,140,130,141,145,176,149,149,128,151,169,128,130}), _kdsdc({183,140,130,141,145,173,140,149})},
    lk = {_kdsdc({169,128,131,145,169,138,146,128,151,169,128,130}), _kdsdc({169,128,131,145,174,139,128,128})}, rk = {_kdsdc({183,140,130,141,145,169,138,146,128,151,169,128,130}), _kdsdc({183,140,130,141,145,174,139,128,128})},
}

local cur = {fn = nil, J = nil, t0 = 0, track = nil, tt = 0}
local NEUTRAL = CFrame.new()

local function stopDance()
    pcall(function() RunService:UnbindFromRenderStep(_kdsdc({166,176,174,176,183,186,161,164,171,166,160})) end)
    if cur.J then
        for _, m in pairs(cur.J) do pcall(function() m.Transform = NEUTRAL end) end
    end
    cur.fn, cur.J = nil, nil
    local tr = cur.track
    cur.track = nil
    if tr then pcall(function() tr:Stop(0.15) end); pcall(function() tr:Destroy() end) end
end
genv2.CUKUR_STOPDANCE = stopDance

local function getHum()
    local char = LocalPlayer.Character
    return char, char and char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
end

local function startDance(name, fn)
    local char, hum = getHum()
    if not hum then Toast(_kdsdc({171,138,197,173,144,136,132,139,138,140,129,197,131,138,144,139,129,197,200,197,129,132,139,134,128,150,197,139,128,128,129,197,132,197,139,138,151,136,132,137,197,134,141,132,151,132,134,145,128,151})); return end
    if hum.RigType ~= Enum.HumanoidRigType.R15 then Toast(_kdsdc({161,132,139,134,128,150,197,139,128,128,129,197,132,139,197,183,212,208,197,134,141,132,151,132,134,145,128,151,197,205,156,138,144,151,150,197,140,150,197,183,211,204})); return end
    stopDance()
    local J = {}
    for key, def in pairs(R15_JOINTS) do
        local part = char:FindFirstChild(def[1])
        local m = part and part:FindFirstChild(def[2])
        if m and m:IsA(_kdsdc({168,138,145,138,151,211,161})) then J[key] = m end
    end
    if not next(J) then Toast(_kdsdc({166,138,144,137,129,197,139,138,145,197,131,140,139,129,197,145,141,128,197,143,138,140,139,145,150,197,138,131,197,156,138,144,151,197,134,141,132,151,132,134,145,128,151})); return end
    cur.fn, cur.J, cur.t0 = fn, J, os.clock()
    RunService:BindToRenderStep(_kdsdc({166,176,174,176,183,186,161,164,171,166,160}), Enum.RenderPriority.Last.Value, function()
        local f, jj = cur.fn, cur.J
        if not f then return end
        local now = os.clock()
        local t = (now - cur.t0) * (_G.DanceSpeed or 1)
        local ok, pose = pcall(f, t)
        if not ok or type(pose) ~= _kdsdc({145,132,135,137,128}) then return end
        local w = min(1, (now - cur.t0) / 0.2)
        for key, m in pairs(jj) do
            if m.Parent then
                local cf = pose[key] or NEUTRAL
                m.Transform = (w >= 1) and cf or NEUTRAL:Lerp(cf, w)
            end
        end
    end)
end

local function playAnimId(id, label)
    local char, hum = getHum()
    if not hum then Toast(_kdsdc({171,138,197,173,144,136,132,139,138,140,129,197,131,138,144,139,129})); return end
    stopDance()
    local anim = Instance.new(_kdsdc({164,139,140,136,132,145,140,138,139}))
    anim.AnimationId = _kdsdc({151,135,157,132,150,150,128,145,140,129,223,202,202}) .. tostring(id)
    local animator = hum:FindFirstChildOfClass(_kdsdc({164,139,140,136,132,145,138,151}))
    local ok, tr = pcall(function()
        if animator then return animator:LoadAnimation(anim) end
        return hum:LoadAnimation(anim)
    end)
    if not ok or not tr then Toast(_kdsdc({166,138,144,137,129,197,139,138,145,197,137,138,132,129,197,132,139,140,136,132,145,140,138,139,197}) .. tostring(id)); return end
    tr.Priority = Enum.AnimationPriority.Action4
    tr.Looped = _G.DanceLoop ~= false
    tr:Play(0.2, 1, _G.DanceSpeed or 1)
    cur.track = tr; cur.tt = os.clock()
    task.delay(1.2, function()
        if cur.track == tr and tr.Length <= 0 then
            stopDance()
            Toast(_kdsdc({194}) .. tostring(label) .. _kdsdc({194,197,134,138,144,137,129,197,139,138,145,197,137,138,132,129,197,200,197,183,138,135,137,138,157,197,138,139,137,156,197,132,137,137,138,146,150,197,132,139,140,136,132,145,140,138,139,150,197,145,141,128,197,130,132,136,128,197,136,132,156,197,144,150,128}))
        end
    end)
end

RunService.Heartbeat:Connect(function()
    if not (cur.fn or cur.track) then return end
    if _G.DanceStopOnMove ~= false and os.clock() - math.max(cur.t0, cur.tt) > 0.4 then
        local _, hum = getHum()
        if hum and hum.MoveDirection.Magnitude > 0.1 then stopDance() end
    end
end)
LocalPlayer.CharacterAdded:Connect(stopDance)

CreateToggle(P[_kdsdc({168,172,182,166})], _kdsdc({182,134,132,139,197,173,140,129,129,128,139,197,166,141,132,151,132,134,145,128,151,150,197,205,130,132,136,128,150,197,145,141,132,145,197,141,140,129,128,197,149,137,132,156,128,151,150,222,197,132,137,146,132,156,150,197,138,139,197,140,139,197,163,183,164,168,160,167,183,160,164,174,204}), false, function(v) _G.OrphanScan = v end, _kdsdc({170,151,149,141,132,139,182,134,132,139}))
CreateSection(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({7,113,101,7,113,101,197,166,170,171,177,183,170,169,182,197,7,113,101,7,113,101}))
CreateButton(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({7,106,92,197,197,182,177,170,181,197,161,164,171,166,160}), function() stopDance() end, RC.fromRGB(110, 28, 28))
CreateToggle(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({182,145,138,149,197,178,141,128,139,197,172,197,168,138,147,128}), true, function(v) _G.DanceStopOnMove = v end, _kdsdc({161,132,139,134,128,182,145,138,149,170,139,168,138,147,128}))
CreateSlider(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({161,132,139,134,128,197,182,149,128,128,129}), 0.3, 2.5, 1, function(v) _G.DanceSpeed = v end, _kdsdc({161,132,139,134,128,182,149,128,128,129}))
Info(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({177,141,128,150,128,197,132,151,128,197,135,144,140,137,145,200,140,139,197,129,132,139,134,128,150,197,145,141,132,145,197,136,138,147,128,197,156,138,144,151,197,134,141,132,151,132,134,145,128,151,194,150,197,143,138,140,139,145,150,197,138,139,197,188,170,176,183,197,150,134,151,128,128,139,197,138,139,137,156,197,205,134,137,140,128,139,145,200,150,140,129,128,204,197,200,197,138,145,141,128,151,197,149,137,132,156,128,151,150,197,134,132,139,139,138,145,197,150,128,128,197,145,141,128,136,203,197,183,212,208,197,134,141,132,151,132,134,145,128,151,150,197,138,139,137,156,203,197,177,141,128,156,197,132,151,128,197,136,156,197,138,146,139,197,132,149,149,151,138,157,140,136,132,145,140,138,139,150,197,138,131,197,145,141,128,197,163,138,151,145,139,140,145,128,197,136,138,147,128,150,201,197,139,138,145,197,145,141,128,197,138,151,140,130,140,139,132,137,197,132,139,140,136,132,145,140,138,139,150,203}), 48)
CreateSection(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({7,113,101,7,113,101,197,161,164,171,166,160,182,197,7,113,101,7,113,101}))
for _, d in ipairs(DANCES) do
    CreateButton(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({21,122,119,102,197,197}) .. d[1], function() startDance(d[1], d[2]) end)
end
CreateSection(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({7,113,101,7,113,101,197,164,171,172,168,164,177,172,170,171,197,172,161,197,205,132,129,147,132,139,134,128,129,204,197,7,113,101,7,113,101}))
Info(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({170,149,145,140,138,139,132,137,223,197,145,156,149,128,197,132,139,197,132,139,140,136,132,145,140,138,139,197,172,161,197,132,139,129,197,149,151,128,150,150,197,160,139,145,128,151,203,197,183,138,135,137,138,157,197,138,139,137,156,197,149,137,132,156,150,197,132,150,150,128,145,150,197,145,141,128,197,134,144,151,151,128,139,145,197,130,132,136,128,197,140,150,197,132,137,137,138,146,128,129,197,145,138,197,144,150,128,197,205,131,138,151,197,128,157,132,136,149,137,128,197,138,131,131,140,134,140,132,137,197,183,138,135,137,138,157,197,128,136,138,145,128,150,204,201,197,150,138,197,136,132,139,156,197,172,161,150,197,131,132,140,137,197,146,140,145,141,197,194,131,132,140,137,128,129,197,145,138,197,137,138,132,129,194,203}), 36)
CreateTextBox(P[_kdsdc({161,164,171,166,160,182})], _kdsdc({164,139,140,136,132,145,140,138,139,197,172,161,197,145,141,128,139,197,160,139,145,128,151}), function(t)
    local id = tostring(t or _kdsdc({})):match(_kdsdc({205,192,129,206,204}))
    if id then playAnimId(id, id) elseif tostring(t or _kdsdc({})) ~= _kdsdc({}) then Toast(_kdsdc({177,156,149,128,197,138,139,137,156,197,145,141,128,197,139,144,136,135,128,151,197,138,131,197,145,141,128,197,132,139,140,136,132,145,140,138,139,197,172,161})) end
end)
end)()






;(function()
local Color3 = RealColor3
local clock = os.clock
local floor, atan2, clamp, sqrt, mmin, mmax = math.floor, math.atan2, math.clamp, math.sqrt, math.min, math.max
local V2, V3 = Vector2.new, Vector3.new
local BLACK = Color3.new(0, 0, 0)
local MATE_COL = Color3.fromRGB(70, 160, 255)
local RIVALS_PLACE = 17625359962
local genv = (getgenv and getgenv()) or _G
local Teams = nil
pcall(function() Teams = game:GetService(_kdsdc({177,128,132,136,150})) end)

local function cam() return workspace.CurrentCamera end








local FRAMEBREAK_PLACE = 134088739922674
local function orphOn() return game.PlaceId == FRAMEBREAK_PLACE or _G.OrphanScan == true end
local orphAlive = true
local proxies, proxyList, deadProxies = {}, {}, {}
local mapped = setmetatable({}, {__mode = _kdsdc({142})})
local proxyMT = {}
proxyMT.__index = function(t, k)
    local m = rawget(t, _kdsdc({166,141,132,151,132,134,145,128,151}))
    if k == _kdsdc({181,132,151,128,139,145}) then return m and m.Parent end
    if k == _kdsdc({162,128,145,164,145,145,151,140,135,144,145,128}) then return function(_, n) return m and m:GetAttribute(n) end end
    if k == _kdsdc({162,128,145,166,141,140,137,129,151,128,139}) then return function() return {} end end
    if k == _kdsdc({163,140,139,129,163,140,151,150,145,166,141,140,137,129}) then return function() return nil end end
    return nil
end

local function looksLikeChar(m)
    return m:IsA(_kdsdc({168,138,129,128,137})) and m.Parent ~= workspace
        and m:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) ~= nil and m:FindFirstChild(_kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145})) ~= nil
end

local function ownerOf(m)
    local list = Players:GetPlayers()
    local names, x = {}, m
    for _ = 1, 4 do
        if x and x ~= workspace then names[x.Name] = true; x = x.Parent end
    end
    for i = 1, #list do
        local p = list[i]
        if names[p.Name] or names[tostring(p.UserId)] then return p end
    end
    local ok, at = pcall(function() return m:GetAttributes() end)
    if ok and at then
        for _, v in pairs(at) do
            if type(v) == _kdsdc({150,145,151,140,139,130}) or type(v) == _kdsdc({139,144,136,135,128,151}) then
                for i = 1, #list do
                    local p = list[i]
                    if v == p.Name or v == p.DisplayName or v == p.UserId then return p end
                end
            end
        end
    end
    return nil
end

local function registerChar(m)
    if proxies[m] ~= nil or not looksLikeChar(m) then return end
    local list = Players:GetPlayers()
    for i = 1, #list do
        if list[i].Character == m then proxies[m] = false; return end
    end
    local owner = ownerOf(m)
    if owner and owner ~= LocalPlayer then mapped[owner] = m; proxies[m] = false; return end
    local hero = m:GetAttribute(_kdsdc({166,141,132,151,132,134,145,128,151}))
    local nm = type(hero) == _kdsdc({150,145,151,140,139,130}) and hero ~= _kdsdc({}) and hero or _kdsdc({181,137,132,156,128,151})
    local px = setmetatable({Name = nm, DisplayName = nm, UserId = 0, Character = m, IsProxy = true}, proxyMT)
    proxies[m] = px
    proxyList[#proxyList + 1] = px
end

local function scanFrom(inst, depth, budget)
    local kids = inst:GetChildren()
    for i = 1, #kids do
        local c = kids[i]
        budget.n = budget.n - 1
        if budget.n <= 0 then return end
        if budget.n % 1500 == 0 then task.wait() end
        if c:IsA(_kdsdc({168,138,129,128,137})) and c:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129})) then
            registerChar(c)
        elseif depth < 5 and (c:IsA(_kdsdc({163,138,137,129,128,151})) or c:IsA(_kdsdc({168,138,129,128,137}))) then
            scanFrom(c, depth + 1, budget)
            if budget.n <= 0 then return end
        end
    end
end

task.spawn(function()
    while orphAlive do
        if orphOn() then
            pcall(scanFrom, workspace, 1, {n = 20000})
            for m in pairs(proxies) do if not m.Parent then proxies[m] = nil end end
        end
        task.wait(4)
    end
end)
pcall(function()
    workspace.DescendantAdded:Connect(function(d)
        if orphOn() and d:IsA(_kdsdc({173,144,136,132,139,138,140,129})) then
            task.delay(0.3, function()
                local m = d.Parent
                if m and m:IsA(_kdsdc({168,138,129,128,137})) then pcall(registerChar, m) end
            end)
        end
    end)
end)


local function listPlayers()
    local base = Players:GetPlayers()
    if #proxyList == 0 then return base end
    local i = 1
    while i <= #proxyList do
        local px = proxyList[i]
        local m = rawget(px, _kdsdc({166,141,132,151,132,134,145,128,151}))
        if not m or not m.Parent then
            deadProxies[px] = true
            if m then proxies[m] = nil end
            table.remove(proxyList, i)
        else
            base[#base + 1] = px
            i = i + 1
        end
    end
    return base
end


local cc = setmetatable({}, {__mode = _kdsdc({142})})
local function cget(p)
    local e = cc[p]
    local now = clock()
    if e then
        local ch = e.c
        if ch and ch.Parent then
            if now - e.t < 1 then return ch end
        elseif now - e.t < 0.3 then
            return nil
        end
    end
    local ch = mapped[p]
    if ch and not ch.Parent then mapped[p] = nil; ch = nil end
    ch = ch or getChar(p)
    cc[p] = {c = ch, t = now}
    return ch
end
local function myChar() return cget(LocalPlayer) or LocalPlayer.Character end

local function isGameActive()
    local f = iswindowactive or isrbxactive
    if f then
        local ok, r = pcall(f)
        if ok and r == false then return false end
    end
    return true
end

local function Notify(msg)
    pcall(function()
        game:GetService(_kdsdc({182,145,132,151,145,128,151,162,144,140})):SetCore(_kdsdc({182,128,139,129,171,138,145,140,131,140,134,132,145,140,138,139}), {Title = _kdsdc({166,176,174,176,183,197,174,161}), Text = msg, Duration = 4})
    end)
end

local warned = {}
local function safe(tag, fn, a)
    local ok, err = pcall(fn, a)
    if not ok and not warned[tag] then
        warned[tag] = true
        warn(_kdsdc({190,166,176,174,176,183,197,174,161,184,197}) .. tag .. _kdsdc({223,197}) .. tostring(err))
    end
end




local function isAlive(char)
    if char:GetAttribute(_kdsdc({160,137,140,136,140,139,132,145,128,129})) == true then return false end
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
    if hum then return hum.Health > 0 end
    local h = char:GetAttribute(_kdsdc({173,128,132,137,145,141}))
    if type(h) == _kdsdc({139,144,136,135,128,151}) then return h > 0 end
    for _, v in ipairs(char:GetChildren()) do
        if v:IsA(_kdsdc({167,132,150,128,181,132,151,145})) and v.Transparency < 0.95 then return true end
    end
    return false
end

local function healthOf(char)
    local hum = char:FindFirstChildOfClass(_kdsdc({173,144,136,132,139,138,140,129}))
    if hum and hum.MaxHealth > 0 then return hum.Health, hum.MaxHealth end
    local h, m = char:GetAttribute(_kdsdc({173,128,132,137,145,141})), char:GetAttribute(_kdsdc({168,132,157,173,128,132,137,145,141}))
    if type(h) == _kdsdc({139,144,136,135,128,151}) then
        return h, (type(m) == _kdsdc({139,144,136,135,128,151}) and m > 0) and m or 100
    end
    return nil
end







local TEAM_KEYS = {_kdsdc({177,128,132,136,174,128,156}),_kdsdc({177,128,132,136}),_kdsdc({177,128,132,136,172,161}),_kdsdc({145,128,132,136}),_kdsdc({145,128,132,136,172,129}),_kdsdc({177,128,132,136,172,129}),_kdsdc({131,132,134,145,140,138,139}),_kdsdc({163,132,134,145,140,138,139}),_kdsdc({150,140,129,128}),_kdsdc({182,140,129,128}),_kdsdc({130,151,138,144,149}),_kdsdc({162,151,138,144,149})}
local envState = {t = -10, on = false}
local function envGame()
    if game.PlaceId == RIVALS_PLACE then return true end
    local now = clock()
    if now - envState.t > 1 then
        envState.t = now
        local found = false
        for _, p in ipairs(Players:GetPlayers()) do
            local e = p:GetAttribute(_kdsdc({160,139,147,140,151,138,139,136,128,139,145,172,161}))
            if e ~= nil and e ~= _kdsdc({}) then found = true; break end
        end
        envState.on = found
    end
    return envState.on
end

local function teamValue(plr)
    for _, v in ipairs(plr:GetChildren()) do
        if v:IsA(_kdsdc({182,145,151,140,139,130,179,132,137,144,128})) or v:IsA(_kdsdc({172,139,145,179,132,137,144,128})) or v:IsA(_kdsdc({171,144,136,135,128,151,179,132,137,144,128})) or v:IsA(_kdsdc({170,135,143,128,134,145,179,132,137,144,128})) then
            local n = v.Name:lower()
            if n == _kdsdc({145,128,132,136}) or n == _kdsdc({145,128,132,136,140,129}) or n == _kdsdc({131,132,134,145,140,138,139}) or n == _kdsdc({150,140,129,128}) then return tostring(v.Value) end
        end
    end
    return nil
end

local function computeEnemy(p)
    if envGame() then
        local me = LocalPlayer:GetAttribute(_kdsdc({160,139,147,140,151,138,139,136,128,139,145,172,161}))
        if me == nil or me == _kdsdc({}) then return false end
        if p:GetAttribute(_kdsdc({160,139,147,140,151,138,139,136,128,139,145,172,161})) ~= me then return false end
        local mt, tt = LocalPlayer:GetAttribute(_kdsdc({177,128,132,136,172,161})), p:GetAttribute(_kdsdc({177,128,132,136,172,161}))
        if mt == nil or tt == nil then return false end   
        return mt ~= tt
    end
    local multiTeam = true
    if Teams then
        local ok, list = pcall(function() return Teams:GetTeams() end)
        if ok and list and #list <= 1 then multiTeam = false end
    end
    local lt, pt = LocalPlayer.Team, p.Team
    if multiTeam and (lt or pt) then
        if lt and pt then return lt ~= pt end
        return true
    end
    for i = 1, #TEAM_KEYS do
        local k = TEAM_KEYS[i]
        local a, b = LocalPlayer:GetAttribute(k), p:GetAttribute(k)
        if a ~= nil and b ~= nil then return a ~= b end
    end
    local mc, pc = myChar(), cget(p)
    if mc and pc then
        for i = 1, #TEAM_KEYS do
            local k = TEAM_KEYS[i]
            local a, b = mc:GetAttribute(k), pc:GetAttribute(k)
            if a ~= nil and b ~= nil then return a ~= b end
        end
    end
    local a, b = teamValue(LocalPlayer), teamValue(p)
    if a ~= nil and b ~= nil then return a ~= b end
    return true
end

local rel = setmetatable({}, {__mode = _kdsdc({142})})
local function teamEnemy(p)
    local now = clock()
    local e = rel[p]
    if e and now - e.t < 0.25 then return e.v end
    if not e then e = {}; rel[p] = e end
    e.v = computeEnemy(p); e.t = now
    return e.v
end

local function isEnemy(p, teamCheck)
    if p == LocalPlayer then return false end
    if not teamCheck then return true end
    return teamEnemy(p)
end


local charMap, charMapT = {}, -10
local function refreshCharMap()
    local now = clock()
    if now - charMapT < 0.4 then return end
    charMapT = now
    local m = {}
    for _, p in ipairs(listPlayers()) do
        local c = cget(p)
        if c then m[c] = p end
    end
    charMap = m
end
local function playerFromPart(part)
    local m = part
    while m and m ~= workspace do
        local p = charMap[m]
        if p then return p end
        m = m.Parent
    end
    return nil
end




local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true

local function buildIgnore()
    local t = {}
    local mc = myChar(); if mc then t[#t + 1] = mc end
    local c = cam(); if c then t[#t + 1] = c end
    local vm = workspace:FindFirstChild(_kdsdc({179,140,128,146,168,138,129,128,137,150})); if vm then t[#t + 1] = vm end
    return t
end

local function skippable(inst)
    return inst.Name == _kdsdc({173,140,145,135,138,157,160,157,149,132,139,129}) or inst.Transparency >= 0.9
end


local function clearLine(origin, pos, tchar)
    local ign = buildIgnore()
    local dir = pos - origin
    for _ = 1, 5 do
        rayParams.FilterDescendantsInstances = ign
        local r = workspace:Raycast(origin, dir, rayParams)
        if not r then return true end
        local inst = r.Instance
        if tchar and inst:IsDescendantOf(tchar) then return true end
        if skippable(inst) then ign[#ign + 1] = inst else return false end
    end
    return false
end



local fireVis = setmetatable({}, {__mode = _kdsdc({142})})
local function canShoot(part, tchar, fresh)
    local now = clock()
    local e = fireVis[tchar]
    if not e or now - e.t > 0.03 then e = {t = now, r = {}}; fireVis[tchar] = e end
    local r = (not fresh) and e.r[part] or nil
    if r ~= nil then return r end
    local c = cam(); if not c then return false end
    local origin = c.CFrame.Position
    rayParams.FilterDescendantsInstances = buildIgnore()
    local hit = workspace:Raycast(origin, part.Position - origin, rayParams)
    r = (hit == nil) or hit.Instance:IsDescendantOf(tchar)
    e.r[part] = r
    return r
end


local function crosshairTarget(origin, c)
    local ray = c:ViewportPointToRay(origin.X, origin.Y)
    local ign = buildIgnore()
    local dir = ray.Direction * (_G.AimMaxDist or 2000)
    for _ = 1, 6 do
        rayParams.FilterDescendantsInstances = ign
        local r = workspace:Raycast(ray.Origin, dir, rayParams)
        if not r then return nil end
        local p = playerFromPart(r.Instance)
        if p then return p end
        if skippable(r.Instance) then ign[#ign + 1] = r.Instance else return nil end
    end
    return nil
end




local A = {lockP = nil, ax = 0, ay = 0, tSince = nil, down = false, pressT = 0, lastShot = 0}

local function press()
    if mouse1press then pcall(mouse1press)
    else pcall(function()
        local vim = game:GetService(_kdsdc({179,140,151,145,144,132,137,172,139,149,144,145,168,132,139,132,130,128,151}))
        local m = UserInputService:GetMouseLocation()
        vim:SendMouseButtonEvent(m.X, m.Y, 0, true, game, 1)
    end) end
end
local function release()
    if mouse1release then pcall(mouse1release)
    else pcall(function()
        local vim = game:GetService(_kdsdc({179,140,151,145,144,132,137,172,139,149,144,145,168,132,139,132,130,128,151}))
        local m = UserInputService:GetMouseLocation()
        vim:SendMouseButtonEvent(m.X, m.Y, 0, false, game, 1)
    end) end
end
local function releaseFire()
    if A.down then A.down = false; release() end
end
local function setFire(want, now)
    if (_G.FireMode or _kdsdc({166,137,140,134,142})) == _kdsdc({173,138,137,129}) then
        if want and not A.down then press(); A.down = true
        elseif not want and A.down then release(); A.down = false end
    else
        if A.down and now - A.pressT >= 0.012 then release(); A.down = false end
        if want and not A.down and now - A.lastShot >= (_G.FireDelay or 0.03) then
            press(); A.down = true; A.pressT = now; A.lastShot = now
        end
    end
end

local function canAct()
    if Main:GetAttribute(_kdsdc({170,149,128,139})) then return false end
    if UserInputService:GetFocusedTextBox() then return false end
    if not isGameActive() then return false end
    local mc = myChar()
    if not mc or not isAlive(mc) then return false end
    return true
end

local function aimKeyHeld()
    local v = _G.AimKeyValue
    if not v then return false end
    if _G.AimKeyType == _kdsdc({168,138,144,150,128}) then return UserInputService:IsMouseButtonPressed(v) end
    return UserInputService:IsKeyDown(v)
end

local function aimOrigin(c)
    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        return c.ViewportSize * 0.5
    end
    return UserInputService:GetMouseLocation()
end




local function tryPart(part, vel, char, fov, origin, c, camPos)
    local pos = part.Position
    local lead = _G.AimPredict or 0
    if lead > 0 and vel then pos = pos + vel * lead end
    local sp = c:WorldToViewportPoint(pos)
    if sp.Z <= 0 then return nil end
    local dx, dy = sp.X - origin.X, sp.Y - origin.Y
    local d = sqrt(dx * dx + dy * dy)
    if d > fov then return nil end
    local vis = canShoot(part, char)
    if _G.AimVisibleCheck and not vis then return nil end
    return d, pos, vis
end

local function evaluate(p, fov, origin, c, camPos)
    if not isEnemy(p, _G.AimTeamCheck) then return nil end
    local char = cget(p)
    if not char or not isAlive(char) then return nil end
    local root = getRoot(char)
    if not root then return nil end
    if (root.Position - camPos).Magnitude > (_G.AimMaxDist or 2000) then return nil end
    local vel = root.AssemblyLinearVelocity
    local want = _G.AimPart
    local head = char:FindFirstChild(_kdsdc({173,128,132,129}))
    local torso = char:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138})) or char:FindFirstChild(_kdsdc({177,138,151,150,138}))
    local cands
    if want == _kdsdc({164,144,145,138}) then
        cands = {head, torso, root}
    else
        local wp = (want and char:FindFirstChild(want)) or head or torso or root
        cands = {wp, head, torso, root}
    end
    
    local hidP, hidD, hidPos
    local seen = {}
    for i = 1, 4 do
        local part = cands[i]
        if part and not seen[part] and part:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then
            seen[part] = true
            local d, pos, vis = tryPart(part, vel, char, fov, origin, c, camPos)
            if d then
                if vis then return part, d, pos, true end
                if not hidP then hidP, hidD, hidPos = part, d, pos end
            end
        end
    end
    if hidP then return hidP, hidD, hidPos, false end
    return nil
end




local function sendMouse(dx, dy)
    A.ax = A.ax + dx; A.ay = A.ay + dy
    local mx = A.ax >= 0 and floor(A.ax) or -floor(-A.ax)
    local my = A.ay >= 0 and floor(A.ay) or -floor(-A.ay)
    if mx ~= 0 or my ~= 0 then
        A.ax = A.ax - mx; A.ay = A.ay - my
        if mousemoverel then mousemoverel(mx, my) end
    end
end

local function aimAt(c, pos, origin, dt)
    local s = clamp(_G.AimSmooth or 0.45, 0.02, 1)
    local k = 1 - (1 - s) ^ (clamp(dt, 0.001, 0.1) * 60)
    if _G.AimMethod == _kdsdc({166,132,136,128,151,132}) and not _G.Stretch then
        local cf = c.CFrame
        c.CFrame = cf:Lerp(CFrame.lookAt(cf.Position, pos), k)
    else
        local sp = c:WorldToViewportPoint(pos)
        sendMouse((sp.X - origin.X) * k, (sp.Y - origin.Y) * k)
    end
end


local ring = nil
pcall(function()
    ring = Drawing.new(_kdsdc({166,140,151,134,137,128}))
    ring.NumSides = 64; ring.Visible = false
end)

local function aimStep(dt)
    local c = cam(); if not c then return end
    refreshCharMap()
    local now = clock()
    local origin = aimOrigin(c)
    local aimOn = _G.Aimbot
    local keyHeld = aimOn and aimKeyHeld()
    local fovUse = (keyHeld or not _G.AutoLock) and _G.AimFOV or _G.AutoLockFOV

    if ring then
        local show = _G.FOV_Visible and aimOn
        ring.Visible = show and true or false
        if show then
            ring.Position = origin; ring.Radius = fovUse; ring.Color = _G.FOV_Color
            ring.Thickness = _G.FOV_Thickness; ring.Filled = _G.FOV_Filled
            ring.Transparency = _G.FOV_Filled and 0.15 or 1
        end
    end

    if not canAct() then
        releaseFire(); A.lockP = nil; A.tSince = nil; A.ax, A.ay = 0, 0
        return
    end

    
    local locked, lockedD, lockedPos, lockedPart, lockedVis
    if aimOn and (keyHeld or _G.AutoLock) then
        local camPos = c.CFrame.Position
        local lp = A.lockP
        if lp and _G.AimSticky and lp.Parent then
            local part, d, pos, vis = evaluate(lp, fovUse * 1.35, origin, c, camPos)
            if part then locked, lockedD, lockedPos, lockedPart, lockedVis = lp, d, pos, part, vis end
        end
        
        if not (locked and lockedVis) then
            local bd, bvis = math.huge, false
            local bp, bdist, bpos, bpart
            local list = listPlayers()
            for i = 1, #list do
                local p = list[i]
                if p ~= LocalPlayer then
                    local part, d, pos, vis = evaluate(p, fovUse, origin, c, camPos)
                    if part and ((vis and not bvis) or (vis == bvis and d < bd)) then
                        bd, bvis, bp, bdist, bpos, bpart = d, vis, p, d, pos, part
                    end
                end
            end
            if bp and (bvis or not locked) then locked, lockedD, lockedPos, lockedPart, lockedVis = bp, bdist, bpos, bpart, bvis end
        end
        if locked ~= A.lockP then A.visSince = nil end
        A.lockP = locked
        if locked then aimAt(c, lockedPos, origin, dt) else A.ax, A.ay = 0, 0 end
    else
        A.lockP = nil; A.ax, A.ay = 0, 0
    end

    
    local want = false
    if _G.Trigger then
        local tp = crosshairTarget(origin, c)
        if tp and isEnemy(tp, _G.AimTeamCheck) then
            local ch = cget(tp)
            if ch and isAlive(ch) then
                if not A.tSince then A.tSince = now end
                if now - A.tSince >= (_G.TriggerDelay or 0) then want = true end
            else A.tSince = nil end
        else A.tSince = nil end
    else
        A.tSince = nil
    end
    
    
    if not want and _G.AutoFire and locked and lockedVis and lockedPart then
        local ch = cget(locked)
        if ch and canShoot(lockedPart, ch, true) then
            if not A.visSince then A.visSince = now end
            local sp = c:WorldToViewportPoint(lockedPart.Position)
            local ex, ey = sp.X - origin.X, sp.Y - origin.Y
            if sp.Z > 0 and sqrt(ex * ex + ey * ey) <= (_G.FireRadius or 12) and now - A.visSince >= 0.04 then want = true end
        else
            A.visSince = nil
        end
    else
        A.visSince = nil
    end
    setFire(want, now)
end




local ESP = {}
local R15 = {{_kdsdc({173,128,132,129}),_kdsdc({176,149,149,128,151,177,138,151,150,138})},{_kdsdc({176,149,149,128,151,177,138,151,150,138}),_kdsdc({169,138,146,128,151,177,138,151,150,138})},{_kdsdc({176,149,149,128,151,177,138,151,150,138}),_kdsdc({169,128,131,145,176,149,149,128,151,164,151,136})},{_kdsdc({169,128,131,145,176,149,149,128,151,164,151,136}),_kdsdc({169,128,131,145,169,138,146,128,151,164,151,136})},
    {_kdsdc({169,128,131,145,169,138,146,128,151,164,151,136}),_kdsdc({169,128,131,145,173,132,139,129})},{_kdsdc({176,149,149,128,151,177,138,151,150,138}),_kdsdc({183,140,130,141,145,176,149,149,128,151,164,151,136})},{_kdsdc({183,140,130,141,145,176,149,149,128,151,164,151,136}),_kdsdc({183,140,130,141,145,169,138,146,128,151,164,151,136})},{_kdsdc({183,140,130,141,145,169,138,146,128,151,164,151,136}),_kdsdc({183,140,130,141,145,173,132,139,129})},
    {_kdsdc({169,138,146,128,151,177,138,151,150,138}),_kdsdc({169,128,131,145,176,149,149,128,151,169,128,130})},{_kdsdc({169,128,131,145,176,149,149,128,151,169,128,130}),_kdsdc({169,128,131,145,169,138,146,128,151,169,128,130})},{_kdsdc({169,128,131,145,169,138,146,128,151,169,128,130}),_kdsdc({169,128,131,145,163,138,138,145})},
    {_kdsdc({169,138,146,128,151,177,138,151,150,138}),_kdsdc({183,140,130,141,145,176,149,149,128,151,169,128,130})},{_kdsdc({183,140,130,141,145,176,149,149,128,151,169,128,130}),_kdsdc({183,140,130,141,145,169,138,146,128,151,169,128,130})},{_kdsdc({183,140,130,141,145,169,138,146,128,151,169,128,130}),_kdsdc({183,140,130,141,145,163,138,138,145})}}
local R6 = {{_kdsdc({173,128,132,129}),_kdsdc({177,138,151,150,138})},{_kdsdc({177,138,151,150,138}),_kdsdc({169,128,131,145,197,164,151,136})},{_kdsdc({177,138,151,150,138}),_kdsdc({183,140,130,141,145,197,164,151,136})},{_kdsdc({177,138,151,150,138}),_kdsdc({169,128,131,145,197,169,128,130})},{_kdsdc({177,138,151,150,138}),_kdsdc({183,140,130,141,145,197,169,128,130})}}

local function mk(kind, props)
    local ok, o = pcall(Drawing.new, kind)
    if not ok or not o then return nil end
    for k, v in pairs(props) do pcall(function() o[k] = v end) end
    o.Visible = false
    return o
end

local function newEntry(p)
    local e = {p = p, all = {}, body = {}, cor = {}, skel = {}, sp = {}, vis = true, vt = -10, wt = -10, wn = _kdsdc({}), shown = false}
    local function add(o, isBody)
        if o then
            e.all[#e.all + 1] = o
            if isBody ~= false then e.body[#e.body + 1] = o end
        end
        return o
    end
    e.fill = add(mk(_kdsdc({182,148,144,132,151,128}), {Filled = true, Transparency = 0.12, ZIndex = 1}))
    e.boxOut = add(mk(_kdsdc({182,148,144,132,151,128}), {Filled = false, Thickness = 3, Color = BLACK, ZIndex = 2}))
    e.box = add(mk(_kdsdc({182,148,144,132,151,128}), {Filled = false, ZIndex = 3}))
    for i = 1, 8 do e.cor[i] = add(mk(_kdsdc({169,140,139,128}), {ZIndex = 3})) end
    e.hpBg = add(mk(_kdsdc({182,148,144,132,151,128}), {Filled = true, Color = BLACK, ZIndex = 2}))
    e.hpFill = add(mk(_kdsdc({182,148,144,132,151,128}), {Filled = true, ZIndex = 3}))
    e.tracer = add(mk(_kdsdc({169,140,139,128}), {ZIndex = 2}))
    e.dot = add(mk(_kdsdc({166,140,151,134,137,128}), {NumSides = 24, Filled = false, ZIndex = 3}))
    for i = 1, 14 do e.skel[i] = add(mk(_kdsdc({169,140,139,128}), {Thickness = 1, ZIndex = 2})) end
    local function txt() return add(mk(_kdsdc({177,128,157,145}), {Center = true, Outline = true, OutlineColor = BLACK, ZIndex = 4})) end
    e.name, e.dist, e.wpn, e.hpT = txt(), txt(), txt(), txt()
    e.arrow = add(mk(_kdsdc({177,151,140,132,139,130,137,128}), {Filled = true, ZIndex = 3}), false)
    return e
end

local function hideBody(e)
    local b = e.body
    for i = 1, #b do b[i].Visible = false end
end

local function hideEntry(e)
    if e.shown then
        e.shown = false
        hideBody(e)
        if e.arrow then e.arrow.Visible = false end
    end
    if e.hl then e.hl.Enabled = false end
end

local function destroyEntry(e)
    for i = 1, #e.all do pcall(function() e.all[i]:Remove() end) end
    if e.hl then pcall(function() e.hl:Destroy() end) end
end

local function refreshCache(e, char)
    local k = {char = char, t = clock()}
    k.head = char:FindFirstChild(_kdsdc({173,128,132,129}))
    k.lf = char:FindFirstChild(_kdsdc({169,128,131,145,163,138,138,145})) or char:FindFirstChild(_kdsdc({169,128,131,145,197,169,128,130}))
    k.rf = char:FindFirstChild(_kdsdc({183,140,130,141,145,163,138,138,145})) or char:FindFirstChild(_kdsdc({183,140,130,141,145,197,169,128,130}))
    k.parts = {}
    for _, v in ipairs(char:GetChildren()) do
        if v:IsA(_kdsdc({167,132,150,128,181,132,151,145})) and v.Name ~= _kdsdc({173,140,145,135,138,157,160,157,149,132,139,129}) and v.Name ~= _kdsdc({173,144,136,132,139,138,140,129,183,138,138,145,181,132,151,145}) and #k.parts < 20 then
            k.parts[#k.parts + 1] = v
        end
    end
    local list = char:FindFirstChild(_kdsdc({176,149,149,128,151,177,138,151,150,138})) and R15 or R6
    k.bones = {}
    for i = 1, #list do
        local a, b = char:FindFirstChild(list[i][1]), char:FindFirstChild(list[i][2])
        if a and b and a:IsA(_kdsdc({167,132,150,128,181,132,151,145})) and b:IsA(_kdsdc({167,132,150,128,181,132,151,145})) then k.bones[#k.bones + 1] = {a, b} end
    end
    e.k = k
end

local F = {}   

local function drawArrow(e, root, col)
    local ar = e.arrow
    if not ar then return end
    local r = F.c.CFrame:PointToObjectSpace(root.Position)
    local len = sqrt(r.X * r.X + r.Z * r.Z)
    if len < 1e-3 then ar.Visible = false; return end
    local dx, dy = r.X / len, r.Z / len
    local R = _G.ESP_ArrowRadius or 220
    local px, py = F.cx + dx * R, F.cy + dy * R
    local nx, ny = -dy, dx
    local bx, by = px - dx * 6, py - dy * 6
    ar.PointA = V2(px + dx * 10, py + dy * 10)
    ar.PointB = V2(bx + nx * 8, by + ny * 8)
    ar.PointC = V2(bx - nx * 8, by - ny * 8)
    ar.Color = col; ar.Visible = true
end

local function applyChams(e, char, on)
    if not on then
        if e.hl then e.hl.Enabled = false end
        return
    end
    local h = e.hl
    if not h or not h.Parent or h.Adornee ~= char then
        if h then pcall(function() h:Destroy() end) end
        h = Instance.new(_kdsdc({173,140,130,141,137,140,130,141,145}))
        h.Name = _kdsdc({166,144,142,144,151,166,141,132,136,150}); h.Adornee = char; h.Parent = char
        e.hl = h; e.hlKey = nil
    end
    local key = tostring(_G.ChamsFill) .. tostring(_G.ChamsOutline) .. _G.ChamsFillTrans .. _kdsdc({153}) .. _G.ChamsOutlineTrans .. tostring(_G.ChamsDepth)
    if e.hlKey ~= key then
        e.hlKey = key
        h.FillColor = _G.ChamsFill; h.OutlineColor = _G.ChamsOutline
        h.FillTransparency = _G.ChamsFillTrans; h.OutlineTransparency = _G.ChamsOutlineTrans
        h.DepthMode = _G.ChamsDepth and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
    end
    if not h.Enabled then h.Enabled = true end
end

local function renderEntry(e, p, char, root, mate)
    local c, camPos, now = F.c, F.camPos, F.now
    local k = e.k
    local rp = root.Position
    local dist = (rp - camPos).Magnitude
    local head = k.head

    
    local col
    if _G.RainbowESP then col = F.rb
    elseif mate and _G.ESP_TeamColors then col = _G.ESP_MateColor or MATE_COL
    else
        if _G.ESP_VisCheck then
            if now - e.vt > 0.1 then
                e.vt = now
                e.vis = clearLine(camPos, head and head.Position or rp, char)
            end
            col = e.vis and _G.ESP_VisColor or _G.ESP_Color
        else col = _G.ESP_Color end
    end

    
    local parts = k.parts
    local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
    local behind, n = false, 0
    local right, up = c.CFrame.RightVector, c.CFrame.UpVector
    for i = 1, #parts do
        local pt = parts[i]
        if pt.Parent then
            local pos, sz = pt.Position, pt.Size
            local hx, hy = mmax(sz.X, sz.Z) * 0.5, sz.Y * 0.5
            local p1 = c:WorldToViewportPoint(pos + up * hy + right * hx)
            local p2 = c:WorldToViewportPoint(pos - up * hy - right * hx)
            if p1.Z <= 0 or p2.Z <= 0 then behind = true; break end
            n = n + 1
            minX = mmin(minX, p1.X, p2.X); maxX = mmax(maxX, p1.X, p2.X)
            minY = mmin(minY, p1.Y, p2.Y); maxY = mmax(maxY, p1.Y, p2.Y)
        end
    end
    local onScreen = (not behind) and n > 0
    local h, w, bx, by
    if onScreen then
        w, h = maxX - minX, maxY - minY
        bx, by = minX, minY
        if h < 2 or w < 1 or bx > F.vpx or bx + w < 0 or by > F.vpy or by + h < 0 then onScreen = false end
    end

    if not onScreen then
        if e.shown then hideBody(e) end
        e.shown = true
        if _G.ESP_Arrows then drawArrow(e, root, col) elseif e.arrow then e.arrow.Visible = false end
        return
    end
    e.shown = true
    if e.arrow then e.arrow.Visible = false end
    bx, by, w, h = floor(bx), floor(by), floor(w), floor(h)
    local th = _G.ESP_Thickness or 1
    local cx = bx + w * 0.5
    local SIZE = _G.ESP_TextSize or 14

    
    local cor = e.cor
    if _G.ESP_Boxes then
        if _G.ESP_BoxStyle == _kdsdc({163,144,137,137}) then
            for i = 1, 8 do if cor[i] then cor[i].Visible = false end end
            if e.boxOut then e.boxOut.Position = V2(bx, by); e.boxOut.Size = V2(w, h); e.boxOut.Thickness = th + 2; e.boxOut.Visible = true end
            if e.box then e.box.Position = V2(bx, by); e.box.Size = V2(w, h); e.box.Color = col; e.box.Thickness = th; e.box.Visible = true end
        else
            if e.boxOut then e.boxOut.Visible = false end
            if e.box then e.box.Visible = false end
            local cl = mmax(4, floor(mmin(w, h) * 0.28))
            local x2, y2 = bx + w, by + h
            local pts = {
                bx, by, bx + cl, by,   bx, by, bx, by + cl,
                x2, by, x2 - cl, by,   x2, by, x2, by + cl,
                bx, y2, bx + cl, y2,   bx, y2, bx, y2 - cl,
                x2, y2, x2 - cl, y2,   x2, y2, x2, y2 - cl,
            }
            for i = 1, 8 do
                local ln = cor[i]
                if ln then
                    local j = (i - 1) * 4
                    ln.From = V2(pts[j + 1], pts[j + 2]); ln.To = V2(pts[j + 3], pts[j + 4])
                    ln.Color = col; ln.Thickness = th + 0.5; ln.Visible = true
                end
            end
        end
        if _G.BoxFill and e.fill then
            e.fill.Position = V2(bx, by); e.fill.Size = V2(w, h); e.fill.Color = col; e.fill.Visible = true
        elseif e.fill then e.fill.Visible = false end
    else
        if e.box then e.box.Visible = false end
        if e.boxOut then e.boxOut.Visible = false end
        if e.fill then e.fill.Visible = false end
        for i = 1, 8 do if cor[i] then cor[i].Visible = false end end
    end

    
    local hp, mx = healthOf(char)
    local frac = (hp and mx) and clamp(hp / mx, 0, 1) or 1
    if _G.ESP_HealthBar and hp and e.hpBg then
        local hh = mmax(1, floor(h * frac))
        e.hpBg.Position = V2(bx - 6, by - 1); e.hpBg.Size = V2(5, h + 2); e.hpBg.Visible = true
        e.hpFill.Position = V2(bx - 5, by + h - hh); e.hpFill.Size = V2(3, hh)
        e.hpFill.Color = Color3.fromRGB(255, 40, 40):Lerp(Color3.fromRGB(40, 255, 70), frac)
        e.hpFill.Visible = true
    else
        if e.hpBg then e.hpBg.Visible = false end
        if e.hpFill then e.hpFill.Visible = false end
    end
    if _G.ESP_HealthText and hp and e.hpT then
        local t = e.hpT
        t.Size = SIZE - 2; t.Text = tostring(floor(hp))
        t.Position = V2(bx - 18, by + h - mmax(1, floor(h * frac)) - 6)
        t.Color = Color3.fromRGB(255, 255, 255); t.Visible = true
    elseif e.hpT then e.hpT.Visible = false end

    
    if _G.ESP_Names and e.name then
        local t = e.name
        t.Size = SIZE; t.Text = p.DisplayName ~= p.Name and p.DisplayName or p.Name
        t.Position = V2(cx, by - SIZE - 3); t.Color = _G.RainbowESP and F.rb or _G.Name_Color; t.Visible = true
    elseif e.name then e.name.Visible = false end

    local below = by + h + 2
    if _G.ESP_Distance and e.dist then
        local t = e.dist
        t.Size = SIZE - 2; t.Text = string.format(_kdsdc({190,192,129,136,184}), floor(dist))
        t.Position = V2(cx, below); t.Color = _G.RainbowESP and F.rb or (_G.Dist_Color or Color3.fromRGB(255, 255, 255)); t.Visible = true
        below = below + SIZE
    elseif e.dist then e.dist.Visible = false end

    if _G.ESP_Weapon and e.wpn then
        if now - e.wt > 0.3 then
            e.wt = now
            local tool = char:FindFirstChildOfClass(_kdsdc({177,138,138,137}))
            e.wn = tool and tool.Name or _kdsdc({})
        end
        if e.wn ~= _kdsdc({}) then
            local t = e.wpn
            t.Size = SIZE - 2; t.Text = e.wn; t.Position = V2(cx, below)
            t.Color = Color3.fromRGB(255, 220, 120); t.Visible = true
        else e.wpn.Visible = false end
    elseif e.wpn then e.wpn.Visible = false end

    
    if _G.ESP_HeadDot and head and e.dot then
        local hs = c:WorldToViewportPoint(head.Position)
        if hs.Z > 0 then
            e.dot.Position = V2(hs.X, hs.Y); e.dot.Radius = clamp(w * 0.14, 2, 14)
            e.dot.Color = col; e.dot.Thickness = th; e.dot.Visible = true
        else e.dot.Visible = false end
    elseif e.dot then e.dot.Visible = false end

    
    if _G.ESP_Tracers and e.tracer then
        local o = F.tracerFrom
        e.tracer.From = o; e.tracer.To = V2(cx, by + h)
        e.tracer.Color = col; e.tracer.Thickness = th; e.tracer.Visible = true
    elseif e.tracer then e.tracer.Visible = false end

    
    local skel = e.skel
    if _G.ESP_Skeleton and dist <= 450 and #k.bones > 0 then
        local sp = e.sp
        for kk in pairs(sp) do sp[kk] = nil end
        local bones = k.bones
        for i = 1, #bones do
            local a, b = bones[i][1], bones[i][2]
            local pa = sp[a]
            if not pa then pa = c:WorldToViewportPoint(a.Position); sp[a] = pa end
            local pb = sp[b]
            if not pb then pb = c:WorldToViewportPoint(b.Position); sp[b] = pb end
            local ln = skel[i]
            if ln then
                if pa.Z > 0 and pb.Z > 0 then
                    ln.From = V2(pa.X, pa.Y); ln.To = V2(pb.X, pb.Y)
                    ln.Color = _G.RainbowESP and F.rb or _G.Skeleton_Color; ln.Visible = true
                else ln.Visible = false end
            end
        end
        for i = #bones + 1, #skel do if skel[i] then skel[i].Visible = false end end
    else
        for i = 1, #skel do if skel[i] and skel[i].Visible then skel[i].Visible = false end end
    end
end

local function espStep()
    local c = cam(); if not c then return end
    local master = _G.ESP_Enabled
    local drawAny = master and (_G.ESP_Boxes or _G.ESP_Names or _G.ESP_Distance or _G.ESP_HealthBar or _G.ESP_HealthText
        or _G.ESP_Weapon or _G.ESP_Skeleton or _G.ESP_HeadDot or _G.ESP_Tracers or _G.ESP_Arrows)
    local chams = _G.ChamsEnabled
    if not drawAny and not chams then
        for _, e in pairs(ESP) do hideEntry(e) end
        return
    end

    local now = clock()
    F.c = c; F.now = now; F.camPos = c.CFrame.Position
    local vp = c.ViewportSize
    F.vpx, F.vpy, F.cx, F.cy = vp.X, vp.Y, vp.X * 0.5, vp.Y * 0.5
    F.rb = Color3.fromHSV((now * (_G.RainbowSpeed or 1) * 0.2) % 1, 1, 1)
    local o = _G.SnaplineOrigin
    if o == _kdsdc({177,138,149}) then F.tracerFrom = V2(F.cx, 0)
    elseif o == _kdsdc({168,138,144,150,128}) then F.tracerFrom = UserInputService:GetMouseLocation()
    elseif o == _kdsdc({166,128,139,145,128,151}) then F.tracerFrom = V2(F.cx, F.cy)
    else F.tracerFrom = V2(F.cx, F.vpy) end

    local maxD = _G.ESP_MaxDist or 2500
    local teamCheck = _G.ESP_TeamCheck
    local list = listPlayers()
    for dp in pairs(deadProxies) do
        local de = ESP[dp]
        if de then destroyEntry(de); ESP[dp] = nil end
        rel[dp] = nil; deadProxies[dp] = nil
    end
    for i = 1, #list do
        local p = list[i]
        if p ~= LocalPlayer then
            local e = ESP[p]
            local char = cget(p)
            local root = char and getRoot(char)
            local show, mate = false, false
            if char and root and isAlive(char) then
                local enemy = teamEnemy(p)
                mate = not enemy
                if (enemy or not teamCheck) and (root.Position - F.camPos).Magnitude <= maxD then show = true end
            end
            if show then
                if not e then e = newEntry(p); ESP[p] = e end
                if not e.k or e.k.char ~= char or now - e.k.t > 2 then refreshCache(e, char) end
                if drawAny then renderEntry(e, p, char, root, mate) else hideEntry(e) end
                applyChams(e, char, chams)
            elseif e then
                hideEntry(e)
            end
        end
    end
end

Players.PlayerRemoving:Connect(function(p)
    local e = ESP[p]
    if e then destroyEntry(e); ESP[p] = nil end
    rel[p] = nil
    if A.lockP == p then A.lockP = nil end
end)









local View = {lastOut = nil, lastClean = nil, lastFov = nil, seenFov = nil, baseFov = 70}
do local c0 = cam(); if c0 then View.baseFov = c0.FieldOfView end end

local function sameCF(a, b)
    local ca, cb = {a:GetComponents()}, {b:GetComponents()}
    for i = 1, 12 do if math.abs(ca[i] - cb[i]) > 1e-4 then return false end end
    return true
end

local function stretchFactor(c)
    local res = _G.StretchRes or _kdsdc({212,209,215,213,157,212,213,221,213})
    if res == _kdsdc({166,144,150,145,138,136}) then
        local f = clamp(_G.StretchCustom or 0.75, 0.4, 1.5)
        if math.abs(f - 1) < 0.005 then return nil end
        return f
    end
    local w, h = string.match(res, _kdsdc({187,205,192,129,206,204,157,205,192,129,206,204,193}))
    w, h = tonumber(w), tonumber(h)
    if not (w and h and h > 0) then return nil end
    local vs = c.ViewportSize
    if vs.X <= 0 or vs.Y <= 0 then return nil end
    local f = (w / h) / (vs.X / vs.Y)
    if f >= 0.999 then return nil end
    return clamp(f, 0.4, 1)
end

local function viewPre()
    local c = cam(); if not c then return end
    if View.lastOut and View.lastClean and sameCF(c.CFrame, View.lastOut) then c.CFrame = View.lastClean end
    View.lastOut, View.lastClean = nil, nil
end

local function viewApply()
    local c = cam(); if not c then return end
    if _G.FovOn then
        local g = c.FieldOfView
        if View.lastFov == nil or math.abs(g - View.lastFov) > 0.01 then View.seenFov = g end
        if (View.seenFov or g) >= View.baseFov - 3 then   
            c.FieldOfView = _G.FovValue or 90
            View.lastFov = c.FieldOfView
        else
            View.lastFov = g
        end
    elseif View.lastFov then
        c.FieldOfView = View.baseFov
        View.lastFov, View.seenFov = nil, nil
    end
    local f = _G.Stretch and stretchFactor(c) or nil
    if f then
        local clean = c.CFrame
        local out = clean * CFrame.new(0, 0, 0, 1, 0, 0, 0, f, 0, 0, 0, 1)
        c.CFrame = out
        View.lastClean, View.lastOut = clean, out
    end
end

local function viewRestore()
    local c = cam(); if not c then return end
    pcall(viewPre)
    if View.lastFov then c.FieldOfView = View.baseFov end
end

for _, n in ipairs({_kdsdc({166,176,174,176,183,186,179,172,160,178,181,183,160}), _kdsdc({166,176,174,176,183,186,179,172,160,178}), _kdsdc({166,176,174,176,183,186,164,172,168}), _kdsdc({166,176,174,176,183,186,160,182,181})}) do
    pcall(function() RunService:UnbindFromRenderStep(n) end)
end
RunService:BindToRenderStep(_kdsdc({166,176,174,176,183,186,179,172,160,178,181,183,160}), Enum.RenderPriority.First.Value, function() safe(_kdsdc({147,140,128,146,149,151,128}), viewPre) end)
RunService:BindToRenderStep(_kdsdc({166,176,174,176,183,186,179,172,160,178}), Enum.RenderPriority.Camera.Value + 1, function() safe(_kdsdc({147,140,128,146}), viewApply) end)
RunService:BindToRenderStep(_kdsdc({166,176,174,176,183,186,164,172,168}), Enum.RenderPriority.Camera.Value + 2, function(dt) safe(_kdsdc({132,140,136}), aimStep, dt) end)
RunService:BindToRenderStep(_kdsdc({166,176,174,176,183,186,160,182,181}), Enum.RenderPriority.Camera.Value + 4, function() safe(_kdsdc({128,150,149}), espStep) end)

genv.CUKUR_UNLOAD = function()
    orphAlive = false
    pcall(function() RunService:UnbindFromRenderStep(_kdsdc({166,176,174,176,183,186,164,172,168})) end)
    pcall(function() RunService:UnbindFromRenderStep(_kdsdc({166,176,174,176,183,186,160,182,181})) end)
    pcall(function() RunService:UnbindFromRenderStep(_kdsdc({166,176,174,176,183,186,179,172,160,178})) end)
    pcall(function() RunService:UnbindFromRenderStep(_kdsdc({166,176,174,176,183,186,179,172,160,178,181,183,160})) end)
    pcall(viewRestore)
    if genv.CUKUR_STOPDANCE then pcall(genv.CUKUR_STOPDANCE) end
    releaseFire()
    for _, e in pairs(ESP) do destroyEntry(e) end
    ESP = {}
    if ring then pcall(function() ring:Remove() end) end
    for _, key in ipairs({_kdsdc({164,140,136,135,138,145}),_kdsdc({177,151,140,130,130,128,151}),_kdsdc({164,144,145,138,163,140,151,128}),_kdsdc({164,144,145,138,169,138,134,142}),_kdsdc({160,182,181,186,160,139,132,135,137,128,129}),_kdsdc({166,141,132,136,150,160,139,132,135,137,128,129}),_kdsdc({163,137,156,160,139,132,135,137,128,129}),_kdsdc({182,149,128,128,129,160,139,132,135,137,128,129}),
        _kdsdc({171,138,134,137,140,149}),_kdsdc({163,137,156,171,138,134,137,140,149}),_kdsdc({173,140,145,135,138,157,160,139,132,135,137,128,129}),_kdsdc({163,144,137,137,135,151,140,130,141,145}),_kdsdc({178,138,151,137,129,170,147,128,151,151,140,129,128,150}),_kdsdc({171,138,163,138,130}),_kdsdc({171,138,181,138,150,145,163,189}),_kdsdc({171,138,181,132,151,145,140,134,137,128,150}),_kdsdc({171,138,161,128,134,132,137,150}),
        _kdsdc({178,138,151,137,129,166,166,186,160,139,132,135,137,128,129}),_kdsdc({182,141,138,146,163,181,182}),_kdsdc({182,141,138,146,181,140,139,130}),_kdsdc({178,132,145,128,151,136,132,151,142}),_kdsdc({166,151,138,150,150,141,132,140,151}),_kdsdc({164,144,145,138,166,137,140,134,142,128,151}),_kdsdc({182,128,151,147,128,151,169,132,130,164,145,145,132,134,142}),_kdsdc({183,132,149,140,129,163,140,151,128}),
        _kdsdc({163,138,147,170,139}),_kdsdc({182,145,151,128,145,134,141}),_kdsdc({162,138,129,168,138,129,128}),_kdsdc({161,128,150,156,139,134}),_kdsdc({173,140,129,128,181,137,132,156,128,151,150}),_kdsdc({177,151,132,139,150,149,132,151,128,139,134,156,170,147,128,151,151,140,129,128}),_kdsdc({162,151,132,147,140,145,156,170,147,128,151,151,140,129,128}),_kdsdc({166,137,140,134,142,177,181})}) do
        _G[key] = false
    end
    pcall(function() musicSound:Stop(); musicSound:Destroy() end)
    pcall(function() ScreenGui:Destroy() end)
    genv.CUKUR_UNLOAD = nil
end

Notify(_kdsdc({166,176,174,176,183,197,174,161,197,147,214,215,197,137,138,132,129,128,129,197,197,200,197,197,172,139,150,128,151,145,197,202,197,161,128,137,128,145,128,197,216,197,136,128,139,144}))
end)()

end, function(e) return tostring(e) end)
if not __CK_ok then
    warn(_kdsdc({190,166,176,174,176,183,197,174,161,184,197,182,177,164,183,177,176,181,197,160,183,183,170,183,223,197}) .. tostring(__CK_err))
    pcall(function() game:GetService(_kdsdc({182,145,132,151,145,128,151,162,144,140})):SetCore(_kdsdc({182,128,139,129,171,138,145,140,131,140,134,132,145,140,138,139}), {Title = _kdsdc({166,176,174,176,183,197,174,161,197,150,145,132,151,145,144,149,197,128,151,151,138,151}), Text = tostring(__CK_err):sub(1, 220), Duration = 20}) end)
end
