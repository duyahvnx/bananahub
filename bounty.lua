-- ============================================================================
-- DUYAH VNX • AUTO BOUNTY ULTRA GLASS DASHBOARD + 20S LOADER + BANANA TEXT CLEANER
-- ============================================================================
repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer

local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	-- Giữ nguyên toàn bộ bảng Setting gốc của bạn nếu chưa truyền sẵn từ ngoài
	if type(_ENV.Setting) ~= "table" then
		_ENV.Setting = {
			["Team"] = "Pirate",
			["Method Click"] = {["Click Gun"] = true ,["Click Melee"] = true,["Click Sword"] = true,["Click Fruit"] = true, ["LowHealth"] = 5000, ["Delay Click"] = 0.3},
			["Race V4"] = {["Enable"] = true},
			["Webhook"] = {["Enabled"] = false,["Url Webhook"] = ""},
			["Misc"] = {["AutoBuyRandomandStoreFruit"] = true,["AutoBuySurprise"] = true},
			["SafeZone"] = {["Enable"] = true,["LowHealth"] = 4500,["MaxHealth"] = 8000,["Teleport Y"] = 2000},
			["Method Use Skill"] = {["Use Random"] = true,["Use Number"] = false},
			["Use random skill if player target low health"] = { --- suport only method use skill Number
				["Enabled"] = true,
				["Low Health"] = 4000,
			},
			["Use Portal Teleport"] = false,
			["Target Time"] = 20,
			["Aim Prediction"] = 0.5,
			["Select Region"] = {["Enabled"] = false,["Region"] = {["Singapore"] = true,["United States"] = false,["Netherlands"] = false,["Germany"] =false,["India"] = false,["Australia"] = false}},
			["Ignore Devil Fruit"] = {"Human-Human","Portal-Portal"},
			["Dodge Skill Player"] = true, --- Beta per 50% can dodge
			["Spam Dash"] = false, ---- risk can banned 1 day
			["Equip Weapon"] = {
				["Enabled"] = false,
				["Melee"] = {
					["Enabled"] = false,
					["Name Weapon"] = "",
				},
				["Sword"] = {
					["Enabled"] = false,
					["Name Weapon"] = "",
				},
				["Gun"] = {
					["Enabled"] = false,
					["Name Weapon"] = "",
				},
			},
			["Weapons"] = {
				["Melee"] = {
					["Enable"] = true,
					["Skills"] = {
						["Z"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 2},
						["X"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 3},
						["C"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 5},
					},
				},
				["Blox Fruit"] = {
					["Enable"] = true,
					["Skills"] = {
						["Z"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 4},
						["X"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 6},
						["C"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 9},
						["V"] = {["Enable"] = false,["HoldTime"] = 0,["Number"] = 0},
						["F"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 8},
					},
				},
				["Gun"] = {
					["Enable"] = true,
					["Skills"] = {
						["Z"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 1},
						["X"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 7},
					},
				},
				["Sword"] = {
					["Enable"] = true,
					["Skills"] = {
						["Z"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 0},
						["X"] = {["Enable"] = true,["HoldTime"] = 0,["Number"] = 0},
					},
				},
			}
		}
	end

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "AUTO BOUNTY ULTRA • LIVE TARGET HUD",
		PresetKey = "",
		AutoLaunchWithKey = true,

		CustomLoadDuration = 20,
		AutoOptimizeMap = true,
		AutoHideBananaText = true,
		StartExpanded = true,
		BlurSize = 15,

		Theme = {
			Backdrop = Color3.fromRGB(4, 6, 14),
			IslandBg = Color3.fromRGB(6, 8, 16),
			CardBg = Color3.fromRGB(10, 13, 26),
			TileBg = Color3.fromRGB(16, 21, 40),
			TileInner = Color3.fromRGB(22, 29, 54),
			InputBg = Color3.fromRGB(13, 18, 34),
			StrokeSoft = Color3.fromRGB(54, 70, 112),

			AccentCyan = Color3.fromRGB(34, 211, 238),
			AccentGold = Color3.fromRGB(251, 191, 36),
			AccentMint = Color3.fromRGB(52, 211, 153),
			AccentPurple = Color3.fromRGB(192, 132, 252),
			AccentPink = Color3.fromRGB(244, 114, 182),
			AccentRed = Color3.fromRGB(248, 113, 113),

			TextMain = Color3.fromRGB(248, 250, 252),
			TextSub = Color3.fromRGB(148, 163, 184),
			BtnPrimary = Color3.fromRGB(14, 165, 233)
		},

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetBountyUrl = "https://raw.githubusercontent.com/teddyhubdev/diepvy/refs/heads/main/TeddyHub-AutoBounty-Ezz",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/bounty.lua",

		SaveFileName = "duyah_firebase_key.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		MarkAsUsedOnSuccess = true
	}

	local function trimKey(val)
		return tostring(val or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function saveKeyToDevice(keyStr)
		local cleaned = string.upper(trimKey(keyStr))
		if cleaned == "" then return end
		_ENV.SavedFirebaseKey = cleaned
		if type(writefile) == "function" then
			pcall(function()
				writefile(Config.SaveFileName, HttpService:JSONEncode({ key = cleaned, savedAt = os.time() }))
			end)
		end
	end

	local function loadKeyFromDevice()
		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				return isfile(Config.SaveFileName) and readfile(Config.SaveFileName) or nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
				if okDec and type(data) == "table" and type(data.key) == "string" then
					local cleaned = string.upper(trimKey(data.key))
					if cleaned ~= "" then
						_ENV.SavedFirebaseKey = cleaned
						return cleaned
					end
				end
			end
		end
		local envKey = string.upper(trimKey(_ENV.SavedFirebaseKey))
		return envKey ~= "" and envKey or nil
	end

	local function clearSavedKey()
		_ENV.SavedFirebaseKey = nil
		_ENV.ActiveVerifiedKey = nil
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SaveFileName) then delfile(Config.SaveFileName) end
			end)
		end
	end

	local function getEffectiveKey()
		local gKey = string.upper(trimKey(_ENV.Key or (_G and _G.Key)))
		if gKey ~= "" then
			saveKeyToDevice(gKey)
			return gKey
		end
		local savedKey = loadKeyFromDevice()
		if savedKey and savedKey ~= "" then
			return savedKey
		end
		local cKey = string.upper(trimKey(Config.PresetKey))
		if cKey ~= "" then
			return cKey
		end
		return ""
	end

	local function shouldAutoLaunch()
		if _ENV.AutoLaunchWithKey ~= nil then return not not _ENV.AutoLaunchWithKey end
		if _G and _G.AutoLaunchWithKey ~= nil then return not not _G.AutoLaunchWithKey end
		return not not Config.AutoLaunchWithKey
	end

	local function formatNumber(n)
		local num = tonumber(n)
		if not num then return tostring(n or "0") end
		local formatted = tostring(math.floor(num))
		while true do
			local k
			formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
			if k == 0 then break end
		end
		return formatted
	end

	local function formatDurationHms(secTotal)
		secTotal = math.max(0, math.floor(tonumber(secTotal) or 0))
		local days = math.floor(secTotal / 86400)
		local hrs = math.floor((secTotal % 86400) / 3600)
		local mins = math.floor((secTotal % 3600) / 60)
		local secs = secTotal % 60
		return string.format("%dday, %dhrs, %dmin, %dsec.", days, hrs, mins, secs)
	end

	local function applySafeFont(guiObj, primaryName, fallbackEnum)
		local ok = pcall(function()
			guiObj.Font = Enum.Font[primaryName]
		end)
		if not ok then
			guiObj.Font = fallbackEnum or Enum.Font.SourceSansBold
		end
	end

	local function getExecutorContainers()
		local list, seen = {}, {}
		local function addContainer(c)
			if c and not seen[c] then seen[c] = true; table.insert(list, c) end
		end
		if type(gethui) == "function" then
			local ok, hui = pcall(gethui)
			if ok and hui then addContainer(hui) end
		end
		pcall(function() local _ = CoreGui.Name; addContainer(CoreGui) end)
		local lp = Players.LocalPlayer
		if lp and lp:FindFirstChild("PlayerGui") then addContainer(lp.PlayerGui) end
		return list
	end

	local function waitForGameAndPlayerGui(timeoutSec)
		local deadline = os.clock() + (timeoutSec or 25)
		if not game:IsLoaded() then pcall(function() game.Loaded:Wait() end) end
		while os.clock() < deadline do
			local lp = Players.LocalPlayer
			if lp and lp:FindFirstChild("PlayerGui") then return lp, lp.PlayerGui end
			task.wait(0.1)
		end
		local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
		local pg = lp:FindFirstChild("PlayerGui") or lp:WaitForChild("PlayerGui", 10)
		return lp, pg
	end

	local function getPrimaryUiParent()
		local containers = getExecutorContainers()
		if containers[1] then return containers[1] end
		local _, pg = waitForGameAndPlayerGui(15)
		return pg
	end

	local function getHttpRequestFn()
		return (syn and syn.request) or request or http_request or (http and http.request)
	end

	local function safeHttpGetNoCache(baseUrl)
		if type(baseUrl) ~= "string" or baseUrl == "" then return false, "Empty URL." end
		local sep = string.find(baseUrl, "?", 1, true) and "&" or "?"
		local freshUrl = baseUrl .. sep .. "nocache=" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

		local reqFn = getHttpRequestFn()
		if type(reqFn) == "function" then
			local okReq, resp = pcall(function()
				return reqFn({
					Url = freshUrl,
					Method = "GET",
					Headers = {
						["Cache-Control"] = "no-cache, no-store, must-revalidate",
						["Pragma"] = "no-cache"
					}
				})
			end)
			if okReq and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 0 then
				return true, resp.Body
			end
		end

		local okGet, res = pcall(function() return game:HttpGet(freshUrl, true) end)
		if okGet and type(res) == "string" and #res > 0 then return true, res end
		return false, tostring(res or "HttpGet failed")
	end

	local function setScreenBlur(enabled, sizeVal)
		pcall(function()
			local blur = Lighting:FindFirstChild("DuyAhBountyBlur")
			if enabled then
				if not blur then
					blur = Instance.new("BlurEffect")
					blur.Name = "DuyAhBountyBlur"
					blur.Size = 0
					blur.Parent = Lighting
				end
				TweenService:Create(blur, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = sizeVal or Config.BlurSize
				}):Play()
			elseif blur then
				local tw = TweenService:Create(blur, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = 0 })
				tw:Play()
				tw.Completed:Connect(function()
					if blur and blur.Parent and blur.Size <= 0.1 then blur:Destroy() end
				end)
			end
		end)
	end

	-- ========================================================================
	-- CHỈ ẨN CHỮ & NHÃN CỦA BANANA CAT HUB / SKIP PLAYER / DETECTED
	-- ========================================================================
	local function isOwnDuyAhObj(obj)
		local cur = obj
		while cur do
			if tostring(cur.Name or ""):find("^DuyAh") then
				return true
			end
			cur = cur.Parent
		end
		return false
	end

	local function hideBananaLabelsOnce()
		for _, container in ipairs(getExecutorContainers()) do
			for _, desc in ipairs(container:GetDescendants()) do
				if not isOwnDuyAhObj(desc) and (desc:IsA("TextLabel") or desc:IsA("TextButton")) then
					local raw = tostring(desc.Text or "")
					local low = string.lower(raw)
					if low:find("banana cat")
						or low:find("skip player")
						or low:find("detected:")
						or low:find("banana user")
						or low:find("time :")
						or low:find("bounty:")
						or low:find("status: player target") then
						pcall(function()
							desc.Text = ""
							desc.TextTransparency = 1
							desc.Visible = false
							if desc.Parent and desc.Parent:IsA("Frame") and desc.Parent.BackgroundTransparency < 0.9 then
								desc.Parent.BackgroundTransparency = 1
							end
						end)
					end
				end
			end
		end
	end

	local function startBananaTextCleaner()
		if _ENV.DuyAhBananaTextCleanerStarted then return end
		_ENV.DuyAhBananaTextCleanerStarted = true
		task.spawn(function()
			while true do
				if Config.AutoHideBananaText then
					hideBananaLabelsOnce()
				end
				task.wait(0.5)
			end
		end)
	end

	local function optimizeWorldAndMap()
		if _ENV.DuyAhBountyMapOptimized then return end
		_ENV.DuyAhBountyMapOptimized = true

		task.spawn(function()
			pcall(function()
				if type(settings) == "function" then
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
				end
			end)
			pcall(function()
				Lighting.GlobalShadows = false
				Lighting.FogEnd = 9e9
				for _, eff in ipairs(Lighting:GetChildren()) do
					if eff:IsA("PostEffect") and eff.Name ~= "DuyAhBountyBlur" then
						eff.Enabled = false
					elseif eff:IsA("Sky") or eff:IsA("Atmosphere") or eff:IsA("Clouds") then
						eff:Destroy()
					end
				end
			end)
			local count = 0
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("BasePart") then
					local isEntity = obj:FindFirstAncestorOfClass("Model")
						and (obj:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid") ~= nil)
					if not isEntity then
						obj.CastShadow = false
						obj.Material = Enum.Material.SmoothPlastic
						local lowName = string.lower(obj.Name)
						local isFloor = lowName:find("ground") or lowName:find("floor") or lowName:find("island") or lowName:find("base") or lowName:find("sand") or lowName:find("road")
						local isDecor = lowName:find("tree") or lowName:find("leaf") or lowName:find("bush") or lowName:find("rock") or lowName:find("flower") or (not obj.CanCollide and obj.Size.Magnitude < 24)
						if isDecor and not isFloor then
							obj.Transparency = 1
							obj.CanCollide = false
						elseif isFloor then
							obj.Transparency = 0.35
						end
					end
				elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance") then
					local isEntity = obj:FindFirstAncestorOfClass("Model")
						and (obj:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid") ~= nil)
					if not isEntity then obj:Destroy() end
				elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
					obj.Enabled = false
				end
				count = count + 1
				if count % 350 == 0 then task.wait() end
			end
		end)
	end

	local function resolveAvatarUri(userId)
		local uid = tonumber(userId) or (Players.LocalPlayer and Players.LocalPlayer.UserId)
		if uid and uid > 0 then
			local okT, thumb = pcall(function()
				return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
			end)
			if okT and type(thumb) == "string" and #thumb > 0 then return thumb end
			return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(uid) .. "&w=150&h=150"
		end
		return nil
	end

	local function getBountyValue(plr)
		if not plr then return 0 end
		local ls = plr:FindFirstChild("leaderstats")
		if ls then
			local b = ls:FindFirstChild("Bounty/Honor") or ls:FindFirstChild("Bounty") or ls:FindFirstChild("Honor")
			if b and tonumber(b.Value) then return math.floor(tonumber(b.Value)) end
		end
		local df = plr:FindFirstChild("Data")
		if df then
			local b = df:FindFirstChild("Bounty") or df:FindFirstChild("Honor")
			if b and tonumber(b.Value) then return math.floor(tonumber(b.Value)) end
		end
		return 0
	end

	local function detectNearestTarget()
		local lp = Players.LocalPlayer
		local myChar = lp and lp.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if not myRoot then
			return nil, "Searching for player target in server..."
		end

		local bestPlr, bestDist, bestHp, bestMaxHp = nil, math.huge, 0, 0
		for _, other in ipairs(Players:GetPlayers()) do
			if other ~= lp and other.Character then
				local hum = other.Character:FindFirstChildOfClass("Humanoid")
				local root = other.Character:FindFirstChild("HumanoidRootPart")
				if hum and root and hum.Health > 0 then
					local d = (root.Position - myRoot.Position).Magnitude
					if d < bestDist then
						bestDist = d
						bestPlr = other
						bestHp = math.floor(hum.Health)
						bestMaxHp = math.floor(hum.MaxHealth)
					end
				end
			end
		end

		if bestPlr then
			local info = string.format("Target: %s • %s/%s HP • Dist: %dm",
				tostring(bestPlr.Name), formatNumber(bestHp), formatNumber(bestMaxHp), math.floor(bestDist))
			return bestPlr, info
		end
		return nil, "Hunting target • Scanning server players..."
	end

	local function detectCombatGear()
		local lp = Players.LocalPlayer
		local slots = {
			melee = { name = "None", mas = 0 },
			sword = { name = "None", mas = 0 },
			gun   = { name = "None", mas = 0 },
			fruit = { name = "None", mas = 0 }
		}
		local function scanTool(tool)
			if not tool:IsA("Tool") then return end
			local tName = tostring(tool.Name or "")
			if tName == "" or tName == "Tool" then return end
			local tip = string.lower(tostring(tool.ToolTip or ""))
			local low = string.lower(tName)
			local mas = 0
			local lvlObj = tool:FindFirstChild("Level")
			if lvlObj and tonumber(lvlObj.Value) then mas = math.floor(tonumber(lvlObj.Value)) end

			if tip:find("melee") or low:find("combat") or low:find("leg") or low:find("step") or low:find("karate") or low:find("godhuman") or low:find("sanguine") or low:find("dragon") then
				slots.melee = { name = tName, mas = mas }
			elseif tip:find("sword") or low:find("katana") or low:find("blade") or low:find("sword") or low:find("saber") or low:find("cdk") or low:find("anchor") or low:find("yama") or low:find("tushita") then
				slots.sword = { name = tName, mas = mas }
			elseif tip:find("gun") or low:find("guitar") or low:find("kabucha") or low:find("pistol") or low:find("musket") or low:find("bow") then
				slots.gun = { name = tName, mas = mas }
			elseif tip:find("blox fruit") or low:find("fruit") or low:find("portal") or low:find("buddha") or low:find("dough") or low:find("kitsune") or low:find("leopard") or low:find("venom") then
				slots.fruit = { name = tName, mas = mas }
			end
		end
		if lp then
			if lp.Character then for _, t in ipairs(lp.Character:GetChildren()) do scanTool(t) end end
			local bp = lp:FindFirstChild("Backpack")
			if bp then for _, t in ipairs(bp:GetChildren()) do scanTool(t) end end
		end
		return slots
	end

	-- ========================================================================
	-- 1. MÀN HÌNH LOAD 20 GIÂY ULTRA GLASS ĐẸP NHƯ ĐẦU
	-- ========================================================================
	local function show20SecondBountyLoader(uiParent)
		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhBounty20sLoader")
			if old then old:Destroy() end
		end
		setScreenBlur(true, 20)

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhBounty20sLoader"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.DisplayOrder = 1000000
		gui.Parent = uiParent

		local curtain = Instance.new("Frame")
		curtain.Size = UDim2.new(1, 0, 1, 0)
		curtain.BackgroundColor3 = Color3.fromRGB(5, 8, 18)
		curtain.BackgroundTransparency = 0.08
		curtain.BorderSizePixel = 0
		curtain.Parent = gui

		local cGrad = Instance.new("UIGradient")
		cGrad.Rotation = 135
		cGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 14, 30)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(5, 8, 18)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 12, 34))
		})
		cGrad.Parent = curtain

		local card = Instance.new("Frame")
		card.Size = UDim2.new(0, 434, 0, 198)
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.Position = UDim2.new(0.5, 0, 0.5, 0)
		card.BackgroundColor3 = Config.Theme.CardBg
		card.BackgroundTransparency = 0.03
		card.BorderSizePixel = 0
		card.Parent = curtain
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.8
		st.Color = Color3.fromRGB(255, 255, 255)
		st.Parent = card

		local stGrad = Instance.new("UIGradient")
		stGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.AccentCyan),
			ColorSequenceKeypoint.new(0.5, Config.Theme.AccentGold),
			ColorSequenceKeypoint.new(1, Config.Theme.AccentPink)
		})
		stGrad.Parent = st

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -36, 0, 24)
		titleLbl.Position = UDim2.new(0, 18, 0, 18)
		titleLbl.BackgroundTransparency = 1
		titleLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(titleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		titleLbl.TextSize = 18
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = Config.BrandName .. " • Auto Bounty Engine"
		titleLbl.Parent = card

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(1, -36, 0, 18)
		subLbl.Position = UDim2.new(0, 18, 0, 44)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Config.Theme.AccentGold
		applySafeFont(subLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		subLbl.TextSize = 12
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.Text = "Loading combat config, SafeZone & target hunter..."
		subLbl.Parent = card

		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, -36, 0, 12)
		track.Position = UDim2.new(0, 18, 0, 92)
		track.BackgroundColor3 = Config.Theme.TileInner
		track.BorderSizePixel = 0
		track.Parent = card
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local fGrad = Instance.new("UIGradient")
		fGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.AccentCyan),
			ColorSequenceKeypoint.new(0.5, Config.Theme.AccentGold),
			ColorSequenceKeypoint.new(1, Config.Theme.AccentPink)
		})
		fGrad.Parent = fill

		local noteLbl = Instance.new("TextLabel")
		noteLbl.Size = UDim2.new(0.7, -18, 0, 20)
		noteLbl.Position = UDim2.new(0, 18, 0, 114)
		noteLbl.BackgroundTransparency = 1
		noteLbl.TextColor3 = Config.Theme.TextSub
		applySafeFont(noteLbl, "RobotoMedium", Enum.Font.SourceSans)
		noteLbl.TextSize = 12
		noteLbl.TextXAlignment = Enum.TextXAlignment.Left
		noteLbl.Text = "Preparing bounty hunter..."
		noteLbl.Parent = card

		local pctLbl = Instance.new("TextLabel")
		pctLbl.Size = UDim2.new(0.3, -18, 0, 20)
		pctLbl.Position = UDim2.new(0.7, 0, 0, 114)
		pctLbl.BackgroundTransparency = 1
		pctLbl.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(pctLbl, "BuilderSans", Enum.Font.SourceSansBold)
		pctLbl.TextSize = 13
		pctLbl.TextXAlignment = Enum.TextXAlignment.Right
		pctLbl.Text = "0% (20s)"
		pctLbl.Parent = card

		local footHint = Instance.new("TextLabel")
		footHint.Size = UDim2.new(1, -36, 0, 28)
		footHint.Position = UDim2.new(0, 18, 1, -40)
		footHint.BackgroundColor3 = Config.Theme.TileBg
		footHint.TextColor3 = Config.Theme.AccentMint
		applySafeFont(footHint, "RobotoMedium", Enum.Font.SourceSansBold)
		footHint.TextSize = 11
		footHint.Text = "⚔️ Auto Bounty • SafeZone & Map Cleaner will activate upon finish"
		footHint.Parent = card
		Instance.new("UICorner", footHint).CornerRadius = UDim.new(0, 8)

		local stages = {
			{ at = 0,  txt = "Verifying key & initializing Bounty module..." },
			{ at = 20, txt = "Injecting Auto Bounty combat settings..." },
			{ at = 45, txt = "Optimizing map & removing heavy effects..." },
			{ at = 70, txt = "Locking onto server targets & SafeZone..." },
			{ at = 90, txt = "Finalizing DuyAh VNX Bounty HUD..." }
		}

		local function run20s(onBackgroundStart)
			local totalSec = tonumber(Config.CustomLoadDuration) or 20
			local t0 = os.clock()
			local startedBg = false

			while true do
				local el = os.clock() - t0
				local ratio = math.clamp(el / totalSec, 0, 1)
				local pct = math.floor(ratio * 100)
				local rem = math.max(0, math.ceil(totalSec - el))

				fill.Size = UDim2.new(ratio, 0, 1, 0)
				pctLbl.Text = tostring(pct) .. "% (" .. tostring(rem) .. "s)"

				for i = #stages, 1, -1 do
					if pct >= stages[i].at then
						noteLbl.Text = stages[i].txt
						break
					end
				end

				if not startedBg and ratio >= 0.15 and type(onBackgroundStart) == "function" then
					startedBg = true
					task.spawn(onBackgroundStart)
				end

				if ratio >= 1 then break end
				task.wait(0.05)
			end

			pctLbl.Text = "100% • READY"
			noteLbl.Text = "Completed! Opening Auto Bounty HUD..."
			task.wait(0.35)
			if gui and gui.Parent then gui:Destroy() end
		end

		return { Run = run20s }
	end

	-- ========================================================================
	-- 2. DYNAMIC ISLAND IPHONE 17 + BẢNG AUTO BOUNTY ULTRA GLASS GIỮA MÀN HÌNH
	-- ========================================================================
	local function createCenterBountyDashboard(uiParent)
		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhBountyDashboardGui")
			if old then old:Destroy() end
		end

		local isExpanded = Config.StartExpanded ~= false
		setScreenBlur(isExpanded, Config.BlurSize)

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhBountyDashboardGui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.DisplayOrder = 950
		gui.Parent = uiParent

		local outerDim = Instance.new("Frame")
		outerDim.Name = "BountyBlurBackdrop"
		outerDim.Size = UDim2.new(1, 0, 1, 0)
		outerDim.BackgroundColor3 = Color3.fromRGB(4, 7, 16)
		outerDim.BackgroundTransparency = 0.48
		outerDim.BorderSizePixel = 0
		outerDim.Visible = isExpanded
		outerDim.ZIndex = 1
		outerDim.Parent = gui

		-- Dynamic Island iPhone 17 ở mép trên (bấm bất kỳ đâu để đóng/mở)
		local pillCollapsedW = 252
		local pillExpandedW = 368
		local pillH = 34

		local islandBar = Instance.new("Frame")
		islandBar.Name = "Iphone17DynamicIsland"
		islandBar.Size = UDim2.new(0, isExpanded and pillExpandedW or pillCollapsedW, 0, pillH)
		islandBar.Position = UDim2.new(0.5, -math.floor((isExpanded and pillExpandedW or pillCollapsedW) / 2), 0, 10)
		islandBar.BackgroundColor3 = Config.Theme.IslandBg
		islandBar.BackgroundTransparency = 0.01
		islandBar.BorderSizePixel = 0
		islandBar.ClipsDescendants = true
		islandBar.ZIndex = 30
		islandBar.Parent = gui
		Instance.new("UICorner", islandBar).CornerRadius = UDim.new(1, 0)

		local islStroke = Instance.new("UIStroke")
		islStroke.Thickness = 1.5
		islStroke.Color = Color3.fromRGB(255, 255, 255)
		islStroke.Parent = islandBar

		local islGrad = Instance.new("UIGradient")
		islGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.AccentCyan),
			ColorSequenceKeypoint.new(0.5, Config.Theme.AccentGold),
			ColorSequenceKeypoint.new(1, Config.Theme.AccentPink)
		})
		islGrad.Parent = islStroke

		task.spawn(function()
			local rot = 0
			while gui and gui.Parent do
				rot = (rot + 2) % 360
				islGrad.Rotation = rot
				task.wait(0.05)
			end
		end)

		local islandTapBtn = Instance.new("TextButton")
		islandTapBtn.Size = UDim2.new(1, 0, 1, 0)
		islandTapBtn.BackgroundTransparency = 1
		islandTapBtn.Text = ""
		islandTapBtn.AutoButtonColor = false
		islandTapBtn.ZIndex = 35
		islandTapBtn.Parent = islandBar

		local liveDot = Instance.new("Frame")
		liveDot.Size = UDim2.new(0, 8, 0, 8)
		liveDot.Position = UDim2.new(0, 14, 0.5, -4)
		liveDot.BackgroundColor3 = Config.Theme.AccentGold
		liveDot.BorderSizePixel = 0
		liveDot.ZIndex = 32
		liveDot.Parent = islandBar
		Instance.new("UICorner", liveDot).CornerRadius = UDim.new(1, 0)

		local islTitleLbl = Instance.new("TextLabel")
		islTitleLbl.Size = UDim2.new(1, -142, 1, 0)
		islTitleLbl.Position = UDim2.new(0, 28, 0, 0)
		islTitleLbl.BackgroundTransparency = 1
		islTitleLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(islTitleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		islTitleLbl.TextSize = 11
		islTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
		islTitleLbl.TextTruncate = Enum.TextTruncate.AtEnd
		islTitleLbl.Text = Config.BrandName .. " • Bounty Active"
		islTitleLbl.ZIndex = 32
		islTitleLbl.Parent = islandBar

		local copyLogBtn = Instance.new("TextButton")
		copyLogBtn.Size = UDim2.new(0, 70, 0, 20)
		copyLogBtn.Position = UDim2.new(1, -104, 0.5, -10)
		copyLogBtn.BackgroundColor3 = Config.Theme.TileInner
		copyLogBtn.TextColor3 = Config.Theme.AccentGold
		applySafeFont(copyLogBtn, "BuilderSans", Enum.Font.SourceSansBold)
		copyLogBtn.TextSize = 9
		copyLogBtn.Text = "COPY LOG"
		copyLogBtn.Visible = isExpanded
		copyLogBtn.ZIndex = 40
		copyLogBtn.Parent = islandBar
		Instance.new("UICorner", copyLogBtn).CornerRadius = UDim.new(1, 0)
		Instance.new("UIStroke", copyLogBtn).Color = Config.Theme.AccentGold

		local cameraCutout = Instance.new("Frame")
		cameraCutout.Size = UDim2.new(0, 18, 0, 18)
		cameraCutout.Position = UDim2.new(1, -26, 0.5, -9)
		cameraCutout.BackgroundColor3 = Color3.fromRGB(10, 14, 26)
		cameraCutout.BorderSizePixel = 0
		cameraCutout.ZIndex = 33
		cameraCutout.Parent = islandBar
		Instance.new("UICorner", cameraCutout).CornerRadius = UDim.new(1, 0)
		Instance.new("UIStroke", cameraCutout).Color = Color3.fromRGB(45, 62, 98)

		local camLensInner = Instance.new("Frame")
		camLensInner.Size = UDim2.new(0, 8, 0, 8)
		camLensInner.Position = UDim2.new(0.5, -4, 0.5, -4)
		camLensInner.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
		camLensInner.BorderSizePixel = 0
		camLensInner.ZIndex = 34
		camLensInner.Parent = cameraCutout
		Instance.new("UICorner", camLensInner).CornerRadius = UDim.new(1, 0)

		-- ====================================================================
		-- BẢNG AUTO BOUNTY LỚN GIỮA MÀN HÌNH
		-- ====================================================================
		local dashW = 744
		local dashH = 416

		local mainCard = Instance.new("Frame")
		mainCard.Name = "BountyCenterDashboard"
		mainCard.Size = UDim2.new(0, dashW, 0, dashH)
		mainCard.AnchorPoint = Vector2.new(0.5, 0.5)
		mainCard.Position = UDim2.new(0.5, 0, 0.5, 14)
		mainCard.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		mainCard.BackgroundTransparency = 0.04
		mainCard.BorderSizePixel = 0
		mainCard.ClipsDescendants = true
		mainCard.Visible = isExpanded
		mainCard.ZIndex = 10
		mainCard.Parent = gui
		Instance.new("UICorner", mainCard).CornerRadius = UDim.new(0, 22)

		local cardBgGrad = Instance.new("UIGradient")
		cardBgGrad.Rotation = 135
		cardBgGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(16, 20, 44)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 14, 28)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 14, 38))
		})
		cardBgGrad.Parent = mainCard

		local uiScale = Instance.new("UIScale")
		uiScale.Parent = mainCard
		local function updateResponsiveScale()
			local cam = workspace.CurrentCamera
			if not cam then return end
			local vp = cam.ViewportSize
			local scaleX = (vp.X - 24) / dashW
			local scaleY = (vp.Y - 68) / dashH
			uiScale.Scale = math.clamp(math.min(1, scaleX, scaleY), 0.52, 1)
		end
		updateResponsiveScale()
		if workspace.CurrentCamera then
			workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
		end

		local cardStroke = Instance.new("UIStroke")
		cardStroke.Thickness = 2
		cardStroke.Color = Color3.fromRGB(255, 255, 255)
		cardStroke.Parent = mainCard

		local cardStrokeGrad = Instance.new("UIGradient")
		cardStrokeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.AccentCyan),
			ColorSequenceKeypoint.new(0.35, Config.Theme.AccentGold),
			ColorSequenceKeypoint.new(0.7, Config.Theme.AccentPink),
			ColorSequenceKeypoint.new(1, Config.Theme.AccentCyan)
		})
		cardStrokeGrad.Parent = cardStroke

		local topGlowBar = Instance.new("Frame")
		topGlowBar.Size = UDim2.new(1, 0, 0, 4)
		topGlowBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		topGlowBar.BorderSizePixel = 0
		topGlowBar.ZIndex = 14
		topGlowBar.Parent = mainCard

		local topGlowGrad = Instance.new("UIGradient")
		topGlowGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.AccentCyan),
			ColorSequenceKeypoint.new(0.5, Config.Theme.AccentGold),
			ColorSequenceKeypoint.new(1, Config.Theme.AccentPink)
		})
		topGlowGrad.Parent = topGlowBar

		-- Header người chơi + thời gian
		local headerStrip = Instance.new("Frame")
		headerStrip.Size = UDim2.new(1, -32, 0, 50)
		headerStrip.Position = UDim2.new(0, 16, 0, 12)
		headerStrip.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		headerStrip.BackgroundTransparency = 0.1
		headerStrip.BorderSizePixel = 0
		headerStrip.ZIndex = 12
		headerStrip.Parent = mainCard
		Instance.new("UICorner", headerStrip).CornerRadius = UDim.new(0, 14)
		Instance.new("UIStroke", headerStrip).Color = Config.Theme.StrokeSoft

		local hdrGrad = Instance.new("UIGradient")
		hdrGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 30, 58)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 22, 42))
		})
		hdrGrad.Parent = headerStrip

		local lp = Players.LocalPlayer
		local avtUri = resolveAvatarUri(lp and lp.UserId)

		local avtRing = Instance.new("Frame")
		avtRing.Size = UDim2.new(0, 36, 0, 36)
		avtRing.Position = UDim2.new(0, 10, 0.5, -18)
		avtRing.BackgroundColor3 = Config.Theme.TileInner
		avtRing.BorderSizePixel = 0
		avtRing.ZIndex = 13
		avtRing.Parent = headerStrip
		Instance.new("UICorner", avtRing).CornerRadius = UDim.new(1, 0)
		local avtStroke = Instance.new("UIStroke")
		avtStroke.Thickness = 1.6
		avtStroke.Color = Config.Theme.AccentGold
		avtStroke.Parent = avtRing

		if avtUri then
			local avtImg = Instance.new("ImageLabel")
			avtImg.Size = UDim2.new(1, -4, 1, -4)
			avtImg.Position = UDim2.new(0, 2, 0, 2)
			avtImg.BackgroundTransparency = 1
			avtImg.Image = avtUri
			avtImg.ZIndex = 14
			avtImg.Parent = avtRing
			Instance.new("UICorner", avtImg).CornerRadius = UDim.new(1, 0)
		end

		local playerTitleLbl = Instance.new("TextLabel")
		playerTitleLbl.Size = UDim2.new(0, 250, 0, 20)
		playerTitleLbl.Position = UDim2.new(0, 54, 0, 6)
		playerTitleLbl.BackgroundTransparency = 1
		playerTitleLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(playerTitleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		playerTitleLbl.TextSize = 14
		playerTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
		playerTitleLbl.Text = lp and (tostring(lp.DisplayName) .. " (@" .. tostring(lp.Name) .. ")") or "Player"
		playerTitleLbl.ZIndex = 13
		playerTitleLbl.Parent = headerStrip

		local brandSubBadge = Instance.new("TextLabel")
		brandSubBadge.Size = UDim2.new(0, 250, 0, 16)
		brandSubBadge.Position = UDim2.new(0, 54, 0, 27)
		brandSubBadge.BackgroundTransparency = 1
		brandSubBadge.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(brandSubBadge, "RobotoMedium", Enum.Font.SourceSansBold)
		brandSubBadge.TextSize = 11
		brandSubBadge.TextXAlignment = Enum.TextXAlignment.Left
		brandSubBadge.Text = Config.BrandName .. " • Auto Bounty Mode"
		brandSubBadge.ZIndex = 13
		brandSubBadge.Parent = headerStrip

		local timeLbl = Instance.new("TextLabel")
		timeLbl.Size = UDim2.new(1, -320, 1, 0)
		timeLbl.Position = UDim2.new(0, 305, 0, 0)
		timeLbl.BackgroundTransparency = 1
		timeLbl.TextColor3 = Config.Theme.AccentGold
		applySafeFont(timeLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		timeLbl.TextSize = 11
		timeLbl.TextXAlignment = Enum.TextXAlignment.Right
		timeLbl.Text = "Session: 0day, 0hrs, 0min, 1sec. | Total: 0day, 0hrs, 0min, 1sec."
		timeLbl.ZIndex = 13
		timeLbl.Parent = headerStrip

		local function styleGradientTile(frameObj, cTopLeft, cBotRight, borderCol)
			frameObj.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			frameObj.BackgroundTransparency = 0.08
			frameObj.BorderSizePixel = 0
			Instance.new("UICorner", frameObj).CornerRadius = UDim.new(0, 14)

			local g = Instance.new("UIGradient")
			g.Rotation = 135
			g.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, cTopLeft),
				ColorSequenceKeypoint.new(1, cBotRight)
			})
			g.Parent = frameObj

			local s = Instance.new("UIStroke")
			s.Thickness = 1.4
			s.Color = borderCol
			s.Parent = frameObj
		end

		-- ====================================================================
		-- HÀNG 1: TARGET CONTROL + COMBAT CONFIG + SAFE ZONE
		-- ====================================================================
		local targetBox = Instance.new("Frame")
		targetBox.Size = UDim2.new(0.55, -20, 0, 130)
		targetBox.Position = UDim2.new(0, 16, 0, 70)
		targetBox.ZIndex = 12
		targetBox.Parent = mainCard
		styleGradientTile(targetBox, Color3.fromRGB(44, 22, 32), Color3.fromRGB(16, 20, 38), Config.Theme.AccentPink)

		local targetPill = Instance.new("TextLabel")
		targetPill.Size = UDim2.new(0, 152, 0, 22)
		targetPill.Position = UDim2.new(0, 12, 0, 10)
		targetPill.BackgroundColor3 = Color3.fromRGB(54, 24, 38)
		targetPill.TextColor3 = Config.Theme.AccentPink
		applySafeFont(targetPill, "BuilderSans", Enum.Font.SourceSansBold)
		targetPill.TextSize = 11
		targetPill.Text = "🎯 BOUNTY TARGET"
		targetPill.ZIndex = 13
		targetPill.Parent = targetBox
		Instance.new("UICorner", targetPill).CornerRadius = UDim.new(1, 0)
		Instance.new("UIStroke", targetPill).Color = Config.Theme.AccentPink

		local targetMainLbl = Instance.new("TextLabel")
		targetMainLbl.Size = UDim2.new(1, -24, 0, 38)
		targetMainLbl.Position = UDim2.new(0, 12, 0, 38)
		targetMainLbl.BackgroundTransparency = 1
		targetMainLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(targetMainLbl, "BuilderSans", Enum.Font.SourceSansBold)
		targetMainLbl.TextSize = 14
		targetMainLbl.TextWrapped = true
		targetMainLbl.TextXAlignment = Enum.TextXAlignment.Left
		targetMainLbl.TextYAlignment = Enum.TextYAlignment.Top
		targetMainLbl.Text = "Hunting target • Scanning server players..."
		targetMainLbl.ZIndex = 13
		targetMainLbl.Parent = targetBox

		local targetSubLbl = Instance.new("TextLabel")
		targetSubLbl.Size = UDim2.new(1, -24, 0, 18)
		targetSubLbl.Position = UDim2.new(0, 12, 0, 78)
		targetSubLbl.BackgroundTransparency = 1
		targetSubLbl.TextColor3 = Config.Theme.TextSub
		applySafeFont(targetSubLbl, "RobotoMedium", Enum.Font.SourceSans)
		targetSubLbl.TextSize = 11
		targetSubLbl.TextXAlignment = Enum.TextXAlignment.Left
		targetSubLbl.TextTruncate = Enum.TextTruncate.AtEnd
		targetSubLbl.Text = "Aim Prediction: 0.5 • Dodge Skill: ON • Race V4: ON"
		targetSubLbl.ZIndex = 13
		targetSubLbl.Parent = targetBox

		local progTrack = Instance.new("Frame")
		progTrack.Size = UDim2.new(1, -24, 0, 8)
		progTrack.Position = UDim2.new(0, 12, 1, -18)
		progTrack.BackgroundColor3 = Color3.fromRGB(24, 30, 52)
		progTrack.BorderSizePixel = 0
		progTrack.ZIndex = 13
		progTrack.Parent = targetBox
		Instance.new("UICorner", progTrack).CornerRadius = UDim.new(1, 0)

		local progFill = Instance.new("Frame")
		progFill.Size = UDim2.new(0.75, 0, 1, 0)
		progFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		progFill.BorderSizePixel = 0
		progFill.ZIndex = 14
		progFill.Parent = progTrack
		Instance.new("UICorner", progFill).CornerRadius = UDim.new(1, 0)

		local progGrad = Instance.new("UIGradient")
		progGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.AccentPink),
			ColorSequenceKeypoint.new(1, Config.Theme.AccentGold)
		})
		progGrad.Parent = progFill

		-- SAFE ZONE & SURVIVAL
		local safeBox = Instance.new("Frame")
		safeBox.Size = UDim2.new(0.45, -20, 0, 61)
		safeBox.Position = UDim2.new(0.55, 4, 0, 70)
		safeBox.ZIndex = 12
		safeBox.Parent = mainCard
		styleGradientTile(safeBox, Color3.fromRGB(16, 33, 52), Color3.fromRGB(15, 20, 38), Config.Theme.AccentCyan)

		local safeTitle = Instance.new("TextLabel")
		safeTitle.Size = UDim2.new(1, -20, 0, 18)
		safeTitle.Position = UDim2.new(0, 12, 0, 8)
		safeTitle.BackgroundTransparency = 1
		safeTitle.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(safeTitle, "BuilderSans", Enum.Font.SourceSansBold)
		safeTitle.TextSize = 11
		safeTitle.TextXAlignment = Enum.TextXAlignment.Left
		safeTitle.Text = "🛡️ SAFE ZONE & SURVIVAL"
		safeTitle.ZIndex = 13
		safeTitle.Parent = safeBox

		local safeBody = Instance.new("TextLabel")
		safeBody.Size = UDim2.new(1, -20, 0, 22)
		safeBody.Position = UDim2.new(0, 12, 0, 30)
		safeBody.BackgroundTransparency = 1
		safeBody.TextColor3 = Config.Theme.TextMain
		applySafeFont(safeBody, "RobotoMedium", Enum.Font.SourceSansBold)
		safeBody.TextSize = 12
		safeBody.TextXAlignment = Enum.TextXAlignment.Left
		safeBody.TextTruncate = Enum.TextTruncate.AtEnd
		safeBody.Text = "SafeZone: ON (Low 4500 / Max 8000)"
		safeBody.ZIndex = 13
		safeBody.Parent = safeBox

		-- BOUNTY ENGINE
		local engBox = Instance.new("Frame")
		engBox.Size = UDim2.new(0.45, -20, 0, 61)
		engBox.Position = UDim2.new(0.55, 4, 0, 139)
		engBox.ZIndex = 12
		engBox.Parent = mainCard
		styleGradientTile(engBox, Color3.fromRGB(16, 38, 34), Color3.fromRGB(15, 20, 38), Config.Theme.AccentMint)

		local engTitle = Instance.new("TextLabel")
		engTitle.Size = UDim2.new(1, -20, 0, 18)
		engTitle.Position = UDim2.new(0, 12, 0, 8)
		engTitle.BackgroundTransparency = 1
		engTitle.TextColor3 = Config.Theme.AccentMint
		applySafeFont(engTitle, "BuilderSans", Enum.Font.SourceSansBold)
		engTitle.TextSize = 11
		engTitle.TextXAlignment = Enum.TextXAlignment.Left
		engTitle.Text = "⚙️ COMBAT ENGINE"
		engTitle.ZIndex = 13
		engTitle.Parent = engBox

		local engBody = Instance.new("TextLabel")
		engBody.Size = UDim2.new(1, -20, 0, 22)
		engBody.Position = UDim2.new(0, 12, 0, 30)
		engBody.BackgroundTransparency = 1
		engBody.TextColor3 = Config.Theme.TextMain
		applySafeFont(engBody, "RobotoMedium", Enum.Font.SourceSansBold)
		engBody.TextSize = 12
		engBody.TextXAlignment = Enum.TextXAlignment.Left
		engBody.Text = "Team: Pirate • Random Skill • Map Cleaned"
		engBody.ZIndex = 13
		engBody.Parent = engBox

		-- ====================================================================
		-- HÀNG 2: 3 THẺ CHỈ SỐ LỚN (BOUNTY / HONOR • BELI • FRAGMENTS)
		-- ====================================================================
		local function createStatCard(index, iconAndTitle, subTag, cStart, cEnd, accentColor)
			local wFrac = 1 / 3
			local leftOffset = (index == 1 and 16) or (index == 2 and 11) or 6
			local tile = Instance.new("Frame")
			tile.Size = UDim2.new(wFrac, -14, 0, 94)
			tile.Position = UDim2.new(wFrac * (index - 1), leftOffset, 0, 208)
			tile.ZIndex = 12
			tile.Parent = mainCard
			styleGradientTile(tile, cStart, cEnd, accentColor)

			local topLbl = Instance.new("TextLabel")
			topLbl.Size = UDim2.new(1, -20, 0, 18)
			topLbl.Position = UDim2.new(0, 12, 0, 10)
			topLbl.BackgroundTransparency = 1
			topLbl.TextColor3 = accentColor
			applySafeFont(topLbl, "BuilderSans", Enum.Font.SourceSansBold)
			topLbl.TextSize = 11
			topLbl.TextXAlignment = Enum.TextXAlignment.Left
			topLbl.Text = iconAndTitle
			topLbl.ZIndex = 13
			topLbl.Parent = tile

			local bigVal = Instance.new("TextLabel")
			bigVal.Size = UDim2.new(1, -20, 0, 32)
			bigVal.Position = UDim2.new(0, 12, 0, 33)
			bigVal.BackgroundTransparency = 1
			bigVal.TextColor3 = Config.Theme.TextMain
			applySafeFont(bigVal, "BuilderSans", Enum.Font.SourceSansBold)
			bigVal.TextSize = 23
			bigVal.TextXAlignment = Enum.TextXAlignment.Left
			bigVal.Text = "0"
			bigVal.ZIndex = 13
			bigVal.Parent = tile

			local botLbl = Instance.new("TextLabel")
			botLbl.Size = UDim2.new(1, -20, 0, 16)
			botLbl.Position = UDim2.new(0, 12, 1, -22)
			botLbl.BackgroundTransparency = 1
			botLbl.TextColor3 = Config.Theme.TextSub
			applySafeFont(botLbl, "RobotoMedium", Enum.Font.SourceSans)
			botLbl.TextSize = 10
			botLbl.TextXAlignment = Enum.TextXAlignment.Left
			botLbl.Text = subTag
			botLbl.ZIndex = 13
			botLbl.Parent = tile

			return bigVal
		end

		local bountyBigVal = createStatCard(
			1, "🏆 BOUNTY / HONOR", "Session Gain: +0",
			Color3.fromRGB(44, 33, 16), Color3.fromRGB(14, 19, 36), Config.Theme.AccentGold
		)
		local beliBigVal = createStatCard(
			2, "💰 BELI WEALTH", "In-Game Currency Balance",
			Color3.fromRGB(16, 40, 34), Color3.fromRGB(14, 19, 36), Config.Theme.AccentMint
		)
		local fragBigVal = createStatCard(
			3, "💎 FRAGMENTS", "Raid & Awakening Points",
			Color3.fromRGB(34, 20, 52), Color3.fromRGB(14, 19, 36), Config.Theme.AccentPurple
		)

		-- ====================================================================
		-- HÀNG 3: COMBAT ARSENAL (4 Ô VÕ • KIẾM • SÚNG • TRÁI)
		-- ====================================================================
		local arsenalBox = Instance.new("Frame")
		arsenalBox.Size = UDim2.new(1, -32, 0, 92)
		arsenalBox.Position = UDim2.new(0, 16, 0, 310)
		arsenalBox.ZIndex = 12
		arsenalBox.Parent = mainCard
		styleGradientTile(arsenalBox, Color3.fromRGB(16, 24, 46), Color3.fromRGB(14, 18, 34), Config.Theme.StrokeSoft)

		local arsenalHdr = Instance.new("TextLabel")
		arsenalHdr.Size = UDim2.new(1, -24, 0, 18)
		arsenalHdr.Position = UDim2.new(0, 12, 0, 8)
		arsenalHdr.BackgroundTransparency = 1
		arsenalHdr.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(arsenalHdr, "BuilderSans", Enum.Font.SourceSansBold)
		arsenalHdr.TextSize = 11
		arsenalHdr.TextXAlignment = Enum.TextXAlignment.Left
		arsenalHdr.Text = "⚔️ COMBAT ARSENAL"
		arsenalHdr.ZIndex = 13
		arsenalHdr.Parent = arsenalBox

		local function createArsenalSlot(slotIdx, slotLabel, bgTop, badgeColor)
			local frac = 0.25
			local xOff = (slotIdx == 1 and 12) or (slotIdx == 2 and 9) or (slotIdx == 3 and 6) or 3
			local chip = Instance.new("Frame")
			chip.Size = UDim2.new(frac, -10, 0, 52)
			chip.Position = UDim2.new(frac * (slotIdx - 1), xOff, 0, 30)
			chip.ZIndex = 13
			chip.Parent = arsenalBox
			styleGradientTile(chip, bgTop, Color3.fromRGB(15, 20, 38), badgeColor)

			local catLbl = Instance.new("TextLabel")
			catLbl.Size = UDim2.new(1, -14, 0, 15)
			catLbl.Position = UDim2.new(0, 8, 0, 6)
			catLbl.BackgroundTransparency = 1
			catLbl.TextColor3 = badgeColor
			applySafeFont(catLbl, "BuilderSans", Enum.Font.SourceSansBold)
			catLbl.TextSize = 10
			catLbl.TextXAlignment = Enum.TextXAlignment.Left
			catLbl.Text = slotLabel
			catLbl.ZIndex = 14
			catLbl.Parent = chip

			local itemLbl = Instance.new("TextLabel")
			itemLbl.Size = UDim2.new(1, -14, 0, 22)
			itemLbl.Position = UDim2.new(0, 8, 0, 23)
			itemLbl.BackgroundTransparency = 1
			itemLbl.TextColor3 = Config.Theme.TextMain
			applySafeFont(itemLbl, "RobotoMedium", Enum.Font.SourceSansBold)
			itemLbl.TextSize = 12
			itemLbl.TextXAlignment = Enum.TextXAlignment.Left
			itemLbl.TextTruncate = Enum.TextTruncate.AtEnd
			itemLbl.Text = "None (0)"
			itemLbl.ZIndex = 14
			itemLbl.Parent = chip

			return itemLbl
		end

		local meleeSlotLbl = createArsenalSlot(1, "🥊 MELEE (VÕ)", Color3.fromRGB(44, 34, 16), Config.Theme.AccentGold)
		local swordSlotLbl = createArsenalSlot(2, "🗡️ SWORD (KIẾM)", Color3.fromRGB(16, 36, 54), Config.Theme.AccentCyan)
		local gunSlotLbl   = createArsenalSlot(3, "🔫 GUN (SÚNG)", Color3.fromRGB(16, 40, 32), Config.Theme.AccentMint)
		local fruitSlotLbl = createArsenalSlot(4, "🍎 FRUIT (TRÁI)", Color3.fromRGB(44, 20, 38), Config.Theme.AccentPink)

		-- Bấm bất kỳ chỗ nào trên Dynamic Island để đóng/mở bảng
		local function setDashboardOpen(openState)
			isExpanded = openState
			local targetW = openState and pillExpandedW or pillCollapsedW
			copyLogBtn.Visible = openState
			outerDim.Visible = openState
			mainCard.Visible = openState
			setScreenBlur(openState, Config.BlurSize)

			TweenService:Create(islandBar, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
				Size = UDim2.new(0, targetW, 0, pillH),
				Position = UDim2.new(0.5, -math.floor(targetW / 2), 0, 10)
			}):Play()
		end

		islandTapBtn.MouseButton1Click:Connect(function()
			setDashboardOpen(not isExpanded)
		end)

		copyLogBtn.MouseButton1Click:Connect(function()
			local logText = table.concat({
				Config.BrandName .. " • Auto Bounty Telemetry",
				"Player: " .. playerTitleLbl.Text,
				"Bounty: " .. bountyBigVal.Text .. " | Beli: " .. beliBigVal.Text .. " | Fragments: " .. fragBigVal.Text,
				"Target Status: " .. targetMainLbl.Text,
				"Melee: " .. meleeSlotLbl.Text .. " | Sword: " .. swordSlotLbl.Text .. " | Gun: " .. gunSlotLbl.Text .. " | Fruit: " .. fruitSlotLbl.Text
			}, "\n")
			if type(setclipboard) == "function" then
				pcall(setclipboard, logText)
				copyLogBtn.Text = "COPIED!"
				task.wait(1)
				copyLogBtn.Text = "COPY LOG"
			end
		end)

		local sessionStart = os.time()
		task.spawn(function()
			while gui and gui.Parent do
				local p = Players.LocalPlayer
				if p then
					playerTitleLbl.Text = tostring(p.DisplayName) .. " (@" .. tostring(p.Name) .. ")"
					local bVal = getBountyValue(p)

					local df = p:FindFirstChild("Data")
					local ls = p:FindFirstChild("leaderstats")
					local beli = (df and df:FindFirstChild("Beli") and df.Beli.Value) or (ls and ls:FindFirstChild("Beli") and ls.Beli.Value) or 0
					local frag = (df and df:FindFirstChild("Fragments") and df.Fragments.Value) or (ls and ls:FindFirstChild("Fragments") and ls.Fragments.Value) or 0

					bountyBigVal.Text = formatNumber(bVal)
					beliBigVal.Text = "$ " .. formatNumber(beli)
					fragBigVal.Text = formatNumber(frag)

					local elapsed = os.time() - sessionStart
					local tStr = formatDurationHms(elapsed)
					timeLbl.Text = "Session: " .. tStr .. " | Total: " .. tStr

					local _, tInfo = detectNearestTarget()
					targetMainLbl.Text = tInfo

					local stTbl = type(_ENV.Setting) == "table" and _ENV.Setting or {}
					local teamStr = tostring(stTbl["Team"] or "Pirate")
					local szTbl = type(stTbl["SafeZone"]) == "table" and stTbl["SafeZone"] or {}
					safeBody.Text = string.format("SafeZone: %s (Low %s / Max %s)",
						szTbl["Enable"] and "ON" or "OFF",
						tostring(szTbl["LowHealth"] or 4500),
						tostring(szTbl["MaxHealth"] or 8000))
					engBody.Text = "Team: " .. teamStr .. " • Dodge: " .. (stTbl["Dodge Skill Player"] and "ON" or "OFF") .. " • Map Cleaned"

					local slots = detectCombatGear()
					meleeSlotLbl.Text = slots.melee.name .. " (" .. tostring(slots.melee.mas) .. ")"
					swordSlotLbl.Text = slots.sword.name .. " (" .. tostring(slots.sword.mas) .. ")"
					gunSlotLbl   = slots.gun.name .. " (" .. tostring(slots.gun.mas) .. ")"
					fruitSlotLbl.Text = slots.fruit.name .. " (" .. tostring(slots.fruit.mas) .. ")"

					islTitleLbl.Text = Config.BrandName .. " • Bounty " .. formatNumber(bVal)
				end
				task.wait(1)
			end
		end)
	end

	-- ========================================================================
	-- 3. XÁC THỰC KEY FIREBASE + AUTO TELEPORT + CHẠY AUTO BOUNTY
	-- ========================================================================
	local function sendFirebaseJson(method, path, bodyTable)
		local reqFn = getHttpRequestFn()
		if type(reqFn) ~= "function" then return false, "Executor does not support HTTP requests." end
		local okSend, resp = pcall(function()
			return reqFn({
				Url = Config.FirebaseBaseUrl .. path,
				Method = method,
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode(bodyTable)
			})
		end)
		if okSend and type(resp) == "table" and (resp.StatusCode == 200 or resp.StatusCode == 204) then
			return true, resp.Body
		end
		return false, tostring(resp and resp.StatusCode or resp)
	end

	local function parseIsoToTimestamp(isoStr)
		if type(isoStr) ~= "string" or isoStr == "" then return nil end
		local y, m, d, hh, mm, ss = isoStr:match("^(%d+)%-(%d+)%-(%d+)T(%d+):(%d+):(%d+)")
		if not y then return nil end
		local ok, utcTs = pcall(function()
			return os.time({
				year = tonumber(y), month = tonumber(m), day = tonumber(d),
				hour = tonumber(hh), min = tonumber(mm), sec = tonumber(ss)
			})
		end)
		if not ok or not utcTs then return nil end
		if string.find(isoStr, "Z", 1, true) then
			local now = os.time()
			local tzOffset = os.difftime(now, os.time(os.date("!*t", now)))
			return utcTs + tzOffset
		end
		return utcTs
	end

	local function verifyKeyFromFirebase(inputKey, isInitialAuth)
		local cleaned = string.upper(trimKey(inputKey))
		if cleaned == "" then return false, "Please enter a license key." end

		local okHttp, rawJson = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/keys.json")
		if not okHttp then return false, "Cannot connect to Firebase server." end
		if trimKey(rawJson) == "null" then return false, "Key not found or removed." end

		local okDec, keysTable = pcall(function() return HttpService:JSONDecode(rawJson) end)
		if not okDec or type(keysTable) ~= "table" then return false, "Invalid database response." end

		local matchedId, matchedData = nil, nil
		for firebaseId, item in pairs(keysTable) do
			if type(item) == "table" and string.upper(trimKey(item.license_key)) == cleaned then
				matchedId = firebaseId
				matchedData = item
				break
			end
		end
		if not matchedData then return false, "Key does not exist or has been deleted." end
		if tostring(matchedData.status or ""):lower() == "banned" then return false, "This key has been BANNED." end
		if matchedData.expires_at ~= nil and tostring(matchedData.expires_at) ~= "" then
			local expTs = parseIsoToTimestamp(tostring(matchedData.expires_at))
			if expTs and os.time() >= expTs then return false, "This key has expired." end
		end
		if isInitialAuth and Config.MarkAsUsedOnSuccess and matchedId and tostring(matchedData.status or ""):lower() == "unused" then
			task.spawn(function()
				sendFirebaseJson("PATCH", "/keys/" .. matchedId .. ".json", { status = "used" })
			end)
		end
		return true, "Key verified!"
	end

	local function setupTeleportBounty()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or _ENV.DuyAhBountyQueued or type(qtp) ~= "function" then return end
		if Config.LoaderUrl == "" then return end

		local kVal = string.upper(trimKey(_ENV.ActiveVerifiedKey or getEffectiveKey() or ""))
		local keyPrefix = kVal ~= "" and ('getgenv().Key = ' .. string.format("%q", kVal) .. '\ngetgenv().AutoLaunchWithKey = true\n') or "getgenv().AutoLaunchWithKey = true\n"
		_ENV.DuyAhBountyQueued = true

		pcall(qtp, ([[
			repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
			task.wait(1)
			%sloadstring(game:HttpGet("%s", true))()
		]]):format(keyPrefix, Config.LoaderUrl))
	end

	local function launchBountySequence(uiParent)
		if _ENV.DuyAhBountyRunning then return end
		_ENV.DuyAhBountyRunning = true

		task.spawn(function()
			waitForGameAndPlayerGui(25)
			local loader20s = show20SecondBountyLoader(uiParent)

			loader20s.Run(function()
				local okGet, source = safeHttpGetNoCache(Config.TargetBountyUrl)
				if okGet then
					local fn, synErr = loadstring(source)
					if type(fn) == "function" then
						setupTeleportBounty()
						task.spawn(function()
							local okRun, runErr = pcall(fn)
							if not okRun then
								warn("[" .. Config.BrandName .. "] Bounty runtime:", runErr)
							end
						end)
						startBananaTextCleaner()
					else
						warn("[" .. Config.BrandName .. "] Bounty syntax error:", synErr)
					end
				else
					warn("[" .. Config.BrandName .. "] Bounty fetch error:", source)
				end
			end)

			if Config.AutoOptimizeMap then
				optimizeWorldAndMap()
			end
			startBananaTextCleaner()
			createCenterBountyDashboard(uiParent)
		end)
	end

	local function openKeyModal(uiParent, initialMsg, prefillKey)
		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhBountyKeyGui")
			if old then old:Destroy() end
		end
		setScreenBlur(true, 16)

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhBountyKeyGui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 999999
		gui.Parent = uiParent

		local card = Instance.new("Frame")
		card.Size = UDim2.new(0, 368, 0, 224)
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.Position = UDim2.new(0.5, 0, 0.5, 0)
		card.BackgroundColor3 = Config.Theme.CardBg
		card.BorderSizePixel = 0
		card.Active = true
		card.Draggable = true
		card.Parent = gui
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.6
		st.Color = Config.Theme.AccentCyan
		st.Parent = card

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -28, 0, 24)
		title.Position = UDim2.new(0, 14, 0, 14)
		title.BackgroundTransparency = 1
		title.TextColor3 = Config.Theme.TextMain
		applySafeFont(title, "BuilderSans", Enum.Font.SourceSansBold)
		title.TextSize = 16
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Text = Config.BrandName .. " • Bounty Key"
		title.Parent = card

		local statusLbl = Instance.new("TextLabel")
		statusLbl.Size = UDim2.new(1, -28, 0, 22)
		statusLbl.Position = UDim2.new(0, 14, 0, 44)
		statusLbl.BackgroundTransparency = 1
		statusLbl.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(statusLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		statusLbl.TextSize = 12
		statusLbl.TextXAlignment = Enum.TextXAlignment.Left
		statusLbl.Text = initialMsg or "Enter your key to start Auto Bounty."
		statusLbl.Parent = card

		local box = Instance.new("TextBox")
		box.Size = UDim2.new(1, -28, 0, 42)
		box.Position = UDim2.new(0, 14, 0, 76)
		box.BackgroundColor3 = Config.Theme.InputBg
		box.TextColor3 = Config.Theme.TextMain
		box.PlaceholderColor3 = Config.Theme.TextSub
		box.PlaceholderText = "DUYAH-VNX-XXXXX"
		box.Text = prefillKey or ""
		box.ClearTextOnFocus = false
		applySafeFont(box, "RobotoMedium", Enum.Font.SourceSansBold)
		box.TextSize = 13
		box.Parent = card
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.45, -18, 0, 40)
		getKeyBtn.Position = UDim2.new(0, 14, 0, 134)
		getKeyBtn.BackgroundColor3 = Config.Theme.TileBg
		getKeyBtn.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "GET KEY"
		getKeyBtn.Parent = card
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local launchBtn = Instance.new("TextButton")
		launchBtn.Size = UDim2.new(0.55, -14, 0, 40)
		launchBtn.Position = UDim2.new(0.45, 4, 0, 134)
		launchBtn.BackgroundColor3 = Config.Theme.BtnPrimary
		launchBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(launchBtn, "BuilderSans", Enum.Font.SourceSansBold)
		launchBtn.TextSize = 13
		launchBtn.Text = "START BOUNTY"
		launchBtn.Parent = card
		Instance.new("UICorner", launchBtn).CornerRadius = UDim.new(0, 10)

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				statusLbl.Text = "Copied Get-Key link!"
			end
		end)

		local function verifyAndGo(rawK)
			launchBtn.Text = "CHECKING..."
			local okV, msg = verifyKeyFromFirebase(rawK, true)
			if not okV then
				clearSavedKey()
				statusLbl.Text = msg
				launchBtn.Text = "START BOUNTY"
				return
			end
			local cleanK = string.upper(trimKey(rawK))
			_ENV.ActiveVerifiedKey = cleanK
			saveKeyToDevice(cleanK)
			if gui and gui.Parent then gui:Destroy() end
			launchBountySequence(uiParent)
		end

		launchBtn.MouseButton1Click:Connect(function()
			verifyAndGo(box.Text)
		end)

		if shouldAutoLaunch() and trimKey(prefillKey) ~= "" then
			task.spawn(function()
				verifyAndGo(prefillKey)
			end)
		end
	end

	task.spawn(function()
		waitForGameAndPlayerGui(25)
		local uiParent = getPrimaryUiParent()
		if not uiParent then return end
		local startKey = getEffectiveKey()
		openKeyModal(uiParent, startKey ~= "" and "Auto-checking saved key..." or "Paste key to run Auto Bounty.", startKey)
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Bounty boot error:", bootErr)
end
