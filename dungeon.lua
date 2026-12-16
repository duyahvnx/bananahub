-- ============================================================================
-- DUYAH VNX • KAITUN DUNGEON (SINGLE-RUN ONCE + RGB LONG-PILL MENU + AVATAR CARD)
-- ============================================================================
local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local Workspace = game:GetService("Workspace")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	-- Cấu hình Kaitun Dungeon của bạn (giữ nguyên tên field)
	getgenv().Config = {
		Owner = " ",
		Helper = {" "},

		SelectWeapon = "Melee", -- Sword
		MethodTween = true,
		DungeonMode = "Easy", -- Easy / Hard / Challenge
		StopFloor = 20,
		PickCard = "Melee", -- Melee / Sword

		AutoRandomFruit = false,
		AutoStoreFruit = false,
		BoostFPS = false,
	}

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "Kaitun Dungeon • RGB Live Hub",
		FallbackLogoUrl = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg",

		DungeonUrl = "https://raw.githubusercontent.com/tawaix/TrashHub/refs/heads/main/Dungeon.lua",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/dungeon.lua",

		PresetKey = "",
		DungeonLoadDelaySeconds = 20,

		-- Chỉ chạy script chính (Dungeon.lua) 1 lần đầu tiên cho mỗi lần mở game / phiên chạy
		-- Khi chuyển map / vào lại map, chỉ chạy lại Loading + Menu/Card của DuyAh VNX (không gọi lại Dungeon.lua lần 2)
		RunDungeonScriptOnlyOnce = true,
		DungeonOnceFlagKey = "DuyAhVNX_DungeonExecuted_Once_v1",

		Theme = {
			CardBg = Color3.fromRGB(10, 13, 24),
			TileBg = Color3.fromRGB(16, 21, 38),
			PanelBg = Color3.fromRGB(21, 27, 48),
			InputBg = Color3.fromRGB(14, 19, 34),
			PrimaryAccent = Color3.fromRGB(56, 189, 248),
			SecondaryAccent = Color3.fromRGB(244, 114, 182),
			GoldAccent = Color3.fromRGB(250, 204, 21),
			BeliColor = Color3.fromRGB(52, 211, 153),
			FragColor = Color3.fromRGB(192, 132, 252),
			HpColor = Color3.fromRGB(248, 113, 113),
			TextMain = Color3.fromRGB(248, 250, 252),
			TextSub = Color3.fromRGB(148, 163, 184),
			BtnLaunchBg = Color3.fromRGB(14, 165, 233),
			BtnLaunchText = Color3.fromRGB(255, 255, 255)
		},

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",

		SaveFileName = "duyah_firebase_key.json",
		SessionFileName = "duyah_active_session.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		EnforceDeviceLimit = true
	}

	local function trimKey(val)
		return tostring(val or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function getDungeonCfg()
		if type(getgenv().Config) == "table" then
			_ENV.Config = getgenv().Config
			return getgenv().Config
		end
		if type(_ENV.Config) == "table" then
			getgenv().Config = _ENV.Config
			return _ENV.Config
		end
		return {}
	end

	local function getPresetKey()
		local uKey = trimKey(_ENV.UserFirebaseKey)
		if uKey ~= "" then return uKey end

		local gKey = trimKey(_ENV.Key or (_G and _G.Key))
		if gKey ~= "" and string.lower(gKey) ~= "bananahubcrackedbyx2rune" then
			_ENV.UserFirebaseKey = gKey
			return gKey
		end

		local cKey = trimKey(Config.PresetKey)
		if cKey ~= "" then return cKey end
		return nil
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

	local function formatSessionTime(sec)
		local s = math.max(0, math.floor(sec or 0))
		local hrs = math.floor(s / 3600)
		local mins = math.floor((s % 3600) / 60)
		local secs = s % 60
		return string.format("0day, %dhrs, %dmin, %dsec", hrs, mins, secs)
	end

	local function applySafeFont(guiObj, primaryName, fallbackEnum)
		local ok = pcall(function()
			guiObj.Font = Enum.Font[primaryName]
		end)
		if not ok then
			guiObj.Font = fallbackEnum or Enum.Font.SourceSansBold
		end
	end

	local function attachRgbBorder(targetGui, thickness, speedStep)
		if not targetGui then return nil end
		local stroke = Instance.new("UIStroke")
		stroke.Thickness = thickness or 2
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Color = Color3.fromRGB(255, 255, 255)
		stroke.Parent = targetGui

		local grad = Instance.new("UIGradient")
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 59, 107)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(250, 204, 21)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(52, 211, 153)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(56, 189, 248)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(192, 132, 252))
		})
		grad.Parent = stroke

		local step = speedStep or 3
		task.spawn(function()
			local rot = 0
			while targetGui and targetGui.Parent and stroke and stroke.Parent do
				rot = (rot + step) % 360
				grad.Rotation = rot
				task.wait(0.04)
			end
		end)

		return stroke
	end

	local function getExecutorContainers()
		local list, seen = {}, {}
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
		return http_request or (syn and syn.request) or request or (http and http.request)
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

	local function resolvePlayerAvatarAsset()
		local lp = Players.LocalPlayer
		if lp and lp.UserId and lp.UserId > 0 then
			local okThumb, content = pcall(function()
				return Players:GetUserThumbnailAsync(
					lp.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size150x150
				)
			end)
			if okThumb and type(content) == "string" and #content > 0 then
				return content
			end
			return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(lp.UserId) .. "&w=150&h=150"
		end

		local url = trimKey(Config.FallbackLogoUrl)
		if url ~= "" then
			local getAssetFn = getcustomasset or getsynasset
			if type(getAssetFn) == "function" and type(writefile) == "function" then
				local okImg, raw = pcall(function() return game:HttpGet(url, true) end)
				if okImg and type(raw) == "string" and #raw > 200 then
					local cacheFile = "duyah_vnx_fallback_avt.jpg"
					if pcall(writefile, cacheFile, raw) then
						local okAsset, assetUri = pcall(getAssetFn, cacheFile)
						if okAsset and type(assetUri) == "string" and #assetUri > 0 then
							return assetUri
						end
					end
				end
			end
		end
		return nil
	end

	local function setScreenBlur(enabled, targetSize)
		pcall(function()
			local blur = Lighting:FindFirstChild("DuyAhScreenBlur")
			if enabled then
				if not blur then
					blur = Instance.new("BlurEffect")
					blur.Name = "DuyAhScreenBlur"
					blur.Size = 0
					blur.Parent = Lighting
				end
				TweenService:Create(blur, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = targetSize or 16
				}):Play()
			elseif blur then
				local tw = TweenService:Create(blur, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = 0
				})
				tw:Play()
				tw.Completed:Connect(function()
					if blur and blur.Parent and blur.Size <= 0.1 then blur:Destroy() end
				end)
			end
		end)
	end

	-- Nhận diện phiên Roblox hiện tại (giữ trạng thái khi đổi map / vào lại map, reset khi thoát hẳn game)
	local function getCurrentClientBootToken()
		local bootApprox = math.floor(os.time() - time())
		local lp = Players.LocalPlayer
		local uid = lp and tostring(lp.UserId) or "0"
		return uid, bootApprox
	end

	local function isSameClientBoot(savedUid, savedBoot)
		local uid, bootApprox = getCurrentClientBootToken()
		return tostring(savedUid or "") == uid and math.abs(bootApprox - (tonumber(savedBoot) or 0)) <= 15
	end

	local function markSessionVerified(cleanedKey)
		_ENV.SessionVerifiedKey = cleanedKey
		_ENV.ActiveVerifiedKey = cleanedKey
		if type(writefile) == "function" then
			local uid, bootApprox = getCurrentClientBootToken()
			pcall(function()
				writefile(Config.SessionFileName, HttpService:JSONEncode({
					key = cleanedKey,
					uid = uid,
					bootApprox = bootApprox,
					updatedAt = os.time()
				}))
			end)
		end
	end

	local function clearSessionVerified()
		_ENV.SessionVerifiedKey = nil
		_ENV.ActiveVerifiedKey = nil
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SessionFileName) then delfile(Config.SessionFileName) end
			end)
		end
	end

	local function getActiveVerifiedSessionKey()
		local envSess = trimKey(_ENV.SessionVerifiedKey)
		if envSess ~= "" then
			return envSess
		end

		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				return isfile(Config.SessionFileName) and readfile(Config.SessionFileName) or nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
				if okDec and type(data) == "table" and type(data.key) == "string" then
					local savedKey = trimKey(data.key)
					if savedKey ~= "" and isSameClientBoot(data.uid, data.bootApprox) then
						_ENV.SessionVerifiedKey = savedKey
						return savedKey
					end
				end
			end
		end
		return nil
	end

	-- Kiểm tra xem Dungeon.lua đã chạy 1 lần đầu tiên trong phiên mở Roblox này chưa
	local function hasDungeonAlreadyExecutedInSession()
		if not Config.RunDungeonScriptOnlyOnce then
			return false
		end
		if _ENV[Config.DungeonOnceFlagKey] == true then
			return true
		end
		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				return isfile(Config.SessionFileName) and readfile(Config.SessionFileName) or nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
				if okDec and type(data) == "table" and data.dungeonRanOnce == true and isSameClientBoot(data.uid, data.bootApprox) then
					_ENV[Config.DungeonOnceFlagKey] = true
					return true
				end
			end
		end
		return false
	end

	local function markDungeonExecutedInSession()
		_ENV[Config.DungeonOnceFlagKey] = true
		if type(writefile) == "function" then
			local uid, bootApprox = getCurrentClientBootToken()
			local existingKey = getActiveVerifiedSessionKey() or trimKey(_ENV.UserFirebaseKey) or ""
			pcall(function()
				writefile(Config.SessionFileName, HttpService:JSONEncode({
					key = existingKey,
					uid = uid,
					bootApprox = bootApprox,
					dungeonRanOnce = true,
					updatedAt = os.time()
				}))
			end)
		end
	end

	local function isInDungeonArea()
		local lp = Players.LocalPlayer
		local pg = lp and lp:FindFirstChild("PlayerGui")
		if pg then
			for _, gui in ipairs(pg:GetDescendants()) do
				if gui:IsA("TextLabel") or gui:IsA("TextButton") then
					local txt = string.lower(tostring(gui.Text or ""))
					if txt:find("floor", 1, true)
						or txt:find("dungeon active", 1, true)
						or txt:find("hầm ngục", 1, true)
						or txt:find("mô phỏng", 1, true)
						or txt:find("tải tầng", 1, true)
					then
						return true
					end
				end
			end
		end
		for _, folder in ipairs(Workspace:GetChildren()) do
			local n = string.lower(tostring(folder.Name or ""))
			if n:find("dungeon", 1, true) then
				return true
			end
		end
		return false
	end

	local function selectMarinesTeam()
		local lp = Players.LocalPlayer
		if not lp then return false end
		if lp.Team and string.lower(tostring(lp.Team.Name)) == "marines" then
			return true
		end

		pcall(function()
			local rem = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
			local commF = rem and rem:FindFirstChild("CommF_")
			if commF and commF:IsA("RemoteFunction") then
				commF:InvokeServer("SetTeam", "Marines")
			end
		end)

		pcall(function()
			if firesignal and lp:FindFirstChild("PlayerGui") then
				for _, obj in ipairs(lp.PlayerGui:GetDescendants()) do
					if obj:IsA("TextButton") or obj:IsA("ImageButton") then
						local labelText = string.lower(tostring(obj:IsA("TextButton") and obj.Text or obj.Name or ""))
						if labelText:find("marine", 1, true) or labelText:find("hải quân", 1, true) then
							firesignal(obj.MouseButton1Click)
							firesignal(obj.Activated)
						end
					end
				end
			end
		end)

		local deadline = os.clock() + 6
		while os.clock() < deadline do
			if lp.Team and string.lower(tostring(lp.Team.Name)) == "marines" then
				return true
			end
			task.wait(0.25)
		end
		return lp.Team ~= nil
	end

	_ENV.DuyAhActionText = _ENV.DuyAhActionText or "Đang khởi tạo"
	_ENV.DuyAhCountdownText = _ENV.DuyAhCountdownText or ""
	_ENV.DuyAhRunClock = _ENV.DuyAhRunClock or os.clock()

	local function setActionState(actionStr, countdownStr)
		_ENV.DuyAhActionText = tostring(actionStr or "Đang chạy")
		_ENV.DuyAhCountdownText = tostring(countdownStr or "")
	end

	local function readLiveKaitunInfo()
		local cfg = getDungeonCfg()
		local lp = Players.LocalPlayer
		local char = lp and lp.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")

		local hpText = "0 / 0 HP (0%)"
		if hum and hum.MaxHealth and hum.MaxHealth > 0 then
			local curHp = math.max(0, math.floor(hum.Health))
			local maxHp = math.floor(hum.MaxHealth)
			local pct = math.clamp(math.floor((curHp / maxHp) * 100), 0, 100)
			hpText = formatNumber(curHp) .. " / " .. formatNumber(maxHp) .. " HP (" .. tostring(pct) .. "%)"
		end

		local detectedFloor = nil
		local detectedAction = tostring(_ENV.DuyAhActionText or "Đang chạy")
		local beliText = "$ ---"
		local fragText = "---"
		local bountyText = "---"

		if lp then
			local df = lp:FindFirstChild("Data")
			local ls = lp:FindFirstChild("leaderstats")
			local beliVal = (df and df:FindFirstChild("Beli") and df.Beli.Value) or (ls and ls:FindFirstChild("Beli") and ls.Beli.Value)
			local fragVal = (df and df:FindFirstChild("Fragments") and df.Fragments.Value) or (ls and ls:FindFirstChild("Fragments") and ls.Fragments.Value)
			local bVal = (df and df:FindFirstChild("Bounty/Honor") and df["Bounty/Honor"].Value) or (ls and ls:FindFirstChild("Bounty/Honor") and ls["Bounty/Honor"].Value)
			if beliVal ~= nil then beliText = "$ " .. formatNumber(beliVal) end
			if fragVal ~= nil then fragText = formatNumber(fragVal) end
			if bVal ~= nil then bountyText = formatNumber(bVal) end

			local pg = lp:FindFirstChild("PlayerGui")
			if pg then
				for _, obj in ipairs(pg:GetDescendants()) do
					if obj:IsA("TextLabel") then
						local t = tostring(obj.Text or "")
						if t ~= "" and #t <= 95 then
							local f1 = t:match("[Ff]loor%s*[:%-•]?%s*(%d+)")
							local f2 = t:match("[Tt]ầng%s*[:%-•]?%s*(%d+)")
							local f3 = t:match("[Mm]àn%s*[:%-•]?%s*(%d+)")
							local numFound = tonumber(f1 or f2 or f3)
							if numFound and numFound > 0 and numFound <= 500 then
								detectedFloor = numFound
							end
							if t:find("Waiting for other players", 1, true)
								or t:find("Đánh", 1, true)
								or t:find("Dungeon active", 1, true)
								or t:find("Trùm Hầm Ngục", 1, true)
								or t:find("Đã Tải Tầng", 1, true)
							then
								if not t:find("DuyAh", 1, true) then
									detectedAction = t
								end
							end
						end
					end
				end
			end
		end

		local floorText = detectedFloor
			and ("Màn " .. tostring(detectedFloor) .. " / Dừng " .. tostring(cfg.StopFloor or 20))
			or ("Phòng chờ / Dừng " .. tostring(cfg.StopFloor or 20))

		local playerTitle = lp and (tostring(lp.DisplayName) .. " (@" .. tostring(lp.Name) .. ")") or "Player"
		local teamName = (lp and lp.Team and tostring(lp.Team.Name)) or "Chưa chọn"

		return {
			playerTitle = playerTitle,
			team = teamName,
			mode = tostring(cfg.DungeonMode or "Easy"),
			weapon = tostring(cfg.SelectWeapon or "Melee"),
			pickCard = tostring(cfg.PickCard or "Melee"),
			stopFloor = tostring(cfg.StopFloor or 20),
			hp = hpText,
			floor = floorText,
			action = detectedAction,
			countdown = tostring(_ENV.DuyAhCountdownText or ""),
			beli = beliText,
			fragments = fragText,
			bounty = bountyText,
			sessionStr = formatSessionTime(os.clock() - (_ENV.DuyAhRunClock or os.clock()))
		}
	end

	local function createInfoTile(parent, pos, size, borderColor, titleText, valueText, subText, valueColor)
		local tile = Instance.new("Frame")
		tile.Size = size
		tile.Position = pos
		tile.BackgroundColor3 = Config.Theme.TileBg
		tile.BackgroundTransparency = 0.04
		tile.BorderSizePixel = 0
		tile.Parent = parent
		Instance.new("UICorner", tile).CornerRadius = UDim.new(0, 12)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.4
		st.Color = borderColor
		st.Parent = tile

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -16, 0, 16)
		titleLbl.Position = UDim2.new(0, 8, 0, 6)
		titleLbl.BackgroundTransparency = 1
		titleLbl.TextColor3 = borderColor
		applySafeFont(titleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		titleLbl.TextSize = 10.5
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
		titleLbl.Text = titleText
		titleLbl.Parent = tile

		local valLbl = Instance.new("TextLabel")
		valLbl.Size = UDim2.new(1, -16, 0, 22)
		valLbl.Position = UDim2.new(0, 8, 0, 23)
		valLbl.BackgroundTransparency = 1
		valLbl.TextColor3 = valueColor or Config.Theme.TextMain
		applySafeFont(valLbl, "BuilderSans", Enum.Font.SourceSansBold)
		valLbl.TextSize = 14
		valLbl.TextXAlignment = Enum.TextXAlignment.Left
		valLbl.TextTruncate = Enum.TextTruncate.AtEnd
		valLbl.Text = valueText
		valLbl.Parent = tile

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(1, -16, 0, 14)
		subLbl.Position = UDim2.new(0, 8, 1, -18)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Config.Theme.TextSub
		applySafeFont(subLbl, "RobotoMedium", Enum.Font.SourceSans)
		subLbl.TextSize = 9.5
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.TextTruncate = Enum.TextTruncate.AtEnd
		subLbl.Text = subText
		subLbl.Parent = tile

		return { Value = valLbl, Sub = subLbl }
	end

	-- Menu dạng thanh dài l lung linh (RGB Long Pill) + Bảng Card to đẹp mắt
	local function createAvatarCardHud(avatarUri)
		local parentContainer = getPrimaryUiParent()
		if not parentContainer then return nil end

		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhAvatarCardGui")
			if old then old:Destroy() end
		end

		local hudGui = Instance.new("ScreenGui")
		hudGui.Name = "DuyAhAvatarCardGui"
		hudGui.ResetOnSpawn = false
		hudGui.IgnoreGuiInset = true
		hudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		hudGui.DisplayOrder = 2147483647
		hudGui.Parent = parentContainer

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local pillW = isMobile and 286 or 356
		local pillH = isMobile and 46 or 50

		-- Thanh menu dài l lung linh có viền RGB chạy vòng tròn & avatar nhân vật
		local menuPillBtn = Instance.new("TextButton")
		menuPillBtn.Name = "RgbLongMenuPill"
		menuPillBtn.Size = UDim2.new(0, pillW, 0, pillH)
		menuPillBtn.Position = UDim2.new(0.5, -math.floor(pillW / 2), 0, 12)
		menuPillBtn.BackgroundColor3 = Color3.fromRGB(10, 13, 25)
		menuPillBtn.BackgroundTransparency = 0.04
		menuPillBtn.BorderSizePixel = 0
		menuPillBtn.AutoButtonColor = false
		menuPillBtn.Text = ""
		menuPillBtn.Active = true
		menuPillBtn.Draggable = true
		menuPillBtn.Parent = hudGui
		Instance.new("UICorner", menuPillBtn).CornerRadius = UDim.new(1, 0)
		attachRgbBorder(menuPillBtn, 2.2, 3)

		local pillGradBg = Instance.new("UIGradient")
		pillGradBg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(22, 14, 42)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(10, 18, 36)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(28, 12, 38))
		})
		pillGradBg.Parent = menuPillBtn

		local avtRing = Instance.new("Frame")
		avtRing.Size = UDim2.new(0, pillH - 12, 0, pillH - 12)
		avtRing.Position = UDim2.new(0, 6, 0.5, -math.floor((pillH - 12) / 2))
		avtRing.BackgroundColor3 = Config.Theme.PanelBg
		avtRing.BorderSizePixel = 0
		avtRing.Parent = menuPillBtn
		Instance.new("UICorner", avtRing).CornerRadius = UDim.new(1, 0)
		attachRgbBorder(avtRing, 1.6, 5)

		if avatarUri then
			local avtImg = Instance.new("ImageLabel")
			avtImg.Size = UDim2.new(1, -2, 1, -2)
			avtImg.Position = UDim2.new(0, 1, 0, 1)
			avtImg.BackgroundTransparency = 1
			avtImg.Image = avatarUri
			avtImg.Parent = avtRing
			Instance.new("UICorner", avtImg).CornerRadius = UDim.new(1, 0)
		end

		local pillMainLbl = Instance.new("TextLabel")
		pillMainLbl.Size = UDim2.new(1, -(pillH + 74), 0, 20)
		pillMainLbl.Position = UDim2.new(0, pillH + 4, 0, 6)
		pillMainLbl.BackgroundTransparency = 1
		pillMainLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(pillMainLbl, "BuilderSans", Enum.Font.SourceSansBold)
		pillMainLbl.TextSize = isMobile and 12 or 13.5
		pillMainLbl.TextXAlignment = Enum.TextXAlignment.Left
		pillMainLbl.TextTruncate = Enum.TextTruncate.AtEnd
		pillMainLbl.Text = "✦ " .. Config.BrandName .. " • DUNGEON HUB"
		pillMainLbl.Parent = menuPillBtn

		local pillSubLbl = Instance.new("TextLabel")
		pillSubLbl.Size = UDim2.new(1, -(pillH + 74), 0, 15)
		pillSubLbl.Position = UDim2.new(0, pillH + 4, 0, 26)
		pillSubLbl.BackgroundTransparency = 1
		pillSubLbl.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(pillSubLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		pillSubLbl.TextSize = isMobile and 10 or 11
		pillSubLbl.TextXAlignment = Enum.TextXAlignment.Left
		pillSubLbl.TextTruncate = Enum.TextTruncate.AtEnd
		pillSubLbl.Text = "Chạm mở Card • Chạy 1 lần/phiên"
		pillSubLbl.Parent = menuPillBtn

		local pillTagBtn = Instance.new("TextLabel")
		pillTagBtn.Size = UDim2.new(0, 62, 0, 26)
		pillTagBtn.Position = UDim2.new(1, -70, 0.5, -13)
		pillTagBtn.BackgroundColor3 = Color3.fromRGB(24, 32, 56)
		pillTagBtn.TextColor3 = Config.Theme.GoldAccent
		applySafeFont(pillTagBtn, "BuilderSans", Enum.Font.SourceSansBold)
		pillTagBtn.TextSize = 11
		pillTagBtn.Text = "CARD ▾"
		pillTagBtn.Parent = menuPillBtn
		Instance.new("UICorner", pillTagBtn).CornerRadius = UDim.new(1, 0)

		-- Bảng Card Dashboard to & đẹp mắt có viền RGB chạy liên tục
		local cardW = isMobile and 366 or 600
		local cardH = isMobile and 354 or 342

		local dashCard = Instance.new("Frame")
		dashCard.Name = "KaitunDashboardCard"
		dashCard.Size = UDim2.new(0, cardW, 0, cardH)
		dashCard.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		dashCard.BackgroundColor3 = Config.Theme.CardBg
		dashCard.BackgroundTransparency = 0.02
		dashCard.BorderSizePixel = 0
		dashCard.Visible = false
		dashCard.Active = true
		dashCard.Draggable = true
		dashCard.Parent = hudGui
		Instance.new("UICorner", dashCard).CornerRadius = UDim.new(0, 18)
		attachRgbBorder(dashCard, 2.2, 3)

		local headBar = Instance.new("Frame")
		headBar.Size = UDim2.new(1, -24, 0, 48)
		headBar.Position = UDim2.new(0, 12, 0, 10)
		headBar.BackgroundColor3 = Config.Theme.TileBg
		headBar.BackgroundTransparency = 0.15
		headBar.BorderSizePixel = 0
		headBar.Parent = dashCard
		Instance.new("UICorner", headBar).CornerRadius = UDim.new(0, 12)

		local headAvtFrame = Instance.new("Frame")
		headAvtFrame.Size = UDim2.new(0, 36, 0, 36)
		headAvtFrame.Position = UDim2.new(0, 6, 0.5, -18)
		headAvtFrame.BackgroundColor3 = Config.Theme.PanelBg
		headAvtFrame.BorderSizePixel = 0
		headAvtFrame.Parent = headBar
		Instance.new("UICorner", headAvtFrame).CornerRadius = UDim.new(1, 0)

		if avatarUri then
			local hImg = Instance.new("ImageLabel")
			hImg.Size = UDim2.new(1, -2, 1, -2)
			hImg.Position = UDim2.new(0, 1, 0, 1)
			hImg.BackgroundTransparency = 1
			hImg.Image = avatarUri
			hImg.Parent = headAvtFrame
			Instance.new("UICorner", hImg).CornerRadius = UDim.new(1, 0)
		end

		local accLbl = Instance.new("TextLabel")
		accLbl.Size = UDim2.new(0.56, -48, 0, 20)
		accLbl.Position = UDim2.new(0, 48, 0, 5)
		accLbl.BackgroundTransparency = 1
		accLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(accLbl, "BuilderSans", Enum.Font.SourceSansBold)
		accLbl.TextSize = 13
		accLbl.TextXAlignment = Enum.TextXAlignment.Left
		accLbl.TextTruncate = Enum.TextTruncate.AtEnd
		accLbl.Text = "Player"
		accLbl.Parent = headBar

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(0.56, -48, 0, 15)
		subLbl.Position = UDim2.new(0, 48, 0, 25)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(subLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		subLbl.TextSize = 10.5
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.TextTruncate = Enum.TextTruncate.AtEnd
		subLbl.Text = Config.BrandName .. " • " .. Config.BrandSub
		subLbl.Parent = headBar

		local timeLbl = Instance.new("TextLabel")
		timeLbl.Size = UDim2.new(0.44, -44, 1, 0)
		timeLbl.Position = UDim2.new(0.56, 0, 0, 0)
		timeLbl.BackgroundTransparency = 1
		timeLbl.TextColor3 = Config.Theme.GoldAccent
		applySafeFont(timeLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		timeLbl.TextSize = 10.5
		timeLbl.TextXAlignment = Enum.TextXAlignment.Right
		timeLbl.TextTruncate = Enum.TextTruncate.AtEnd
		timeLbl.Text = "0day, 0hrs, 0min, 0sec"
		timeLbl.Parent = headBar

		local closeCardBtn = Instance.new("TextButton")
		closeCardBtn.Size = UDim2.new(0, 26, 0, 26)
		closeCardBtn.Position = UDim2.new(1, -32, 0.5, -13)
		closeCardBtn.BackgroundColor3 = Config.Theme.PanelBg
		closeCardBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(closeCardBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeCardBtn.TextSize = 13
		closeCardBtn.Text = "✕"
		closeCardBtn.Parent = headBar
		Instance.new("UICorner", closeCardBtn).CornerRadius = UDim.new(0, 8)

		-- Thanh chọn 3 chế độ Dungeon: Easy / Hard / Challenge
		local modeBar = Instance.new("Frame")
		modeBar.Name = "DungeonModeBar"
		modeBar.Size = UDim2.new(1, -24, 0, 34)
		modeBar.Position = UDim2.new(0, 12, 0, 62)
		modeBar.BackgroundColor3 = Config.Theme.TileBg
		modeBar.BackgroundTransparency = 0.12
		modeBar.BorderSizePixel = 0
		modeBar.Parent = dashCard
		Instance.new("UICorner", modeBar).CornerRadius = UDim.new(0, 10)
		local modeBarStroke = Instance.new("UIStroke")
		modeBarStroke.Thickness = 1.2
		modeBarStroke.Color = Config.Theme.PrimaryAccent
		modeBarStroke.Parent = modeBar

		local modeTitleLbl = Instance.new("TextLabel")
		modeTitleLbl.Size = UDim2.new(0, 108, 1, 0)
		modeTitleLbl.Position = UDim2.new(0, 10, 0, 0)
		modeTitleLbl.BackgroundTransparency = 1
		modeTitleLbl.TextColor3 = Config.Theme.GoldAccent
		applySafeFont(modeTitleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		modeTitleLbl.TextSize = 11
		modeTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
		modeTitleLbl.Text = "CHẾ ĐỘ (3 MODE):"
		modeTitleLbl.Parent = modeBar

		local modeNames = { "Easy", "Hard", "Challenge" }
		local modeBtns = {}

		local function refreshModeButtons(activeMode)
			local cur = tostring(activeMode or "Easy")
			for _, mName in ipairs(modeNames) do
				local b = modeBtns[mName]
				if b then
					local isSel = (string.lower(mName) == string.lower(cur))
					b.BackgroundColor3 = isSel and Config.Theme.BtnLaunchBg or Config.Theme.PanelBg
					b.TextColor3 = isSel and Color3.fromRGB(255, 255, 255) or Config.Theme.TextSub
				end
			end
		end

		for idx, mName in ipairs(modeNames) do
			local btn = Instance.new("TextButton")
			btn.Name = "ModeBtn_" .. mName
			btn.Size = UDim2.new(0, isMobile and 74 or 144, 0, 24)
			btn.Position = UDim2.new(0, (isMobile and 104 or 118) + (idx - 1) * (isMobile and 78 or 152), 0.5, -12)
			btn.BorderSizePixel = 0
			applySafeFont(btn, "BuilderSans", Enum.Font.SourceSansBold)
			btn.TextSize = 11
			btn.Text = mName
			btn.Parent = modeBar
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
			modeBtns[mName] = btn

			btn.MouseButton1Click:Connect(function()
				local cfg = getDungeonCfg()
				cfg.DungeonMode = mName
				_ENV.Config = cfg
				refreshModeButtons(mName)
				setActionState("Đã chọn chế độ: " .. mName, "")
			end)
		end

		local gridArea = Instance.new("Frame")
		gridArea.Size = UDim2.new(1, -24, 1, -108)
		gridArea.Position = UDim2.new(0, 12, 0, 102)
		gridArea.BackgroundTransparency = 1
		gridArea.Parent = dashCard

		local tAction = createInfoTile(
			gridArea,
			UDim2.new(0, 0, 0, 0),
			UDim2.new(0.58, -5, 0.36, -4),
			Config.Theme.SecondaryAccent,
			"ĐANG LÀM GÌ",
			"Đang khởi tạo...",
			"Trạng thái hoạt động",
			Config.Theme.TextMain
		)

		local tMode = createInfoTile(
			gridArea,
			UDim2.new(0.58, 5, 0, 0),
			UDim2.new(0.42, -5, 0.36, -4),
			Config.Theme.PrimaryAccent,
			"CHẾ ĐỘ DUNGEON",
			"Easy",
			"Vũ khí: Melee",
			Config.Theme.PrimaryAccent
		)

		local tFloor = createInfoTile(
			gridArea,
			UDim2.new(0, 0, 0.36, 4),
			UDim2.new(0.50, -5, 0.30, -4),
			Config.Theme.GoldAccent,
			"MÀN / TẦNG",
			"Phòng chờ / Dừng 20",
			"Giới hạn tầng cấu hình",
			Config.Theme.GoldAccent
		)

		local tHp = createInfoTile(
			gridArea,
			UDim2.new(0.50, 5, 0.36, 4),
			UDim2.new(0.50, -5, 0.30, -4),
			Config.Theme.HpColor,
			"MÁU NHÂN VẬT",
			"0 / 0 HP",
			"Phe: ---",
			Config.Theme.HpColor
		)

		local tBeli = createInfoTile(
			gridArea,
			UDim2.new(0, 0, 0.66, 4),
			UDim2.new(0.34, -5, 0.34, -4),
			Config.Theme.BeliColor,
			"BELI",
			"$ ---",
			"Tiền trong game",
			Config.Theme.BeliColor
		)

		local tFrag = createInfoTile(
			gridArea,
			UDim2.new(0.34, 3, 0.66, 4),
			UDim2.new(0.33, -5, 0.34, -4),
			Config.Theme.FragColor,
			"FRAGMENTS",
			"---",
			"Điểm nâng cấp",
			Config.Theme.FragColor
		)

		local tBounty = createInfoTile(
			gridArea,
			UDim2.new(0.67, 3, 0.66, 4),
			UDim2.new(0.33, -3, 0.34, -4),
			Config.Theme.GoldAccent,
			"BOUNTY / HONOR",
			"---",
			"Thẻ chọn: Melee",
			Config.Theme.TextMain
		)

		local function syncCardOpenState(isOpen)
			dashCard.Visible = isOpen
			pillTagBtn.Text = isOpen and "ẨN ▴" or "CARD ▾"
		end

		menuPillBtn.MouseButton1Click:Connect(function()
			syncCardOpenState(not dashCard.Visible)
		end)
		closeCardBtn.MouseButton1Click:Connect(function()
			syncCardOpenState(false)
		end)

		task.spawn(function()
			local pRot = 0
			while hudGui and hudGui.Parent do
				pRot = (pRot + 3) % 360
				pillGradBg.Rotation = pRot
				local info = readLiveKaitunInfo()
				refreshModeButtons(info.mode)
				accLbl.Text = info.playerTitle
				timeLbl.Text = "Session: " .. info.sessionStr
				local actFull = info.countdown ~= "" and (info.action .. " • " .. info.countdown) or info.action
				tAction.Value.Text = actFull
				tAction.Sub.Text = "Team: " .. info.team
				tMode.Value.Text = info.mode
				tMode.Sub.Text = "Vũ khí: " .. info.weapon
				tFloor.Value.Text = info.floor
				tFloor.Sub.Text = "Mục tiêu dừng: Floor " .. info.stopFloor
				tHp.Value.Text = info.hp
				tHp.Sub.Text = "Phe hiện tại: " .. info.team
				tBeli.Value.Text = info.beli
				tFrag.Value.Text = info.fragments
				tBounty.Value.Text = info.bounty
				tBounty.Sub.Text = "PickCard: " .. info.pickCard
				pillMainLbl.Text = "✦ " .. Config.BrandName .. " • " .. info.mode
				pillSubLbl.Text = actFull
				task.wait(0.45)
			end
		end)

		return hudGui
	end

	-- Tự khôi phục thanh menu dài RGB & bảng card khi đổi map, chuyển tầng hoặc mất UI
	local function startPersistentAvatarGuard(avatarUri)
		if _ENV.DuyAhAvatarGuardStarted then return end
		_ENV.DuyAhAvatarGuardStarted = true

		local function ensureHudExists()
			for _, c in ipairs(getExecutorContainers()) do
				if c:FindFirstChild("DuyAhAvatarCardGui") then
					return
				end
			end
			createAvatarCardHud(avatarUri)
		end

		local lp = Players.LocalPlayer
		if lp then
			lp.CharacterAdded:Connect(function()
				task.wait(1.5)
				ensureHudExists()
			end)
		end

		task.spawn(function()
			while true do
				ensureHudExists()
				task.wait(2)
			end
		end)
	end

	-- Chỉ thực thi script chính Dungeon.lua đúng 1 lần đầu tiên trong phiên
	local function runDungeonOnceSafely()
		if hasDungeonAlreadyExecutedInSession() then
			setActionState("Đang chạy Kaitun Dungeon (Đã chạy 1 lần)", "")
			return true
		end

		markDungeonExecutedInSession()

		local cfg = getDungeonCfg()
		_ENV.Config = cfg

		local okFetch, rawCode = pcall(function()
			return game:HttpGet(Config.DungeonUrl, true)
		end)
		if not okFetch or type(rawCode) ~= "string" or #rawCode == 0 then
			_ENV[Config.DungeonOnceFlagKey] = false
			setActionState("Lỗi tải Dungeon.lua", "")
			warn("[DuyAh VNX] Không tải được Dungeon.lua:", rawCode)
			return false
		end

		local fn, compErr = loadstring(rawCode)
		if type(fn) ~= "function" then
			_ENV[Config.DungeonOnceFlagKey] = false
			setActionState("Lỗi biên dịch Dungeon.lua", "")
			warn("[DuyAh VNX] Lỗi biên dịch Dungeon.lua:", compErr)
			return false
		end

		local okRun, runErr = pcall(fn)
		if not okRun then
			setActionState("Lỗi trong Dungeon.lua", "")
			warn("[DuyAh VNX] Lỗi thực thi Dungeon.lua:", runErr)
			return false
		end

		setActionState("Đang chạy Kaitun Dungeon", "")
		return true
	end

	-- Khi chuyển map / vào lại map: chỉ chạy lại Loading + Menu/Card (không chạy lại Dungeon.lua lần 2)
	local function setupAutoLoadOnTeleport()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or _ENV.FirebaseKeyLoader_Queued or type(qtp) ~= "function" then
			return
		end
		if Config.LoaderUrl == "" then return end

		local sessKey = getActiveVerifiedSessionKey() or ""
		local presetPrefix = ""
		if sessKey ~= "" then
			presetPrefix = ([[
				getgenv().SessionVerifiedKey = %q
				getgenv().UserFirebaseKey = %q
			]]):format(sessKey, sessKey)
		end

		_ENV.FirebaseKeyLoader_Queued = true
		pcall(qtp, ([[
			repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
			task.wait(1)
			getgenv().%s = true
			%s
			loadstring(game:HttpGet("%s", true))()
		]]):format(Config.DungeonOnceFlagKey, presetPrefix, Config.LoaderUrl))
	end

	local function startKaitunFlow()
		if _ENV.DuyAhKaitunFlowStarted then return end
		_ENV.DuyAhKaitunFlowStarted = true
		_ENV.DuyAhRunClock = os.clock()

		local avatarUri = resolvePlayerAvatarAsset()
		createAvatarCardHud(avatarUri)
		startPersistentAvatarGuard(avatarUri)
		setupAutoLoadOnTeleport()

		task.spawn(function()
			waitForGameAndPlayerGui(25)

			-- Nếu đã chạy script chính 1 lần đầu rồi thì các lần vào map khác chỉ mở Loading/Menu/Card của mình
			if hasDungeonAlreadyExecutedInSession() then
				setActionState("Đang chạy Kaitun Dungeon", "")
				return
			end

			local inDungeon = isInDungeonArea()
			if not inDungeon then
				setActionState("Đang tự chọn băng Hải Quân...", "")
				selectMarinesTeam()

				local waitSec = tonumber(Config.DungeonLoadDelaySeconds) or 20
				task.spawn(runDungeonOnceSafely)
				for rem = waitSec, 1, -1 do
					setActionState("Đang load menu Dungeon", tostring(rem) .. "s")
					task.wait(1)
				end
			else
				runDungeonOnceSafely()
			end
		end)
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
			return utcTs + os.difftime(now, os.time(os.date("!*t", now)))
		end
		return utcTs
	end

	local function getOrCreateDeviceId()
		if type(isfile) == "function" and type(readfile) == "function" then
			local ok, savedId = pcall(function()
				return isfile(Config.DeviceIdFile) and readfile(Config.DeviceIdFile) or nil
			end)
			if ok and type(savedId) == "string" and #trimKey(savedId) >= 6 then
				return trimKey(savedId)
			end
		end

		local rawId = nil
		if type(gethwid) == "function" then
			local okHw, hw = pcall(gethwid)
			if okHw and type(hw) == "string" and #hw > 0 then
				rawId = "DEV-" .. string.upper(string.sub(hw:gsub("[^%w]", ""), 1, 10))
			end
		end
		if not rawId or #rawId < 6 then
			local chars, randPart = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", ""
			for _ = 1, 8 do
				local idx = math.random(1, #chars)
				randPart = randPart .. string.sub(chars, idx, idx)
			end
			rawId = "DEV-" .. randPart
		end
		if type(writefile) == "function" then pcall(writefile, Config.DeviceIdFile, rawId) end
		return rawId
	end

	local function saveKeyToDevice(keyStr)
		local cleaned = trimKey(keyStr)
		if cleaned == "" then return end
		_ENV.SavedFirebaseKey = cleaned
		_ENV.UserFirebaseKey = cleaned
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
		_ENV.UserFirebaseKey = nil
		clearSessionVerified()
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SaveFileName) then delfile(Config.SaveFileName) end
			end)
		end
	end

	local function detectRobloxDeviceInfo()
		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local execName = (type(identifyexecutor) == "function" and select(1, identifyexecutor())) or "Executor"
		local cam = Workspace.CurrentCamera
		local screenStr = cam and (math.floor(cam.ViewportSize.X) .. "x" .. math.floor(cam.ViewportSize.Y)) or "Unknown"
		if isMobile then
			return { type = "mobile", icon = "fa-mobile-alt", name = "Roblox Mobile (" .. tostring(execName) .. ")", platform = "Mobile", screen = screenStr }
		end
		return { type = "pc", icon = "fa-desktop", name = "Roblox PC (" .. tostring(execName) .. ")", platform = "Windows/PC", screen = screenStr }
	end

	local function fetchPublicIp()
		local ok, res = safeHttpGetNoCache("https://api.ipify.org?format=json")
		if ok then
			local okDec, data = pcall(function() return HttpService:JSONDecode(res) end)
			if okDec and type(data) == "table" and type(data.ip) == "string" then return data.ip end
		end
		return "Hidden IP"
	end

	local function registerDeviceToFirebase(verifiedKey)
		task.spawn(function()
			local devId = getOrCreateDeviceId()
			local devInfo = detectRobloxDeviceInfo()
			local ipAddr = fetchPublicIp()
			local isoNow = os.date("!%Y-%m-%dT%H:%M:%SZ")
			local lp = Players.LocalPlayer
			local userDisplay = (lp and lp.Name or "Player") .. " [" .. tostring(verifiedKey) .. "]"
			sendFirebaseJson("PUT", "/devices/" .. devId .. ".json", {
				device_id = devId, name = devInfo.name, type = devInfo.type, icon = devInfo.icon,
				ip = ipAddr, status = "online", user_agent = "RobloxClient/" .. devInfo.platform,
				platform = devInfo.platform, screen = devInfo.screen, language = "en-US",
				last_active = isoNow, created_at = isoNow, user = userDisplay,
				role = "client", license_key = verifiedKey
			})
		end)
	end

	local function checkDeviceQuota(keyStr, maxDevicesRaw)
		if not Config.EnforceDeviceLimit then return true end
		if maxDevicesRaw == nil or tostring(maxDevicesRaw) == "unlimited" then return true end
		local maxCount = tonumber(maxDevicesRaw)
		if not maxCount or maxCount <= 0 then return true end
		local okDev, rawDev = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/devices.json")
		if not okDev or trimKey(rawDev) == "null" then return true end
		local okDec, devicesTable = pcall(function() return HttpService:JSONDecode(rawDev) end)
		if not okDec or type(devicesTable) ~= "table" then return true end
		local currentDevId = getOrCreateDeviceId()
		local usedByOthers = 0
		for devId, devData in pairs(devicesTable) do
			if type(devData) == "table" and string.upper(trimKey(devData.license_key)) == keyStr then
				if tostring(devId) ~= currentDevId and tostring(devData.device_id or "") ~= currentDevId then
					usedByOthers = usedByOthers + 1
				end
			end
		end
		return (usedByOthers + 1) <= maxCount
	end

	local function verifyKeyFromFirebase(inputKey, isInitialAuth)
		local cleaned = string.upper(trimKey(inputKey))
		if cleaned == "" then return false, "Vui lòng nhập key." end
		local okHttp, rawJson = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/keys.json")
		if not okHttp then return false, "Không kết nối được Firebase." end
		if trimKey(rawJson) == "null" then return false, "Key không tồn tại." end
		local okDec, keysTable = pcall(function() return HttpService:JSONDecode(rawJson) end)
		if not okDec or type(keysTable) ~= "table" then return false, "Dữ liệu Firebase lỗi." end

		local matchedId, matchedData = nil, nil
		for firebaseId, item in pairs(keysTable) do
			if type(item) == "table" and string.upper(trimKey(item.license_key)) == cleaned then
				matchedId, matchedData = firebaseId, item
				break
			end
		end
		if not matchedData then return false, "Key không tồn tại hoặc đã xóa." end
		if tostring(matchedData.status or ""):lower() == "banned" then return false, "Key đã bị khóa (BANNED)." end
		if matchedData.expires_at ~= nil and tostring(matchedData.expires_at) ~= "" then
			local expTs = parseIsoToTimestamp(tostring(matchedData.expires_at))
			if expTs and os.time() >= expTs then return false, "Key đã hết hạn." end
		end
		if not checkDeviceQuota(cleaned, matchedData.devices) then
			return false, "Đã đạt giới hạn thiết bị (" .. tostring(matchedData.devices) .. ")."
		end
		if isInitialAuth and Config.MarkAsUsedOnSuccess and matchedId and tostring(matchedData.status or ""):lower() == "unused" then
			task.spawn(function() sendFirebaseJson("PATCH", "/keys/" .. matchedId .. ".json", { status = "used" }) end)
		end
		return true, "Key hợp lệ!"
	end

	local createKeyUI
	local activateVerifiedSession

	local function startBackgroundKeySync(uiParent, activeKey)
		_ENV.ActiveVerifiedKey = activeKey
		if _ENV.KeySyncLoopStarted then return end
		_ENV.KeySyncLoopStarted = true

		task.spawn(function()
			while task.wait(Config.SyncIntervalSeconds) do
				local currentKey = _ENV.ActiveVerifiedKey
				if not currentKey then break end
				local stillValid, reason = verifyKeyFromFirebase(currentKey, false)
				if not stillValid then
					clearSavedKey()
					_ENV.DuyAhKaitunFlowStarted = false
					_ENV[Config.DungeonOnceFlagKey] = false
					_ENV.KeySyncLoopStarted = false
					createKeyUI(uiParent, "Key bị thu hồi: " .. reason, "", true)
					break
				end
			end
		end)
	end

	local function destroyKeyGui()
		setScreenBlur(false)
		for _, c in ipairs(getExecutorContainers()) do
			local oldGui = c:FindFirstChild("FirebaseKeySystemGui")
			if oldGui then oldGui:Destroy() end
		end
	end

	activateVerifiedSession = function(uiParent, cleanedKey, screenGui)
		saveKeyToDevice(cleanedKey)
		markSessionVerified(cleanedKey)
		registerDeviceToFirebase(cleanedKey)
		startBackgroundKeySync(uiParent, cleanedKey)
		if screenGui and screenGui.Parent then screenGui:Destroy() end
		startKaitunFlow()
	end

	createKeyUI = function(uiParent, initialStatus, prefillKey, isErrorState)
		destroyKeyGui()
		setScreenBlur(true, 14)

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "FirebaseKeySystemGui"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 2147483647
		screenGui.Parent = uiParent

		local dimBg = Instance.new("Frame")
		dimBg.Size = UDim2.new(1, 0, 1, 0)
		dimBg.BackgroundColor3 = Color3.fromRGB(6, 10, 18)
		dimBg.BackgroundTransparency = 0.45
		dimBg.BorderSizePixel = 0
		dimBg.Parent = screenGui

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local cardW, cardH = isMobile and 356 or 430, isMobile and 262 or 272

		local mainFrame = Instance.new("Frame")
		mainFrame.Name = "MainCard"
		mainFrame.Size = UDim2.new(0, cardW, 0, cardH)
		mainFrame.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		mainFrame.BackgroundColor3 = Config.Theme.CardBg
		mainFrame.BackgroundTransparency = 0.02
		mainFrame.BorderSizePixel = 0
		mainFrame.Active = true
		mainFrame.Draggable = true
		mainFrame.Parent = screenGui
		Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 18)
		attachRgbBorder(mainFrame, 2.2, 3)

		local titleLabel = Instance.new("TextLabel")
		titleLabel.Size = UDim2.new(1, -60, 0, 24)
		titleLabel.Position = UDim2.new(0, 16, 0, 14)
		titleLabel.BackgroundTransparency = 1
		titleLabel.TextColor3 = Config.Theme.TextMain
		applySafeFont(titleLabel, "BuilderSans", Enum.Font.SourceSansBold)
		titleLabel.TextSize = 18
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Text = Config.BrandName
		titleLabel.Parent = mainFrame

		local subTitle = Instance.new("TextLabel")
		subTitle.Size = UDim2.new(1, -60, 0, 16)
		subTitle.Position = UDim2.new(0, 16, 0, 38)
		subTitle.BackgroundTransparency = 1
		subTitle.TextColor3 = Config.Theme.SecondaryAccent
		applySafeFont(subTitle, "RobotoMedium", Enum.Font.SourceSans)
		subTitle.TextSize = 11.5
		subTitle.TextXAlignment = Enum.TextXAlignment.Left
		subTitle.Text = Config.BrandSub
		subTitle.Parent = mainFrame

		local closeBtn = Instance.new("TextButton")
		closeBtn.Size = UDim2.new(0, 28, 0, 28)
		closeBtn.Position = UDim2.new(1, -42, 0, 16)
		closeBtn.BackgroundColor3 = Config.Theme.PanelBg
		closeBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(closeBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeBtn.TextSize = 13
		closeBtn.Text = "✕"
		closeBtn.Parent = mainFrame
		Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
		closeBtn.MouseButton1Click:Connect(function()
			setScreenBlur(false)
			screenGui:Destroy()
		end)

		local statusBanner = Instance.new("Frame")
		statusBanner.Size = UDim2.new(1, -28, 0, 32)
		statusBanner.Position = UDim2.new(0, 14, 0, 64)
		statusBanner.BackgroundColor3 = Config.Theme.PanelBg
		statusBanner.BorderSizePixel = 0
		statusBanner.Parent = mainFrame
		Instance.new("UICorner", statusBanner).CornerRadius = UDim.new(0, 8)

		local statusLabel = Instance.new("TextLabel")
		statusLabel.Size = UDim2.new(1, -16, 1, 0)
		statusLabel.Position = UDim2.new(0, 8, 0, 0)
		statusLabel.BackgroundTransparency = 1
		statusLabel.TextColor3 = isErrorState and Color3.fromRGB(252, 165, 165) or Config.Theme.TextMain
		applySafeFont(statusLabel, "RobotoMedium", Enum.Font.SourceSans)
		statusLabel.TextSize = 12
		statusLabel.TextXAlignment = Enum.TextXAlignment.Left
		statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
		statusLabel.Text = initialStatus or "Bấm TIẾP TỤC để kiểm tra key."
		statusLabel.Parent = statusBanner

		local function setStatus(text, stateType)
			statusLabel.Text = text
			statusLabel.TextColor3 = (stateType == "error" and Color3.fromRGB(252, 165, 165))
				or (stateType == "success" and Config.Theme.BeliColor)
				or Config.Theme.TextMain
		end

		local inputWrap = Instance.new("Frame")
		inputWrap.Size = UDim2.new(1, -28, 0, 44)
		inputWrap.Position = UDim2.new(0, 14, 0, 106)
		inputWrap.BackgroundColor3 = Config.Theme.InputBg
		inputWrap.BorderSizePixel = 0
		inputWrap.Parent = mainFrame
		Instance.new("UICorner", inputWrap).CornerRadius = UDim.new(0, 10)

		local keyBox = Instance.new("TextBox")
		keyBox.Size = UDim2.new(1, -66, 1, 0)
		keyBox.Position = UDim2.new(0, 12, 0, 0)
		keyBox.BackgroundTransparency = 1
		keyBox.TextColor3 = Config.Theme.TextMain
		keyBox.PlaceholderColor3 = Config.Theme.TextSub
		keyBox.PlaceholderText = "DUYAH-VNX-XXXXXX"
		keyBox.Text = prefillKey or ""
		keyBox.ClearTextOnFocus = false
		applySafeFont(keyBox, "RobotoMedium", Enum.Font.SourceSansBold)
		keyBox.TextSize = 13
		keyBox.TextXAlignment = Enum.TextXAlignment.Left
		keyBox.Parent = inputWrap

		local clearInputBtn = Instance.new("TextButton")
		clearInputBtn.Size = UDim2.new(0, 48, 0, 28)
		clearInputBtn.Position = UDim2.new(1, -54, 0.5, -14)
		clearInputBtn.BackgroundColor3 = Config.Theme.PanelBg
		clearInputBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(clearInputBtn, "BuilderSans", Enum.Font.SourceSansBold)
		clearInputBtn.TextSize = 11
		clearInputBtn.Text = "CLEAR"
		clearInputBtn.Parent = inputWrap
		Instance.new("UICorner", clearInputBtn).CornerRadius = UDim.new(0, 6)
		clearInputBtn.MouseButton1Click:Connect(function()
			keyBox.Text = ""
			clearSavedKey()
			setStatus("Đã xóa key lưu. Nhập key mới rồi bấm TIẾP TỤC.", "info")
		end)

		local btnRow = Instance.new("Frame")
		btnRow.Size = UDim2.new(1, -28, 0, 44)
		btnRow.Position = UDim2.new(0, 14, 0, 160)
		btnRow.BackgroundTransparency = 1
		btnRow.Parent = mainFrame

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.42, -5, 1, 0)
		getKeyBtn.Position = UDim2.new(0, 0, 0, 0)
		getKeyBtn.BackgroundColor3 = Config.Theme.PanelBg
		getKeyBtn.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "GET KEY"
		getKeyBtn.Parent = btnRow
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local continueBtn = Instance.new("TextButton")
		continueBtn.Size = UDim2.new(0.58, -5, 1, 0)
		continueBtn.Position = UDim2.new(0.42, 5, 0, 0)
		continueBtn.BackgroundColor3 = Config.Theme.BtnLaunchBg
		continueBtn.TextColor3 = Config.Theme.BtnLaunchText
		applySafeFont(continueBtn, "BuilderSans", Enum.Font.SourceSansBold)
		continueBtn.TextSize = 13
		continueBtn.Text = "TIẾP TỤC"
		continueBtn.Parent = btnRow
		Instance.new("UICorner", continueBtn).CornerRadius = UDim.new(0, 10)

		local footerLabel = Instance.new("TextLabel")
		footerLabel.Size = UDim2.new(1, -28, 0, 20)
		footerLabel.Position = UDim2.new(0, 14, 1, -26)
		footerLabel.BackgroundTransparency = 1
		footerLabel.TextColor3 = Config.Theme.TextSub
		applySafeFont(footerLabel, "RobotoMedium", Enum.Font.SourceSans)
		footerLabel.TextSize = 11
		footerLabel.Text = "Device ID: " .. getOrCreateDeviceId() .. " • Bấm TIẾP TỤC để check key"
		footerLabel.Parent = mainFrame

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				setStatus("Đã copy link lấy key!", "info")
			else
				setStatus("Link: " .. Config.GetKeyWebUrl, "info")
			end
		end)

		local busy = false
		continueBtn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			continueBtn.Text = "ĐANG CHECK..."
			setStatus("Đang kiểm tra key trên Firebase...", "info")
			local cleaned = string.upper(trimKey(keyBox.Text))
			local isValid, msg = verifyKeyFromFirebase(cleaned, true)
			if not isValid then
				clearSavedKey()
				keyBox.Text = ""
				setStatus(msg, "error")
				continueBtn.Text = "TIẾP TỤC"
				busy = false
				return
			end
			setStatus("Key hợp lệ! Đang vào Kaitun...", "success")
			task.wait(0.2)
			activateVerifiedSession(uiParent, cleaned, screenGui)
		end)
	end

	task.spawn(function()
		waitForGameAndPlayerGui(25)
		local uiParent = getPrimaryUiParent()
		if not uiParent then
			warn("[" .. Config.BrandName .. "] Could not find UI container.")
			return
		end

		-- Nếu đã xác minh key trong cùng phiên mở Roblox (đổi map / vào lại map) -> tự load Loading + Menu/Card (không chạy lại Dungeon.lua lần 2)
		local activeSessionKey = getActiveVerifiedSessionKey()
		if activeSessionKey and activeSessionKey ~= "" then
			startBackgroundKeySync(uiParent, activeSessionKey)
			startKaitunFlow()
			return
		end

		local presetKey = getPresetKey()
		local savedKey = loadKeyFromDevice()
		local initialKey = presetKey or savedKey or ""

		if initialKey ~= "" then
			createKeyUI(uiParent, "Key đã sẵn sàng. Bấm TIẾP TỤC để check key.", initialKey, false)
		else
			createKeyUI(uiParent, "Nhập key rồi bấm TIẾP TỤC để kiểm tra.", "", false)
		end
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Startup error:", bootErr)
end
Lua
-- ============================================================================
-- DUYAH VNX • KAITUN DUNGEON (SINGLE-RUN ONCE + RGB LONG-PILL MENU + AVATAR CARD)
-- ============================================================================
local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local Workspace = game:GetService("Workspace")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	-- Cấu hình Kaitun Dungeon của bạn (giữ nguyên tên field)
	getgenv().Config = {
		Owner = " ",
		Helper = {" "},

		SelectWeapon = "Melee", -- Sword
		MethodTween = true,
		DungeonMode = "Easy", -- Easy / Hard / Challenge
		StopFloor = 20,
		PickCard = "Melee", -- Melee / Sword

		AutoRandomFruit = false,
		AutoStoreFruit = false,
		BoostFPS = false,
	}

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "Kaitun Dungeon • RGB Live Hub",
		FallbackLogoUrl = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg",

		DungeonUrl = "https://raw.githubusercontent.com/tawaix/TrashHub/refs/heads/main/Dungeon.lua",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/dungeon.lua",

		PresetKey = "",
		DungeonLoadDelaySeconds = 20,

		-- Chỉ chạy script chính (Dungeon.lua) 1 lần đầu tiên cho mỗi lần mở game / phiên chạy
		RunDungeonScriptOnlyOnce = true,
		DungeonOnceFlagKey = "DuyAhVNX_DungeonExecuted_Once_v1",

		Theme = {
			CardBg = Color3.fromRGB(10, 13, 24),
			TileBg = Color3.fromRGB(16, 21, 38),
			PanelBg = Color3.fromRGB(21, 27, 48),
			InputBg = Color3.fromRGB(14, 19, 34),
			PrimaryAccent = Color3.fromRGB(56, 189, 248),
			SecondaryAccent = Color3.fromRGB(244, 114, 182),
			GoldAccent = Color3.fromRGB(250, 204, 21),
			BeliColor = Color3.fromRGB(52, 211, 153),
			FragColor = Color3.fromRGB(192, 132, 252),
			HpColor = Color3.fromRGB(248, 113, 113),
			TextMain = Color3.fromRGB(248, 250, 252),
			TextSub = Color3.fromRGB(148, 163, 184),
			BtnLaunchBg = Color3.fromRGB(14, 165, 233),
			BtnLaunchText = Color3.fromRGB(255, 255, 255)
		},

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",

		SaveFileName = "duyah_firebase_key.json",
		SessionFileName = "duyah_active_session.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		EnforceDeviceLimit = true
	}

	local function trimKey(val)
		return tostring(val or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function getDungeonCfg()
		if type(getgenv().Config) == "table" then
			_ENV.Config = getgenv().Config
			return getgenv().Config
		end
		if type(_ENV.Config) == "table" then
			getgenv().Config = _ENV.Config
			return _ENV.Config
		end
		return {}
	end

	local function getPresetKey()
		local uKey = trimKey(_ENV.UserFirebaseKey)
		if uKey ~= "" then return uKey end

		local gKey = trimKey(_ENV.Key or (_G and _G.Key))
		if gKey ~= "" and string.lower(gKey) ~= "bananahubcrackedbyx2rune" then
			_ENV.UserFirebaseKey = gKey
			return gKey
		end

		local cKey = trimKey(Config.PresetKey)
		if cKey ~= "" then return cKey end
		return nil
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

	local function formatSessionTime(sec)
		local s = math.max(0, math.floor(sec or 0))
		local hrs = math.floor(s / 3600)
		local mins = math.floor((s % 3600) / 60)
		local secs = s % 60
		return string.format("0day, %dhrs, %dmin, %dsec", hrs, mins, secs)
	end

	local function applySafeFont(guiObj, primaryName, fallbackEnum)
		local ok = pcall(function()
			guiObj.Font = Enum.Font[primaryName]
		end)
		if not ok then
			guiObj.Font = fallbackEnum or Enum.Font.SourceSansBold
		end
	end

	local function attachRgbBorder(targetGui, thickness, speedStep)
		if not targetGui then return nil end
		local stroke = Instance.new("UIStroke")
		stroke.Thickness = thickness or 2
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Color = Color3.fromRGB(255, 255, 255)
		stroke.Parent = targetGui

		local grad = Instance.new("UIGradient")
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 59, 107)),
			ColorSequenceKeypoint.new(0.25, Color3.fromRGB(250, 204, 21)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(52, 211, 153)),
			ColorSequenceKeypoint.new(0.75, Color3.fromRGB(56, 189, 248)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(192, 132, 252))
		})
		grad.Parent = stroke

		local step = speedStep or 3
		task.spawn(function()
			local rot = 0
			while targetGui and targetGui.Parent and stroke and stroke.Parent do
				rot = (rot + step) % 360
				grad.Rotation = rot
				task.wait(0.04)
			end
		end)

		return stroke
	end

	local function getExecutorContainers()
		local list, seen = {}, {}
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
		return http_request or (syn and syn.request) or request or (http and http.request)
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

	local function resolvePlayerAvatarAsset()
		local lp = Players.LocalPlayer
		if lp and lp.UserId and lp.UserId > 0 then
			local okThumb, content = pcall(function()
				return Players:GetUserThumbnailAsync(
					lp.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size150x150
				)
			end)
			if okThumb and type(content) == "string" and #content > 0 then
				return content
			end
			return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(lp.UserId) .. "&w=150&h=150"
		end

		local url = trimKey(Config.FallbackLogoUrl)
		if url ~= "" then
			local getAssetFn = getcustomasset or getsynasset
			if type(getAssetFn) == "function" and type(writefile) == "function" then
				local okImg, raw = pcall(function() return game:HttpGet(url, true) end)
				if okImg and type(raw) == "string" and #raw > 200 then
					local cacheFile = "duyah_vnx_fallback_avt.jpg"
					if pcall(writefile, cacheFile, raw) then
						local okAsset, assetUri = pcall(getAssetFn, cacheFile)
						if okAsset and type(assetUri) == "string" and #assetUri > 0 then
							return assetUri
						end
					end
				end
			end
		end
		return nil
	end

	local function setScreenBlur(enabled, targetSize)
		pcall(function()
			local blur = Lighting:FindFirstChild("DuyAhScreenBlur")
			if enabled then
				if not blur then
					blur = Instance.new("BlurEffect")
					blur.Name = "DuyAhScreenBlur"
					blur.Size = 0
					blur.Parent = Lighting
				end
				TweenService:Create(blur, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = targetSize or 16
				}):Play()
			elseif blur then
				local tw = TweenService:Create(blur, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = 0
				})
				tw:Play()
				tw.Completed:Connect(function()
					if blur and blur.Parent and blur.Size <= 0.1 then blur:Destroy() end
				end)
			end
		end)
	end

	local function getCurrentClientBootToken()
		local bootApprox = math.floor(os.time() - time())
		local lp = Players.LocalPlayer
		local uid = lp and tostring(lp.UserId) or "0"
		return uid, bootApprox
	end

	local function isSameClientBoot(savedUid, savedBoot)
		local uid, bootApprox = getCurrentClientBootToken()
		return tostring(savedUid or "") == uid and math.abs(bootApprox - (tonumber(savedBoot) or 0)) <= 15
	end

	local function markSessionVerified(cleanedKey)
		_ENV.SessionVerifiedKey = cleanedKey
		_ENV.ActiveVerifiedKey = cleanedKey
		if type(writefile) == "function" then
			local uid, bootApprox = getCurrentClientBootToken()
			pcall(function()
				writefile(Config.SessionFileName, HttpService:JSONEncode({
					key = cleanedKey,
					uid = uid,
					bootApprox = bootApprox,
					updatedAt = os.time()
				}))
			end)
		end
	end

	local function clearSessionVerified()
		_ENV.SessionVerifiedKey = nil
		_ENV.ActiveVerifiedKey = nil
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SessionFileName) then delfile(Config.SessionFileName) end
			end)
		end
	end

	local function getActiveVerifiedSessionKey()
		local envSess = trimKey(_ENV.SessionVerifiedKey)
		if envSess ~= "" then
			return envSess
		end

		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				return isfile(Config.SessionFileName) and readfile(Config.SessionFileName) or nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
				if okDec and type(data) == "table" and type(data.key) == "string" then
					local savedKey = trimKey(data.key)
					if savedKey ~= "" and isSameClientBoot(data.uid, data.bootApprox) then
						_ENV.SessionVerifiedKey = savedKey
						return savedKey
					end
				end
			end
		end
		return nil
	end

	local function hasDungeonAlreadyExecutedInSession()
		if not Config.RunDungeonScriptOnlyOnce then
			return false
		end
		if _ENV[Config.DungeonOnceFlagKey] == true then
			return true
		end
		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				return isfile(Config.SessionFileName) and readfile(Config.SessionFileName) or nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
				if okDec and type(data) == "table" and data.dungeonRanOnce == true and isSameClientBoot(data.uid, data.bootApprox) then
					_ENV[Config.DungeonOnceFlagKey] = true
					return true
				end
			end
		end
		return false
	end

	local function markDungeonExecutedInSession()
		_ENV[Config.DungeonOnceFlagKey] = true
		if type(writefile) == "function" then
			local uid, bootApprox = getCurrentClientBootToken()
			local existingKey = getActiveVerifiedSessionKey() or trimKey(_ENV.UserFirebaseKey) or ""
			pcall(function()
				writefile(Config.SessionFileName, HttpService:JSONEncode({
					key = existingKey,
					uid = uid,
					bootApprox = bootApprox,
					dungeonRanOnce = true,
					updatedAt = os.time()
				}))
			end)
		end
	end

	local function isInDungeonArea()
		local lp = Players.LocalPlayer
		local pg = lp and lp:FindFirstChild("PlayerGui")
		if pg then
			for _, gui in ipairs(pg:GetDescendants()) do
				if gui:IsA("TextLabel") or gui:IsA("TextButton") then
					local txt = string.lower(tostring(gui.Text or ""))
					if txt:find("floor", 1, true)
						or txt:find("dungeon active", 1, true)
						or txt:find("hầm ngục", 1, true)
						or txt:find("mô phỏng", 1, true)
						or txt:find("tải tầng", 1, true)
					then
						return true
					end
				end
			end
		end
		for _, folder in ipairs(Workspace:GetChildren()) do
			local n = string.lower(tostring(folder.Name or ""))
			if n:find("dungeon", 1, true) then
				return true
			end
		end
		return false
	end

	local function selectMarinesTeam()
		local lp = Players.LocalPlayer
		if not lp then return false end
		if lp.Team and string.lower(tostring(lp.Team.Name)) == "marines" then
			return true
		end

		pcall(function()
			local rem = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
			local commF = rem and rem:FindFirstChild("CommF_")
			if commF and commF:IsA("RemoteFunction") then
				commF:InvokeServer("SetTeam", "Marines")
			end
		end)

		pcall(function()
			if firesignal and lp:FindFirstChild("PlayerGui") then
				for _, obj in ipairs(lp.PlayerGui:GetDescendants()) do
					if obj:IsA("TextButton") or obj:IsA("ImageButton") then
						local labelText = string.lower(tostring(obj:IsA("TextButton") and obj.Text or obj.Name or ""))
						if labelText:find("marine", 1, true) or labelText:find("hải quân", 1, true) then
							firesignal(obj.MouseButton1Click)
							firesignal(obj.Activated)
						end
					end
				end
			end
		end)

		local deadline = os.clock() + 6
		while os.clock() < deadline do
			if lp.Team and string.lower(tostring(lp.Team.Name)) == "marines" then
				return true
			end
			task.wait(0.25)
		end
		return lp.Team ~= nil
	end

	_ENV.DuyAhActionText = _ENV.DuyAhActionText or "Đang khởi tạo"
	_ENV.DuyAhCountdownText = _ENV.DuyAhCountdownText or ""
	_ENV.DuyAhRunClock = _ENV.DuyAhRunClock or os.clock()

	local function setActionState(actionStr, countdownStr)
		_ENV.DuyAhActionText = tostring(actionStr or "Đang chạy")
		_ENV.DuyAhCountdownText = tostring(countdownStr or "")
	end

	local function readLiveKaitunInfo()
		local cfg = getDungeonCfg()
		local lp = Players.LocalPlayer
		local char = lp and lp.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")

		local hpText = "0 / 0 HP (0%)"
		if hum and hum.MaxHealth and hum.MaxHealth > 0 then
			local curHp = math.max(0, math.floor(hum.Health))
			local maxHp = math.floor(hum.MaxHealth)
			local pct = math.clamp(math.floor((curHp / maxHp) * 100), 0, 100)
			hpText = formatNumber(curHp) .. " / " .. formatNumber(maxHp) .. " HP (" .. tostring(pct) .. "%)"
		end

		local detectedFloor = nil
		local detectedAction = tostring(_ENV.DuyAhActionText or "Đang chạy")
		local beliText = "$ ---"
		local fragText = "---"
		local bountyText = "---"

		if lp then
			local df = lp:FindFirstChild("Data")
			local ls = lp:FindFirstChild("leaderstats")
			local beliVal = (df and df:FindFirstChild("Beli") and df.Beli.Value) or (ls and ls:FindFirstChild("Beli") and ls.Beli.Value)
			local fragVal = (df and df:FindFirstChild("Fragments") and df.Fragments.Value) or (ls and ls:FindFirstChild("Fragments") and ls.Fragments.Value)
			local bVal = (df and df:FindFirstChild("Bounty/Honor") and df["Bounty/Honor"].Value) or (ls and ls:FindFirstChild("Bounty/Honor") and ls["Bounty/Honor"].Value)
			if beliVal ~= nil then beliText = "$ " .. formatNumber(beliVal) end
			if fragVal ~= nil then fragText = formatNumber(fragVal) end
			if bVal ~= nil then bountyText = formatNumber(bVal) end

			local pg = lp:FindFirstChild("PlayerGui")
			if pg then
				for _, obj in ipairs(pg:GetDescendants()) do
					if obj:IsA("TextLabel") then
						local t = tostring(obj.Text or "")
						if t ~= "" and #t <= 95 then
							local f1 = t:match("[Ff]loor%s*[:%-•]?%s*(%d+)")
							local f2 = t:match("[Tt]ầng%s*[:%-•]?%s*(%d+)")
							local f3 = t:match("[Mm]àn%s*[:%-•]?%s*(%d+)")
							local numFound = tonumber(f1 or f2 or f3)
							if numFound and numFound > 0 and numFound <= 500 then
								detectedFloor = numFound
							end
							if t:find("Waiting for other players", 1, true)
								or t:find("Đánh", 1, true)
								or t:find("Dungeon active", 1, true)
								or t:find("Trùm Hầm Ngục", 1, true)
								or t:find("Đã Tải Tầng", 1, true)
							then
								if not t:find("DuyAh", 1, true) then
									detectedAction = t
								end
							end
						end
					end
				end
			end
		end

		local floorText = detectedFloor
			and ("Màn " .. tostring(detectedFloor) .. " / Dừng " .. tostring(cfg.StopFloor or 20))
			or ("Phòng chờ / Dừng " .. tostring(cfg.StopFloor or 20))

		local playerTitle = lp and (tostring(lp.DisplayName) .. " (@" .. tostring(lp.Name) .. ")") or "Player"
		local teamName = (lp and lp.Team and tostring(lp.Team.Name)) or "Chưa chọn"

		return {
			playerTitle = playerTitle,
			team = teamName,
			mode = tostring(cfg.DungeonMode or "Easy"),
			weapon = tostring(cfg.SelectWeapon or "Melee"),
			pickCard = tostring(cfg.PickCard or "Melee"),
			stopFloor = tostring(cfg.StopFloor or 20),
			hp = hpText,
			floor = floorText,
			action = detectedAction,
			countdown = tostring(_ENV.DuyAhCountdownText or ""),
			beli = beliText,
			fragments = fragText,
			bounty = bountyText,
			sessionStr = formatSessionTime(os.clock() - (_ENV.DuyAhRunClock or os.clock()))
		}
	end

	local function createInfoTile(parent, pos, size, borderColor, titleText, valueText, subText, valueColor)
		local tile = Instance.new("Frame")
		tile.Size = size
		tile.Position = pos
		tile.BackgroundColor3 = Config.Theme.TileBg
		tile.BackgroundTransparency = 0.04
		tile.BorderSizePixel = 0
		tile.Parent = parent
		Instance.new("UICorner", tile).CornerRadius = UDim.new(0, 12)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.4
		st.Color = borderColor
		st.Parent = tile

		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, -16, 0, 16)
		titleLbl.Position = UDim2.new(0, 8, 0, 6)
		titleLbl.BackgroundTransparency = 1
		titleLbl.TextColor3 = borderColor
		applySafeFont(titleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		titleLbl.TextSize = 10.5
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
		titleLbl.Text = titleText
		titleLbl.Parent = tile

		local valLbl = Instance.new("TextLabel")
		valLbl.Size = UDim2.new(1, -16, 0, 22)
		valLbl.Position = UDim2.new(0, 8, 0, 23)
		valLbl.BackgroundTransparency = 1
		valLbl.TextColor3 = valueColor or Config.Theme.TextMain
		applySafeFont(valLbl, "BuilderSans", Enum.Font.SourceSansBold)
		valLbl.TextSize = 14
		valLbl.TextXAlignment = Enum.TextXAlignment.Left
		valLbl.TextTruncate = Enum.TextTruncate.AtEnd
		valLbl.Text = valueText
		valLbl.Parent = tile

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(1, -16, 0, 14)
		subLbl.Position = UDim2.new(0, 8, 1, -18)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Config.Theme.TextSub
		applySafeFont(subLbl, "RobotoMedium", Enum.Font.SourceSans)
		subLbl.TextSize = 9.5
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.TextTruncate = Enum.TextTruncate.AtEnd
		subLbl.Text = subText
		subLbl.Parent = tile

		return { Value = valLbl, Sub = subLbl }
	end

	local function createAvatarCardHud(avatarUri)
		local parentContainer = getPrimaryUiParent()
		if not parentContainer then return nil end

		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhAvatarCardGui")
			if old then old:Destroy() end
		end

		local hudGui = Instance.new("ScreenGui")
		hudGui.Name = "DuyAhAvatarCardGui"
		hudGui.ResetOnSpawn = false
		hudGui.IgnoreGuiInset = true
		hudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		hudGui.DisplayOrder = 2147483647
		hudGui.Parent = parentContainer

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local pillW = isMobile and 286 or 356
		local pillH = isMobile and 46 or 50

		local menuPillBtn = Instance.new("TextButton")
		menuPillBtn.Name = "RgbLongMenuPill"
		menuPillBtn.Size = UDim2.new(0, pillW, 0, pillH)
		menuPillBtn.Position = UDim2.new(0.5, -math.floor(pillW / 2), 0, 12)
		menuPillBtn.BackgroundColor3 = Color3.fromRGB(10, 13, 25)
		menuPillBtn.BackgroundTransparency = 0.04
		menuPillBtn.BorderSizePixel = 0
		menuPillBtn.AutoButtonColor = false
		menuPillBtn.Text = ""
		menuPillBtn.Active = true
		menuPillBtn.Draggable = true
		menuPillBtn.Parent = hudGui
		Instance.new("UICorner", menuPillBtn).CornerRadius = UDim.new(1, 0)
		attachRgbBorder(menuPillBtn, 2.2, 3)

		local pillGradBg = Instance.new("UIGradient")
		pillGradBg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(22, 14, 42)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(10, 18, 36)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(28, 12, 38))
		})
		pillGradBg.Parent = menuPillBtn

		local avtRing = Instance.new("Frame")
		avtRing.Size = UDim2.new(0, pillH - 12, 0, pillH - 12)
		avtRing.Position = UDim2.new(0, 6, 0.5, -math.floor((pillH - 12) / 2))
		avtRing.BackgroundColor3 = Config.Theme.PanelBg
		avtRing.BorderSizePixel = 0
		avtRing.Parent = menuPillBtn
		Instance.new("UICorner", avtRing).CornerRadius = UDim.new(1, 0)
		attachRgbBorder(avtRing, 1.6, 5)

		if avatarUri then
			local avtImg = Instance.new("ImageLabel")
			avtImg.Size = UDim2.new(1, -2, 1, -2)
			avtImg.Position = UDim2.new(0, 1, 0, 1)
			avtImg.BackgroundTransparency = 1
			avtImg.Image = avatarUri
			avtImg.Parent = avtRing
			Instance.new("UICorner", avtImg).CornerRadius = UDim.new(1, 0)
		end

		local pillMainLbl = Instance.new("TextLabel")
		pillMainLbl.Size = UDim2.new(1, -(pillH + 74), 0, 20)
		pillMainLbl.Position = UDim2.new(0, pillH + 4, 0, 6)
		pillMainLbl.BackgroundTransparency = 1
		pillMainLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(pillMainLbl, "BuilderSans", Enum.Font.SourceSansBold)
		pillMainLbl.TextSize = isMobile and 12 or 13.5
		pillMainLbl.TextXAlignment = Enum.TextXAlignment.Left
		pillMainLbl.TextTruncate = Enum.TextTruncate.AtEnd
		pillMainLbl.Text = "✦ " .. Config.BrandName .. " • DUNGEON HUB"
		pillMainLbl.Parent = menuPillBtn

		local pillSubLbl = Instance.new("TextLabel")
		pillSubLbl.Size = UDim2.new(1, -(pillH + 74), 0, 15)
		pillSubLbl.Position = UDim2.new(0, pillH + 4, 0, 26)
		pillSubLbl.BackgroundTransparency = 1
		pillSubLbl.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(pillSubLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		pillSubLbl.TextSize = isMobile and 10 or 11
		pillSubLbl.TextXAlignment = Enum.TextXAlignment.Left
		pillSubLbl.TextTruncate = Enum.TextTruncate.AtEnd
		pillSubLbl.Text = "Chạm mở Card • Chạy 1 lần/phiên"
		pillSubLbl.Parent = menuPillBtn

		local pillTagBtn = Instance.new("TextLabel")
		pillTagBtn.Size = UDim2.new(0, 62, 0, 26)
		pillTagBtn.Position = UDim2.new(1, -70, 0.5, -13)
		pillTagBtn.BackgroundColor3 = Color3.fromRGB(24, 32, 56)
		pillTagBtn.TextColor3 = Config.Theme.GoldAccent
		applySafeFont(pillTagBtn, "BuilderSans", Enum.Font.SourceSansBold)
		pillTagBtn.TextSize = 11
		pillTagBtn.Text = "CARD ▾"
		pillTagBtn.Parent = menuPillBtn
		Instance.new("UICorner", pillTagBtn).CornerRadius = UDim.new(1, 0)

		local cardW = isMobile and 366 or 600
		local cardH = isMobile and 354 or 342

		local dashCard = Instance.new("Frame")
		dashCard.Name = "KaitunDashboardCard"
		dashCard.Size = UDim2.new(0, cardW, 0, cardH)
		dashCard.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		dashCard.BackgroundColor3 = Config.Theme.CardBg
		dashCard.BackgroundTransparency = 0.02
		dashCard.BorderSizePixel = 0
		dashCard.Visible = false
		dashCard.Active = true
		dashCard.Draggable = true
		dashCard.Parent = hudGui
		Instance.new("UICorner", dashCard).CornerRadius = UDim.new(0, 18)
		attachRgbBorder(dashCard, 2.2, 3)

		local headBar = Instance.new("Frame")
		headBar.Size = UDim2.new(1, -24, 0, 48)
		headBar.Position = UDim2.new(0, 12, 0, 10)
		headBar.BackgroundColor3 = Config.Theme.TileBg
		headBar.BackgroundTransparency = 0.15
		headBar.BorderSizePixel = 0
		headBar.Parent = dashCard
		Instance.new("UICorner", headBar).CornerRadius = UDim.new(0, 12)

		local headAvtFrame = Instance.new("Frame")
		headAvtFrame.Size = UDim2.new(0, 36, 0, 36)
		headAvtFrame.Position = UDim2.new(0, 6, 0.5, -18)
		headAvtFrame.BackgroundColor3 = Config.Theme.PanelBg
		headAvtFrame.BorderSizePixel = 0
		headAvtFrame.Parent = headBar
		Instance.new("UICorner", headAvtFrame).CornerRadius = UDim.new(1, 0)

		if avatarUri then
			local hImg = Instance.new("ImageLabel")
			hImg.Size = UDim2.new(1, -2, 1, -2)
			hImg.Position = UDim2.new(0, 1, 0, 1)
			hImg.BackgroundTransparency = 1
			hImg.Image = avatarUri
			hImg.Parent = headAvtFrame
			Instance.new("UICorner", hImg).CornerRadius = UDim.new(1, 0)
		end

		local accLbl = Instance.new("TextLabel")
		accLbl.Size = UDim2.new(0.56, -48, 0, 20)
		accLbl.Position = UDim2.new(0, 48, 0, 5)
		accLbl.BackgroundTransparency = 1
		accLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(accLbl, "BuilderSans", Enum.Font.SourceSansBold)
		accLbl.TextSize = 13
		accLbl.TextXAlignment = Enum.TextXAlignment.Left
		accLbl.TextTruncate = Enum.TextTruncate.AtEnd
		accLbl.Text = "Player"
		accLbl.Parent = headBar

		local subLbl = Instance.new("TextLabel")
		subLbl.Size = UDim2.new(0.56, -48, 0, 15)
		subLbl.Position = UDim2.new(0, 48, 0, 25)
		subLbl.BackgroundTransparency = 1
		subLbl.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(subLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		subLbl.TextSize = 10.5
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		subLbl.TextTruncate = Enum.TextTruncate.AtEnd
		subLbl.Text = Config.BrandName .. " • " .. Config.BrandSub
		subLbl.Parent = headBar

		local timeLbl = Instance.new("TextLabel")
		timeLbl.Size = UDim2.new(0.44, -44, 1, 0)
		timeLbl.Position = UDim2.new(0.56, 0, 0, 0)
		timeLbl.BackgroundTransparency = 1
		timeLbl.TextColor3 = Config.Theme.GoldAccent
		applySafeFont(timeLbl, "RobotoMedium", Enum.Font.SourceSansBold)
		timeLbl.TextSize = 10.5
		timeLbl.TextXAlignment = Enum.TextXAlignment.Right
		timeLbl.TextTruncate = Enum.TextTruncate.AtEnd
		timeLbl.Text = "0day, 0hrs, 0min, 0sec"
		timeLbl.Parent = headBar

		local closeCardBtn = Instance.new("TextButton")
		closeCardBtn.Size = UDim2.new(0, 26, 0, 26)
		closeCardBtn.Position = UDim2.new(1, -32, 0.5, -13)
		closeCardBtn.BackgroundColor3 = Config.Theme.PanelBg
		closeCardBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(closeCardBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeCardBtn.TextSize = 13
		closeCardBtn.Text = "✕"
		closeCardBtn.Parent = headBar
		Instance.new("UICorner", closeCardBtn).CornerRadius = UDim.new(0, 8)

		-- Thanh chọn 3 chế độ Dungeon: Easy / Hard / Challenge
		local modeBar = Instance.new("Frame")
		modeBar.Name = "DungeonModeBar"
		modeBar.Size = UDim2.new(1, -24, 0, 34)
		modeBar.Position = UDim2.new(0, 12, 0, 62)
		modeBar.BackgroundColor3 = Config.Theme.TileBg
		modeBar.BackgroundTransparency = 0.12
		modeBar.BorderSizePixel = 0
		modeBar.Parent = dashCard
		Instance.new("UICorner", modeBar).CornerRadius = UDim.new(0, 10)
		local modeBarStroke = Instance.new("UIStroke")
		modeBarStroke.Thickness = 1.2
		modeBarStroke.Color = Config.Theme.PrimaryAccent
		modeBarStroke.Parent = modeBar

		local modeTitleLbl = Instance.new("TextLabel")
		modeTitleLbl.Size = UDim2.new(0, 108, 1, 0)
		modeTitleLbl.Position = UDim2.new(0, 10, 0, 0)
		modeTitleLbl.BackgroundTransparency = 1
		modeTitleLbl.TextColor3 = Config.Theme.GoldAccent
		applySafeFont(modeTitleLbl, "BuilderSans", Enum.Font.SourceSansBold)
		modeTitleLbl.TextSize = 11
		modeTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
		modeTitleLbl.Text = "CHẾ ĐỘ (3 MODE):"
		modeTitleLbl.Parent = modeBar

		local modeNames = { "Easy", "Hard", "Challenge" }
		local modeBtns = {}

		local function refreshModeButtons(activeMode)
			local cur = tostring(activeMode or "Easy")
			for _, mName in ipairs(modeNames) do
				local b = modeBtns[mName]
				if b then
					local isSel = (string.lower(mName) == string.lower(cur))
					b.BackgroundColor3 = isSel and Config.Theme.BtnLaunchBg or Config.Theme.PanelBg
					b.TextColor3 = isSel and Color3.fromRGB(255, 255, 255) or Config.Theme.TextSub
				end
			end
		end

		for idx, mName in ipairs(modeNames) do
			local btn = Instance.new("TextButton")
			btn.Name = "ModeBtn_" .. mName
			btn.Size = UDim2.new(0, isMobile and 74 or 144, 0, 24)
			btn.Position = UDim2.new(0, (isMobile and 104 or 118) + (idx - 1) * (isMobile and 78 or 152), 0.5, -12)
			btn.BorderSizePixel = 0
			applySafeFont(btn, "BuilderSans", Enum.Font.SourceSansBold)
			btn.TextSize = 11
			btn.Text = mName
			btn.Parent = modeBar
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
			modeBtns[mName] = btn

			btn.MouseButton1Click:Connect(function()
				local cfg = getDungeonCfg()
				cfg.DungeonMode = mName
				_ENV.Config = cfg
				refreshModeButtons(mName)
				setActionState("Đã chọn chế độ: " .. mName, "")
			end)
		end

		local gridArea = Instance.new("Frame")
		gridArea.Size = UDim2.new(1, -24, 1, -108)
		gridArea.Position = UDim2.new(0, 12, 0, 102)
		gridArea.BackgroundTransparency = 1
		gridArea.Parent = dashCard

		local tAction = createInfoTile(gridArea, UDim2.new(0, 0, 0, 0), UDim2.new(0.58, -5, 0.36, -4), Config.Theme.SecondaryAccent, "ĐANG LÀM GÌ", "Đang khởi tạo...", "Trạng thái hoạt động", Config.Theme.TextMain)
		local tMode = createInfoTile(gridArea, UDim2.new(0.58, 5, 0, 0), UDim2.new(0.42, -5, 0.36, -4), Config.Theme.PrimaryAccent, "CHẾ ĐỘ DUNGEON", "Easy", "Vũ khí: Melee", Config.Theme.PrimaryAccent)
		local tFloor = createInfoTile(gridArea, UDim2.new(0, 0, 0.36, 4), UDim2.new(0.50, -5, 0.30, -4), Config.Theme.GoldAccent, "MÀN / TẦNG", "Phòng chờ / Dừng 20", "Giới hạn tầng cấu hình", Config.Theme.GoldAccent)
		local tHp = createInfoTile(gridArea, UDim2.new(0.50, 5, 0.36, 4), UDim2.new(0.50, -5, 0.30, -4), Config.Theme.HpColor, "MÁU NHÂN VẬT", "0 / 0 HP", "Phe: ---", Config.Theme.HpColor)
		local tBeli = createInfoTile(gridArea, UDim2.new(0, 0, 0.66, 4), UDim2.new(0.34, -5, 0.34, -4), Config.Theme.BeliColor, "BELI", "$ ---", "Tiền trong game", Config.Theme.BeliColor)
		local tFrag = createInfoTile(gridArea, UDim2.new(0.34, 3, 0.66, 4), UDim2.new(0.33, -5, 0.34, -4), Config.Theme.FragColor, "FRAGMENTS", "---", "Điểm nâng cấp", Config.Theme.FragColor)
		local tBounty = createInfoTile(gridArea, UDim2.new(0.67, 3, 0.66, 4), UDim2.new(0.33, -3, 0.34, -4), Config.Theme.GoldAccent, "BOUNTY / HONOR", "---", "Thẻ chọn: Melee", Config.Theme.TextMain)

		local function syncCardOpenState(isOpen)
			dashCard.Visible = isOpen
			pillTagBtn.Text = isOpen and "ẨN ▴" or "CARD ▾"
		end

		menuPillBtn.MouseButton1Click:Connect(function()
			syncCardOpenState(not dashCard.Visible)
		end)
		closeCardBtn.MouseButton1Click:Connect(function()
			syncCardOpenState(false)
		end)

		task.spawn(function()
			local pRot = 0
			while hudGui and hudGui.Parent do
				pRot = (pRot + 3) % 360
				pillGradBg.Rotation = pRot
				local info = readLiveKaitunInfo()
				refreshModeButtons(info.mode)
				accLbl.Text = info.playerTitle
				timeLbl.Text = "Session: " .. info.sessionStr
				local actFull = info.countdown ~= "" and (info.action .. " • " .. info.countdown) or info.action
				tAction.Value.Text = actFull
				tAction.Sub.Text = "Team: " .. info.team
				tMode.Value.Text = info.mode
				tMode.Sub.Text = "Vũ khí: " .. info.weapon
				tFloor.Value.Text = info.floor
				tFloor.Sub.Text = "Mục tiêu dừng: Floor " .. info.stopFloor
				tHp.Value.Text = info.hp
				tHp.Sub.Text = "Phe hiện tại: " .. info.team
				tBeli.Value.Text = info.beli
				tFrag.Value.Text = info.fragments
				tBounty.Value.Text = info.bounty
				tBounty.Sub.Text = "PickCard: " .. info.pickCard
				pillMainLbl.Text = "✦ " .. Config.BrandName .. " • " .. info.mode
				pillSubLbl.Text = actFull
				task.wait(0.45)
			end
		end)

		return hudGui
	end

	local function startPersistentAvatarGuard(avatarUri)
		if _ENV.DuyAhAvatarGuardStarted then return end
		_ENV.DuyAhAvatarGuardStarted = true

		local function ensureHudExists()
			for _, c in ipairs(getExecutorContainers()) do
				if c:FindFirstChild("DuyAhAvatarCardGui") then
					return
				end
			end
			createAvatarCardHud(avatarUri)
		end

		local lp = Players.LocalPlayer
		if lp then
			lp.CharacterAdded:Connect(function()
				task.wait(1.5)
				ensureHudExists()
			end)
		end

		task.spawn(function()
			while true do
				ensureHudExists()
				task.wait(2)
			end
		end)
	end

	local function runDungeonOnceSafely()
		if hasDungeonAlreadyExecutedInSession() then
			setActionState("Đang chạy Kaitun Dungeon (Đã chạy 1 lần)", "")
			return true
		end

		markDungeonExecutedInSession()

		local cfg = getDungeonCfg()
		_ENV.Config = cfg

		local okFetch, rawCode = pcall(function()
			return game:HttpGet(Config.DungeonUrl, true)
		end)
		if not okFetch or type(rawCode) ~= "string" or #rawCode == 0 then
			_ENV[Config.DungeonOnceFlagKey] = false
			setActionState("Lỗi tải Dungeon.lua", "")
			warn("[DuyAh VNX] Không tải được Dungeon.lua:", rawCode)
			return false
		end

		local fn, compErr = loadstring(rawCode)
		if type(fn) ~= "function" then
			_ENV[Config.DungeonOnceFlagKey] = false
			setActionState("Lỗi biên dịch Dungeon.lua", "")
			warn("[DuyAh VNX] Lỗi biên dịch Dungeon.lua:", compErr)
			return false
		end

		local okRun, runErr = pcall(fn)
		if not okRun then
			setActionState("Lỗi trong Dungeon.lua", "")
			warn("[DuyAh VNX] Lỗi thực thi Dungeon.lua:", runErr)
			return false
		end

		setActionState("Đang chạy Kaitun Dungeon", "")
		return true
	end

	local function setupAutoLoadOnTeleport()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or _ENV.FirebaseKeyLoader_Queued or type(qtp) ~= "function" then
			return
		end
		if Config.LoaderUrl == "" then return end

		local sessKey = getActiveVerifiedSessionKey() or ""
		local presetPrefix = ""
		if sessKey ~= "" then
			presetPrefix = ([[
				getgenv().SessionVerifiedKey = %q
				getgenv().UserFirebaseKey = %q
			]]):format(sessKey, sessKey)
		end

		_ENV.FirebaseKeyLoader_Queued = true
		pcall(qtp, ([[
			repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
			task.wait(1)
			getgenv().%s = true
			%s
			loadstring(game:HttpGet("%s", true))()
		]]):format(Config.DungeonOnceFlagKey, presetPrefix, Config.LoaderUrl))
	end

	local function startKaitunFlow()
		if _ENV.DuyAhKaitunFlowStarted then return end
		_ENV.DuyAhKaitunFlowStarted = true
		_ENV.DuyAhRunClock = os.clock()

		local avatarUri = resolvePlayerAvatarAsset()
		createAvatarCardHud(avatarUri)
		startPersistentAvatarGuard(avatarUri)
		setupAutoLoadOnTeleport()

		task.spawn(function()
			waitForGameAndPlayerGui(25)

			if hasDungeonAlreadyExecutedInSession() then
				setActionState("Đang chạy Kaitun Dungeon", "")
				return
			end

			local inDungeon = isInDungeonArea()
			if not inDungeon then
				setActionState("Đang tự chọn băng Hải Quân...", "")
				selectMarinesTeam()

				local waitSec = tonumber(Config.DungeonLoadDelaySeconds) or 20
				task.spawn(runDungeonOnceSafely)
				for rem = waitSec, 1, -1 do
					setActionState("Đang load menu Dungeon", tostring(rem) .. "s")
					task.wait(1)
				end
			else
				runDungeonOnceSafely()
			end
		end)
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
			return utcTs + os.difftime(now, os.time(os.date("!*t", now)))
		end
		return utcTs
	end

	local function getOrCreateDeviceId()
		if type(isfile) == "function" and type(readfile) == "function" then
			local ok, savedId = pcall(function()
				return isfile(Config.DeviceIdFile) and readfile(Config.DeviceIdFile) or nil
			end)
			if ok and type(savedId) == "string" and #trimKey(savedId) >= 6 then
				return trimKey(savedId)
			end
		end

		local rawId = nil
		if type(gethwid) == "function" then
			local okHw, hw = pcall(gethwid)
			if okHw and type(hw) == "string" and #hw > 0 then
				rawId = "DEV-" .. string.upper(string.sub(hw:gsub("[^%w]", ""), 1, 10))
			end
		end
		if not rawId or #rawId < 6 then
			local chars, randPart = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", ""
			for _ = 1, 8 do
				local idx = math.random(1, #chars)
				randPart = randPart .. string.sub(chars, idx, idx)
			end
			rawId = "DEV-" .. randPart
		end
		if type(writefile) == "function" then pcall(writefile, Config.DeviceIdFile, rawId) end
		return rawId
	end

	local function saveKeyToDevice(keyStr)
		local cleaned = trimKey(keyStr)
		if cleaned == "" then return end
		_ENV.SavedFirebaseKey = cleaned
		_ENV.UserFirebaseKey = cleaned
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
		_ENV.UserFirebaseKey = nil
		clearSessionVerified()
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SaveFileName) then delfile(Config.SaveFileName) end
			end)
		end
	end

	local function detectRobloxDeviceInfo()
		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local execName = (type(identifyexecutor) == "function" and select(1, identifyexecutor())) or "Executor"
		local cam = Workspace.CurrentCamera
		local screenStr = cam and (math.floor(cam.ViewportSize.X) .. "x" .. math.floor(cam.ViewportSize.Y)) or "Unknown"
		if isMobile then
			return { type = "mobile", icon = "fa-mobile-alt", name = "Roblox Mobile (" .. tostring(execName) .. ")", platform = "Mobile", screen = screenStr }
		end
		return { type = "pc", icon = "fa-desktop", name = "Roblox PC (" .. tostring(execName) .. ")", platform = "Windows/PC", screen = screenStr }
	end

	local function fetchPublicIp()
		local ok, res = safeHttpGetNoCache("https://api.ipify.org?format=json")
		if ok then
			local okDec, data = pcall(function() return HttpService:JSONDecode(res) end)
			if okDec and type(data) == "table" and type(data.ip) == "string" then return data.ip end
		end
		return "Hidden IP"
	end

	local function registerDeviceToFirebase(verifiedKey)
		task.spawn(function()
			local devId = getOrCreateDeviceId()
			local devInfo = detectRobloxDeviceInfo()
			local ipAddr = fetchPublicIp()
			local isoNow = os.date("!%Y-%m-%dT%H:%M:%SZ")
			local lp = Players.LocalPlayer
			local userDisplay = (lp and lp.Name or "Player") .. " [" .. tostring(verifiedKey) .. "]"
			sendFirebaseJson("PUT", "/devices/" .. devId .. ".json", {
				device_id = devId, name = devInfo.name, type = devInfo.type, icon = devInfo.icon,
				ip = ipAddr, status = "online", user_agent = "RobloxClient/" .. devInfo.platform,
				platform = devInfo.platform, screen = devInfo.screen, language = "en-US",
				last_active = isoNow, created_at = isoNow, user = userDisplay,
				role = "client", license_key = verifiedKey
			})
		end)
	end

	local function checkDeviceQuota(keyStr, maxDevicesRaw)
		if not Config.EnforceDeviceLimit then return true end
		if maxDevicesRaw == nil or tostring(maxDevicesRaw) == "unlimited" then return true end
		local maxCount = tonumber(maxDevicesRaw)
		if not maxCount or maxCount <= 0 then return true end
		local okDev, rawDev = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/devices.json")
		if not okDev or trimKey(rawDev) == "null" then return true end
		local okDec, devicesTable = pcall(function() return HttpService:JSONDecode(rawDev) end)
		if not okDec or type(devicesTable) ~= "table" then return true end
		local currentDevId = getOrCreateDeviceId()
		local usedByOthers = 0
		for devId, devData in pairs(devicesTable) do
			if type(devData) == "table" and string.upper(trimKey(devData.license_key)) == keyStr then
				if tostring(devId) ~= currentDevId and tostring(devData.device_id or "") ~= currentDevId then
					usedByOthers = usedByOthers + 1
				end
			end
		end
		return (usedByOthers + 1) <= maxCount
	end

	local function verifyKeyFromFirebase(inputKey, isInitialAuth)
		local cleaned = string.upper(trimKey(inputKey))
		if cleaned == "" then return false, "Vui lòng nhập key." end
		local okHttp, rawJson = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/keys.json")
		if not okHttp then return false, "Không kết nối được Firebase." end
		if trimKey(rawJson) == "null" then return false, "Key không tồn tại." end
		local okDec, keysTable = pcall(function() return HttpService:JSONDecode(rawJson) end)
		if not okDec or type(keysTable) ~= "table" then return false, "Dữ liệu Firebase lỗi." end

		local matchedId, matchedData = nil, nil
		for firebaseId, item in pairs(keysTable) do
			if type(item) == "table" and string.upper(trimKey(item.license_key)) == cleaned then
				matchedId, matchedData = firebaseId, item
				break
			end
		end
		if not matchedData then return false, "Key không tồn tại hoặc đã xóa." end
		if tostring(matchedData.status or ""):lower() == "banned" then return false, "Key đã bị khóa (BANNED)." end
		if matchedData.expires_at ~= nil and tostring(matchedData.expires_at) ~= "" then
			local expTs = parseIsoToTimestamp(tostring(matchedData.expires_at))
			if expTs and os.time() >= expTs then return false, "Key đã hết hạn." end
		end
		if not checkDeviceQuota(cleaned, matchedData.devices) then
			return false, "Đã đạt giới hạn thiết bị (" .. tostring(matchedData.devices) .. ")."
		end
		if isInitialAuth and Config.MarkAsUsedOnSuccess and matchedId and tostring(matchedData.status or ""):lower() == "unused" then
			task.spawn(function() sendFirebaseJson("PATCH", "/keys/" .. matchedId .. ".json", { status = "used" }) end)
		end
		return true, "Key hợp lệ!"
	end

	local createKeyUI
	local activateVerifiedSession

	local function startBackgroundKeySync(uiParent, activeKey)
		_ENV.ActiveVerifiedKey = activeKey
		if _ENV.KeySyncLoopStarted then return end
		_ENV.KeySyncLoopStarted = true

		task.spawn(function()
			while task.wait(Config.SyncIntervalSeconds) do
				local currentKey = _ENV.ActiveVerifiedKey
				if not currentKey then break end
				local stillValid, reason = verifyKeyFromFirebase(currentKey, false)
				if not stillValid then
					clearSavedKey()
					_ENV.DuyAhKaitunFlowStarted = false
					_ENV[Config.DungeonOnceFlagKey] = false
					_ENV.KeySyncLoopStarted = false
					createKeyUI(uiParent, "Key bị thu hồi: " .. reason, "", true)
					break
				end
			end
		end)
	end

	local function destroyKeyGui()
		setScreenBlur(false)
		for _, c in ipairs(getExecutorContainers()) do
			local oldGui = c:FindFirstChild("FirebaseKeySystemGui")
			if oldGui then oldGui:Destroy() end
		end
	end

	activateVerifiedSession = function(uiParent, cleanedKey, screenGui)
		saveKeyToDevice(cleanedKey)
		markSessionVerified(cleanedKey)
		registerDeviceToFirebase(cleanedKey)
		startBackgroundKeySync(uiParent, cleanedKey)
		if screenGui and screenGui.Parent then screenGui:Destroy() end
		startKaitunFlow()
	end

	createKeyUI = function(uiParent, initialStatus, prefillKey, isErrorState)
		destroyKeyGui()
		setScreenBlur(true, 14)

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "FirebaseKeySystemGui"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 2147483647
		screenGui.Parent = uiParent

		local dimBg = Instance.new("Frame")
		dimBg.Size = UDim2.new(1, 0, 1, 0)
		dimBg.BackgroundColor3 = Color3.fromRGB(6, 10, 18)
		dimBg.BackgroundTransparency = 0.45
		dimBg.BorderSizePixel = 0
		dimBg.Parent = screenGui

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local cardW, cardH = isMobile and 356 or 430, isMobile and 262 or 272

		local mainFrame = Instance.new("Frame")
		mainFrame.Name = "MainCard"
		mainFrame.Size = UDim2.new(0, cardW, 0, cardH)
		mainFrame.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		mainFrame.BackgroundColor3 = Config.Theme.CardBg
		mainFrame.BackgroundTransparency = 0.02
		mainFrame.BorderSizePixel = 0
		mainFrame.Active = true
		mainFrame.Draggable = true
		mainFrame.Parent = screenGui
		Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 18)
		attachRgbBorder(mainFrame, 2.2, 3)

		local titleLabel = Instance.new("TextLabel")
		titleLabel.Size = UDim2.new(1, -60, 0, 24)
		titleLabel.Position = UDim2.new(0, 16, 0, 14)
		titleLabel.BackgroundTransparency = 1
		titleLabel.TextColor3 = Config.Theme.TextMain
		applySafeFont(titleLabel, "BuilderSans", Enum.Font.SourceSansBold)
		titleLabel.TextSize = 18
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Text = Config.BrandName
		titleLabel.Parent = mainFrame

		local subTitle = Instance.new("TextLabel")
		subTitle.Size = UDim2.new(1, -60, 0, 16)
		subTitle.Position = UDim2.new(0, 16, 0, 38)
		subTitle.BackgroundTransparency = 1
		subTitle.TextColor3 = Config.Theme.SecondaryAccent
		applySafeFont(subTitle, "RobotoMedium", Enum.Font.SourceSans)
		subTitle.TextSize = 11.5
		subTitle.TextXAlignment = Enum.TextXAlignment.Left
		subTitle.Text = Config.BrandSub
		subTitle.Parent = mainFrame

		local closeBtn = Instance.new("TextButton")
		closeBtn.Size = UDim2.new(0, 28, 0, 28)
		closeBtn.Position = UDim2.new(1, -42, 0, 16)
		closeBtn.BackgroundColor3 = Config.Theme.PanelBg
		closeBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(closeBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeBtn.TextSize = 13
		closeBtn.Text = "✕"
		closeBtn.Parent = mainFrame
		Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
		closeBtn.MouseButton1Click:Connect(function()
			setScreenBlur(false)
			screenGui:Destroy()
		end)

		local statusBanner = Instance.new("Frame")
		statusBanner.Size = UDim2.new(1, -28, 0, 32)
		statusBanner.Position = UDim2.new(0, 14, 0, 64)
		statusBanner.BackgroundColor3 = Config.Theme.PanelBg
		statusBanner.BorderSizePixel = 0
		statusBanner.Parent = mainFrame
		Instance.new("UICorner", statusBanner).CornerRadius = UDim.new(0, 8)

		local statusLabel = Instance.new("TextLabel")
		statusLabel.Size = UDim2.new(1, -16, 1, 0)
		statusLabel.Position = UDim2.new(0, 8, 0, 0)
		statusLabel.BackgroundTransparency = 1
		statusLabel.TextColor3 = isErrorState and Color3.fromRGB(252, 165, 165) or Config.Theme.TextMain
		applySafeFont(statusLabel, "RobotoMedium", Enum.Font.SourceSans)
		statusLabel.TextSize = 12
		statusLabel.TextXAlignment = Enum.TextXAlignment.Left
		statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
		statusLabel.Text = initialStatus or "Bấm TIẾP TỤC để kiểm tra key."
		statusLabel.Parent = statusBanner

		local function setStatus(text, stateType)
			statusLabel.Text = text
			statusLabel.TextColor3 = (stateType == "error" and Color3.fromRGB(252, 165, 165))
				or (stateType == "success" and Config.Theme.BeliColor)
				or Config.Theme.TextMain
		end

		local inputWrap = Instance.new("Frame")
		inputWrap.Size = UDim2.new(1, -28, 0, 44)
		inputWrap.Position = UDim2.new(0, 14, 0, 106)
		inputWrap.BackgroundColor3 = Config.Theme.InputBg
		inputWrap.BorderSizePixel = 0
		inputWrap.Parent = mainFrame
		Instance.new("UICorner", inputWrap).CornerRadius = UDim.new(0, 10)

		local keyBox = Instance.new("TextBox")
		keyBox.Size = UDim2.new(1, -66, 1, 0)
		keyBox.Position = UDim2.new(0, 12, 0, 0)
		keyBox.BackgroundTransparency = 1
		keyBox.TextColor3 = Config.Theme.TextMain
		keyBox.PlaceholderColor3 = Config.Theme.TextSub
		keyBox.PlaceholderText = "DUYAH-VNX-XXXXXX"
		keyBox.Text = prefillKey or ""
		keyBox.ClearTextOnFocus = false
		applySafeFont(keyBox, "RobotoMedium", Enum.Font.SourceSansBold)
		keyBox.TextSize = 13
		keyBox.TextXAlignment = Enum.TextXAlignment.Left
		keyBox.Parent = inputWrap

		local clearInputBtn = Instance.new("TextButton")
		clearInputBtn.Size = UDim2.new(0, 48, 0, 28)
		clearInputBtn.Position = UDim2.new(1, -54, 0.5, -14)
		clearInputBtn.BackgroundColor3 = Config.Theme.PanelBg
		clearInputBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(clearInputBtn, "BuilderSans", Enum.Font.SourceSansBold)
		clearInputBtn.TextSize = 11
		clearInputBtn.Text = "CLEAR"
		clearInputBtn.Parent = inputWrap
		Instance.new("UICorner", clearInputBtn).CornerRadius = UDim.new(0, 6)
		clearInputBtn.MouseButton1Click:Connect(function()
			keyBox.Text = ""
			clearSavedKey()
			setStatus("Đã xóa key lưu. Nhập key mới rồi bấm TIẾP TỤC.", "info")
		end)

		local btnRow = Instance.new("Frame")
		btnRow.Size = UDim2.new(1, -28, 0, 44)
		btnRow.Position = UDim2.new(0, 14, 0, 160)
		btnRow.BackgroundTransparency = 1
		btnRow.Parent = mainFrame

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.42, -5, 1, 0)
		getKeyBtn.Position = UDim2.new(0, 0, 0, 0)
		getKeyBtn.BackgroundColor3 = Config.Theme.PanelBg
		getKeyBtn.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "GET KEY"
		getKeyBtn.Parent = btnRow
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local continueBtn = Instance.new("TextButton")
		continueBtn.Size = UDim2.new(0.58, -5, 1, 0)
		continueBtn.Position = UDim2.new(0.42, 5, 0, 0)
		continueBtn.BackgroundColor3 = Config.Theme.BtnLaunchBg
		continueBtn.TextColor3 = Config.Theme.BtnLaunchText
		applySafeFont(continueBtn, "BuilderSans", Enum.Font.SourceSansBold)
		continueBtn.TextSize = 13
		continueBtn.Text = "TIẾP TỤC"
		continueBtn.Parent = btnRow
		Instance.new("UICorner", continueBtn).CornerRadius = UDim.new(0, 10)

		local footerLabel = Instance.new("TextLabel")
		footerLabel.Size = UDim2.new(1, -28, 0, 20)
		footerLabel.Position = UDim2.new(0, 14, 1, -26)
		footerLabel.BackgroundTransparency = 1
		footerLabel.TextColor3 = Config.Theme.TextSub
		applySafeFont(footerLabel, "RobotoMedium", Enum.Font.SourceSans)
		footerLabel.TextSize = 11
		footerLabel.Text = "Device ID: " .. getOrCreateDeviceId() .. " • Bấm TIẾP TỤC để check key"
		footerLabel.Parent = mainFrame

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				setStatus("Đã copy link lấy key!", "info")
			else
				setStatus("Link: " .. Config.GetKeyWebUrl, "info")
			end
		end)

		local busy = false
		continueBtn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			continueBtn.Text = "ĐANG CHECK..."
			setStatus("Đang kiểm tra key trên Firebase...", "info")
			local cleaned = string.upper(trimKey(keyBox.Text))
			local isValid, msg = verifyKeyFromFirebase(cleaned, true)
			if not isValid then
				clearSavedKey()
				keyBox.Text = ""
				setStatus(msg, "error")
				continueBtn.Text = "TIẾP TỤC"
				busy = false
				return
			end
			setStatus("Key hợp lệ! Đang vào Kaitun...", "success")
			task.wait(0.2)
			activateVerifiedSession(uiParent, cleaned, screenGui)
		end)
	end

	task.spawn(function()
		waitForGameAndPlayerGui(25)
		local uiParent = getPrimaryUiParent()
		if not uiParent then
			warn("[" .. Config.BrandName .. "] Could not find UI container.")
			return
		end

		local activeSessionKey = getActiveVerifiedSessionKey()
		if activeSessionKey and activeSessionKey ~= "" then
			startBackgroundKeySync(uiParent, activeSessionKey)
			startKaitunFlow()
			return
		end

		local presetKey = getPresetKey()
		local savedKey = loadKeyFromDevice()
		local initialKey = presetKey or savedKey or ""

		if initialKey ~= "" then
			createKeyUI(uiParent, "Key đã sẵn sàng. Bấm TIẾP TỤC để check key.", initialKey, false)
		else
			createKeyUI(uiParent, "Nhập key rồi bấm TIẾP TỤC để kiểm tra.", "", false)
		end
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Startup error:", bootErr)
end
