-- ============================================================================
-- DUYAH VNX • KAITUN AUTO-LOAD KEY + EXPIRE CHECK + MOBILE SAFE
-- ============================================================================
repeat
	task.wait()
until game:IsLoaded() and game:GetService("Players").LocalPlayer

local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "DuyAh VNX • AUTO KEY & KAITUN",
		CustomLogoUrl = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg",

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetHubUrl = "https://raw.githubusercontent.com/kairvip903/Kaitunmaxlevel/main/Kaitunmax",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua",

		SaveFileName = "duyah_kaitun_autokey.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		EnforceDeviceLimit = true
	}

	local Theme = {
		CardBg = Color3.fromRGB(11, 11, 11),
		SurfaceBg = Color3.fromRGB(20, 20, 20),
		InputBg = Color3.fromRGB(16, 16, 16),
		BtnSecondaryBg = Color3.fromRGB(30, 30, 30),
		PrimaryWhite = Color3.fromRGB(255, 255, 255),
		SoftWhite = Color3.fromRGB(235, 235, 235),
		DarkText = Color3.fromRGB(11, 11, 11),
		SubText = Color3.fromRGB(175, 175, 175),
		MutedText = Color3.fromRGB(130, 130, 130),
		ErrorStroke = Color3.fromRGB(255, 115, 125),
		ErrorText = Color3.fromRGB(255, 145, 155)
	}

	-- Bảng cấu hình Kaitun của DuyAh VNX
	getgenv().DuyAhKaitun = getgenv().DuyAhKaitun or {
		Items = {
			SkullGuitar = true,
			Godhuman = true,
			CDK = true,
			PullLever = true,
		},
		Race = "Keep",
		Haki = {
			Buso = true,
			Geppo = true,
			Soru = true,
			Ken = true,
		},
		Fruit = {
			Random = true,
			Store = true,
			Collect = true,
			Sniper = { "Leopard-Leopard", "Kitsune-Kitsune", "Dragon-Dragon", "Yeti-Yeti", "Gas-Gas" },
			Lock = {},
		},
		Fragments = 0,
		Device = {
			HideUI = false,
			WhiteScreen = false,
			FPS = 0,
		},
		Chat = "",
		Webhook = "",
	}

	-- Giữ tương thích với các script đọc biến Kaitun hoặc script_key
	getgenv().Kaitun = getgenv().DuyAhKaitun

	local function trimKey(val)
		return tostring(val or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function applySafeFont(guiObj, primaryName, fallbackEnum)
		pcall(function()
			guiObj.Font = Enum.Font[primaryName]
		end)
		if not guiObj.Font then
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

	local function getPrimaryUiParent()
		local containers = getExecutorContainers()
		if containers[1] then return containers[1] end
		local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
		return lp:WaitForChild("PlayerGui", 10)
	end

	local function getHttpRequestFn()
		return (syn and syn.request) or request or http_request or (http and http.request)
	end

	local function safeHttpGetNoCache(baseUrl)
		if type(baseUrl) ~= "string" or baseUrl == "" then
			return false, "Empty URL."
		end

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

		local okGet, res = pcall(function()
			return game:HttpGet(freshUrl, true)
		end)
		if okGet and type(res) == "string" and #res > 0 then
			return true, res
		end
		return false, tostring(res or "HttpGet failed")
	end

	local function resolveCustomLogoAsset()
		local url = trimKey(Config.CustomLogoUrl)
		if url == "" then return nil end
		if string.find(url, "^rbxassetid://") then return url end

		local getAssetFn = getcustomasset or getsynasset
		if type(getAssetFn) ~= "function" or type(writefile) ~= "function" then
			return nil
		end

		local ext = string.match(url:lower(), "%.(jpe?g)") and "jpg" or "png"
		local cacheFile = "duyah_vnx_avatar." .. ext

		local imgBytes = nil
		local reqFn = getHttpRequestFn()
		if type(reqFn) == "function" then
			local okReq, resp = pcall(function()
				return reqFn({
					Url = url,
					Method = "GET",
					Headers = {
						["Accept"] = "image/avif,image/webp,image/apng,image/*,*/*;q=0.8",
						["User-Agent"] = "Mozilla/5.0"
					}
				})
			end)
			if okReq and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 200 then
				imgBytes = resp.Body
			end
		end

		if not imgBytes then
			local okImg, raw = pcall(function()
				return game:HttpGet(url, true)
			end)
			if okImg and type(raw) == "string" and #raw > 200 then
				imgBytes = raw
			end
		end

		if imgBytes then
			local okWrite = pcall(writefile, cacheFile, imgBytes)
			if okWrite then
				local okAsset, assetUri = pcall(getAssetFn, cacheFile)
				if okAsset and type(assetUri) == "string" and #assetUri > 0 then
					return assetUri
				end
			end
		end

		return nil
	end

	local function sendFirebaseJson(method, path, bodyTable)
		local reqFn = getHttpRequestFn()
		if type(reqFn) ~= "function" then
			return false, "Executor does not support HTTP requests."
		end

		local url = Config.FirebaseBaseUrl .. path
		local okSend, resp = pcall(function()
			return reqFn({
				Url = url,
				Method = method,
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = HttpService:JSONEncode(bodyTable)
			})
		end)

		if okSend and type(resp) == "table" and (resp.StatusCode == 200 or resp.StatusCode == 204) then
			return true, resp.Body
		end
		return false, tostring(resp and resp.StatusCode or resp)
	end

	local function parseIsoToTimestamp(isoStr)
		if type(isoStr) ~= "string" or isoStr == "" then
			return nil
		end
		local y, m, d, hh, mm, ss = isoStr:match("^(%d+)%-(%d+)%-(%d+)T(%d+):(%d+):(%d+)")
		if not y then return nil end

		local ok, utcTs = pcall(function()
			return os.time({
				year = tonumber(y),
				month = tonumber(m),
				day = tonumber(d),
				hour = tonumber(hh),
				min = tonumber(mm),
				sec = tonumber(ss)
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
			local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
			local randPart = ""
			for _ = 1, 8 do
				local idx = math.random(1, #chars)
				randPart = randPart .. string.sub(chars, idx, idx)
			end
			rawId = "DEV-" .. randPart
		end

		if type(writefile) == "function" then
			pcall(writefile, Config.DeviceIdFile, rawId)
		end
		return rawId
	end

	local function saveKeyToDevice(keyStr)
		local cleaned = string.upper(trimKey(keyStr))
		if cleaned == "" then return end

		_ENV.SavedDuyAhKaitunKey = cleaned
		if type(writefile) == "function" then
			pcall(function()
				writefile(Config.SaveFileName, HttpService:JSONEncode({
					key = cleaned,
					savedAt = os.time()
				}))
			end)
		end
	end

	local function loadKeyFromDevice()
		if type(isfile) == "function" and type(readfile) == "function" then
			local okRead, raw = pcall(function()
				if isfile(Config.SaveFileName) then
					return readfile(Config.SaveFileName)
				end
				return nil
			end)
			if okRead and type(raw) == "string" and #raw > 0 then
				local okDec, data = pcall(function()
					return HttpService:JSONDecode(raw)
				end)
				if okDec and type(data) == "table" and type(data.key) == "string" then
					local cleaned = string.upper(trimKey(data.key))
					if cleaned ~= "" then
						_ENV.SavedDuyAhKaitunKey = cleaned
						return cleaned
					end
				end
			end
		end

		local envKey = string.upper(trimKey(_ENV.SavedDuyAhKaitunKey))
		return envKey ~= "" and envKey or nil
	end

	local function clearSavedKey()
		_ENV.SavedDuyAhKaitunKey = nil
		_ENV.ActiveDuyAhKaitunKey = nil
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function()
				if isfile(Config.SaveFileName) then
					delfile(Config.SaveFileName)
				end
			end)
		end
	end

	local function detectRobloxDeviceInfo()
		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local execName = (type(identifyexecutor) == "function" and select(1, identifyexecutor())) or "Executor"
		local cam = workspace.CurrentCamera
		local screenStr = cam and (math.floor(cam.ViewportSize.X) .. "x" .. math.floor(cam.ViewportSize.Y)) or "Unknown"

		if isMobile then
			return {
				type = "mobile",
				icon = "fa-mobile-alt",
				name = "Roblox Mobile (" .. tostring(execName) .. ")",
				platform = "Mobile",
				screen = screenStr
			}
		end

		return {
			type = "pc",
			icon = "fa-desktop",
			name = "Roblox PC (" .. tostring(execName) .. ")",
			platform = "Windows/PC",
			screen = screenStr
		}
	end

	local function fetchPublicIp()
		local ok, res = safeHttpGetNoCache("https://api.ipify.org?format=json")
		if ok then
			local okDec, data = pcall(function()
				return HttpService:JSONDecode(res)
			end)
			if okDec and type(data) == "table" and type(data.ip) == "string" then
				return data.ip
			end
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

			local payload = {
				device_id = devId,
				name = devInfo.name,
				type = devInfo.type,
				icon = devInfo.icon,
				ip = ipAddr,
				status = "online",
				user_agent = "RobloxClient/" .. devInfo.platform,
				platform = devInfo.platform,
				screen = devInfo.screen,
				language = "en-US",
				last_active = isoNow,
				created_at = isoNow,
				user = userDisplay,
				role = "client",
				license_key = verifiedKey
			}

			sendFirebaseJson("PUT", "/devices/" .. devId .. ".json", payload)
		end)
	end

	local function checkDeviceQuota(keyStr, maxDevicesRaw)
		if not Config.EnforceDeviceLimit then return true end
		if maxDevicesRaw == nil or tostring(maxDevicesRaw) == "unlimited" then return true end

		local maxCount = tonumber(maxDevicesRaw)
		if not maxCount or maxCount <= 0 then return true end

		local okDev, rawDev = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/devices.json")
		if not okDev or trimKey(rawDev) == "null" then return true end

		local okDec, devicesTable = pcall(function()
			return HttpService:JSONDecode(rawDev)
		end)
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
		if cleaned == "" then
			return false, "Please enter a license key."
		end

		local okHttp, rawJson = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/keys.json")
		if not okHttp then
			return false, "Cannot connect to Firebase server."
		end

		if trimKey(rawJson) == "null" then
			return false, "Key not found or removed."
		end

		local okDec, keysTable = pcall(function()
			return HttpService:JSONDecode(rawJson)
		end)
		if not okDec or type(keysTable) ~= "table" then
			return false, "Invalid database response."
		end

		local matchedId = nil
		local matchedData = nil

		for firebaseId, item in pairs(keysTable) do
			if type(item) == "table" and string.upper(trimKey(item.license_key)) == cleaned then
				matchedId = firebaseId
				matchedData = item
				break
			end
		end

		if not matchedData then
			return false, "Key does not exist or has been deleted."
		end

		if tostring(matchedData.status or ""):lower() == "banned" then
			return false, "This key has been BANNED."
		end

		if matchedData.expires_at ~= nil and tostring(matchedData.expires_at) ~= "" then
			local expTs = parseIsoToTimestamp(tostring(matchedData.expires_at))
			if expTs and os.time() >= expTs then
				return false, "Key đã hết hạn — không tự load script."
			end
		end

		if not checkDeviceQuota(cleaned, matchedData.devices) then
			return false, "Device limit reached (" .. tostring(matchedData.devices) .. " max)."
		end

		if isInitialAuth and Config.MarkAsUsedOnSuccess and matchedId and tostring(matchedData.status or ""):lower() == "unused" then
			task.spawn(function()
				sendFirebaseJson("PATCH", "/keys/" .. matchedId .. ".json", { status = "used" })
			end)
		end

		return true, "Key verified!"
	end

	local createKeyUI

	local function startBackgroundKeySync(uiParent, activeKey, logoAssetUri)
		_ENV.ActiveDuyAhKaitunKey = activeKey
		if _ENV.DuyAhKaitunSyncStarted then return end
		_ENV.DuyAhKaitunSyncStarted = true

		task.spawn(function()
			while task.wait(Config.SyncIntervalSeconds) do
				local currentKey = _ENV.ActiveDuyAhKaitunKey
				if not currentKey then break end

				local stillValid, reason = verifyKeyFromFirebase(currentKey, false)
				if not stillValid then
					clearSavedKey()
					_ENV.DuyAhKaitunLoaded = false
					_ENV.DuyAhKaitunSyncStarted = false
					createKeyUI(uiParent, "Key hết hạn / thu hồi: " .. reason, "", logoAssetUri, true)
					break
				end
			end
		end)
	end

	local function showLoadingBar(uiParent)
		for _, c in ipairs(getExecutorContainers()) do
			local oldBar = c:FindFirstChild("DuyAhKaitunLoadBar")
			if oldBar then oldBar:Destroy() end
		end

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhKaitunLoadBar"
		gui.ResetOnSpawn = false
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		gui.DisplayOrder = 150
		gui.Parent = uiParent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local w = isMobile and 280 or 340
		local h = 86

		local box = Instance.new("Frame")
		box.Size = UDim2.new(0, w, 0, h)
		box.Position = UDim2.new(0.5, -math.floor(w / 2), 0.12, 0)
		box.BackgroundColor3 = Theme.CardBg
		box.BackgroundTransparency = 0.04
		box.BorderSizePixel = 0
		box.Parent = gui
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 12)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.5
		st.Color = Theme.SoftWhite
		st.Parent = box

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -24, 0, 20)
		lbl.Position = UDim2.new(0, 12, 0, 10)
		lbl.BackgroundTransparency = 1
		lbl.TextColor3 = Theme.PrimaryWhite
		applySafeFont(lbl, "BuilderSans", Enum.Font.SourceSansBold)
		lbl.TextSize = 13
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = Config.BrandName .. " Kaitun • 0%"
		lbl.Parent = box

		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, -24, 0, 10)
		track.Position = UDim2.new(0, 12, 0, 44)
		track.BackgroundColor3 = Theme.BtnSecondaryBg
		track.BorderSizePixel = 0
		track.Parent = box
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = Theme.PrimaryWhite
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local function setPct(pct, note)
			pct = math.clamp(math.floor(pct), 0, 100)
			lbl.Text = (note or (Config.BrandName .. " Kaitun")) .. " • " .. tostring(pct) .. "%"
			TweenService:Create(fill, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(pct / 100, 0, 1, 0)
			}):Play()
		end

		local function closeBar()
			setPct(100, "Ready")
			task.wait(0.3)
			if gui and gui.Parent then
				gui:Destroy()
			end
		end

		return { SetPct = setPct, Close = closeBar }
	end

	local function launchKaitunScript(uiParent, verifiedKey)
		if _ENV.DuyAhKaitunLoaded then return end
		_ENV.DuyAhKaitunLoaded = true

		getgenv().script_key = verifiedKey
		getgenv().Kaitun = getgenv().DuyAhKaitun

		task.spawn(function()
			local bar = showLoadingBar(uiParent)
			bar.SetPct(30, "Loading Kaitun")

			local okGet, source = safeHttpGetNoCache(Config.TargetHubUrl)
			if not okGet then
				_ENV.DuyAhKaitunLoaded = false
				bar.Close()
				warn("[" .. Config.BrandName .. "] Failed to fetch Kaitun:", source)
				return
			end

			bar.SetPct(75, "Compiling")
			local fn, syntaxErr = loadstring(source)
			if type(fn) ~= "function" then
				_ENV.DuyAhKaitunLoaded = false
				bar.Close()
				warn("[" .. Config.BrandName .. "] Syntax error:", syntaxErr)
				return
			end

			bar.SetPct(95, "Launching")
			task.spawn(function()
				local okRun, runErr = pcall(fn)
				if not okRun then
					warn("[" .. Config.BrandName .. "] Runtime warning:", runErr)
				end
			end)

			task.wait(0.45)
			bar.Close()
		end)
	end

	local function setupAutoLoadOnTeleport()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or _ENV.DuyAhKaitunQueued or type(qtp) ~= "function" then
			return
		end
		if Config.LoaderUrl == "" then return end

		_ENV.DuyAhKaitunQueued = true
		pcall(qtp, ([[
			if not game:IsLoaded() then game.Loaded:Wait() end
			task.wait(1)
			loadstring(game:HttpGet("%s", true))()
		]]):format(Config.LoaderUrl))
	end

	local function destroyKeyGui()
		for _, c in ipairs(getExecutorContainers()) do
			local oldGui = c:FindFirstChild("DuyAhKaitunKeyGui")
			if oldGui then oldGui:Destroy() end
		end
	end

	createKeyUI = function(uiParent, initialStatus, prefillKey, logoAssetUri, isErrorState)
		destroyKeyGui()

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "DuyAhKaitunKeyGui"
		screenGui.ResetOnSpawn = false
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 999999
		screenGui.Parent = uiParent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local cardW = isMobile and 330 or 390
		local cardH = isMobile and 255 or 268

		local mainFrame = Instance.new("Frame")
		mainFrame.Name = "MainCard"
		mainFrame.Size = UDim2.new(0, cardW, 0, cardH)
		mainFrame.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		mainFrame.BackgroundColor3 = Theme.CardBg
		mainFrame.BackgroundTransparency = 0.03
		mainFrame.BorderSizePixel = 0
		mainFrame.Active = false
		mainFrame.Draggable = false
		mainFrame.ZIndex = 2
		mainFrame.Parent = screenGui

		Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 14)

		local cardStroke = Instance.new("UIStroke")
		cardStroke.Thickness = 1.6
		cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		cardStroke.Color = Theme.SoftWhite
		cardStroke.Parent = mainFrame

		local headerFrame = Instance.new("Frame")
		headerFrame.Size = UDim2.new(1, -28, 0, 52)
		headerFrame.Position = UDim2.new(0, 14, 0, 12)
		headerFrame.BackgroundTransparency = 1
		headerFrame.Parent = mainFrame

		local avatarRing = Instance.new("Frame")
		avatarRing.Size = UDim2.new(0, 44, 0, 44)
		avatarRing.Position = UDim2.new(0, 0, 0.5, -22)
		avatarRing.BackgroundColor3 = Theme.SurfaceBg
		avatarRing.BorderSizePixel = 0
		avatarRing.Parent = headerFrame
		Instance.new("UICorner", avatarRing).CornerRadius = UDim.new(1, 0)

		local ringStroke = Instance.new("UIStroke")
		ringStroke.Thickness = 1.6
		ringStroke.Color = Theme.PrimaryWhite
		ringStroke.Parent = avatarRing

		if logoAssetUri then
			local avatarImg = Instance.new("ImageLabel")
			avatarImg.Size = UDim2.new(1, -4, 1, -4)
			avatarImg.Position = UDim2.new(0, 2, 0, 2)
			avatarImg.BackgroundTransparency = 1
			avatarImg.Image = logoAssetUri
			avatarImg.Parent = avatarRing
			Instance.new("UICorner", avatarImg).CornerRadius = UDim.new(1, 0)
		else
			local fallbackLetter = Instance.new("TextLabel")
			fallbackLetter.Size = UDim2.new(1, 0, 1, 0)
			fallbackLetter.BackgroundTransparency = 1
			fallbackLetter.Text = "D"
			fallbackLetter.TextColor3 = Theme.PrimaryWhite
			applySafeFont(fallbackLetter, "BuilderSans", Enum.Font.SourceSansBold)
			fallbackLetter.TextSize = 22
			fallbackLetter.Parent = avatarRing
		end

		local titleLabel = Instance.new("TextLabel")
		titleLabel.Size = UDim2.new(1, -92, 0, 24)
		titleLabel.Position = UDim2.new(0, 54, 0, 4)
		titleLabel.BackgroundTransparency = 1
		titleLabel.TextColor3 = Theme.PrimaryWhite
		applySafeFont(titleLabel, "BuilderSans", Enum.Font.SourceSansBold)
		titleLabel.TextSize = 18
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Text = Config.BrandName
		titleLabel.Parent = headerFrame

		local subTitle = Instance.new("TextLabel")
		subTitle.Size = UDim2.new(1, -92, 0, 16)
		subTitle.Position = UDim2.new(0, 54, 0, 27)
		subTitle.BackgroundTransparency = 1
		subTitle.TextColor3 = Theme.SubText
		applySafeFont(subTitle, "RobotoMedium", Enum.Font.SourceSansBold)
		subTitle.TextSize = 11
		subTitle.TextXAlignment = Enum.TextXAlignment.Left
		subTitle.Text = Config.BrandSub
		subTitle.Parent = headerFrame

		local closeBtn = Instance.new("TextButton")
		closeBtn.Size = UDim2.new(0, 28, 0, 28)
		closeBtn.Position = UDim2.new(1, -28, 0.5, -14)
		closeBtn.BackgroundColor3 = Theme.BtnSecondaryBg
		closeBtn.TextColor3 = Theme.SoftWhite
		applySafeFont(closeBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeBtn.TextSize = 13
		closeBtn.Text = "✕"
		closeBtn.Parent = headerFrame
		Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
		closeBtn.MouseButton1Click:Connect(function()
			screenGui:Destroy()
		end)

		local statusBanner = Instance.new("Frame")
		statusBanner.Size = UDim2.new(1, -28, 0, 30)
		statusBanner.Position = UDim2.new(0, 14, 0, 70)
		statusBanner.BackgroundColor3 = Theme.SurfaceBg
		statusBanner.BorderSizePixel = 0
		statusBanner.Parent = mainFrame
		Instance.new("UICorner", statusBanner).CornerRadius = UDim.new(0, 8)

		local statusStroke = Instance.new("UIStroke")
		statusStroke.Thickness = 1
		statusStroke.Color = isErrorState and Theme.ErrorStroke or Color3.fromRGB(85, 85, 85)
		statusStroke.Parent = statusBanner

		local statusLabel = Instance.new("TextLabel")
		statusLabel.Size = UDim2.new(1, -16, 1, 0)
		statusLabel.Position = UDim2.new(0, 8, 0, 0)
		statusLabel.BackgroundTransparency = 1
		statusLabel.TextColor3 = isErrorState and Theme.ErrorText or Theme.SoftWhite
		applySafeFont(statusLabel, "RobotoMedium", Enum.Font.SourceSans)
		statusLabel.TextSize = 12
		statusLabel.TextXAlignment = Enum.TextXAlignment.Left
		statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
		statusLabel.Text = initialStatus or "Complete tasks on website to get your key."
		statusLabel.Parent = statusBanner

		local function setStatus(text, stateType)
			statusLabel.Text = text
			if stateType == "error" then
				statusStroke.Color = Theme.ErrorStroke
				statusLabel.TextColor3 = Theme.ErrorText
			elseif stateType == "success" then
				statusStroke.Color = Theme.PrimaryWhite
				statusLabel.TextColor3 = Theme.PrimaryWhite
			else
				statusStroke.Color = Color3.fromRGB(115, 115, 115)
				statusLabel.TextColor3 = Theme.SubText
			end
		end

		local inputWrap = Instance.new("Frame")
		inputWrap.Size = UDim2.new(1, -28, 0, 46)
		inputWrap.Position = UDim2.new(0, 14, 0, 110)
		inputWrap.BackgroundColor3 = Theme.InputBg
		inputWrap.BorderSizePixel = 0
		inputWrap.ZIndex = 5
		inputWrap.Parent = mainFrame
		Instance.new("UICorner", inputWrap).CornerRadius = UDim.new(0, 10)

		local keyBox = Instance.new("TextBox")
		keyBox.Name = "KeyInputBox"
		keyBox.Size = UDim2.new(1, -72, 1, 0)
		keyBox.Position = UDim2.new(0, 12, 0, 0)
		keyBox.BackgroundTransparency = 1
		keyBox.TextColor3 = Theme.PrimaryWhite
		keyBox.PlaceholderColor3 = Theme.MutedText
		keyBox.PlaceholderText = "BANANA-RONALDO-DUYAHVNX-XXXXXX"
		keyBox.Text = prefillKey or ""
		keyBox.ClearTextOnFocus = false
		keyBox.MultiLine = false
		keyBox.TextEditable = true
		keyBox.Active = true
		keyBox.ZIndex = 8
		applySafeFont(keyBox, "RobotoMedium", Enum.Font.SourceSansBold)
		keyBox.TextSize = 13
		keyBox.TextXAlignment = Enum.TextXAlignment.Left
		keyBox.Parent = inputWrap

		local clearInputBtn = Instance.new("TextButton")
		clearInputBtn.Name = "ClearKeyBtn"
		clearInputBtn.Size = UDim2.new(0, 50, 0, 30)
		clearInputBtn.Position = UDim2.new(1, -56, 0.5, -15)
		clearInputBtn.BackgroundColor3 = Theme.BtnSecondaryBg
		clearInputBtn.TextColor3 = Theme.SoftWhite
		clearInputBtn.Active = true
		clearInputBtn.ZIndex = 9
		applySafeFont(clearInputBtn, "BuilderSans", Enum.Font.SourceSansBold)
		clearInputBtn.TextSize = 11
		clearInputBtn.Text = "CLEAR"
		clearInputBtn.Parent = inputWrap
		Instance.new("UICorner", clearInputBtn).CornerRadius = UDim.new(0, 6)

		-- Hỗ trợ chạm bất kỳ vùng trống nào trong ô nhập trên điện thoại để mở bàn phím ngay
		inputWrap.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				task.defer(function()
					pcall(function()
						keyBox:CaptureFocus()
					end)
				end)
			end
		end)

		clearInputBtn.MouseButton1Click:Connect(function()
			keyBox.Text = ""
			clearSavedKey()
			setStatus("Cleared saved key. Paste a new key.", "info")
		end)

		local btnRow = Instance.new("Frame")
		btnRow.Size = UDim2.new(1, -28, 0, 44)
		btnRow.Position = UDim2.new(0, 14, 0, 166)
		btnRow.BackgroundTransparency = 1
		btnRow.Parent = mainFrame

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.45, -5, 1, 0)
		getKeyBtn.Position = UDim2.new(0, 0, 0, 0)
		getKeyBtn.BackgroundColor3 = Theme.SurfaceBg
		getKeyBtn.TextColor3 = Theme.PrimaryWhite
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "GET KEY"
		getKeyBtn.Parent = btnRow
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local verifyBtn = Instance.new("TextButton")
		verifyBtn.Size = UDim2.new(0.55, -5, 1, 0)
		verifyBtn.Position = UDim2.new(0.45, 5, 0, 0)
		verifyBtn.BackgroundColor3 = Theme.PrimaryWhite
		verifyBtn.TextColor3 = Theme.DarkText
		applySafeFont(verifyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		verifyBtn.TextSize = 13
		verifyBtn.Text = "LAUNCH KAITUN"
		verifyBtn.Parent = btnRow
		Instance.new("UICorner", verifyBtn).CornerRadius = UDim.new(0, 10)

		local footerLabel = Instance.new("TextLabel")
		footerLabel.Size = UDim2.new(1, -28, 0, 20)
		footerLabel.Position = UDim2.new(0, 14, 1, -28)
		footerLabel.BackgroundTransparency = 1
		footerLabel.TextColor3 = Theme.MutedText
		applySafeFont(footerLabel, "RobotoMedium", Enum.Font.SourceSans)
		footerLabel.TextSize = 11
		footerLabel.Text = "Device ID: " .. getOrCreateDeviceId() .. "  •  Auto Key"
		footerLabel.Parent = mainFrame

		mainFrame.BackgroundTransparency = 1
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0.03
		}):Play()

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				setStatus("Copied Get-Key link! Open browser & finish tasks.", "info")
			else
				setStatus("Visit: " .. Config.GetKeyWebUrl, "info")
			end
		end)

		local busy = false
		verifyBtn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			verifyBtn.Text = "CHECKING..."

			local cleaned = string.upper(trimKey(keyBox.Text))
			local isValid, msg = verifyKeyFromFirebase(cleaned, true)
			if not isValid then
				clearSavedKey()
				keyBox.Text = ""
				setStatus(msg, "error")
				verifyBtn.Text = "LAUNCH KAITUN"
				busy = false
				return
			end

			saveKeyToDevice(cleaned)
			registerDeviceToFirebase(cleaned)
			setupAutoLoadOnTeleport()
			startBackgroundKeySync(uiParent, cleaned, logoAssetUri)

			setStatus("Verified! Launching Kaitun...", "success")
			task.wait(0.2)

			screenGui:Destroy()
			launchKaitunScript(uiParent, cleaned)
		end)
	end

	-- Khởi động: tự kiểm tra Key đã lưu; nếu còn hạn thì tự load luôn, hết hạn thì xóa và dừng
	task.spawn(function()
		local uiParent = getPrimaryUiParent()
		if not uiParent then
			warn("[" .. Config.BrandName .. "] Could not find UI container.")
			return
		end

		local logoAssetUri = resolveCustomLogoAsset()
		local savedKey = loadKeyFromDevice()
		if savedKey then
			local isValid, reason = verifyKeyFromFirebase(savedKey, false)
			if isValid then
				registerDeviceToFirebase(savedKey)
				setupAutoLoadOnTeleport()
				startBackgroundKeySync(uiParent, savedKey, logoAssetUri)
				launchKaitunScript(uiParent, savedKey)
				return
			else
				clearSavedKey()
				createKeyUI(uiParent, reason, "", logoAssetUri, true)
				return
			end
		end

		createKeyUI(uiParent, "Nhập Key 1 lần để tự load lần sau.", "", logoAssetUri, false)
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Startup error:", bootErr)
end
