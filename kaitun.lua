-- ============================================================================
-- DUYAH VNX • KAITUN LOADER (HIDE KS LOGO + REBRAND TEXT + 20S + MAP + KEY)
-- ============================================================================
local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "KAITUN ULTRA • NEON GLASS SYSTEM",

		PresetKey = "",
		AutoLaunchWithKey = true,
		AllowAnyKey = false,

		CustomLoadDuration = 20,
		AutoOptimizeMap = true,
		StartExpanded = false,
		EnableBackdropBlur = false,
		BlurSize = 14,

		Theme = {
			Backdrop = Color3.fromRGB(4, 6, 14),
			IslandBg = Color3.fromRGB(6, 8, 16),
			CardBg = Color3.fromRGB(10, 13, 26),
			TileBg = Color3.fromRGB(16, 21, 40),
			TileInner = Color3.fromRGB(22, 29, 54),
			InputBg = Color3.fromRGB(13, 18, 34),
			StrokeSoft = Color3.fromRGB(54, 70, 112),

			AccentCyan = Color3.fromRGB(34, 211, 238),
			AccentBlue = Color3.fromRGB(96, 165, 250),
			AccentGold = Color3.fromRGB(251, 191, 36),
			AccentMint = Color3.fromRGB(52, 211, 153),
			AccentPurple = Color3.fromRGB(192, 132, 252),
			AccentPink = Color3.fromRGB(244, 114, 182),
			ErrorRed = Color3.fromRGB(248, 113, 113),

			TextMain = Color3.fromRGB(248, 250, 252),
			TextSub = Color3.fromRGB(148, 163, 184),
			BtnPrimary = Color3.fromRGB(14, 165, 233)
		},

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetHubUrl = "https://raw.githubusercontent.com/ninhcac/luaskid/refs/heads/main/skidkaitun.lua",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/kaitun.lua",

		SaveFileName = "duyah_firebase_key.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		MarkAsUsedOnSuccess = true
	}

	local HubConfig = {
		Team = "Pirates",
		FastTween = true,
		AutoHop = false,
		HopWhenIdle = false,
		FpsBoost = true,
		FpsCap = 60,
		RemoveSFX = true,
		BlockAcc = false,
		BlackScreen = false,
		["Buy Haki"] = {
			Skyjump = true,
			Buso = true,
			Soru = true,
			Observation = true
		},
		CursedDualKatana = true,
		SoulGuitar = true,
		FarmBoneForx2EXP = false,
		["Auto Hop API"] = {
			RipIndra = true,
			DoughKing = true,
			FullMoon = true
		},
		WebhookEnabled = false,
		WebhookUrl = "",
		WebhookIntervalMinutes = 5
	}

	local function trimKey(val)
		return tostring(val or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function setStatusText(lbl, msg, isErr)
		if not lbl then return end
		lbl.Text = tostring(msg or "")
		lbl.TextColor3 = isErr and Config.Theme.ErrorRed or Config.Theme.AccentMint
	end

	local function getPresetKey()
		local gKey = trimKey(_ENV.Key or (_G and _G.Key))
		if gKey ~= "" then return gKey end
		local cKey = trimKey(Config.PresetKey)
		if cKey ~= "" then return cKey end
		return nil
	end

	local function shouldAutoLaunch()
		if _ENV.AutoLaunchWithKey ~= nil then return not not _ENV.AutoLaunchWithKey end
		if _G and _G.AutoLaunchWithKey ~= nil then return not not _G.AutoLaunchWithKey end
		return not not Config.AutoLaunchWithKey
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
		local list = {}
		local seen = {}
		local function addContainer(c)
			if c and not seen[c] then
				seen[c] = true
				table.insert(list, c)
			end
		end
		if type(gethui) == "function" then
			local ok, hui = pcall(gethui)
			if ok and hui then addContainer(hui) end
		end
		pcall(function()
			local _ = CoreGui.Name
			addContainer(CoreGui)
		end)
		local lp = Players.LocalPlayer
		if lp then
			local pg = lp:FindFirstChildOfClass("PlayerGui")
			if pg then addContainer(pg) end
		end
		return list
	end

	local function waitForGameAndPlayerGui(timeoutSec)
		local deadline = os.clock() + (timeoutSec or 25)
		if not game:IsLoaded() then
			pcall(function() game.Loaded:Wait() end)
		end
		while os.clock() < deadline do
			local lp = Players.LocalPlayer
			if lp and lp:FindFirstChild("PlayerGui") then
				return lp, lp.PlayerGui
			end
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
			local blur = Lighting:FindFirstChild("DuyAhKaitunBlur")
			if enabled and Config.EnableBackdropBlur then
				if not blur then
					blur = Instance.new("BlurEffect")
					blur.Name = "DuyAhKaitunBlur"
					blur.Size = 0
					blur.Parent = Lighting
				end
				TweenService:Create(blur, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = sizeVal or Config.BlurSize
				}):Play()
			elseif blur then
				local tw = TweenService:Create(blur, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = 0 })
				tw:Play()
				tw.Completed:Connect(function()
					if blur and blur.Parent and blur.Size <= 0.1 then blur:Destroy() end
				end)
			end
		end)
	end

	local function optimizeWorldAndMap()
		if _ENV.DuyAhMapOptimized then return end
		_ENV.DuyAhMapOptimized = true

		task.spawn(function()
			pcall(function()
				if type(settings) == "function" then
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
				end
			end)

			pcall(function()
				Lighting.GlobalShadows = false
				Lighting.FogEnd = 9e9
				Lighting.Brightness = 1
				for _, eff in ipairs(Lighting:GetChildren()) do
					if eff:IsA("PostEffect") and eff.Name ~= "DuyAhKaitunBlur" then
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
						obj.Reflectance = 0
						local lowName = string.lower(obj.Name)
						local isFloor = lowName:find("ground") or lowName:find("floor") or lowName:find("island") or lowName:find("base") or lowName:find("sand") or lowName:find("grass") or lowName:find("road") or lowName:find("bridge") or lowName:find("dock")
						local isDecoration = lowName:find("tree") or lowName:find("leaf") or lowName:find("leaves") or lowName:find("bush") or lowName:find("rock") or lowName:find("cloud") or lowName:find("flower") or lowName:find("decor") or lowName:find("foliage")
						if isDecoration and not isFloor then
							obj.Transparency = 1
							obj.CanCollide = false
						elseif isFloor then
							obj.Transparency = 0.35
						end
					end
				elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance") then
					local isEntity = obj:FindFirstAncestorOfClass("Model")
						and (obj:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid") ~= nil)
					if not isEntity then
						obj:Destroy()
					end
				elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
					obj.Enabled = false
				end

				count = count + 1
				if count % 350 == 0 then
					task.wait()
				end
			end
		end)
	end

	local function resolveAvatarUri()
		local lp = Players.LocalPlayer
		if lp and lp.UserId and lp.UserId > 0 then
			local okT, thumb = pcall(function()
				return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
			end)
			if okT and type(thumb) == "string" and #thumb > 0 then return thumb end
			return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(lp.UserId) .. "&w=150&h=150"
		end
		return nil
	end

	-- ========================================================================
	-- ĐỔI CHỮ "KSHUB" -> "DUYAH VNX" + XÓA SẠCH 3 LOGO TRÒN CỦA KS HUB
	-- ========================================================================
	local function replaceBrandText(txt)
		local s = tostring(txt or "")
		if s == "" then return s end
		return (s:gsub("[Kk][Ss]%s*[Hh][Uu][Bb]", Config.BrandName))
	end

	local function isHubLogoImage(obj)
		if not (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then return false end
		local sg = obj:FindFirstAncestorOfClass("ScreenGui")
		if not sg or sg.Name == "DuyAhKaitun20sLoader" or sg.Name == "DuyAhKaitunKeyGui" then
			return false
		end

		local img = tostring(obj.Image or "")
		if img == "" then return false end
		-- Giữ lại avatar nhân vật người chơi
		if img:find("AvatarHeadShot") or img:find("AvatarHeadshot") or img:find("rbxthumb://") then
			return false
		end

		-- Chỉ nhắm vào 3 logo tròn kích thước ~18px - 52px (bỏ qua mũi tên nhỏ < 16px)
		local sz = obj.AbsoluteSize
		if sz.X >= 17 and sz.X <= 54 and math.abs(sz.X - sz.Y) <= 4 then
			return true
		end
		return false
	end

	local function hideHubLogoAndRing(obj)
		obj.Visible = false
		obj.ImageTransparency = 1
		local parent = obj.Parent
		-- Nếu khung cha là vòng tròn tím bọc quanh logo, ẩn luôn khung đó cho đồng màu menu
		if parent and parent:IsA("GuiObject") and not parent:IsA("ScreenGui") then
			local psz = parent.AbsoluteSize
			if psz.X > 0 and psz.X <= 58 and math.abs(psz.X - psz.Y) <= 4 then
				if parent:FindFirstChildOfClass("UICorner") or parent:FindFirstChildOfClass("UIStroke") then
					parent.Visible = false
				end
			end
		end
	end

	local function applyTextRebrandToObject(obj, hookedTexts)
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			local cur = tostring(obj.Text or "")
			local fixed = replaceBrandText(cur)
			if fixed ~= cur then
				obj.Text = fixed
			end
			if not hookedTexts[obj] then
				hookedTexts[obj] = true
				obj:GetPropertyChangedSignal("Text"):Connect(function()
					local nowTxt = tostring(obj.Text or "")
					local nextTxt = replaceBrandText(nowTxt)
					if nextTxt ~= nowTxt then
						obj.Text = nextTxt
					end
				end)
			end
		elseif isHubLogoImage(obj) then
			hideHubLogoAndRing(obj)
		end
	end

	local function startDuyAhTextOnlyHook()
		if _ENV.DuyAhTextHookRunning then return end
		_ENV.DuyAhTextHookRunning = true

		task.spawn(function()
			local hookedTexts = setmetatable({}, { __mode = "k" })
			local connectedRoots = setmetatable({}, { __mode = "k" })

			local deadline = os.clock() + 180
			while os.clock() < deadline do
				for _, root in ipairs(getExecutorContainers()) do
					if not connectedRoots[root] then
						connectedRoots[root] = true
						root.DescendantAdded:Connect(function(desc)
							task.defer(function()
								pcall(applyTextRebrandToObject, desc, hookedTexts)
							end)
						end)
					end
					for _, desc in ipairs(root:GetDescendants()) do
						pcall(applyTextRebrandToObject, desc, hookedTexts)
					end
				end
				task.wait(0.4)
			end
		end)
	end

	local function show20SecondMaskedLoader(uiParent)
		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhKaitun20sLoader")
			if old then old:Destroy() end
		end

		setScreenBlur(true, 18)

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhKaitun20sLoader"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.DisplayOrder = 1000000
		gui.Parent = uiParent

		local fullCurtain = Instance.new("Frame")
		fullCurtain.Size = UDim2.new(1, 0, 1, 0)
		fullCurtain.BackgroundColor3 = Color3.fromRGB(5, 8, 17)
		fullCurtain.BackgroundTransparency = 0.12
		fullCurtain.BorderSizePixel = 0
		fullCurtain.Parent = gui

		local cardW = 420
		local cardH = 180
		local card = Instance.new("Frame")
		card.Size = UDim2.new(0, cardW, 0, cardH)
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.Position = UDim2.new(0.5, 0, 0.5, 0)
		card.BackgroundColor3 = Config.Theme.CardBg
		card.BorderSizePixel = 0
		card.Parent = fullCurtain
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.6
		st.Color = Config.Theme.AccentCyan
		st.Parent = card

		local avtUri = resolveAvatarUri()
		if avtUri then
			local img = Instance.new("ImageLabel")
			img.Size = UDim2.new(0, 44, 0, 44)
			img.Position = UDim2.new(0, 18, 0, 18)
			img.BackgroundTransparency = 1
			img.Image = avtUri
			img.Parent = card
			Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
		end

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -84, 0, 24)
		titleLbl.Position = UDim2.new(0, 72, 0, 18)
		titleLbl.BackgroundTransparency = 1
		titleLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(titleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		titleLbl.TextSize = 17
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = Config.BrandName .. " • Loading Kaitun"
		titleLbl.Parent = card

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(1, -84, 0, 18)
		subLbl.Position = UDim2.new(0, 72, 0, 42)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(subLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		subLbl.TextSize = 12
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.Text = "Starting Kaitun & applying DuyAh VNX..."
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
		fill.BackgroundColor3 = Config.Theme.AccentCyan
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local pctLbl = Instance.new("TextLabel")
		pctLbl.Size = UDim2.new(1, -36, 0, 22)
		pctLbl.Position = UDim2.new(0, 18, 0, 114)
		pctLbl.BackgroundTransparency = 1
		pctLbl.TextColor3 = Config.Theme.AccentGold
		applySafeFont(pctLbl, "BuilderSans", Enum.Font.SourceSansBold)
		pctLbl.TextSize = 13
		pctLbl.TextXAlignment = Enum.TextXAlignment.Right
		pctLbl.Text = "0%"
		pctLbl.Parent = card

		local function run20sProgress(onStartCallback)
			local totalSec = math.max(1, tonumber(Config.CustomLoadDuration) or 20)
			local startClock = os.clock()
			local fired = false

			while true do
				local elapsed = os.clock() - startClock
				local ratio = math.clamp(elapsed / totalSec, 0, 1)
				local rem = math.max(0, math.ceil(totalSec - elapsed))
				fill.Size = UDim2.new(ratio, 0, 1, 0)
				pctLbl.Text = tostring(math.floor(ratio * 100)) .. "% (" .. tostring(rem) .. "s)"

				if not fired and ratio >= 0.15 and type(onStartCallback) == "function" then
					fired = true
					task.spawn(onStartCallback)
				end

				if ratio >= 1 then break end
				task.wait(0.05)
			end

			setScreenBlur(false)
			if gui and gui.Parent then gui:Destroy() end
		end

		return { Run = run20sProgress }
	end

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

	local function saveKeyToDevice(keyStr)
		local cleaned = trimKey(keyStr)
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
					local cleaned = trimKey(data.key)
					if cleaned ~= "" then
						_ENV.SavedFirebaseKey = cleaned
						return cleaned
					end
				end
			end
		end
		local envKey = trimKey(_ENV.SavedFirebaseKey)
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

	local function verifyKeyFromFirebase(inputKey, isInitialAuth)
		local cleaned = string.upper(trimKey(inputKey))
		if Config.AllowAnyKey then
			if cleaned ~= "" then
				local okHttp, rawJson = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/keys.json")
				if okHttp and trimKey(rawJson) ~= "null" then
					local okDec, keysTable = pcall(function() return HttpService:JSONDecode(rawJson) end)
					if okDec and type(keysTable) == "table" then
						for firebaseId, item in pairs(keysTable) do
							if type(item) == "table" and string.upper(trimKey(item.license_key)) == cleaned then
								if isInitialAuth and Config.MarkAsUsedOnSuccess and tostring(item.status or ""):lower() == "unused" then
									task.spawn(function()
										sendFirebaseJson("PATCH", "/keys/" .. firebaseId .. ".json", { status = "used" })
									end)
								end
								break
							end
						end
					end
				end
			end
			return true, "Key accepted!"
		end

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

	local function setupTeleportKaitun()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or _ENV.DuyAhKaitunQueued or type(qtp) ~= "function" then return end
		if Config.LoaderUrl == "" then return end

		local kVal = trimKey(_ENV.ActiveVerifiedKey or getPresetKey() or "")
		local keyPrefix = kVal ~= "" and ('getgenv().Key = ' .. string.format("%q", kVal) .. '\ngetgenv().AutoLaunchWithKey = true\n') or ""
		_ENV.DuyAhKaitunQueued = true

		pcall(qtp, ([[
			repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
			task.wait(1)
			%sloadstring(game:HttpGet("%s", true))()
		]]):format(keyPrefix, Config.LoaderUrl))
	end

	local function launchKaitunSequence(uiParent)
		if _ENV.DuyAhKaitunRunning then return end
		_ENV.DuyAhKaitunRunning = true

		task.spawn(function()
			waitForGameAndPlayerGui(25)
			startDuyAhTextOnlyHook()
			local loader20s = show20SecondMaskedLoader(uiParent)

			loader20s.Run(function()
				if type(Config.TargetHubUrl) == "string" and Config.TargetHubUrl ~= "" then
					local okGet, source = safeHttpGetNoCache(Config.TargetHubUrl)
					if okGet then
						local fn, synErr = loadstring(source)
						if type(fn) == "function" then
							_ENV.Config = HubConfig
							if _G then _G.Config = HubConfig end
							setupTeleportKaitun()
							task.spawn(function()
								local okRun, runErr = pcall(fn)
								if not okRun then
									warn("[" .. Config.BrandName .. "] Kaitun runtime:", runErr)
								end
							end)
						else
							warn("[" .. Config.BrandName .. "] Syntax error:", synErr)
						end
					else
						warn("[" .. Config.BrandName .. "] Fetch error:", source)
					end
				else
					setupTeleportKaitun()
				end
			end)

			if Config.AutoOptimizeMap then
				optimizeWorldAndMap()
			end
		end)
	end

	local function openKeyModal(uiParent, initialMsg, prefillKey)
		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhKaitunKeyGui")
			if old then old:Destroy() end
		end
		setScreenBlur(true, 16)

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhKaitunKeyGui"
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
		title.Text = Config.BrandName .. " • Kaitun Key"
		title.Parent = card

		local statusLbl = Instance.new("TextLabel")
		statusLbl.Size = UDim2.new(1, -28, 0, 22)
		statusLbl.Position = UDim2.new(0, 14, 0, 44)
		statusLbl.BackgroundTransparency = 1
		statusLbl.TextColor3 = Config.Theme.AccentCyan
		applySafeFont(statusLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		statusLbl.TextSize = 12
		statusLbl.TextXAlignment = Enum.TextXAlignment.Left
		statusLbl.Text = initialMsg or "Enter your key to start Kaitun."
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
		launchBtn.Text = "START KAITUN"
		launchBtn.Parent = card
		Instance.new("UICorner", launchBtn).CornerRadius = UDim.new(0, 10)

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				setStatusText(statusLbl, "Copied Get-Key link!", false)
			end
		end)

		local function verifyAndGo(rawK)
			launchBtn.Text = "CHECKING..."
			local okV, msg = verifyKeyFromFirebase(rawK, true)
			if not okV then
				clearSavedKey()
				setStatusText(statusLbl, msg, true)
				launchBtn.Text = "START KAITUN"
				return
			end
			_ENV.ActiveVerifiedKey = string.upper(trimKey(rawK))
			saveKeyToDevice(_ENV.ActiveVerifiedKey)
			if gui and gui.Parent then gui:Destroy() end
			launchKaitunSequence(uiParent)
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
		local startKey = getPresetKey() or loadKeyFromDevice() or ""
		openKeyModal(uiParent, startKey ~= "" and "Verifying key..." or "Paste key to run Kaitun.", startKey)
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Kaitun boot error:", bootErr)
end
