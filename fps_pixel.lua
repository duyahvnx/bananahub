-- ============================================================================
-- DUYAH VNX • [FPS] ĐẤU TRƯỜNG PIXEL PRO MAX V2
-- (CONTINUE GATE + AUTO-PREFILL SAVED KEY + CUSTOM THEME COLORS + INFO TAB + HOTKEY)
-- ============================================================================
repeat
	task.wait()
until game:IsLoaded() and game:GetService("Players").LocalPlayer

local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local RunService = game:GetService("RunService")
	local TweenService = game:GetService("TweenService")
	local CoreGui = game:GetService("CoreGui")

	local LocalPlayer = Players.LocalPlayer
	local Camera = workspace.CurrentCamera
	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "[FPS] ĐẤU TRƯỜNG PIXEL • PRO V2",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		SaveFileName = "duyah_fps_pixel_key.json",
		SettingsFileName = "duyah_fps_pixel_settings.json",
		DeviceIdFile = "duyah_device_id.txt",
		AvatarImage = "rbxassetid://7124916435",
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		EnforceDeviceLimit = true
	}

	-- Bảng màu mới (Tím Violet / Xanh Ngọc / Vàng Hổ Phách) + Cho phép đổi màu trực tiếp trong Menu
	local Theme = {
		BgMain = Color3.fromRGB(14, 11, 24),
		BgSidebar = Color3.fromRGB(20, 16, 35),
		BgCard = Color3.fromRGB(27, 22, 46),
		BgBtnOff = Color3.fromRGB(38, 31, 64),
		Accent = Color3.fromRGB(168, 85, 247),       -- Tím Neon mặc định
		AccentBright = Color3.fromRGB(216, 180, 254),
		Emerald = Color3.fromRGB(20, 184, 166),     -- Xanh Ngọc bật tính năng
		Amber = Color3.fromRGB(251, 191, 36),
		Rose = Color3.fromRGB(244, 63, 94),
		DarkText = Color3.fromRGB(10, 8, 18),
		TextPrimary = Color3.fromRGB(250, 248, 255),
		TextSub = Color3.fromRGB(167, 158, 194),
		ErrorBorder = Color3.fromRGB(244, 63, 94),
		ErrorText = Color3.fromRGB(253, 164, 175)
	}

	local ThemePresets = {
		{
			Name = "Tím Violet (Mặc Định)",
			Accent = Color3.fromRGB(168, 85, 247),
			AccentBright = Color3.fromRGB(216, 180, 254),
			BgMain = Color3.fromRGB(14, 11, 24),
			BgSidebar = Color3.fromRGB(20, 16, 35),
			BgCard = Color3.fromRGB(27, 22, 46)
		},
		{
			Name = "Hồng Crimson & Đen",
			Accent = Color3.fromRGB(244, 63, 94),
			AccentBright = Color3.fromRGB(253, 164, 175),
			BgMain = Color3.fromRGB(18, 10, 14),
			BgSidebar = Color3.fromRGB(26, 14, 20),
			BgCard = Color3.fromRGB(36, 19, 27)
		},
		{
			Name = "Xanh Ngọc Emerald",
			Accent = Color3.fromRGB(16, 185, 129),
			AccentBright = Color3.fromRGB(110, 231, 183),
			BgMain = Color3.fromRGB(9, 19, 17),
			BgSidebar = Color3.fromRGB(13, 27, 24),
			BgCard = Color3.fromRGB(19, 38, 34)
		},
		{
			Name = "Vàng Hoàng Kim (Gold)",
			Accent = Color3.fromRGB(245, 158, 11),
			AccentBright = Color3.fromRGB(253, 224, 71),
			BgMain = Color3.fromRGB(20, 16, 9),
			BgSidebar = Color3.fromRGB(29, 23, 13),
			BgCard = Color3.fromRGB(40, 32, 18)
		},
		{
			Name = "Xanh Biển Cyber",
			Accent = Color3.fromRGB(56, 189, 248),
			AccentBright = Color3.fromRGB(125, 211, 252),
			BgMain = Color3.fromRGB(10, 15, 26),
			BgSidebar = Color3.fromRGB(15, 22, 38),
			BgCard = Color3.fromRGB(21, 30, 50)
		}
	}

	local State = {
		-- Combat / Aimbot
		AimEnabled = true,
		AimOnlyWhenAction = true,
		AimPartMode = "Head", -- "Head" (Đầu) / "HumanoidRootPart" (Người)
		AimSmoothness = 0.58,
		AimFov = 220,
		ShowFovCircle = true,
		RapidFire = false,
		InfiniteAmmo = false,
		AutoKill = false,
		HitboxEnabled = false,
		HitboxSize = 6,

		-- ESP
		EspEnabled = true,
		EspSkyLine = true,
		EspBox = true,
		EspHealth = true,
		EspSkeleton = true,
		EspTeamCheck = false,
		AimTeamCheck = false,

		-- Movement & Radar
		RadarEnabled = true,
		RadarRange = 180,
		InfJump = false,
		WalkSpeedBoost = false,
		WalkSpeedVal = 24,
		NoClip = false,

		-- Hotkey mở/đóng Menu + Theme Index
		MenuToggleKey = Enum.KeyCode.RightShift,
		ThemeIndex = 1
	}

	local isBindingHotkey = false
	local isFiringOrAiming = false

	UserInputService.InputBegan:Connect(function(inp, gp)
		if isBindingHotkey then return end
		if gp then return end
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.MouseButton2 then
			isFiringOrAiming = true
		end
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.MouseButton2 then
			isFiringOrAiming = false
		end
	end)

	local function trimStr(s)
		return tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function applyFont(obj, name, fallback)
		pcall(function()
			obj.Font = Enum.Font[name]
		end)
		if not obj.Font then
			obj.Font = fallback or Enum.Font.SourceSansBold
		end
	end

	local function getUiContainer()
		if type(gethui) == "function" then
			local ok, hui = pcall(gethui)
			if ok and hui then return hui end
		end
		local okCore, _ = pcall(function()
			local _ = CoreGui.Name
		end)
		if okCore then return CoreGui end
		return LocalPlayer:WaitForChild("PlayerGui", 10)
	end

	local function getRequestFn()
		return (syn and syn.request) or request or http_request or (http and http.request)
	end

	local function httpGetFresh(url)
		if type(url) ~= "string" or url == "" then
			return false, "URL trống."
		end
		local sep = string.find(url, "?", 1, true) and "&" or "?"
		local freshUrl = url .. sep .. "t=" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))
		local reqFn = getRequestFn()
		if type(reqFn) == "function" then
			local okReq, resp = pcall(function()
				return reqFn({
					Url = freshUrl,
					Method = "GET",
					Headers = { ["Cache-Control"] = "no-cache" }
				})
			end)
			if okReq and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 0 then
				return true, resp.Body
			end
		end
		local okGet, body = pcall(function()
			return game:HttpGet(freshUrl, true)
		end)
		if okGet and type(body) == "string" and #body > 0 then
			return true, body
		end
		return false, tostring(body or "Không thể kết nối mạng.")
	end

	local function sendFirebase(method, path, payload)
		local reqFn = getRequestFn()
		if type(reqFn) ~= "function" then
			return false, "Executor không hỗ trợ HTTP request."
		end
		local okSend, resp = pcall(function()
			return reqFn({
				Url = Config.FirebaseBaseUrl .. path,
				Method = method,
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode(payload)
			})
		end)
		if okSend and type(resp) == "table" and (resp.StatusCode == 200 or resp.StatusCode == 204) then
			return true, resp.Body
		end
		return false, tostring(resp and resp.StatusCode or resp)
	end

	local function parseIsoTimestamp(isoStr)
		if type(isoStr) ~= "string" or isoStr == "" then return nil end
		local y, m, d, hh, mm, ss = isoStr:match("^(%d+)%-(%d+)%-(%d+)T(%d+):(%d+):(%d+)")
		if not y then return nil end
		local ok, ts = pcall(function()
			return os.time({
				year = tonumber(y),
				month = tonumber(m),
				day = tonumber(d),
				hour = tonumber(hh),
				min = tonumber(mm),
				sec = tonumber(ss)
			})
		end)
		if not ok or not ts then return nil end
		if string.find(isoStr, "Z", 1, true) then
			local now = os.time()
			local offset = os.difftime(now, os.time(os.date("!*t", now)))
			return ts + offset
		end
		return ts
	end

	local function getDeviceId()
		if type(isfile) == "function" and type(readfile) == "function" then
			local ok, saved = pcall(function()
				return isfile(Config.DeviceIdFile) and readfile(Config.DeviceIdFile) or nil
			end)
			if ok and type(saved) == "string" and #trimStr(saved) >= 6 then
				return trimStr(saved)
			end
		end
		local id = nil
		if type(gethwid) == "function" then
			local okHw, hw = pcall(gethwid)
			if okHw and type(hw) == "string" and #hw > 0 then
				id = "DEV-" .. string.upper(string.sub(hw:gsub("[^%w]", ""), 1, 10))
			end
		end
		if not id or #id < 6 then
			local pool = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
			local rnd = ""
			for _ = 1, 8 do
				local idx = math.random(1, #pool)
				rnd = rnd .. string.sub(pool, idx, idx)
			end
			id = "DEV-" .. rnd
		end
		if type(writefile) == "function" then
			pcall(writefile, Config.DeviceIdFile, id)
		end
		return id
	end

	local function saveUserSettings()
		if type(writefile) == "function" then
			pcall(function()
				writefile(Config.SettingsFileName, HttpService:JSONEncode({
					hotkey = State.MenuToggleKey and State.MenuToggleKey.Name or "RightShift",
					themeIndex = State.ThemeIndex
				}))
			end)
		end
	end

	local function applyThemePreset(idx)
		local p = ThemePresets[idx] or ThemePresets[1]
		State.ThemeIndex = idx
		Theme.Accent = p.Accent
		Theme.AccentBright = p.AccentBright
		Theme.BgMain = p.BgMain
		Theme.BgSidebar = p.BgSidebar
		Theme.BgCard = p.BgCard
	end

	local function loadUserSettings()
		if type(isfile) == "function" and type(readfile) == "function" then
			local ok, raw = pcall(function()
				return isfile(Config.SettingsFileName) and readfile(Config.SettingsFileName) or nil
			end)
			if ok and type(raw) == "string" and #raw > 0 then
				local okDec, dec = pcall(function()
					return HttpService:JSONDecode(raw)
				end)
				if okDec and type(dec) == "table" then
					if type(dec.hotkey) == "string" and Enum.KeyCode[dec.hotkey] then
						State.MenuToggleKey = Enum.KeyCode[dec.hotkey]
					end
					if type(dec.themeIndex) == "number" and ThemePresets[dec.themeIndex] then
						applyThemePreset(dec.themeIndex)
					end
				end
			end
		end
	end

	loadUserSettings()

	local function saveKey(keyStr)
		local cleaned = string.upper(trimStr(keyStr))
		if cleaned == "" then return end
		_ENV.SavedFpsPixelKey = cleaned
		if type(writefile) == "function" then
			pcall(function()
				writefile(Config.SaveFileName, HttpService:JSONEncode({ key = cleaned, savedAt = os.time() }))
			end)
		end
	end

	local function loadSavedKey()
		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				return isfile(Config.SaveFileName) and readfile(Config.SaveFileName) or nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, decoded = pcall(function()
					return HttpService:JSONDecode(raw)
				end)
				if okDec and type(decoded) == "table" and type(decoded.key) == "string" then
					local cleaned = string.upper(trimStr(decoded.key))
					if cleaned ~= "" then
						_ENV.SavedFpsPixelKey = cleaned
						return cleaned
					end
				end
			end
		end
		local envKey = string.upper(trimStr(_ENV.SavedFpsPixelKey))
		return envKey ~= "" and envKey or nil
	end

	local function clearSavedKey()
		_ENV.SavedFpsPixelKey = nil
		_ENV.ActiveFpsPixelKey = nil
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SaveFileName) then delfile(Config.SaveFileName) end
			end)
		end
	end

	local function checkDeviceLimit(keyStr, maxRaw)
		if not Config.EnforceDeviceLimit then return true end
		if maxRaw == nil or tostring(maxRaw) == "unlimited" then return true end
		local maxNum = tonumber(maxRaw)
		if not maxNum or maxNum <= 0 then return true end
		local okDev, rawDev = httpGetFresh(Config.FirebaseBaseUrl .. "/devices.json")
		if not okDev or trimStr(rawDev) == "null" then return true end
		local okDec, devTbl = pcall(function()
			return HttpService:JSONDecode(rawDev)
		end)
		if not okDec or type(devTbl) ~= "table" then return true end
		local myDev = getDeviceId()
		local otherCount = 0
		for devKey, devInfo in pairs(devTbl) do
			if type(devInfo) == "table" and string.upper(trimStr(devInfo.license_key)) == keyStr then
				if tostring(devKey) ~= myDev and tostring(devInfo.device_id or "") ~= myDev then
					otherCount += 1
				end
			end
		end
		return (otherCount + 1) <= maxNum
	end

	local function verifyKey(inputKey, isFirstCheck)
		local cleaned = string.upper(trimStr(inputKey))
		if cleaned == "" then
			return false, "Vui lòng nhập mã Key."
		end
		local okHttp, rawJson = httpGetFresh(Config.FirebaseBaseUrl .. "/keys.json")
		if not okHttp then
			return false, "Không kết nối được máy chủ Key."
		end
		if trimStr(rawJson) == "null" then
			return false, "Key không tồn tại hoặc đã bị xóa."
		end
		local okDec, keysTbl = pcall(function()
			return HttpService:JSONDecode(rawJson)
		end)
		if not okDec or type(keysTbl) ~= "table" then
			return false, "Dữ liệu Key không hợp lệ."
		end

		local foundId, foundData = nil, nil
		for id, item in pairs(keysTbl) do
			if type(item) == "table" and string.upper(trimStr(item.license_key)) == cleaned then
				foundId = id
				foundData = item
				break
			end
		end

		if not foundData then
			return false, "Key không tồn tại hoặc đã bị xóa."
		end
		if tostring(foundData.status or ""):lower() == "banned" then
			return false, "Key đã bị khóa (BAN)."
		end
		if foundData.expires_at ~= nil and tostring(foundData.expires_at) ~= "" then
			local expTs = parseIsoTimestamp(tostring(foundData.expires_at))
			if expTs and os.time() >= expTs then
				return false, "Key đã hết hạn sử dụng."
			end
		end
		if not checkDeviceLimit(cleaned, foundData.devices) then
			return false, "Key đã vượt giới hạn thiết bị."
		end
		if isFirstCheck and Config.MarkAsUsedOnSuccess and foundId and tostring(foundData.status or ""):lower() == "unused" then
			task.spawn(function()
				sendFirebase("PATCH", "/keys/" .. foundId .. ".json", { status = "used" })
			end)
		end

		return true, "Key hợp lệ!"
	end

	local function registerDevice(keyStr)
		task.spawn(function()
			local devId = getDeviceId()
			local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
			local execName = (type(identifyexecutor) == "function" and select(1, identifyexecutor())) or "Executor"
			local nowIso = os.date("!%Y-%m-%dT%H:%M:%SZ")
			sendFirebase("PUT", "/devices/" .. devId .. ".json", {
				device_id = devId,
				name = (isMobile and "Mobile " or "PC ") .. tostring(execName),
				type = isMobile and "mobile" or "pc",
				status = "online",
				last_active = nowIso,
				created_at = nowIso,
				user = (LocalPlayer and LocalPlayer.Name or "Player") .. " [" .. keyStr .. "]",
				license_key = keyStr
			})
		end)
	end

	-- ========================================================================
	-- THU THẬP MỤC TIÊU + ESP DÂY TRÊN TRỜI KIỂU FF + KHUNG + MÁU + SKELETON
	-- ========================================================================
	local function getHumanoidPosition(hum)
		if not hum or not hum:IsA("Humanoid") or hum.Health <= 0 then
			return nil, nil, nil
		end
		local model = hum.Parent
		if not model or not model:IsA("Model") then
			return nil, nil, nil
		end
		if model == LocalPlayer.Character then
			return nil, nil, nil
		end

		local headPart = model:FindFirstChild("Head")
		local rootPart = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or headPart
		if not (rootPart and rootPart:IsA("BasePart")) then
			return nil, nil, nil
		end

		local aimPart = rootPart
		if State.AimPartMode == "Head" and headPart and headPart:IsA("BasePart") then
			aimPart = headPart
		end

		return aimPart.Position, model.Name, model
	end

	local function collectAllTargets(checkTeam)
		local results = {}
		local seenModels = {}

		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer then
				local sameTeam = checkTeam and LocalPlayer.Team and plr.Team and (LocalPlayer.Team == plr.Team)
				local char = plr.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if not sameTeam and hum and hum.Health > 0 then
					local pos, labelName, mdl = getHumanoidPosition(hum)
					if pos and mdl then
						seenModels[mdl] = true
						table.insert(results, {
							id = "plr_" .. plr.Name,
							name = plr.DisplayName or plr.Name,
							hp = math.floor(hum.Health),
							maxHp = math.max(1, math.floor(hum.MaxHealth)),
							pos = pos,
							model = mdl
						})
					end
				end
			end
		end

		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("Humanoid") and obj.Health > 0 then
				local mdl = obj.Parent
				if mdl and mdl:IsA("Model") and mdl ~= LocalPlayer.Character and not seenModels[mdl] then
					local pos, labelName = getHumanoidPosition(obj)
					if pos then
						seenModels[mdl] = true
						table.insert(results, {
							id = "mdl_" .. tostring(mdl:GetDebugId()),
							name = labelName or "Target",
							hp = math.floor(obj.Health),
							maxHp = math.max(1, math.floor(obj.MaxHealth)),
							pos = pos,
							model = mdl
						})
					end
				end
			end
		end

		return results
	end

	local espHighlights = {}
	local espBillboards = {}
	local espSkeletonBoxes = {}
	local espSkyBeams = {}
	local radarMarkers = {}
	local originalHitboxes = {}

	local function destroySkyBeam(id)
		local entry = espSkyBeams[id]
		if not entry then return end
		pcall(function() if entry.beam then entry.beam:Destroy() end end)
		pcall(function() if entry.attTop then entry.attTop:Destroy() end end)
		pcall(function() if entry.attBot then entry.attBot:Destroy() end end)
		espSkyBeams[id] = nil
	end

	local function clearAllVisuals()
		for k, inst in pairs(espHighlights) do
			pcall(function() if inst then inst:Destroy() end end)
			espHighlights[k] = nil
		end
		for k, inst in pairs(espBillboards) do
			pcall(function() if inst then inst:Destroy() end end)
			espBillboards[k] = nil
		end
		for k, tbl in pairs(espSkeletonBoxes) do
			if type(tbl) == "table" then
				for _, p in ipairs(tbl) do
					pcall(function() if p then p:Destroy() end end)
				end
			end
			espSkeletonBoxes[k] = nil
		end
		for k in pairs(espSkyBeams) do
			destroySkyBeam(k)
		end
		for k, inst in pairs(radarMarkers) do
			pcall(function() if inst then inst:Destroy() end end)
			radarMarkers[k] = nil
		end
	end

	local function updateHitboxes(targets)
		if not State.HitboxEnabled then
			for part, oldSize in pairs(originalHitboxSizes) do
				pcall(function()
					if part and part.Parent then
						part.Size = oldSize
						part.Transparency = 1
					end
				end)
				originalHitboxSizes[part] = nil
			end
			return
		end

		for _, t in ipairs(targets) do
			local hrp = t.model and (t.model:FindFirstChild("HumanoidRootPart") or t.model.PrimaryPart)
			if hrp and hrp:IsA("BasePart") then
				if not originalHitboxSizes[hrp] then
					originalHitboxSizes[hrp] = hrp.Size
				end
				pcall(function()
					hrp.Size = Vector3.new(State.HitboxSize, State.HitboxSize, State.HitboxSize)
					hrp.Transparency = 0.78
					hrp.CanCollide = false
				end)
			end
		end
	end

	local function refreshEspAndRadar(targets, radarArea)
		local activeIds = {}
		local myChar = LocalPlayer.Character
		local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Head"))
		local cam = workspace.CurrentCamera
		local _, camYaw = 0, 0
		if cam then
			_, camYaw, _ = cam.CFrame:ToEulerAnglesYXZ()
		end

		for _, t in ipairs(targets) do
			activeIds[t.id] = true
			local mdl = t.model

			if State.EspEnabled and mdl then
				local anchor = mdl:FindFirstChild("Head") or mdl:FindFirstChild("HumanoidRootPart") or mdl.PrimaryPart
				if State.EspSkyLine and anchor and anchor:IsA("BasePart") then
					local skyObj = espSkyBeams[t.id]
					if not skyObj or not skyObj.beam or not skyObj.beam.Parent or skyObj.attBot.Parent ~= anchor then
						destroySkyBeam(t.id)
						local attBot = Instance.new("Attachment")
						attBot.Name = "DuyAhSkyBot"
						attBot.Position = Vector3.new(0, 1.2, 0)
						attBot.Parent = anchor

						local attTop = Instance.new("Attachment")
						attTop.Name = "DuyAhSkyTop"
						attTop.Position = Vector3.new(0, 140, 0)
						attTop.Parent = anchor

						local beam = Instance.new("Beam")
						beam.Name = "DuyAhSkyBeamFF"
						beam.Attachment0 = attTop
						beam.Attachment1 = attBot
						beam.Width0 = 0.28
						beam.Width1 = 0.16
						beam.FaceCamera = true
						beam.LightEmission = 1
						beam.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0.75),
							NumberSequenceKeypoint.new(0.4, 0.15),
							NumberSequenceKeypoint.new(1, 0.05)
						})
						beam.Color = ColorSequence.new(Theme.AccentBright, Theme.Rose)
						beam.Parent = anchor

						espSkyBeams[t.id] = { beam = beam, attTop = attTop, attBot = attBot }
					else
						skyObj.beam.Enabled = true
					end
				else
					destroySkyBeam(t.id)
				end

				if State.EspBox then
					local hl = espHighlights[t.id]
					if not hl or not hl.Parent then
						hl = Instance.new("Highlight")
						hl.Name = "DuyAhFpsEspV2"
						hl.FillColor = Theme.Rose
						hl.OutlineColor = Theme.Accent
						hl.FillTransparency = 0.55
						hl.OutlineTransparency = 0.05
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						hl.Parent = mdl
						espHighlights[t.id] = hl
					else
						hl.Adornee = mdl
						hl.Enabled = true
					end
				elseif espHighlights[t.id] then
					pcall(function() espHighlights[t.id]:Destroy() end)
					espHighlights[t.id] = nil
				end

				if anchor and anchor:IsA("BasePart") then
					local bb = espBillboards[t.id]
					if not bb or not bb.Parent then
						bb = Instance.new("BillboardGui")
						bb.Name = "DuyAhFpsTagV2"
						bb.Adornee = anchor
						bb.Size = UDim2.new(0, 168, 0, 38)
						bb.StudsOffset = Vector3.new(0, 3.0, 0)
						bb.AlwaysOnTop = true
						bb.Parent = mdl

						local lbl = Instance.new("TextLabel")
						lbl.Name = "InfoText"
						lbl.Size = UDim2.new(1, 0, 0, 18)
						lbl.BackgroundTransparency = 1
						lbl.TextColor3 = Theme.TextPrimary
						lbl.TextStrokeTransparency = 0.15
						applyFont(lbl, "BuilderSans", Enum.Font.SourceSansBold)
						lbl.TextSize = 12
						lbl.Parent = bb

						local hpBarBg = Instance.new("Frame")
						hpBarBg.Name = "HpBg"
						hpBarBg.Size = UDim2.new(0.76, 0, 0, 5)
						hpBarBg.Position = UDim2.new(0.12, 0, 0, 22)
						hpBarBg.BackgroundColor3 = Color3.fromRGB(15, 23, 42)
						hpBarBg.BorderSizePixel = 0
						hpBarBg.Parent = bb

						local hpFill = Instance.new("Frame")
						hpFill.Name = "HpFill"
						hpFill.Size = UDim2.new(1, 0, 1, 0)
						hpFill.BackgroundColor3 = Theme.Emerald
						hpFill.BorderSizePixel = 0
						hpFill.Parent = hpBarBg

						espBillboards[t.id] = bb
					end

					local dist = myRoot and math.floor((t.pos - myRoot.Position).Magnitude) or 0
					local infoLbl = bb:FindFirstChild("InfoText")
					if infoLbl then
						infoLbl.Text = string.format("%s [%d HP • %dm]", t.name, t.hp, dist)
					end
					local hpBg = bb:FindFirstChild("HpBg")
					if hpBg then
						hpBg.Visible = State.EspHealth
						local hpFill = hpBg:FindFirstChild("HpFill")
						if hpFill then
							local ratio = math.clamp(t.hp / math.max(1, t.maxHp), 0, 1)
							hpFill.Size = UDim2.new(ratio, 0, 1, 0)
							hpFill.BackgroundColor3 = ratio > 0.5 and Theme.Emerald or (ratio > 0.25 and Theme.Amber or Theme.Rose)
						end
					end
				end

				if State.EspSkeleton then
					local partsList = {}
					for _, pName in ipairs({ "Head", "HumanoidRootPart", "UpperTorso", "LowerTorso", "Torso", "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg" }) do
						local pt = mdl:FindFirstChild(pName)
						if pt and pt:IsA("BasePart") then
							table.insert(partsList, pt)
						end
					end
					if not espSkeletonBoxes[t.id] then
						espSkeletonBoxes[t.id] = {}
					end
					for idx, pt in ipairs(partsList) do
						local adorn = espSkeletonBoxes[t.id][idx]
						if not adorn or not adorn.Parent then
							adorn = Instance.new("BoxHandleAdornment")
							adorn.Name = "DuyAhBoneAdorn"
							adorn.Color3 = Theme.Emerald
							adorn.Transparency = 0.35
							adorn.AlwaysOnTop = true
							adorn.ZIndex = 4
							adorn.Adornee = pt
							adorn.Size = pt.Size + Vector3.new(0.08, 0.08, 0.08)
							adorn.Parent = pt
							espSkeletonBoxes[t.id][idx] = adorn
						else
							adorn.Adornee = pt
							adorn.Visible = true
						end
					end
				elseif espSkeletonBoxes[t.id] then
					for _, p in ipairs(espSkeletonBoxes[t.id]) do
						pcall(function() p:Destroy() end)
					end
					espSkeletonBoxes[t.id] = nil
				end
			else
				destroySkyBeam(t.id)
			end

			if radarArea and State.RadarEnabled and myRoot then
				local dot = radarMarkers[t.id]
				if not dot or not dot.Parent then
					dot = Instance.new("Frame")
					dot.Name = "RadarMarker"
					dot.Size = UDim2.new(0, 8, 0, 8)
					dot.AnchorPoint = Vector2.new(0.5, 0.5)
					dot.BackgroundColor3 = Theme.Rose
					dot.BorderSizePixel = 0
					dot.Parent = radarArea
					Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
					radarMarkers[t.id] = dot
				end

				local delta = t.pos - myRoot.Position
				local relX = delta.X / State.RadarRange
				local relZ = delta.Z / State.RadarRange
				local cosY = math.cos(-camYaw)
				local sinY = math.sin(-camYaw)
				local rotX = relX * cosY - relZ * sinY
				local rotZ = relX * sinY + relZ * cosY

				dot.Visible = true
				dot.Position = UDim2.new(
					0.5 + math.clamp(rotX, -0.45, 0.45),
					0,
					0.5 + math.clamp(rotZ, -0.45, 0.45),
					0
				)
			end
		end

		for id in pairs(espSkyBeams) do
			if not aliveMap[id] or not State.EspEnabled or not State.EspSkyLine then
				destroySkyBeam(id)
			end
		end
		for id, hl in pairs(espHighlights) do
			if not aliveMap[id] or not State.EspEnabled then
				pcall(function() hl:Destroy() end)
				espHighlights[id] = nil
			end
		end
		for id, bb in pairs(espBillboards) do
			if not aliveMap[id] or not State.EspEnabled then
				pcall(function() bb:Destroy() end)
				espBillboards[id] = nil
			end
		end
		for id, tbl in pairs(espSkeletonBoxes) do
			if not aliveMap[id] or not State.EspEnabled or not State.EspSkeleton then
				if type(tbl) == "table" then
					for _, p in ipairs(tbl) do
						pcall(function() p:Destroy() end)
					end
				end
				espSkeletonBoxes[id] = nil
			end
		end
		for id, dot in pairs(radarMarkers) do
			if not aliveMap[id] or not State.RadarEnabled then
				pcall(function() dot:Destroy() end)
				radarMarkers[id] = nil
			end
		end
	end

	-- ========================================================================
	-- COMBAT MODS: AIMBOT + BẮN LIÊN THANH + VÔ HẠN ĐẠN + AUTO KILL
	-- ========================================================================
	local function applyWeaponMods()
		local char = LocalPlayer.Character
		if not char then return end

		if State.InfiniteAmmo then
			for _, obj in ipairs(char:GetDescendants()) do
				if obj:IsA("NumberValue") or obj:IsA("IntValue") then
					local n = string.lower(obj.Name)
					if string.find(n, "ammo") or string.find(n, "clip") or string.find(n, "mag") or string.find(n, "bullet") then
						if obj.Value < 99 then
							pcall(function() obj.Value = 999 end)
						end
					end
				end
			end
			for _, tool in ipairs(char:GetChildren()) do
				if tool:IsA("Tool") then
					for attrName, attrVal in pairs(tool:GetAttributes()) do
						local an = string.lower(tostring(attrName))
						if type(attrVal) == "number" and (string.find(an, "ammo") or string.find(an, "clip") or string.find(an, "mag")) then
							if attrVal < 99 then
								pcall(function() tool:SetAttribute(attrName, 999) end)
							end
						end
					end
				end
			end
		end

		if State.RapidFire and isFiringOrAiming then
			local tool = char:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
		end
	end

	local function runAutoKillStep(targets)
		if not State.AutoKill then return end
		local myChar = LocalPlayer.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if not myRoot then return end

		local nearest = nil
		local nearestDist = math.huge
		for _, t in ipairs(targets) do
			local d = (t.pos - myRoot.Position).Magnitude
			if d < nearestDist then
				nearestDist = d
				nearest = t
			end
		end

		if nearest and nearest.model then
			local targetHrp = nearest.model:FindFirstChild("HumanoidRootPart") or nearest.model.PrimaryPart
			if targetHrp and targetHrp:IsA("BasePart") then
				pcall(function()
					myRoot.CFrame = targetHrp.CFrame * CFrame.new(0, 0, 3.2)
				end)
				if Camera then
					Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, nearest.pos)
				end
				local tool = myChar:FindFirstChildOfClass("Tool")
				if tool then
					pcall(function() tool:Activate() end)
				end
			end
		end
	end

	local function shouldAimActive()
		if not State.AimEnabled then return false end
		if State.AimOnlyWhenAction then
			return isFiringOrAiming
		end
		return true
	end

	local function runAimbotFrame(targets)
		if not shouldAimActive() then return end
		if not Camera then Camera = workspace.CurrentCamera end
		if not Camera then return end

		if Camera.CameraType == Enum.CameraType.Fixed then
			pcall(function()
				Camera.CameraType = Enum.CameraType.Custom
			end)
		end

		local vp = Camera.ViewportSize
		local centerPt = (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled)
			and Vector2.new(vp.X * 0.5, vp.Y * 0.48)
			or UserInputService:GetMouseLocation()

		local chosenPos = nil
		local bestScreenDist = State.AimFov

		for _, t in ipairs(targets) do
			local sp, onScreen = Camera:WorldToViewportPoint(t.pos)
			if onScreen and sp.Z > 0 then
				local dist2d = (Vector2.new(sp.X, sp.Y) - centerPt).Magnitude
				if dist2d <= bestScreenDist then
					bestScreenDist = dist2d
					chosenPos = t.pos
				end
			end
		end

		if chosenPos then
			local camPos = Camera.CFrame.Position
			local targetLook = CFrame.lookAt(camPos, chosenPos)
			local stepAlpha = math.clamp(State.AimSmoothness, 0.1, 0.95)
			Camera.CFrame = Camera.CFrame:Lerp(targetLook, stepAlpha)
		end
	end

	UserInputService.JumpRequest:Connect(function()
		if State.InfJump and LocalPlayer.Character then
			local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				pcall(function()
					hum:ChangeState(Enum.HumanoidStateType.Jumping)
				end)
			end
		end
	end)

	-- ========================================================================
	-- FORM LOADING KHI KHỞI CHẠY MENU + GIAO DIỆN TÙY CHỈNH MÀU + HOTKEY MỞ MENU
	-- ========================================================================
	local function playLoadingScreen(uiParent, onFinished)
		local oldLoad = uiParent:FindFirstChild("DuyAhLoadingGui")
		if oldLoad then oldLoad:Destroy() end

		local loadGui = Instance.new("ScreenGui")
		loadGui.Name = "DuyAhLoadingGui"
		loadGui.ResetOnSpawn = false
		loadGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		loadGui.DisplayOrder = 999995
		loadGui.Parent = uiParent

		local box = Instance.new("Frame")
		box.Size = UDim2.new(0, 310, 0, 146)
		box.Position = UDim2.new(0.5, -155, 0.5, -73)
		box.BackgroundColor3 = Theme.BgMain
		box.BorderSizePixel = 0
		box.Parent = loadGui
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 16)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.6
		st.Color = Theme.Accent
		st.Parent = box

		local avatar = Instance.new("ImageLabel")
		avatar.Size = UDim2.new(0, 44, 0, 44)
		avatar.Position = UDim2.new(0, 16, 0, 16)
		avatar.BackgroundColor3 = Theme.BgCard
		avatar.Image = Config.AvatarImage
		avatar.Parent = box
		Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -76, 0, 22)
		title.Position = UDim2.new(0, 68, 0, 18)
		title.BackgroundTransparency = 1
		title.TextColor3 = Theme.AccentBright
		applyFont(title, "BuilderSans", Enum.Font.SourceSansBold)
		title.TextSize = 16
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Text = Config.BrandName .. " • Đang Tải"
		title.Parent = box

		local stepLbl = Instance.new("TextLabel")
		stepLbl.Size = UDim2.new(1, -76, 0, 18)
		stepLbl.Position = UDim2.new(0, 68, 0, 40)
		stepLbl.BackgroundTransparency = 1
		stepLbl.TextColor3 = Theme.TextSub
		applyFont(stepLbl, "RobotoMedium", Enum.Font.SourceSans)
		stepLbl.TextSize = 11
		stepLbl.TextXAlignment = Enum.TextXAlignment.Left
		stepLbl.Text = "Khởi tạo Aimbot, ESP Sky & Radar..."
		stepLbl.Parent = box

		local barBg = Instance.new("Frame")
		barBg.Size = UDim2.new(1, -32, 0, 10)
		barBg.Position = UDim2.new(0, 16, 0, 82)
		barBg.BackgroundColor3 = Theme.BgCard
		barBg.BorderSizePixel = 0
		barBg.Parent = box
		Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

		local barFill = Instance.new("Frame")
		barFill.Size = UDim2.new(0.05, 0, 1, 0)
		barFill.BackgroundColor3 = Theme.Emerald
		barFill.BorderSizePixel = 0
		barFill.Parent = barBg
		Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

		local pctLbl = Instance.new("TextLabel")
		pctLbl.Size = UDim2.new(1, -32, 0, 20)
		pctLbl.Position = UDim2.new(0, 16, 0, 100)
		pctLbl.BackgroundTransparency = 1
		pctLbl.TextColor3 = Theme.TextPrimary
		applyFont(pctLbl, "BuilderSans", Enum.Font.SourceSansBold)
		pctLbl.TextSize = 12
		pctLbl.Text = "0%"
		pctLbl.Parent = box

		task.spawn(function()
			local steps = {
				{ p = 0.30, t = "Đang nạp module Aimbot & FOV..." },
				{ p = 0.65, t = "Đang nạp ESP Dây Trên Trời (FF)..." },
				{ p = 1.00, t = "Hoàn tất! Đang mở Menu..." }
			}
			for _, s in ipairs(steps) do
				stepLbl.Text = s.t
				pctLbl.Text = tostring(math.floor(s.p * 100)) .. "%"
				pcall(function()
					TweenService:Create(barFill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						Size = UDim2.new(s.p, 0, 1, 0)
					}):Play()
				end)
				task.wait(0.26)
			end
			loadGui:Destroy()
			onFinished()
		end)
	end

	local function openFpsMenu(uiParent)
		if _ENV.DuyAhFpsPixelProOpen then return end
		_ENV.DuyAhFpsPixelProOpen = true

		local oldMenu = uiParent:FindFirstChild("DuyAhFpsPixelProGui")
		if oldMenu then oldMenu:Destroy() end

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local w = isMobile and 370 or 442
		local h = isMobile and 300 or 334

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhFpsPixelProGui"
		gui.ResetOnSpawn = false
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.DisplayOrder = 450
		gui.Parent = uiParent

		local fovCircle = Instance.new("Frame")
		fovCircle.Name = "AimFovRing"
		fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
		fovCircle.Size = UDim2.new(0, State.AimFov * 2, 0, State.AimFov * 2)
		fovCircle.Position = UDim2.new(0.5, 0, 0.48, 0)
		fovCircle.BackgroundTransparency = 1
		fovCircle.Visible = State.ShowFovCircle and State.AimEnabled
		fovCircle.Parent = gui
		Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)

		local fovStroke = Instance.new("UIStroke")
		fovStroke.Thickness = 1.4
		fovStroke.Transparency = 0.35
		fovStroke.Color = Theme.Accent
		fovStroke.Parent = fovCircle

		local radarFrame = Instance.new("Frame")
		radarFrame.Name = "RadarBox"
		radarFrame.Size = UDim2.new(0, 96, 0, 96)
		radarFrame.Position = UDim2.new(0, 14, 0, 132)
		radarFrame.BackgroundColor3 = Theme.BgMain
		radarFrame.BackgroundTransparency = 0.14
		radarFrame.BorderSizePixel = 0
		radarFrame.Active = true
		radarFrame.Draggable = true
		radarFrame.Visible = State.RadarEnabled
		radarFrame.Parent = gui
		Instance.new("UICorner", radarFrame).CornerRadius = UDim.new(1, 0)

		local radarStroke = Instance.new("UIStroke")
		radarStroke.Thickness = 1.5
		radarStroke.Color = Theme.Accent
		radarStroke.Parent = radarFrame

		local selfDot = Instance.new("Frame")
		selfDot.Size = UDim2.new(0, 8, 0, 8)
		selfDot.Position = UDim2.new(0.5, -4, 0.5, -4)
		selfDot.BackgroundColor3 = Theme.Emerald
		selfDot.BorderSizePixel = 0
		selfDot.Parent = radarFrame
		Instance.new("UICorner", selfDot).CornerRadius = UDim.new(1, 0)

		local circleToggleBtn = Instance.new("ImageButton")
		circleToggleBtn.Name = "FloatingCircleIcon"
		circleToggleBtn.Size = UDim2.new(0, 52, 0, 52)
		circleToggleBtn.Position = UDim2.new(0, 16, 0, 72)
		circleToggleBtn.BackgroundColor3 = Theme.BgMain
		circleToggleBtn.Image = Config.AvatarImage
		circleToggleBtn.Active = true
		circleToggleBtn.Draggable = true
		circleToggleBtn.Visible = false
		circleToggleBtn.Parent = gui
		Instance.new("UICorner", circleToggleBtn).CornerRadius = UDim.new(1, 0)

		local circleStroke = Instance.new("UIStroke")
		circleStroke.Thickness = 2
		circleStroke.Color = Theme.Accent
		circleStroke.Parent = circleToggleBtn

		local panel = Instance.new("Frame")
		panel.Name = "MainProPanel"
		panel.Size = UDim2.new(0, w, 0, h)
		panel.Position = UDim2.new(0.5, -math.floor(w / 2), 0.15, 0)
		panel.BackgroundColor3 = Theme.BgMain
		panel.BackgroundTransparency = 0.03
		panel.BorderSizePixel = 0
		panel.Active = true
		panel.Draggable = true
		panel.Parent = gui
		Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 14)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1.6
		stroke.Color = Theme.Accent
		stroke.Parent = panel

		local header = Instance.new("Frame")
		header.Size = UDim2.new(1, 0, 0, 38)
		header.BackgroundColor3 = Theme.BgSidebar
		header.BorderSizePixel = 0
		header.Parent = panel
		Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -66, 1, 0)
		titleLbl.Position = UDim2.new(0, 12, 0, 0)
		titleLbl.BackgroundTransparency = 1
		titleLbl.TextColor3 = Theme.AccentBright
		applyFont(titleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		titleLbl.TextSize = 14
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = Config.BrandName .. " • FPS Pixel Pro"
		titleLbl.Parent = header

		local closeToCircleBtn = Instance.new("TextButton")
		closeToCircleBtn.Size = UDim2.new(0, 44, 0, 24)
		closeToCircleBtn.Position = UDim2.new(1, -52, 0.5, -12)
		closeToCircleBtn.BackgroundColor3 = Theme.Rose
		closeToCircleBtn.TextColor3 = Theme.TextPrimary
		applyFont(closeToCircleBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeToCircleBtn.TextSize = 11
		closeToCircleBtn.Text = "ĐÓNG"
		closeToCircleBtn.Parent = header
		Instance.new("UICorner", closeToCircleBtn).CornerRadius = UDim.new(0, 6)

		local function setMenuVisible(showMenu)
			panel.Visible = showMenu
			circleToggleBtn.Visible = not showMenu
		end

		closeToCircleBtn.MouseButton1Click:Connect(function()
			setMenuVisible(false)
		end)

		circleToggleBtn.MouseButton1Click:Connect(function()
			setMenuVisible(true)
		end)

		local sidebarW = isMobile and 106 or 122
		local sidebar = Instance.new("Frame")
		sidebar.Size = UDim2.new(0, sidebarW, 1, -46)
		sidebar.Position = UDim2.new(0, 8, 0, 42)
		sidebar.BackgroundColor3 = Theme.BgSidebar
		sidebar.BorderSizePixel = 0
		sidebar.Parent = panel
		Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 10)

		local sideLayout = Instance.new("UIListLayout")
		sideLayout.Padding = UDim.new(0, 6)
		sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		sideLayout.Parent = sidebar

		local sidePad = Instance.new("UIPadding")
		sidePad.PaddingTop = UDim.new(0, 8)
		sidePad.Parent = sidebar

		local contentHolder = Instance.new("Frame")
		contentHolder.Size = UDim2.new(1, -(sidebarW + 22), 1, -46)
		contentHolder.Position = UDim2.new(0, sidebarW + 14, 0, 42)
		contentHolder.BackgroundTransparency = 1
		contentHolder.Parent = panel

		local tabPages = {}
		local tabButtons = {}
		local activeTabKey = "aim"

		local function createTabPage(key, labelTxt)
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, -12, 0, 32)
			btn.BackgroundColor3 = Theme.BgBtnOff
			btn.TextColor3 = Theme.TextPrimary
			btn.BorderSizePixel = 0
			applyFont(btn, "BuilderSans", Enum.Font.SourceSansBold)
			btn.TextSize = 11
			btn.Text = labelTxt
			btn.Parent = sidebar
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

			local page = Instance.new("ScrollingFrame")
			page.Size = UDim2.new(1, 0, 1, 0)
			page.BackgroundTransparency = 1
			page.BorderSizePixel = 0
			page.ScrollBarThickness = 3
			page.ScrollingDirection = Enum.ScrollingDirection.Y
			page.AutomaticCanvasSize = Enum.AutomaticSize.Y
			page.CanvasSize = UDim2.new(0, 0, 0, 0)
			page.Visible = false
			page.Parent = contentHolder

			local list = Instance.new("UIListLayout")
			list.Padding = UDim.new(0, 6)
			list.SortOrder = Enum.SortOrder.LayoutOrder
			list.Parent = page

			tabPages[key] = page
			tabButtons[key] = btn

			btn.MouseButton1Click:Connect(function()
				activeTabKey = key
				for k, p in pairs(tabPages) do
					p.Visible = (k == key)
				end
				for k, b in pairs(tabButtons) do
					if k == key then
						b.BackgroundColor3 = Theme.Accent
						b.TextColor3 = Theme.DarkText
					else
						b.BackgroundColor3 = Theme.BgBtnOff
						b.TextColor3 = Theme.TextPrimary
					end
				end
			end)

			return page
		end

		local pageAim = createTabPage("aim", "AIM & SÚNG")
		local pageEsp = createTabPage("esp", "ESP & RADAR")
		local pageMove = createTabPage("move", "DI CHUYỂN")
		local pageInfo = createTabPage("info", "THÔNG TIN")

		tabPages["aim"].Visible = true
		tabButtons["aim"].BackgroundColor3 = Theme.Accent
		tabButtons["aim"].TextColor3 = Theme.DarkText

		local themedCards = {}
		local orderCounter = 1
		local function nextOrd()
			orderCounter += 1
			return orderCounter
		end

		local function addToggleTo(parentPage, textPrefix, initVal, cb)
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, -4, 0, 32)
			btn.LayoutOrder = nextOrd()
			btn.BorderSizePixel = 0
			applyFont(btn, "BuilderSans", Enum.Font.SourceSansBold)
			btn.TextSize = 11
			btn.Parent = parentPage
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

			local cur = initVal
			local function draw()
				if cur then
					btn.BackgroundColor3 = Theme.Emerald
					btn.TextColor3 = Theme.DarkText
					btn.Text = textPrefix .. ": BẬT"
				else
					btn.BackgroundColor3 = Theme.BgBtnOff
					btn.TextColor3 = Theme.TextPrimary
					btn.Text = textPrefix .. ": TẮT"
				end
			end
			draw()

			btn.MouseButton1Click:Connect(function()
				cur = not cur
				draw()
				cb(cur)
			end)
		end

		-- TAB 1: AIM & SÚNG
		addToggleTo(pageAim, "AIMBOT", State.AimEnabled, function(v)
			State.AimEnabled = v
			fovCircle.Visible = State.ShowFovCircle and State.AimEnabled
		end)

		local aimPartBtn = Instance.new("TextButton")
		aimPartBtn.Size = UDim2.new(1, -4, 0, 32)
		aimPartBtn.LayoutOrder = nextOrd()
		aimPartBtn.BackgroundColor3 = Theme.BgCard
		aimPartBtn.TextColor3 = Theme.AccentBright
		aimPartBtn.BorderSizePixel = 0
		applyFont(aimPartBtn, "BuilderSans", Enum.Font.SourceSansBold)
		aimPartBtn.TextSize = 11
		aimPartBtn.Text = "MỤC TIÊU: ĐẦU (HEAD) — ĐỔI NGƯỜI"
		aimPartBtn.Parent = pageAim
		Instance.new("UICorner", aimPartBtn).CornerRadius = UDim.new(0, 8)
		table.insert(themedCards, aimPartBtn)

		aimPartBtn.MouseButton1Click:Connect(function()
			if State.AimPartMode == "Head" then
				State.AimPartMode = "HumanoidRootPart"
				aimPartBtn.Text = "MỤC TIÊU: NGƯỜI (BODY) — ĐỔI ĐẦU"
			else
				State.AimPartMode = "Head"
				aimPartBtn.Text = "MỤC TIÊU: ĐẦU (HEAD) — ĐỔI NGƯỜI"
			end
		end)

		addToggleTo(pageAim, "AIM KHI BẮN / NGẮM", State.AimOnlyWhenAction, function(v)
			State.AimOnlyWhenAction = v
		end)

		local fovBar = Instance.new("Frame")
		fovBar.Size = UDim2.new(1, -4, 0, 32)
		fovBar.LayoutOrder = nextOrd()
		fovBar.BackgroundColor3 = Theme.BgCard
		fovBar.BorderSizePixel = 0
		fovBar.Parent = pageAim
		Instance.new("UICorner", fovBar).CornerRadius = UDim.new(0, 8)
		table.insert(themedCards, fovBar)

		local fovSubBtn = Instance.new("TextButton")
		fovSubBtn.Size = UDim2.new(0, 38, 0, 24)
		fovSubBtn.Position = UDim2.new(0, 4, 0.5, -12)
		fovSubBtn.BackgroundColor3 = Theme.BgBtnOff
		fovSubBtn.TextColor3 = Theme.TextPrimary
		applyFont(fovSubBtn, "BuilderSans", Enum.Font.SourceSansBold)
		fovSubBtn.TextSize = 14
		fovSubBtn.Text = "-"
		fovSubBtn.Parent = fovBar
		Instance.new("UICorner", fovSubBtn).CornerRadius = UDim.new(0, 6)

		local fovTextLbl = Instance.new("TextLabel")
		fovTextLbl.Size = UDim2.new(1, -88, 1, 0)
		fovTextLbl.Position = UDim2.new(0, 44, 0, 0)
		fovTextLbl.BackgroundTransparency = 1
		fovTextLbl.TextColor3 = Theme.TextPrimary
		applyFont(fovTextLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		fovTextLbl.TextSize = 11
		fovTextLbl.Text = "FOV: " .. tostring(State.AimFov)
		fovTextLbl.Parent = fovBar

		local fovAddBtn = Instance.new("TextButton")
		fovAddBtn.Size = UDim2.new(0, 38, 0, 24)
		fovAddBtn.Position = UDim2.new(1, -42, 0.5, -12)
		fovAddBtn.BackgroundColor3 = Theme.BgBtnOff
		fovAddBtn.TextColor3 = Theme.TextPrimary
		applyFont(fovAddBtn, "BuilderSans", Enum.Font.SourceSansBold)
		fovAddBtn.TextSize = 14
		fovAddBtn.Text = "+"
		fovAddBtn.Parent = fovBar
		Instance.new("UICorner", fovAddBtn).CornerRadius = UDim.new(0, 6)

		local function setFovVal(n)
			State.AimFov = math.clamp(n, 50, 420)
			fovTextLbl.Text = "FOV: " .. tostring(State.AimFov)
			fovCircle.Size = UDim2.new(0, State.AimFov * 2, 0, State.AimFov * 2)
		end
		fovSubBtn.MouseButton1Click:Connect(function() setFovVal(State.AimFov - 25) end)
		fovAddBtn.MouseButton1Click:Connect(function() setFovVal(State.AimFov + 25) end)

		addToggleTo(pageAim, "HIỆN VÒNG FOV", State.ShowFovCircle, function(v)
			State.ShowFovCircle = v
			fovCircle.Visible = v and State.AimEnabled
		end)

		addToggleTo(pageAim, "BẮN LIÊN THANH LIÊN TỤC", State.RapidFire, function(v)
			State.RapidFire = v
		end)

		addToggleTo(pageAim, "VÔ HẠN ĐẠN (INF AMMO)", State.InfiniteAmmo, function(v)
			State.InfiniteAmmo = v
		end)

		addToggleTo(pageAim, "AUTO KILL MỤC TIÊU", State.AutoKill, function(v)
			State.AutoKill = v
		end)

		addToggleTo(pageAim, "MỞ RỘNG HITBOX", State.HitboxEnabled, function(v)
			State.HitboxEnabled = v
			updateHitboxes({})
		end)

		-- TAB 2: ESP & RADAR
		addToggleTo(pageEsp, "ESP TỔNG", State.EspEnabled, function(v)
			State.EspEnabled = v
			if not v then clearAllVisuals() end
		end)

		addToggleTo(pageEsp, "ESP DÂY TRÊN TRỜI (FF)", State.EspSkyLine, function(v)
			State.EspSkyLine = v
		end)

		addToggleTo(pageEsp, "ESP KHUNG (HIGHLIGHT)", State.EspBox, function(v)
			State.EspBox = v
		end)

		addToggleTo(pageEsp, "ESP THANH MÁU (HP)", State.EspHealth, function(v)
			State.EspHealth = v
		end)

		addToggleTo(pageEsp, "ESP SKELETON (XƯƠNG)", State.EspSkeleton, function(v)
			State.EspSkeleton = v
		end)

		addToggleTo(pageEsp, "RADAR ĐỊNH VỊ ĐỊCH", State.RadarEnabled, function(v)
			State.RadarEnabled = v
			radarFrame.Visible = v
		end)

		addToggleTo(pageEsp, "LỌC ĐỒNG ĐỘI (TEAM)", State.AimTeamCheck, function(v)
			State.AimTeamCheck = v
			State.EspTeamCheck = v
		end)

		-- TAB 3: DI CHUYỂN
		addToggleTo(pageMove, "NHẢY VÔ HẠN (INF JUMP)", State.InfJump, function(v)
			State.InfJump = v
		end)

		addToggleTo(pageMove, "TĂNG TỐC CHẠY (SPEED)", State.WalkSpeedBoost, function(v)
			State.WalkSpeedBoost = v
		end)

		addToggleTo(pageMove, "XUYÊN TƯỜNG (NOCLIP)", State.NoClip, function(v)
			State.NoClip = v
		end)

		-- ====================================================================
		-- TAB 4: THÔNG TIN NGƯỜI CHƠI + ĐẶT HOTKEY MỞ MENU + ĐỔI MÀU GIAO DIỆN
		-- ====================================================================
		local profileCard = Instance.new("Frame")
		profileCard.Size = UDim2.new(1, -4, 0, 74)
		profileCard.LayoutOrder = nextOrd()
		profileCard.BackgroundColor3 = Theme.BgCard
		profileCard.BorderSizePixel = 0
		profileCard.Parent = pageInfo
		Instance.new("UICorner", profileCard).CornerRadius = UDim.new(0, 10)
		table.insert(themedCards, profileCard)

		local pAvatar = Instance.new("ImageLabel")
		pAvatar.Size = UDim2.new(0, 52, 0, 52)
		pAvatar.Position = UDim2.new(0, 10, 0.5, -26)
		pAvatar.BackgroundColor3 = Theme.BgMain
		pAvatar.Image = Config.AvatarImage
		pAvatar.Parent = profileCard
		Instance.new("UICorner", pAvatar).CornerRadius = UDim.new(1, 0)

		local pName = Instance.new("TextLabel")
		pName.Size = UDim2.new(1, -74, 0, 20)
		pName.Position = UDim2.new(0, 70, 0, 14)
		pName.BackgroundTransparency = 1
		pName.TextColor3 = Theme.AccentBright
		applyFont(pName, "BuilderSans", Enum.Font.SourceSansBold)
		pName.TextSize = 13
		pName.TextXAlignment = Enum.TextXAlignment.Left
		pName.Text = (LocalPlayer.DisplayName or LocalPlayer.Name) .. " (@" .. LocalPlayer.Name .. ")"
		pName.Parent = profileCard

		local pId = Instance.new("TextLabel")
		pId.Size = UDim2.new(1, -74, 0, 18)
		pId.Position = UDim2.new(0, 70, 0, 36)
		pId.BackgroundTransparency = 1
		pId.TextColor3 = Theme.TextSub
		applyFont(pId, "RobotoMedium", Enum.Font.SourceSans)
		pId.TextSize = 11
		pId.TextXAlignment = Enum.TextXAlignment.Left
		pId.Text = "UserId: " .. tostring(LocalPlayer.UserId) .. " • Key: " .. tostring(_ENV.ActiveFpsPixelKey or "Active")
		pId.Parent = profileCard

		-- Nút đặt Hotkey mở/đóng Menu
		local hotkeyBtn = Instance.new("TextButton")
		hotkeyBtn.Size = UDim2.new(1, -4, 0, 34)
		hotkeyBtn.LayoutOrder = nextOrd()
		hotkeyBtn.BackgroundColor3 = Theme.BgCard
		hotkeyBtn.TextColor3 = Theme.Amber
		hotkeyBtn.BorderSizePixel = 0
		applyFont(hotkeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		hotkeyBtn.TextSize = 11
		hotkeyBtn.Text = "PHÍM TẮT MỞ MENU: [" .. (State.MenuToggleKey and State.MenuToggleKey.Name or "RightShift") .. "] — BẤM ĐỔI"
		hotkeyBtn.Parent = pageInfo
		Instance.new("UICorner", hotkeyBtn).CornerRadius = UDim.new(0, 8)
		table.insert(themedCards, hotkeyBtn)

		hotkeyBtn.MouseButton1Click:Connect(function()
			if isBindingHotkey then return end
			isBindingHotkey = true
			hotkeyBtn.Text = "NHẤN PHÍM BẤT KỲ TRÊN BÀN PHÍM..."
			hotkeyBtn.TextColor3 = Theme.Emerald

			local conn
			conn = UserInputService.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
					State.MenuToggleKey = input.KeyCode
					saveUserSettings()
					hotkeyBtn.Text = "PHÍM TẮT MỞ MENU: [" .. input.KeyCode.Name .. "] — BẤM ĐỔI"
					hotkeyBtn.TextColor3 = Theme.Amber
					task.defer(function()
						isBindingHotkey = false
					end)
					if conn then conn:Disconnect() end
				end
			end)
		end)

		-- Nút đổi bảng màu giao diện tùy chỉnh
		local colorThemeBtn = Instance.new("TextButton")
		colorThemeBtn.Size = UDim2.new(1, -4, 0, 34)
		colorThemeBtn.LayoutOrder = nextOrd()
		colorThemeBtn.BackgroundColor3 = Theme.BgCard
		colorThemeBtn.TextColor3 = Theme.AccentBright
		colorThemeBtn.BorderSizePixel = 0
		applyFont(colorThemeBtn, "BuilderSans", Enum.Font.SourceSansBold)
		colorThemeBtn.TextSize = 11
		colorThemeBtn.Text = "MÀU GIAO DIỆN: " .. ThemePresets[State.ThemeIndex].Name
		colorThemeBtn.Parent = pageInfo
		Instance.new("UICorner", colorThemeBtn).CornerRadius = UDim.new(0, 8)
		table.insert(themedCards, colorThemeBtn)

		local function refreshLiveTheme()
			local curPreset = ThemePresets[State.ThemeIndex] or ThemePresets[1]
			panel.BackgroundColor3 = Theme.BgMain
			header.BackgroundColor3 = Theme.BgSidebar
			sidebar.BackgroundColor3 = Theme.BgSidebar
			radarFrame.BackgroundColor3 = Theme.BgMain
			circleToggleBtn.BackgroundColor3 = Theme.BgMain

			stroke.Color = Theme.Accent
			fovStroke.Color = Theme.Accent
			radarStroke.Color = Theme.Accent
			circleStroke.Color = Theme.Accent

			titleLbl.TextColor3 = Theme.AccentBright
			pName.TextColor3 = Theme.AccentBright
			aimPartBtn.TextColor3 = Theme.AccentBright
			colorThemeBtn.TextColor3 = Theme.AccentBright
			colorThemeBtn.Text = "MÀU GIAO DIỆN: " .. curPreset.Name

			for _, item in ipairs(themedCards) do
				if item and item.Parent then
					item.BackgroundColor3 = Theme.BgCard
				end
			end
			for k, b in pairs(tabButtons) do
				if k == activeTabKey then
					b.BackgroundColor3 = Theme.Accent
					b.TextColor3 = Theme.DarkText
				end
			end
		end

		colorThemeBtn.MouseButton1Click:Connect(function()
			local nextIdx = (State.ThemeIndex % #ThemePresets) + 1
			applyThemePreset(nextIdx)
			saveUserSettings()
			refreshLiveTheme()
		end)

		local function addInfoRow(textStr)
			local row = Instance.new("TextLabel")
			row.Size = UDim2.new(1, -4, 0, 28)
			row.LayoutOrder = nextOrd()
			row.BackgroundColor3 = Theme.BgCard
			row.TextColor3 = Theme.TextPrimary
			applyFont(row, "RobotoMedium", Enum.Font.SourceSansBold)
			row.TextSize = 11
			row.Text = "  " .. textStr
			row.TextXAlignment = Enum.TextXAlignment.Left
			row.Parent = pageInfo
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
			table.insert(themedCards, row)
			return row
		end

		local teamLbl = addInfoRow("Đội hiện tại: Tự do / Không đội")
		local statsLbl = addInfoRow("Máu: 100/100 | Pos: 0, 0, 0")
		local serverLbl = addInfoRow("Số người chơi: " .. tostring(#Players:GetPlayers()) .. " | PlaceId: " .. tostring(game.PlaceId))

		-- Cập nhật dữ liệu Tab Thông Tin ngay lập tức khi mở menu
		local function updatePlayerInfoNow()
			local ch = LocalPlayer.Character
			local hm = ch and ch:FindFirstChildOfClass("Humanoid")
			local rt = ch and ch:FindFirstChild("HumanoidRootPart")
			teamLbl.Text = "  Đội hiện tại: " .. tostring(LocalPlayer.Team and LocalPlayer.Team.Name or "Tự do / Không đội")
			if hm and rt then
				statsLbl.Text = string.format(
					"  Máu: %d/%d | Pos: %d, %d, %d",
					math.floor(hm.Health),
					math.floor(hm.MaxHealth),
					math.floor(rt.Position.X),
					math.floor(rt.Position.Y),
					math.floor(rt.Position.Z)
				)
			else
				statsLbl.Text = "  Máu: Đang hồi sinh... | PlaceId: " .. tostring(game.PlaceId)
			end
			serverLbl.Text = string.format("  Người chơi: %d | Key: %s", #Players:GetPlayers(), tostring(_ENV.ActiveFpsPixelKey or "OK"))
		end
		updatePlayerInfoNow()

		-- Lắng nghe phím tắt (Hotkey) để ẩn/hiện Menu bất kỳ lúc nào
		if _ENV.DuyAhFpsHotkeyConn then
			pcall(function() _ENV.DuyAhFpsHotkeyConn:Disconnect() end)
		end
		_ENV.DuyAhFpsHotkeyConn = UserInputService.InputBegan:Connect(function(input, gp)
			if isBindingHotkey or gp then return end
			if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == State.MenuToggleKey then
				if panel and panel.Parent then
					setMenuVisible(not panel.Visible)
				end
			end
		end)

		if not _ENV.DuyAhFpsPixelProLoopV2 then
			_ENV.DuyAhFpsPixelProLoopV2 = true
			local cachedTargets = {}
			local lastScan = 0

			RunService.RenderStepped:Connect(function()
				if not _ENV.DuyAhFpsPixelProOpen then return end

				local tNow = os.clock()
				if tNow - lastScan >= 0.12 then
					lastScan = tNow
					pcall(function()
						cachedTargets = collectAllTargets(State.AimTeamCheck)
						refreshEspAndRadar(cachedTargets, radarFrame)
						updateHitboxes(cachedTargets)
						updatePlayerInfoNow()
					end)
				end

				pcall(function()
					applyWeaponMods()
					if State.AutoKill then
						runAutoKillStep(cachedTargets)
					else
						runAimbotFrame(cachedTargets)
					end

					local ch = LocalPlayer.Character
					if ch then
						local hm = ch:FindFirstChildOfClass("Humanoid")
						if hm and State.WalkSpeedBoost then
							hm.WalkSpeed = State.WalkSpeedVal
						end
						if State.NoClip then
							for _, part in ipairs(ch:GetDescendants()) do
								if part:IsA("BasePart") then
									part.CanCollide = false
								end
							end
						end
					end
				end)
			end)
		end
	end

	-- ========================================================================
	-- HỆ THỐNG KEY: TỰ ĐIỀN KEY ĐÃ LƯU VÀO Ô NHẬP & HIỆN NÚT CONTINUE MỖI LẦN CHẠY
	-- ========================================================================
	local createKeyModal

	local function startKeyWatchdog(uiParent, activeKey)
		_ENV.ActiveFpsPixelKey = activeKey
		if _ENV.FpsPixelWatchdogProV2 then return end
		_ENV.FpsPixelWatchdogProV2 = true

		task.spawn(function()
			while task.wait(Config.SyncIntervalSeconds) do
				local curKey = _ENV.ActiveFpsPixelKey
				if not curKey then break end
				local okValid, reason = verifyKey(curKey, false)
				if not okValid then
					clearSavedKey()
					State.AimEnabled = false
					State.EspEnabled = false
					State.RadarEnabled = false
					State.AutoKill = false
					clearAllVisuals()
					_ENV.DuyAhFpsPixelProOpen = false
					_ENV.FpsPixelWatchdogProV2 = false
					local oldMenu = uiParent:FindFirstChild("DuyAhFpsPixelProGui")
					if oldMenu then oldMenu:Destroy() end
					createKeyModal(uiParent, "Key hết hạn/thu hồi: " .. reason, "", true, false)
					break
				end
			end
		end)
	end

	createKeyModal = function(uiParent, statusMsg, prefillKey, isErr, hasSavedReady)
		local oldKeyGui = uiParent:FindFirstChild("DuyAhFpsPixelKeyProV2")
		if oldKeyGui then oldKeyGui:Destroy() end

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local w = isMobile and 332 or 396
		local h = isMobile and 262 or 274

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhFpsPixelKeyProV2"
		gui.ResetOnSpawn = false
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.DisplayOrder = 999999
		gui.Parent = uiParent

		local card = Instance.new("Frame")
		card.Name = "KeyCard"
		card.Size = UDim2.new(0, w, 0, h)
		card.Position = UDim2.new(0.5, -math.floor(w / 2), 0.5, -math.floor(h / 2))
		card.BackgroundColor3 = Theme.BgMain
		card.BackgroundTransparency = 0.03
		card.BorderSizePixel = 0
		card.Active = false
		card.Draggable = false
		card.Parent = gui
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.6
		st.Color = Theme.Accent
		st.Parent = card

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -28, 0, 24)
		titleLbl.Position = UDim2.new(0, 14, 0, 12)
		titleLbl.BackgroundTransparency = 1
		titleLbl.TextColor3 = Theme.AccentBright
		applyFont(titleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		titleLbl.TextSize = 18
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.Text = Config.BrandName
		titleLbl.Parent = card

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(1, -28, 0, 16)
		subLbl.Position = UDim2.new(0, 14, 0, 36)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Theme.TextSub
		applyFont(subLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		subLbl.TextSize = 11
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.Text = Config.BrandSub
		subLbl.Parent = card

		local statusBox = Instance.new("Frame")
		statusBox.Size = UDim2.new(1, -28, 0, 32)
		statusBox.Position = UDim2.new(0, 14, 0, 62)
		statusBox.BackgroundColor3 = Theme.BgCard
		statusBox.BorderSizePixel = 0
		statusBox.Parent = card
		Instance.new("UICorner", statusBox).CornerRadius = UDim.new(0, 8)

		local statusStroke = Instance.new("UIStroke")
		statusStroke.Thickness = 1
		statusStroke.Color = isErr and Theme.ErrorBorder or (hasSavedReady and Theme.Emerald or Theme.Accent)
		statusStroke.Parent = statusBox

		local statusLbl = Instance.new("TextLabel")
		statusLbl.Size = UDim2.new(1, -16, 1, 0)
		statusLbl.Position = UDim2.new(0, 8, 0, 0)
		statusLbl.BackgroundTransparency = 1
		statusLbl.TextColor3 = isErr and Theme.ErrorText or (hasSavedReady and Theme.Emerald or Theme.TextPrimary)
		applyFont(statusLbl, "RobotoMedium", Enum.Font.SourceSans)
		statusLbl.TextSize = 12
		statusLbl.TextXAlignment = Enum.TextXAlignment.Left
		statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
		statusLbl.Text = statusMsg or "Nhập Key 1 lần, lần sau bấm CONTINUE để mở."
		statusLbl.Parent = statusBox

		local inputFrame = Instance.new("Frame")
		inputFrame.Size = UDim2.new(1, -28, 0, 44)
		inputFrame.Position = UDim2.new(0, 14, 0, 104)
		inputFrame.BackgroundColor3 = Theme.BgSidebar
		inputFrame.BorderSizePixel = 0
		inputFrame.ZIndex = 4
		inputFrame.Parent = card
		Instance.new("UICorner", inputFrame).CornerRadius = UDim.new(0, 10)

		local keyInput = Instance.new("TextBox")
		keyInput.Name = "FpsKeyBox"
		keyInput.Size = UDim2.new(1, -68, 1, 0)
		keyInput.Position = UDim2.new(0, 12, 0, 0)
		keyInput.BackgroundTransparency = 1
		keyInput.TextColor3 = Theme.TextPrimary
		keyInput.PlaceholderColor3 = Theme.TextSub
		keyInput.PlaceholderText = "DUYAH-VNX-XXXXX"
		keyInput.Text = prefillKey or ""
		keyInput.ClearTextOnFocus = false
		keyInput.MultiLine = false
		keyInput.TextEditable = true
		keyInput.Active = true
		keyInput.ZIndex = 6
		applyFont(keyInput, "RobotoMedium", Enum.Font.SourceSansBold)
		keyInput.TextSize = 13
		keyInput.TextXAlignment = Enum.TextXAlignment.Left
		keyInput.Parent = inputFrame

		local clearBtn = Instance.new("TextButton")
		clearBtn.Size = UDim2.new(0, 48, 0, 28)
		clearBtn.Position = UDim2.new(1, -54, 0.5, -14)
		clearBtn.BackgroundColor3 = Theme.BgBtnOff
		clearBtn.TextColor3 = Theme.TextPrimary
		clearBtn.ZIndex = 7
		applyFont(clearBtn, "BuilderSans", Enum.Font.SourceSansBold)
		clearBtn.TextSize = 11
		clearBtn.Text = "XÓA"
		clearBtn.Parent = inputFrame
		Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 6)

		local btnRow = Instance.new("Frame")
		btnRow.Size = UDim2.new(1, -28, 0, 44)
		btnRow.Position = UDim2.new(0, 14, 0, 160)
		btnRow.BackgroundTransparency = 1
		btnRow.Parent = card

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.42, -5, 1, 0)
		getKeyBtn.Position = UDim2.new(0, 0, 0, 0)
		getKeyBtn.BackgroundColor3 = Theme.BgBtnOff
		getKeyBtn.TextColor3 = Theme.AccentBright
		applyFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "LẤY KEY"
		getKeyBtn.Parent = btnRow
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local openBtn = Instance.new("TextButton")
		openBtn.Size = UDim2.new(0.58, -5, 1, 0)
		openBtn.Position = UDim2.new(0.42, 5, 0, 0)
		openBtn.BackgroundColor3 = hasSavedReady and Theme.Emerald or Theme.Accent
		openBtn.TextColor3 = Theme.DarkText
		applyFont(openBtn, "BuilderSans", Enum.Font.SourceSansBold)
		openBtn.TextSize = 13
		openBtn.Text = hasSavedReady and "CONTINUE" or "MỞ MENU"
		openBtn.Parent = btnRow
		Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 10)

		local footerLbl = Instance.new("TextLabel")
		footerLbl.Size = UDim2.new(1, -28, 0, 20)
		footerLbl.Position = UDim2.new(0, 14, 1, -28)
		footerLbl.BackgroundTransparency = 1
		footerLbl.TextColor3 = Theme.TextSub
		applyFont(footerLbl, "RobotoMedium", Enum.Font.SourceSans)
		footerLbl.TextSize = 11
		footerLbl.Text = "Phím mở Menu: [" .. (State.MenuToggleKey and State.MenuToggleKey.Name or "RightShift") .. "] • Lưu Key sẵn"
		footerLbl.Parent = card

		inputFrame.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
				task.defer(function()
					pcall(function() keyInput:CaptureFocus() end)
				end)
			end
		end)

		clearBtn.MouseButton1Click:Connect(function()
			keyInput.Text = ""
			clearSavedKey()
			openBtn.Text = "MỞ MENU"
			openBtn.BackgroundColor3 = Theme.Accent
			statusLbl.Text = "Đã xóa Key lưu sẵn. Nhập Key mới để tiếp tục."
			statusStroke.Color = Theme.Accent
			statusLbl.TextColor3 = Theme.TextSub
		end)

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				statusLbl.Text = "Đã copy link lấy Key! Mở trình duyệt làm nhiệm vụ."
			else
				statusLbl.Text = "Link: " .. Config.GetKeyWebUrl
			end
			statusStroke.Color = Theme.Accent
			statusLbl.TextColor3 = Theme.AccentBright
		end)

		local busy = false
		openBtn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			openBtn.Text = "ĐANG XÁC MINH..."

			local cleaned = string.upper(trimStr(keyInput.Text))
			local isNewEntry = not (hasSavedReady and cleaned == string.upper(trimStr(prefillKey)))
			local valid, msg = verifyKey(cleaned, isNewEntry)
			if not valid then
				clearSavedKey()
				keyInput.Text = ""
				statusLbl.Text = msg
				statusStroke.Color = Theme.ErrorBorder
				statusLbl.TextColor3 = Theme.ErrorText
				openBtn.Text = "MỞ MENU"
				openBtn.BackgroundColor3 = Theme.Accent
				busy = false
				return
			end

			saveKey(cleaned)
			registerDevice(cleaned)
			startKeyWatchdog(uiParent, cleaned)
			statusLbl.Text = "Key hợp lệ! Đang khởi chạy Menu..."
			statusStroke.Color = Theme.Emerald
			statusLbl.TextColor3 = Theme.Emerald
			task.wait(0.15)
			gui:Destroy()
			playLoadingScreen(uiParent, function()
				openFpsMenu(uiParent)
			end)
		end)
	end

	task.spawn(function()
		local uiParent = getUiContainer()
		if not uiParent then return end

		-- Mỗi lần chạy script đều hiện bảng Key với Key đã lưu sẵn trong ô nhập và nút CONTINUE
		local saved = loadSavedKey()
		if saved and saved ~= "" then
			createKeyModal(uiParent, "Key đã lưu sẵn! Bấm CONTINUE để mở Menu.", saved, false, true)
		else
			createKeyModal(uiParent, "Nhập Key 1 lần, lần sau tự điền sẵn & bấm CONTINUE.", "", false, false)
		end
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Lỗi khởi động FPS Pixel Pro V2:", bootErr)
end
