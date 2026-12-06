-- ============================================================================
-- DUYAH VNX • KAITUN KSHUB FAST EDITION (NO LAG • CONFIG ATTACHED IMMEDIATELY)
-- ============================================================================
if not game:IsLoaded() then
	pcall(function() game.Loaded:Wait() end)
end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
if not lp:FindFirstChild("PlayerGui") then
	pcall(function() lp:WaitForChild("PlayerGui", 15) end)
end

local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

-- Gắn Config trực tiếp và chạy chung ngay từ đầu để không bị trễ/đứng tab
local function applyKaitunConfig()
	if type(_ENV.Config) ~= "table" then
		_ENV.Config = {
			Team = "Pirates",
			FastTween = true,
			AutoHop = false,
			HopWhenIdle = false,
			FpsBoost = false,
			FpsCap = 60,
			RemoveSFX = true,
			BlockAcc = true,
			BlackScreen = false,
			DisableIslandLOD = false,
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
				FullMoon = true,
				Darkbeard = true,
				SoulReaper = true,
				CakePrince = true,
				PirateRaid = true
			},
			WebhookEnabled = false,
			WebhookUrl = "",
			WebhookIntervalMinutes = 5
		}
	end
	if _G then
		_G.Config = _ENV.Config
	end
end

applyKaitunConfig()

local SystemCfg = {
	BrandName = "DuyAh VNX",
	PresetKey = "",
	AutoLaunchWithKey = true,
	CustomLoadDuration = 8, -- Nhanh gọn, không giam tab lâu gây đứng
	AutoOptimizeMap = true,
	StartExpanded = true,
	GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
	FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
	TargetKaitunUrl = "https://raw.githubusercontent.com/flametest08-lgtm/kshub/refs/heads/main/kshubkaitun.lua",
	LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/kaitun_kshub.lua",
	SaveFileName = "duyah_firebase_key.json",
	AutoLoadOnTeleport = true,
	MarkAsUsedOnSuccess = true
}

local function trimStr(s)
	return tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

local function saveKey(k)
	local c = string.upper(trimStr(k))
	if c == "" then return end
	_ENV.SavedFirebaseKey = c
	if type(writefile) == "function" then
		pcall(function() writefile(SystemCfg.SaveFileName, HttpService:JSONEncode({ key = c })) end)
	end
end

local function loadSavedKey()
	if type(isfile) == "function" and type(readfile) == "function" then
		local ok, raw = pcall(function() return isfile(SystemCfg.SaveFileName) and readfile(SystemCfg.SaveFileName) or nil end)
		if ok and type(raw) == "string" and #raw > 0 then
			local okD, dec = pcall(function() return HttpService:JSONDecode(raw) end)
			if okD and type(dec) == "table" and trimStr(dec.key) ~= "" then
				return string.upper(trimStr(dec.key))
			end
		end
	end
	return string.upper(trimStr(_ENV.SavedFirebaseKey))
end

local function clearSavedKey()
	_ENV.SavedFirebaseKey = nil
	_ENV.ActiveVerifiedKey = nil
	if type(isfile) == "function" and type(delfile) == "function" then
		pcall(function() if isfile(SystemCfg.SaveFileName) then delfile(SystemCfg.SaveFileName) end end)
	end
end

local function getStartKey()
	local g = string.upper(trimStr(_ENV.Key or (_G and _G.Key)))
	if g ~= "" then saveKey(g); return g end
	local s = loadSavedKey()
	if s ~= "" then return s end
	return string.upper(trimStr(SystemCfg.PresetKey))
end

local function getReqFn()
	return (syn and syn.request) or request or http_request or (http and http.request)
end

local function httpGetFresh(url)
	local sep = string.find(url, "?", 1, true) and "&" or "?"
	local fresh = url .. sep .. "t=" .. tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))
	local rf = getReqFn()
	if type(rf) == "function" then
		local ok, resp = pcall(function() return rf({ Url = fresh, Method = "GET" }) end)
		if ok and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 0 then
			return true, resp.Body
		end
	end
	local okG, res = pcall(function() return game:HttpGet(fresh, true) end)
	if okG and type(res) == "string" and #res > 0 then return true, res end
	return false, tostring(res)
end

local function verifyKey(rawKey, markUsed)
	local k = string.upper(trimStr(rawKey))
	if k == "" then return false, "Vui lòng nhập Key." end
	local ok, raw = httpGetFresh(SystemCfg.FirebaseBaseUrl .. "/keys.json")
	if not ok or trimStr(raw) == "null" then return false, "Không tìm thấy Key hoặc lỗi mạng." end
	local okD, tbl = pcall(function() return HttpService:JSONDecode(raw) end)
	if not okD or type(tbl) ~= "table" then return false, "Dữ liệu Key không hợp lệ." end

	for id, item in pairs(tbl) do
		if type(item) == "table" and string.upper(trimStr(item.license_key)) == k then
			if tostring(item.status or ""):lower() == "banned" then return false, "Key đã bị khóa." end
			if markUsed and SystemCfg.MarkAsUsedOnSuccess and tostring(item.status or ""):lower() == "unused" then
				local rf = getReqFn()
				if type(rf) == "function" then
					pcall(function()
						rf({
							Url = SystemCfg.FirebaseBaseUrl .. "/keys/" .. id .. ".json",
							Method = "PATCH",
							Headers = { ["Content-Type"] = "application/json" },
							Body = HttpService:JSONEncode({ status = "used" })
						})
					end)
				end
			end
			return true, "Hợp lệ!"
		end
	end
	return false, "Key không tồn tại."
end

local function getUiContainers()
	local list, seen = {}, {}
	local function addC(c)
		if c and not seen[c] then seen[c] = true; table.insert(list, c) end
	end
	if type(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and h then addC(h) end
	end
	pcall(function() local _ = CoreGui.Name; addC(CoreGui) end)
	if lp and lp:FindFirstChild("PlayerGui") then addC(lp.PlayerGui) end
	return list
end

local function getUiParent()
	local list = getUiContainers()
	return list[1] or lp:WaitForChild("PlayerGui")
end

local function resolveAvatarUri(userId)
	local uid = tonumber(userId) or (lp and lp.UserId)
	if uid and uid > 0 then
		local okT, thumb = pcall(function()
			return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
		end)
		if okT and type(thumb) == "string" and #thumb > 0 then return thumb end
		return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(uid) .. "&w=150&h=150"
	end
	return nil
end

local function formatNum(n)
	local num = tonumber(n)
	if not num then return tostring(n or "0") end
	local s = tostring(math.floor(num))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return s
end

local function formatClock(sec)
	sec = math.max(0, math.floor(tonumber(sec) or 0))
	local m = math.floor(sec / 60)
	local s = sec % 60
	return string.format("%02d:%02d", m, s)
end

-- Dọn map & hiệu ứng nhẹ, chạy từng cụm nhỏ để không làm đứng khung hình
local function cleanMapLight()
	if _ENV.DuyAhKshubMapCleaned then return end
	_ENV.DuyAhKshubMapCleaned = true
	task.spawn(function()
		pcall(function()
			Lighting.GlobalShadows = false
			for _, e in ipairs(Lighting:GetChildren()) do
				if e:IsA("Sky") or e:IsA("Atmosphere") or e:IsA("Clouds") then
					e:Destroy()
				end
			end
		end)
		local desc = workspace:GetDescendants()
		for i = 1, #desc do
			local obj = desc[i]
			if obj:IsA("BasePart") then
				local humModel = obj:FindFirstAncestorOfClass("Model")
					and obj:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid")
				if not humModel then
					obj.CastShadow = false
					local n = string.lower(obj.Name)
					local isDecor = n:find("tree") or n:find("leaf") or n:find("bush") or n:find("rock") or n:find("flower")
					local isFloor = n:find("ground") or n:find("floor") or n:find("island") or n:find("base")
					if isDecor and not isFloor then
						obj.Transparency = 1
						obj.CanCollide = false
					elseif isFloor then
						obj.Transparency = 0.35
					end
				end
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
				obj.Enabled = false
			end
			if i % 600 == 0 then
				task.wait()
			end
		end
	end)
end

local function rebrandKshubLabels()
	if _ENV.DuyAhKshubRebrandRunning then return end
	_ENV.DuyAhKshubRebrandRunning = true
	task.spawn(function()
		for _ = 1, 60 do
			for _, c in ipairs(getUiContainers()) do
				for _, d in ipairs(c:GetDescendants()) do
					local cur = d
					local own = false
					while cur do
						if tostring(cur.Name or ""):find("^DuyAh") then own = true; break end
						cur = cur.Parent
					end
					if not own and (d:IsA("TextLabel") or d:IsA("TextButton")) then
						local txt = tostring(d.Text or "")
						if txt:find("KSHUB") or txt:find("KsHub") then
							pcall(function()
								d.Text = txt:gsub("KSHUB", SystemCfg.BrandName):gsub("KsHub", SystemCfg.BrandName)
							end)
						end
					end
				end
			end
			task.wait(1)
		end
	end)
end

-- Chạy Config + Kaitun ngầm ngay lập tức (không chờ hết màn load mới chạy)
local function launchKaitunBackground()
	if _ENV.DuyAhKshubLaunched then return end
	_ENV.DuyAhKshubLaunched = true
	applyKaitunConfig()

	task.spawn(function()
		local okS, src = httpGetFresh(SystemCfg.TargetKaitunUrl)
		if okS then
			applyKaitunConfig()
			local fn, synErr = loadstring(src)
			if type(fn) == "function" then
				local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
				if SystemCfg.AutoLoadOnTeleport and not _ENV.DuyAhKshubQueued and type(qtp) == "function" and SystemCfg.LoaderUrl ~= "" then
					_ENV.DuyAhKshubQueued = true
					local kVal = string.upper(trimStr(_ENV.ActiveVerifiedKey or getStartKey() or ""))
					local kLine = kVal ~= "" and ('getgenv().Key = ' .. string.format("%q", kVal) .. '\ngetgenv().AutoLaunchWithKey = true\n') or "getgenv().AutoLaunchWithKey = true\n"
					pcall(qtp, ([[
						repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
						task.wait(1)
						%sloadstring(game:HttpGet("%s", true))()
					]]):format(kLine, SystemCfg.LoaderUrl))
				end
				task.spawn(function()
					local okRun, runErr = pcall(fn)
					if not okRun then
						warn("[DuyAh VNX] Kaitun runtime:", runErr)
					end
				end)
				rebrandKshubLabels()
			else
				warn("[DuyAh VNX] Kaitun syntax:", synErr)
			end
		end
	end)
end

local function openKaitunDashboard(parentUi)
	for _, c in ipairs(getUiContainers()) do
		local old = c:FindFirstChild("DuyAhKshubFastHud")
		if old then old:Destroy() end
	end

	local avtUri = resolveAvatarUri(lp and lp.UserId)
	local expanded = SystemCfg.StartExpanded

	local gui = Instance.new("ScreenGui")
	gui.Name = "DuyAhKshubFastHud"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 950
	gui.Parent = parentUi

	local island = Instance.new("Frame")
	island.Size = UDim2.new(0, 320, 0, 34)
	island.Position = UDim2.new(0.5, -160, 0, 10)
	island.BackgroundColor3 = Color3.fromRGB(7, 10, 20)
	island.BorderSizePixel = 0
	island.ZIndex = 30
	island.Parent = gui
	Instance.new("UICorner", island).CornerRadius = UDim.new(1, 0)
	local iSt = Instance.new("UIStroke")
	iSt.Thickness = 1.5
	iSt.Color = Color3.fromRGB(34, 211, 238)
	iSt.Parent = island

	local iBtn = Instance.new("TextButton")
	iBtn.Size = UDim2.new(1, 0, 1, 0)
	iBtn.BackgroundTransparency = 1
	iBtn.Text = SystemCfg.BrandName .. " • Kaitun (Bấm thu/mở)"
	iBtn.TextColor3 = Color3.fromRGB(248, 250, 252)
	iBtn.Font = Enum.Font.SourceSansBold
	iBtn.TextSize = 12
	iBtn.ZIndex = 31
	iBtn.Parent = island

	local card = Instance.new("Frame")
	card.Size = UDim2.new(0, 640, 0, 300)
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.new(0.5, 0, 0.5, 12)
	card.BackgroundColor3 = Color3.fromRGB(11, 15, 30)
	card.BorderSizePixel = 0
	card.Active = true
	card.Draggable = true
	card.Visible = expanded
	card.ZIndex = 15
	card.Parent = gui
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)
	local cSt = Instance.new("UIStroke")
	cSt.Thickness = 1.7
	cSt.Color = Color3.fromRGB(251, 191, 36)
	cSt.Parent = card

	local avtFrame = Instance.new("Frame")
	avtFrame.Size = UDim2.new(0, 42, 0, 42)
	avtFrame.Position = UDim2.new(0, 16, 0, 14)
	avtFrame.BackgroundColor3 = Color3.fromRGB(22, 29, 54)
	avtFrame.BorderSizePixel = 0
	avtFrame.ZIndex = 16
	avtFrame.Parent = card
	Instance.new("UICorner", avtFrame).CornerRadius = UDim.new(1, 0)
	if avtUri then
		local avtImg = Instance.new("ImageLabel")
		avtImg.Size = UDim2.new(1, -4, 1, -4)
		avtImg.Position = UDim2.new(0, 2, 0, 2)
		avtImg.BackgroundTransparency = 1
		avtImg.Image = avtUri
		avtImg.ZIndex = 17
		avtImg.Parent = avtFrame
		Instance.new("UICorner", avtImg).CornerRadius = UDim.new(1, 0)
	end

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(0, 340, 0, 22)
	nameLbl.Position = UDim2.new(0, 66, 0, 14)
	nameLbl.BackgroundTransparency = 1
	nameLbl.TextColor3 = Color3.fromRGB(248, 250, 252)
	nameLbl.Font = Enum.Font.SourceSansBold
	nameLbl.TextSize = 15
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.Text = SystemCfg.BrandName .. " • " .. (lp and tostring(lp.DisplayName) or "Player")
	nameLbl.ZIndex = 16
	nameLbl.Parent = card

	local subLbl = Instance.new("TextLabel")
	subLbl.Size = UDim2.new(0, 340, 0, 18)
	subLbl.Position = UDim2.new(0, 66, 0, 36)
	subLbl.BackgroundTransparency = 1
	subLbl.TextColor3 = Color3.fromRGB(34, 211, 238)
	subLbl.Font = Enum.Font.SourceSansBold
	subLbl.TextSize = 12
	subLbl.TextXAlignment = Enum.TextXAlignment.Left
	subLbl.Text = "@" .. (lp and tostring(lp.Name) or "user") .. " • Config chạy song song"
	subLbl.ZIndex = 16
	subLbl.Parent = card

	local statsBox = Instance.new("TextLabel")
	statsBox.Size = UDim2.new(0, 290, 0, 210)
	statsBox.Position = UDim2.new(0, 16, 0, 70)
	statsBox.BackgroundColor3 = Color3.fromRGB(17, 23, 42)
	statsBox.TextColor3 = Color3.fromRGB(248, 250, 252)
	statsBox.Font = Enum.Font.SourceSansBold
	statsBox.TextSize = 14
	statsBox.TextXAlignment = Enum.TextXAlignment.Left
	statsBox.TextYAlignment = Enum.TextYAlignment.Top
	statsBox.Text = "Đang đồng bộ..."
	statsBox.ZIndex = 16
	statsBox.Parent = card
	Instance.new("UICorner", statsBox).CornerRadius = UDim.new(0, 14)

	local missionBox = Instance.new("TextLabel")
	missionBox.Size = UDim2.new(1, -330, 0, 210)
	missionBox.Position = UDim2.new(0, 316, 0, 70)
	missionBox.BackgroundColor3 = Color3.fromRGB(17, 23, 42)
	missionBox.TextColor3 = Color3.fromRGB(52, 211, 153)
	missionBox.Font = Enum.Font.SourceSansBold
	missionBox.TextSize = 14
	missionBox.TextXAlignment = Enum.TextXAlignment.Left
	missionBox.TextYAlignment = Enum.TextYAlignment.Top
	missionBox.TextWrapped = true
	missionBox.Text = "Đang chạy..."
	missionBox.ZIndex = 16
	missionBox.Parent = card
	Instance.new("UICorner", missionBox).CornerRadius = UDim.new(0, 14)

	iBtn.MouseButton1Click:Connect(function()
		expanded = not expanded
		card.Visible = expanded
		TweenService:Create(island, TweenInfo.new(0.2), {
			Size = expanded and UDim2.new(0, 320, 0, 34) or UDim2.new(0, 196, 0, 34),
			Position = expanded and UDim2.new(0.5, -160, 0, 10) or UDim2.new(0.5, -98, 0, 10)
		}):Play()
	end)

	task.spawn(function()
		local t0 = os.time()
		while gui and gui.Parent do
			local lvl, beli, frag = 0, 0, 0
			pcall(function()
				local d = lp and lp:FindFirstChild("Data")
				if d then
					if d:FindFirstChild("Level") then lvl = tonumber(d.Level.Value) or 0 end
					if d:FindFirstChild("Beli") then beli = tonumber(d.Beli.Value) or 0 end
					if d:FindFirstChild("Fragments") then frag = tonumber(d.Fragments.Value) or 0 end
				end
			end)
			local cfg = type(_ENV.Config) == "table" and _ENV.Config or {}
			statsBox.Text = string.format(
				"\n  LEVEL: %s\n\n  Beli: $ %s\n\n  Fragments: %s\n\n  Session: %s",
				formatNum(lvl), formatNum(beli), formatNum(frag), formatClock(os.time() - t0)
			)
			missionBox.Text = string.format(
				"\n  %s • KAITUN ACTIVE\n\n  Team: %s | FastTween: %s\n  CDK: %s | Soul Guitar: %s\n  Map Cleaned: BẬT",
				SystemCfg.BrandName,
				tostring(cfg.Team or "Pirates"),
				cfg.FastTween and "ON" or "OFF",
				cfg.CursedDualKatana and "ON" or "OFF",
				cfg.SoulGuitar and "ON" or "OFF"
			)
			task.wait(1)
		end
	end)
end

local function runShortLoaderThenHud(parentUi)
	launchKaitunBackground()
	if SystemCfg.AutoOptimizeMap then
		cleanMapLight()
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "DuyAhKshubShortLoader"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000000
	gui.Parent = parentUi

	local bg = Instance.new("Frame")
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.BackgroundColor3 = Color3.fromRGB(5, 8, 18)
	bg.BackgroundTransparency = 0.12
	bg.BorderSizePixel = 0
	bg.Parent = gui

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -40, 0, 44)
	lbl.Position = UDim2.new(0, 20, 0.5, -22)
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = Color3.fromRGB(34, 211, 238)
	lbl.Font = Enum.Font.SourceSansBold
	lbl.TextSize = 17
	lbl.Text = SystemCfg.BrandName .. " • Đang gắn Config & mở Kaitun..."
	lbl.Parent = bg

	local t0 = os.clock()
	while (os.clock() - t0) < SystemCfg.CustomLoadDuration do
		local rem = math.max(0, math.ceil(SystemCfg.CustomLoadDuration - (os.clock() - t0)))
		lbl.Text = SystemCfg.BrandName .. " • Đang chạy song song (" .. tostring(rem) .. "s)"
		task.wait(0.1)
	end

	if gui and gui.Parent then gui:Destroy() end
	openKaitunDashboard(parentUi)
end

local function showKeyPrompt(parentUi, prefill)
	local gui = Instance.new("ScreenGui")
	gui.Name = "DuyAhKshubKeyPrompt"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 999999
	gui.Parent = parentUi

	local box = Instance.new("Frame")
	box.Size = UDim2.new(0, 360, 0, 206)
	box.AnchorPoint = Vector2.new(0.5, 0.5)
	box.Position = UDim2.new(0.5, 0, 0.5, 0)
	box.BackgroundColor3 = Color3.fromRGB(11, 15, 30)
	box.BorderSizePixel = 0
	box.Parent = gui
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 16)
	local st = Instance.new("UIStroke")
	st.Thickness = 1.6
	st.Color = Color3.fromRGB(34, 211, 238)
	st.Parent = box

	local stLbl = Instance.new("TextLabel")
	stLbl.Size = UDim2.new(1, -24, 0, 24)
	stLbl.Position = UDim2.new(0, 12, 0, 14)
	stLbl.BackgroundTransparency = 1
	stLbl.TextColor3 = Color3.fromRGB(251, 191, 36)
	stLbl.Font = Enum.Font.SourceSansBold
	stLbl.TextSize = 13
	stLbl.Text = SystemCfg.BrandName .. " • Nhập Key Kaitun"
	stLbl.Parent = box

	local inp = Instance.new("TextBox")
	inp.Size = UDim2.new(1, -24, 0, 40)
	inp.Position = UDim2.new(0, 12, 0, 48)
	inp.BackgroundColor3 = Color3.fromRGB(20, 27, 48)
	inp.TextColor3 = Color3.fromRGB(248, 250, 252)
	inp.PlaceholderText = "DUYAH-VNX-XXXXX"
	inp.Text = prefill or ""
	inp.Font = Enum.Font.SourceSansBold
	inp.TextSize = 13
	inp.Parent = box
	Instance.new("UICorner", inp).CornerRadius = UDim.new(0, 10)

	local runBtn = Instance.new("TextButton")
	runBtn.Size = UDim2.new(1, -24, 0, 40)
	runBtn.Position = UDim2.new(0, 12, 0, 104)
	runBtn.BackgroundColor3 = Color3.fromRGB(14, 165, 233)
	runBtn.TextColor3 = Color3.fromRGB(248, 250, 252)
	runBtn.Font = Enum.Font.SourceSansBold
	runBtn.TextSize = 13
	runBtn.Text = "XÁC NHẬN & CHẠY"
	runBtn.Parent = box
	Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 10)

	local function submit(kVal)
		runBtn.Text = "CHECKING..."
		local okV, msg = verifyKey(kVal, true)
		if not okV then
			clearSavedKey()
			stLbl.Text = msg
			runBtn.Text = "XÁC NHẬN & CHẠY"
			return
		end
		local cleanK = string.upper(trimStr(kVal))
		_ENV.ActiveVerifiedKey = cleanK
		saveKey(cleanK)
		if gui and gui.Parent then gui:Destroy() end
		runShortLoaderThenHud(parentUi)
	end

	runBtn.MouseButton1Click:Connect(function() submit(inp.Text) end)

	if SystemCfg.AutoLaunchWithKey and trimStr(prefill) ~= "" then
		task.spawn(function() submit(prefill) end)
	end
end
