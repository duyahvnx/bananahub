-- DUYAH VNX • ULTRA PVP, ESP HIGHLIGHT XUYEN TUONG & FPS BOOSTER (V11)
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local GuiParent = LocalPlayer:WaitForChild("PlayerGui")
pcall(function()
    if type(gethui) == "function" then
        local h = gethui()
        if h then GuiParent = h end
    elseif CoreGui and CoreGui:FindFirstChild("RobloxGui") then
        GuiParent = CoreGui
    end
end)

pcall(function()
    for _, name in ipairs({"DuyAhVNX_ShopHub_V11", "DuyAhVNX_ShopHub_V10", "DuyAhVNX_ShopHub_V9"}) do
        local old = GuiParent:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-- ==========================================
-- 1. LOADING SCREEN DUYAH VNX SHOP
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DuyAhVNX_ShopHub_V11"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GuiParent

local LoadOverlay = Instance.new("Frame")
LoadOverlay.Size = UDim2.new(1, 0, 1, 0)
LoadOverlay.BackgroundColor3 = Color3.fromRGB(7, 6, 18)
LoadOverlay.BackgroundTransparency = 0.14
LoadOverlay.BorderSizePixel = 0
LoadOverlay.ZIndex = 100
LoadOverlay.Parent = ScreenGui

local LoadCard = Instance.new("Frame")
LoadCard.Size = UDim2.new(0, 400, 0, 175)
LoadCard.Position = UDim2.new(0.5, -200, 0.5, -87)
LoadCard.BackgroundColor3 = Color3.fromRGB(14, 12, 32)
LoadCard.BorderSizePixel = 0
LoadCard.ZIndex = 101
LoadCard.Parent = LoadOverlay
Instance.new("UICorner", LoadCard).CornerRadius = UDim.new(0, 18)

local LoadStroke = Instance.new("UIStroke")
LoadStroke.Color = Color3.fromRGB(0, 242, 254)
LoadStroke.Thickness = 1.8
LoadStroke.Parent = LoadCard

local BrandBadge = Instance.new("TextLabel")
BrandBadge.Size = UDim2.new(0, 145, 0, 22)
BrandBadge.Position = UDim2.new(0.5, -72, 0, 14)
BrandBadge.BackgroundColor3 = Color3.fromRGB(0, 242, 254)
BrandBadge.Font = Enum.Font.GothamBold
BrandBadge.Text = "DUYAH VNX SHOP"
BrandBadge.TextColor3 = Color3.fromRGB(8, 10, 20)
BrandBadge.TextSize = 11
BrandBadge.ZIndex = 102
BrandBadge.Parent = LoadCard
Instance.new("UICorner", BrandBadge).CornerRadius = UDim.new(1, 0)

local LoadTitle = Instance.new("TextLabel")
LoadTitle.Size = UDim2.new(1, -24, 0, 28)
LoadTitle.Position = UDim2.new(0, 12, 0, 44)
LoadTitle.BackgroundTransparency = 1
LoadTitle.Font = Enum.Font.GothamBold
LoadTitle.Text = "ULTRA PVP • ESP XUYEN TUONG • FPS V11"
LoadTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadTitle.TextSize = 15
LoadTitle.ZIndex = 102
LoadTitle.Parent = LoadCard

local WelcomeSub = Instance.new("TextLabel")
WelcomeSub.Size = UDim2.new(1, -24, 0, 20)
WelcomeSub.Position = UDim2.new(0, 12, 0, 74)
WelcomeSub.BackgroundTransparency = 1
WelcomeSub.Font = Enum.Font.Gotham
WelcomeSub.Text = "Xin chao " .. tostring(LocalPlayer.DisplayName) .. " | Giữ nhà nguyên khối 100%"
WelcomeSub.TextColor3 = Color3.fromRGB(0, 245, 160)
WelcomeSub.TextSize = 12
WelcomeSub.ZIndex = 102
WelcomeSub.Parent = LoadCard

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.new(1, -36, 0, 12)
BarBg.Position = UDim2.new(0, 18, 0, 106)
BarBg.BackgroundColor3 = Color3.fromRGB(26, 23, 54)
BarBg.BorderSizePixel = 0
BarBg.ZIndex = 102
BarBg.Parent = LoadCard
Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(0, 242, 254)
BarFill.BorderSizePixel = 0
BarFill.ZIndex = 103
BarFill.Parent = BarBg
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local LoadStepText = Instance.new("TextLabel")
LoadStepText.Size = UDim2.new(1, -36, 0, 20)
LoadStepText.Position = UDim2.new(0, 18, 0, 126)
LoadStepText.BackgroundTransparency = 1
LoadStepText.Font = Enum.Font.Code
LoadStepText.Text = "0% • Dang khoi tao DuyAh VNX V11..."
LoadStepText.TextColor3 = Color3.fromRGB(205, 200, 240)
LoadStepText.TextSize = 11.5
LoadStepText.TextXAlignment = Enum.TextXAlignment.Left
LoadStepText.ZIndex = 102
LoadStepText.Parent = LoadCard

local function updateLoading(pct, msg)
    pcall(function()
        TweenService:Create(BarFill, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(math.clamp(pct / 100, 0, 1), 0, 1, 0)
        }):Play()
        LoadStepText.Text = tostring(pct) .. "% • " .. msg
    end)
    task.wait(0.18)
end

-- ==========================================
-- 2. LOGIC TOI UU + ESP HIGHLIGHT + X-RAY
-- ==========================================
local State = {
    MenuOpen = true,
    EspHighlight = true,  -- Bat vien sang xuyen tuong (khong can lam mo nha)
    XrayAlpha = 0,        -- Mac dinh 0 = Nha nguyen khoi 100% moi goc nhin
    MapBoost = true,
    AntiAllSkills = true,
    ClearVision = true,
    BlackScreen = false,
    TargetFps = 240
}

local SavedMapTrans = {}
local SavedMapMat = {}

local function setMaxFPS(cap)
    pcall(function()
        if type(setfpscap) == "function" then setfpscap(cap)
        elseif type(set_fps_cap) == "function" then set_fps_cap(cap)
        elseif type(fpscap) == "function" then fpscap(cap) end
    end)
end

local function isEntityPart(obj)
    local curr = obj
    while curr and curr ~= Workspace do
        if curr:IsA("Model") and curr:FindFirstChildOfClass("Humanoid") then
            return true
        end
        curr = curr.Parent
    end
    return false
end

-- Tao vien sang Highlight xuyen tuong cho Doi thu & Boss
local function updateEntityHighlight(model, isPlayer)
    if not model or not model:IsA("Model") then return end
    local existing = model:FindFirstChild("DuyAhVNX_ESP")
    if not State.EspHighlight then
        if existing then existing:Destroy() end
        return
    end
    if not existing then
        local hl = Instance.new("Highlight")
        hl.Name = "DuyAhVNX_ESP"
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.FillTransparency = 0.65
        hl.OutlineTransparency = 0
        hl.FillColor = isPlayer and Color3.fromRGB(255, 55, 95) or Color3.fromRGB(255, 200, 20)
        hl.OutlineColor = isPlayer and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 242, 254)
        hl.Parent = model
    end
end

local function refreshAllEsp()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            updateEntityHighlight(plr.Character, true)
        end
    end
    local enemies = Workspace:FindFirstChild("Enemies")
    if enemies then
        for _, npc in ipairs(enemies:GetChildren()) do
            if npc:FindFirstChildOfClass("Humanoid") then
                updateEntityHighlight(npc, false)
            end
        end
    end
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if plr ~= LocalPlayer then updateEntityHighlight(char, true) end
    end)
end)

for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer then
        plr.CharacterAdded:Connect(function(char)
            task.wait(0.5)
            updateEntityHighlight(char, true)
        end)
    end
end

local function nukeSkillEffect(obj)
    if not State.AntiAllSkills then return end
    if isEntityPart(obj) then
        pcall(function()
            if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Beam") or obj:IsA("PointLight") or obj:IsA("SpotLight") then
                obj.Enabled = false
            end
        end)
        return
    end

    pcall(function()
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Beam") then
            obj.Enabled = false
        elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
            obj.Enabled = false
        elseif obj:IsA("Explosion") then
            obj.Visible = false
            obj.BlastPressure = 0
            obj.BlastRadius = 0
        elseif obj:IsA("BasePart") and not obj.Anchored then
            if obj.Material == Enum.Material.Neon or obj.Material == Enum.Material.ForceField then
                obj.Transparency = 0.94
                obj.CastShadow = false
            end
            local fullName = string.lower(obj:GetFullName())
            if string.find(fullName, "effect") or string.find(fullName, "vfx") or string.find(fullName, "skill") or string.find(fullName, "projectile") or string.find(fullName, "hit") or string.find(fullName, "slash") or string.find(fullName, "bullet") then
                obj.Transparency = 0.96
                obj.CastShadow = false
            end
        end
    end)
end

local function applyMapVisuals()
    setMaxFPS(State.TargetFps)
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
    end)
    pcall(function()
        local terrain = Workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = (State.XrayAlpha > 0) and 0.65 or 0
            pcall(function() sethiddenproperty(terrain, "Decoration", false) end)
        end
    end)

    task.spawn(function()
        local items = Workspace:GetDescendants()
        for i = 1, #items do
            local obj = items[i]
            if not isEntityPart(obj) then
                pcall(function()
                    if obj:IsA("BasePart") then
                        if SavedMapTrans[obj] == nil then
                            SavedMapTrans[obj] = obj.Transparency
                            SavedMapMat[obj] = obj.Material
                        end
                        if State.MapBoost then
                            obj.Material = Enum.Material.SmoothPlastic
                            obj.Reflectance = 0
                            obj.CastShadow = false
                        else
                            if SavedMapMat[obj] then obj.Material = SavedMapMat[obj] end
                        end

                        if State.XrayAlpha > 0 then
                            if SavedMapTrans[obj] < 0.95 then
                                obj.Transparency = math.max(SavedMapTrans[obj], State.XrayAlpha)
                            end
                        else
                            if SavedMapTrans[obj] ~= nil then
                                obj.Transparency = SavedMapTrans[obj]
                            end
                        end
                    elseif obj:IsA("Decal") or obj:IsA("Texture") then
                        obj.Transparency = State.MapBoost and 1 or 0
                    end
                end)
            end
            if i % 350 == 0 then RunService.Heartbeat:Wait() end
        end
        pcall(function() collectgarbage("collect") end)
    end)
end

local function applyClearVision(enabled)
    pcall(function()
        Lighting.GlobalShadows = not enabled
        Lighting.FogEnd = enabled and 9e9 or 100000
        Lighting.Brightness = enabled and 1.65 or 2
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") then
                v.Enabled = not enabled
            end
        end
    end)
end

local function sweepAllSkillsNow()
    task.spawn(function()
        local items = Workspace:GetDescendants()
        for i = 1, #items do
            nukeSkillEffect(items[i])
            if i % 350 == 0 then RunService.Heartbeat:Wait() end
        end
    end)
end

Workspace.DescendantAdded:Connect(function(obj)
    if State.AntiAllSkills then
        nukeSkillEffect(obj)
        task.defer(function() nukeSkillEffect(obj) end)
    end
    if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and State.EspHighlight then
        task.defer(function() updateEntityHighlight(obj, false) end)
    end
    if (State.MapBoost or State.XrayAlpha > 0) and not isEntityPart(obj) and obj:IsA("BasePart") and obj.Anchored then
        pcall(function()
            if State.MapBoost then
                obj.Material = Enum.Material.SmoothPlastic
                obj.Reflectance = 0
                obj.CastShadow = false
            end
            if State.XrayAlpha > 0 and obj.Transparency < 0.95 then
                obj.Transparency = State.XrayAlpha
            end
        end)
    end
end)

updateLoading(35, "Mo khoa FPS & giu nha nguyen khoi 100%...")
setMaxFPS(State.TargetFps)
applyMapVisuals()

updateLoading(75, "Bat ESP Vien Sang Xuyen Tuong & Xoa Skill...")
applyClearVision(true)
sweepAllSkillsNow()
refreshAllEsp()

updateLoading(100, "Hoan tat! Chao mung den voi DuyAh VNX V11!")
task.wait(0.3)
pcall(function()
    TweenService:Create(LoadCard, TweenInfo.new(0.25), { Position = UDim2.new(0.5, -200, -0.35, 0) }):Play()
    TweenService:Create(LoadOverlay, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
end)
task.wait(0.28)
LoadOverlay:Destroy()

-- ==========================================
-- 3. DYNAMIC ISLAND iOS 18 + MENU V11
-- ==========================================
local BlackOverlay = Instance.new("Frame")
BlackOverlay.Size = UDim2.new(1, 0, 1, 0)
BlackOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BlackOverlay.Visible = false
BlackOverlay.ZIndex = 1
BlackOverlay.Parent = ScreenGui

local BlackText = Instance.new("TextLabel")
BlackText.Size = UDim2.new(1, 0, 0, 40)
BlackText.Position = UDim2.new(0, 0, 0.5, -20)
BlackText.BackgroundTransparency = 1
BlackText.Font = Enum.Font.GothamBold
BlackText.Text = "[DUYAH VNX SHOP] CHE DO AFK TIET KIEM GPU DANG BAT"
BlackText.TextColor3 = Color3.fromRGB(0, 242, 254)
BlackText.TextSize = 16
BlackText.ZIndex = 2
BlackText.Parent = BlackOverlay

local Island = Instance.new("TextButton")
Island.Name = "DynamicIslandPill"
Island.Size = UDim2.new(0, 276, 0, 34)
Island.Position = UDim2.new(0.5, -138, 0, 10)
Island.BackgroundColor3 = Color3.fromRGB(8, 8, 14)
Island.AutoButtonColor = false
Island.Text = ""
Island.ZIndex = 20
Island.Parent = ScreenGui
Instance.new("UICorner", Island).CornerRadius = UDim.new(1, 0)

local IslandStroke = Instance.new("UIStroke")
IslandStroke.Color = Color3.fromRGB(0, 242, 254)
IslandStroke.Thickness = 1.5
IslandStroke.Parent = Island

local PulseDot = Instance.new("Frame")
PulseDot.Size = UDim2.new(0, 9, 0, 9)
PulseDot.Position = UDim2.new(0, 14, 0.5, -4.5)
PulseDot.BackgroundColor3 = Color3.fromRGB(0, 245, 160)
PulseDot.BorderSizePixel = 0
PulseDot.ZIndex = 21
PulseDot.Parent = Island
Instance.new("UICorner", PulseDot).CornerRadius = UDim.new(1, 0)

local CamLens = Instance.new("Frame")
CamLens.Size = UDim2.new(0, 14, 0, 14)
CamLens.Position = UDim2.new(1, -24, 0.5, -7)
CamLens.BackgroundColor3 = Color3.fromRGB(18, 22, 38)
CamLens.BorderSizePixel = 0
CamLens.ZIndex = 21
CamLens.Parent = Island
Instance.new("UICorner", CamLens).CornerRadius = UDim.new(1, 0)

local IslandLabel = Instance.new("TextLabel")
IslandLabel.Size = UDim2.new(1, -60, 1, 0)
IslandLabel.Position = UDim2.new(0, 28, 0, 0)
IslandLabel.BackgroundTransparency = 1
IslandLabel.Font = Enum.Font.GothamBold
IslandLabel.Text = "DUYAH VNX | 60 FPS | 45ms"
IslandLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
IslandLabel.TextSize = 11.5
IslandLabel.ZIndex = 21
IslandLabel.Parent = Island

local MenuPanel = Instance.new("Frame")
MenuPanel.Name = "MainMenu"
MenuPanel.Size = UDim2.new(0, 384, 0, 416)
MenuPanel.Position = UDim2.new(0.5, -192, 0, 52)
MenuPanel.BackgroundColor3 = Color3.fromRGB(11, 10, 24)
MenuPanel.BackgroundTransparency = 0.06
MenuPanel.BorderSizePixel = 0
MenuPanel.ZIndex = 15
MenuPanel.ClipsDescendants = true
MenuPanel.Parent = ScreenGui
Instance.new("UICorner", MenuPanel).CornerRadius = UDim.new(0, 20)

local MenuStroke = Instance.new("UIStroke")
MenuStroke.Color = Color3.fromRGB(0, 242, 254)
MenuStroke.Thickness = 1.5
MenuStroke.Parent = MenuPanel

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(1, -28, 0, 24)
HeaderTitle.Position = UDim2.new(0, 16, 0, 12)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.Text = "DUYAH VNX SHOP - ESP & PVP V11"
HeaderTitle.TextColor3 = Color3.fromRGB(0, 242, 254)
HeaderTitle.TextSize = 13.5
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.ZIndex = 16
HeaderTitle.Parent = MenuPanel

local HeaderSub = Instance.new("TextLabel")
HeaderSub.Size = UDim2.new(1, -28, 0, 18)
HeaderSub.Position = UDim2.new(0, 16, 0, 35)
HeaderSub.BackgroundTransparency = 1
HeaderSub.Font = Enum.Font.Gotham
HeaderSub.Text = "Cham Dynamic Island hoac nhan RightShift de an/hien"
HeaderSub.TextColor3 = Color3.fromRGB(175, 170, 210)
HeaderSub.TextSize = 11
HeaderSub.TextXAlignment = Enum.TextXAlignment.Left
HeaderSub.ZIndex = 16
HeaderSub.Parent = MenuPanel

local function createToggleRow(yPos, titleText, descText, defaultVal, callback)
    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, -28, 0, 44)
    row.Position = UDim2.new(0, 14, 0, yPos)
    row.BackgroundColor3 = Color3.fromRGB(20, 17, 42)
    row.AutoButtonColor = false
    row.Text = ""
    row.ZIndex = 16
    row.Parent = MenuPanel
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 12)

    local lblT = Instance.new("TextLabel")
    lblT.Size = UDim2.new(1, -74, 0, 20)
    lblT.Position = UDim2.new(0, 12, 0, 5)
    lblT.BackgroundTransparency = 1
    lblT.Font = Enum.Font.GothamBold
    lblT.Text = titleText
    lblT.TextColor3 = Color3.fromRGB(255, 255, 255)
    lblT.TextSize = 12
    lblT.TextXAlignment = Enum.TextXAlignment.Left
    lblT.ZIndex = 17
    lblT.Parent = row

    local lblD = Instance.new("TextLabel")
    lblD.Size = UDim2.new(1, -74, 0, 16)
    lblD.Position = UDim2.new(0, 12, 0, 23)
    lblD.BackgroundTransparency = 1
    lblD.Font = Enum.Font.Gotham
    lblD.Text = descText
    lblD.TextColor3 = Color3.fromRGB(165, 160, 200)
    lblD.TextSize = 10.5
    lblD.TextXAlignment = Enum.TextXAlignment.Left
    lblD.ZIndex = 17
    lblD.Parent = row

    local pill = Instance.new("Frame")
    pill.Size = UDim2.new(0, 44, 0, 22)
    pill.Position = UDim2.new(1, -56, 0.5, -11)
    pill.BackgroundColor3 = defaultVal and Color3.fromRGB(0, 245, 160) or Color3.fromRGB(48, 44, 78)
    pill.BorderSizePixel = 0
    pill.ZIndex = 17
    pill.Parent = row
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = defaultVal and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.ZIndex = 18
    knob.Parent = pill
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local active = defaultVal
    row.MouseButton1Click:Connect(function()
        active = not active
        TweenService:Create(pill, TweenInfo.new(0.18), {
            BackgroundColor3 = active and Color3.fromRGB(0, 245, 160) or Color3.fromRGB(48, 44, 78)
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.18), {
            Position = active and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        callback(active)
    end)
end

createToggleRow(60, "ESP Vien Sang Xuyen Tuong (Chuan)", "Hien khung do doi thu & vang Boss ma khong mat nha", State.EspHighlight, function(v)
    State.EspHighlight = v
    refreshAllEsp()
end)

-- Hang chon do mo nha (Tat mac dinh de nha ro 100% moi goc)
local XrayRow = Instance.new("Frame")
XrayRow.Size = UDim2.new(1, -28, 0, 44)
XrayRow.Position = UDim2.new(0, 14, 0, 110)
XrayRow.BackgroundColor3 = Color3.fromRGB(20, 17, 42)
XrayRow.ZIndex = 16
XrayRow.Parent = MenuPanel
Instance.new("UICorner", XrayRow).CornerRadius = UDim.new(0, 12)

local XrayTitle = Instance.new("TextLabel")
XrayTitle.Size = UDim2.new(0, 130, 1, 0)
XrayTitle.Position = UDim2.new(0, 12, 0, 0)
XrayTitle.BackgroundTransparency = 1
XrayTitle.Font = Enum.Font.GothamBold
XrayTitle.Text = "Do Mo Nha (X-Ray):"
XrayTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
XrayTitle.TextSize = 11.5
XrayTitle.TextXAlignment = Enum.TextXAlignment.Left
XrayTitle.ZIndex = 17
XrayTitle.Parent = XrayRow

local xrayModes = {
    { label = "Tat (Ro)", alpha = 0 },
    { label = "Mo Nhe", alpha = 0.25 },
    { label = "Mo Vua", alpha = 0.45 }
}
local xrayBtns = {}

local function setXrayMode(alphaVal)
    State.XrayAlpha = alphaVal
    applyMapVisuals()
    for _, item in ipairs(xrayModes) do
        local b = xrayBtns[item.alpha]
        local isSel = (item.alpha == alphaVal)
        b.BackgroundColor3 = isSel and Color3.fromRGB(0, 245, 160) or Color3.fromRGB(34, 30, 64)
        b.TextColor3 = isSel and Color3.fromRGB(8, 10, 20) or Color3.fromRGB(220, 220, 240)
    end
end

for idx, item in ipairs(xrayModes) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 66, 0, 26)
    b.Position = UDim2.new(0, 142 + (idx - 1) * 70, 0.5, -13)
    b.BackgroundColor3 = (item.alpha == State.XrayAlpha) and Color3.fromRGB(0, 245, 160) or Color3.fromRGB(34, 30, 64)
    b.Font = Enum.Font.GothamBold
    b.Text = item.label
    b.TextColor3 = (item.alpha == State.XrayAlpha) and Color3.fromRGB(8, 10, 20) or Color3.fromRGB(220, 220, 240)
    b.TextSize = 10.5
    b.ZIndex = 17
    b.Parent = XrayRow
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    xrayBtns[item.alpha] = b
    b.MouseButton1Click:Connect(function()
        setXrayMode(item.alpha)
    end)
end

createToggleRow(160, "Xoa & Lam Mo All Skill Trai/Kiem/Sung", "Tat hat, tia laser, vom skill & anh sang vu khi", State.AntiAllSkills, function(v)
    State.AntiAllSkills = v
    if v then sweepAllSkillsNow() end
end)

createToggleRow(210, "Sieu Lam Nhe Map (SmoothPlastic)", "Xoa van gach/co, tat bong do & nuoc song", State.MapBoost, function(v)
    State.MapBoost = v
    applyMapVisuals()
end)

createToggleRow(260, "Tam Nhin Sang Ro (No Fog/Blur)", "Xoa suong mu, lam mo & anh nang choi", State.ClearVision, function(v)
    State.ClearVision = v
    applyClearVision(v)
end)

createToggleRow(310, "Man Hinh Den Treo AFK", "Giam tai toi da GPU khi treo may cay", State.BlackScreen, function(v)
    State.BlackScreen = v
    BlackOverlay.Visible = v
end)

local FpsRow = Instance.new("Frame")
FpsRow.Size = UDim2.new(1, -28, 0, 42)
FpsRow.Position = UDim2.new(0, 14, 0, 362)
FpsRow.BackgroundColor3 = Color3.fromRGB(20, 17, 42)
FpsRow.ZIndex = 16
FpsRow.Parent = MenuPanel
Instance.new("UICorner", FpsRow).CornerRadius = UDim.new(0, 12)

local FpsTitle = Instance.new("TextLabel")
FpsTitle.Size = UDim2.new(0, 105, 1, 0)
FpsTitle.Position = UDim2.new(0, 12, 0, 0)
FpsTitle.BackgroundTransparency = 1
FpsTitle.Font = Enum.Font.GothamBold
FpsTitle.Text = "Tran FPS:"
FpsTitle.TextColor3 = Color3.fromRGB(255, 190, 11)
FpsTitle.TextSize = 12
FpsTitle.TextXAlignment = Enum.TextXAlignment.Left
FpsTitle.ZIndex = 17
FpsTitle.Parent = FpsRow

local fpsOptions = { 30, 60, 120, 240 }
local fpsButtons = {}

local function selectFpsCap(val)
    State.TargetFps = val
    setMaxFPS(val)
    for k, btn in pairs(fpsButtons) do
        local isSel = (k == val)
        btn.BackgroundColor3 = isSel and Color3.fromRGB(0, 242, 254) or Color3.fromRGB(34, 30, 64)
        btn.TextColor3 = isSel and Color3.fromRGB(8, 10, 20) or Color3.fromRGB(220, 220, 240)
    end
end

for idx, val in ipairs(fpsOptions) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 50, 0, 26)
    b.Position = UDim2.new(0, 118 + (idx - 1) * 56, 0.5, -13)
    b.BackgroundColor3 = (val == State.TargetFps) and Color3.fromRGB(0, 242, 254) or Color3.fromRGB(34, 30, 64)
    b.Font = Enum.Font.GothamBold
    b.Text = tostring(val)
    b.TextColor3 = (val == State.TargetFps) and Color3.fromRGB(8, 10, 20) or Color3.fromRGB(220, 220, 240)
    b.TextSize = 11
    b.ZIndex = 17
    b.Parent = FpsRow
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    fpsButtons[val] = b
    b.MouseButton1Click:Connect(function()
        selectFpsCap(val)
    end)
end

local function toggleMenu()
    State.MenuOpen = not State.MenuOpen
    if State.MenuOpen then
        MenuPanel.Visible = true
        TweenService:Create(Island, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 276, 0, 36),
            Position = UDim2.new(0.5, -138, 0, 10)
        }):Play()
        TweenService:Create(MenuPanel, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 384, 0, 416)
        }):Play()
        IslandStroke.Color = Color3.fromRGB(0, 242, 254)
    else
        TweenService:Create(Island, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 236, 0, 32),
            Position = UDim2.new(0.5, -118, 0, 10)
        }):Play()
        local closeTween = TweenService:Create(MenuPanel, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 384, 0, 0)
        })
        closeTween:Play()
        closeTween.Completed:Connect(function()
            if not State.MenuOpen then
                MenuPanel.Visible = false
            end
        end)
        IslandStroke.Color = Color3.fromRGB(0, 245, 160)
    end
end

Island.MouseButton1Click:Connect(toggleMenu)

UserInputService.InputBegan:Connect(function(input, gp)
    if not gp and input.KeyCode == Enum.KeyCode.RightShift then
        toggleMenu()
    end
end)

local frameCounter = 0
local lastTime = os.clock()
RunService.RenderStepped:Connect(function()
    frameCounter = frameCounter + 1
    local now = os.clock()
    if now - lastTime >= 1.0 then
        local fps = math.floor(frameCounter / (now - lastTime))
        frameCounter = 0
        lastTime = now
        local ping = 0
        pcall(function()
            ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        IslandLabel.Text = string.format("DUYAH VNX | %d FPS | %dms", fps, ping)
    end
end)

task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(PulseDot, TweenInfo.new(0.8), { BackgroundTransparency = 0.6 }):Play()
        task.wait(0.8)
        TweenService:Create(PulseDot, TweenInfo.new(0.8), { BackgroundTransparency = 0 }):Play()
        task.wait(0.8)
    end
end)
