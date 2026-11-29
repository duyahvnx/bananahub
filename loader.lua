clean_loader_vn = r'''-- ============================================================================
-- DUYAH VNX • MONOCHROME (ĐEN & TRẮNG) + TIẾNG VIỆT ZIN + LOADING BAR + FIX
-- ============================================================================
local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "MONOCHROME • HỆ THỐNG BẢN QUYỀN",
		CustomLogoUrl = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg",

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetHubUrl = "https://raw.githubusercontent.com/redzx999/bananahub/refs/heads/main/main.lua",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua",

		SaveFileName = "duyah_firebase_key.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		EnforceDeviceLimit = true
	}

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
			return false, "URL trống."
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
		return false, tostring(res or "Không tải được dữ liệu.")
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

	-- Giữ nguyên tiếng Việt zin của menu, chỉ thay tên thương hiệu sang DuyAh VNX
	local function brandTextOnly(rawText)
		local txt = tostring(rawText or "")
		if txt == "" then return txt end
		txt = txt:gsub("[Bb]anana%s*[Cc]at%s*[Hh]ub", Config.BrandName)
		txt = txt:gsub("[Bb]anana%s*[Hh]ub", Config.BrandName)
		return txt
	end

	local function toMonochromeColor(c, isAccentOrText)
		local _, s, v = c:ToHSV()
		if s > 0.22 then
			if isAccentOrText then
				return Color3.fromRGB(245, 245, 245)
			else
				return (v > 0.55) and Color3.fromRGB(235, 235, 235) or Color3.fromRGB(16, 16, 16)
			end
		end
		return c
	end

	local function snapshotExecutorGuis()
		local existing = setmetatable({}, { __mode = "k" })
		for _, container in ipairs(getExecutorContainers()) do
			for _, child in ipairs(container:GetChildren()) do
				if child:IsA("ScreenGui") then
					existing[child] = true
				end
			end
		end
		return existing
	end

	-- Chỉ đổi màu & thương hiệu an toàn, KHÔNG chặn bấm nút trên điện thoại
	local function applyBrandAndMonochromeTheme(customAssetUri, preExistingGuis)
		if _ENV.DuyAhBrandHooked then return end
		_ENV.DuyAhBrandHooked = true

		local hookedText = setmetatable({}, { __mode = "k" })
		local hookedImages = setmetatable({}, { __mode = "k" })
		local hubScreenGuis = setmetatable({}, { __mode = "k" })
		local knownLogoAssetIds = {}

		local function isSmallLogoIcon(imgObj)
			if not imgObj:IsA("ImageLabel") then return false end
			local cur = tostring(imgObj.Image or "")
			if cur == "" or cur == customAssetUri then return false end
			if string.find(cur, "^rbxasset://") or string.find(cur, "^rbxthumb://") then
				return false
			end
			if imgObj.ScaleType == Enum.ScaleType.Slice or imgObj.ScaleType == Enum.ScaleType.Tile then
				return false
			end

			local sz = imgObj.AbsoluteSize
			if sz.X >= 26 and sz.X <= 64 and sz.Y >= 26 and sz.Y <= 64 then
				return math.abs(sz.X - sz.Y) <= 6
			end
			return false
		end

		local function replaceLogoOnly(imgObj)
			if not customAssetUri then return end
			if not imgObj:IsA("ImageLabel") then return end
			local cur = tostring(imgObj.Image or "")
			if cur == "" or cur == customAssetUri then return end

			if knownLogoAssetIds[cur] or isSmallLogoIcon(imgObj) then
				knownLogoAssetIds[cur] = true
				imgObj.Image = customAssetUri
				if not hookedImages[imgObj] then
					hookedImages[imgObj] = true
					imgObj:GetPropertyChangedSignal("Image"):Connect(function()
						if tostring(imgObj.Image or "") ~= customAssetUri then
							imgObj.Image = customAssetUri
						end
					end)
				end
			end
		end

		local function styleHubObjectMonochrome(obj)
			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				obj.TextColor3 = toMonochromeColor(obj.TextColor3, true)
				if obj.BackgroundTransparency < 1 then
					obj.BackgroundColor3 = toMonochromeColor(obj.BackgroundColor3, false)
				end
			elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
				if obj.BackgroundTransparency < 1 then
					local sz = obj.AbsoluteSize
					local isThinLine = (sz.Y > 0 and sz.Y <= 4) or (sz.X > 0 and sz.X <= 4)
					obj.BackgroundColor3 = toMonochromeColor(obj.BackgroundColor3, isThinLine)
				end
			elseif obj:IsA("UIStroke") then
				obj.Color = toMonochromeColor(obj.Color, true)
			elseif obj:IsA("UIGradient") then
				obj.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 165, 165))
				})
			end
		end

		local function patchHubDescendant(obj)
			local parentGui = obj:FindFirstAncestorWhichIsA("ScreenGui")
			if not parentGui or parentGui.Name == "FirebaseKeySystemGui" or parentGui.Name == "DuyAhLoadingScreenGui" then
				return
			end

			if preExistingGuis and not preExistingGuis[parentGui] then
				hubScreenGuis[parentGui] = true
			end

			if not hubScreenGuis[parentGui] then
				return
			end

			if obj:IsA("ImageLabel") then
				replaceLogoOnly(obj)
				return
			end

			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				local currentText = tostring(obj.Text or "")
				local updated = brandTextOnly(currentText)
				if updated ~= currentText then
					obj.Text = updated
				end

				if not hookedText[obj] then
					hookedText[obj] = true
					obj:GetPropertyChangedSignal("Text"):Connect(function()
						local t = tostring(obj.Text or "")
						local nextText = brandTextOnly(t)
						if nextText ~= t then
							obj.Text = nextText
						end
						pcall(styleHubObjectMonochrome, obj)
					end)
				end
			end

			pcall(styleHubObjectMonochrome, obj)
		end

		for _, container in ipairs(getExecutorContainers()) do
			for _, desc in ipairs(container:GetDescendants()) do
				pcall(patchHubDescendant, desc)
			end
			container.DescendantAdded:Connect(function(desc)
				task.defer(function()
					pcall(patchHubDescendant, desc)
				end)
			end)
		end

		task.spawn(function()
			local deadline = os.clock() + 10
			while os.clock() < deadline do
				for _, container in ipairs(getExecutorContainers()) do
					for _, desc in ipairs(container:GetDescendants()) do
						pcall(patchHubDescendant, desc)
					end
				end
				task.wait(0.6)
			end
		end)
	end

	local function sendFirebaseJson(method, path, bodyTable)
		local reqFn = getHttpRequestFn()
		if type(reqFn) ~= "function" then
			return false, "Executor không hỗ trợ HTTP Request."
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
		local cleaned = trimKey(keyStr)
		if cleaned == "" then return end

		_ENV.SavedFirebaseKey = cleaned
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
				language = "vi-VN",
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
			return false, "Vui lòng nhập mã License Key."
		end

		local okHttp, rawJson = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/keys.json")
		if not okHttp then
			return false, "Không thể kết nối máy chủ Firebase."
		end

		if trimKey(rawJson) == "null" then
			return false, "Key không tồn tại hoặc đã bị xóa."
		end

		local okDec, keysTable = pcall(function()
			return HttpService:JSONDecode(rawJson)
		end)
		if not okDec or type(keysTable) ~= "table" then
			return false, "Dữ liệu máy chủ không hợp lệ."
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
			return false, "Key không tồn tại hoặc đã bị xóa."
		end

		if tostring(matchedData.status or ""):lower() == "banned" then
			return false, "Key này đã bị khóa (BAN)."
		end

		if matchedData.expires_at ~= nil and tostring(matchedData.expires_at) ~= "" then
			local expTs = parseIsoToTimestamp(tostring(matchedData.expires_at))
			if expTs and os.time() >= expTs then
				return false, "Key này đã hết hạn sử dụng."
			end
		end

		if not checkDeviceQuota(cleaned, matchedData.devices) then
			return false, "Key đã đạt giới hạn thiết bị (" .. tostring(matchedData.devices) .. " máy)."
		end

		if isInitialAuth and Config.MarkAsUsedOnSuccess and matchedId and tostring(matchedData.status or ""):lower() == "unused" then
			task.spawn(function()
				sendFirebaseJson("PATCH", "/keys/" .. matchedId .. ".json", { status = "used" })
			end)
		end

		return true, "Xác thực Key thành công!"
	end

	local createKeyUI

	local function startBackgroundKeySync(uiParent, activeKey, logoAssetUri)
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
					_ENV.DuyAhHubLoaded = false
					_ENV.KeySyncLoopStarted = false
					createKeyUI(uiParent, "Key bị thu hồi: " .. reason, "", logoAssetUri, true)
					break
				end
			end
		end)
	end

	local function fetchDynamicTargetHubUrl()
		local okUrl, rawUrl = safeHttpGetNoCache(Config.FirebaseBaseUrl .. "/settings/hub_url.json")
		if okUrl and type(rawUrl) == "string" then
			local cleaned = trimKey(rawUrl):gsub('^"', ''):gsub('"$', '')
			if string.find(cleaned, "^https?://") then
				return cleaned
			end
		end
		return Config.TargetHubUrl
	end

	-- Thanh Loading không che chắn hoặc khóa cảm ứng trên điện thoại
	local function showHubLoadingBar(uiParent, logoAssetUri)
		for _, c in ipairs(getExecutorContainers()) do
			local oldLoad = c:FindFirstChild("DuyAhLoadingScreenGui")
			if oldLoad then oldLoad:Destroy() end
		end

		local loadGui = Instance.new("ScreenGui")
		loadGui.Name = "DuyAhLoadingScreenGui"
		loadGui.ResetOnSpawn = false
		loadGui.IgnoreGuiInset = true
		loadGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		loadGui.DisplayOrder = 500
		loadGui.Parent = uiParent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local boxW = isMobile and 290 or 350
		local boxH = 122

		local card = Instance.new("Frame")
		card.Name = "LoadingCard"
		card.Size = UDim2.new(0, boxW, 0, boxH)
		card.Position = UDim2.new(0.5, -math.floor(boxW / 2), 0.14, 0)
		card.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		card.BackgroundTransparency = 0.05
		card.BorderSizePixel = 0
		card.Parent = loadGui

		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1.6
		stroke.Color = Color3.fromRGB(235, 235, 235)
		stroke.Parent = card

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -80, 0, 22)
		title.Position = UDim2.new(0, 14, 0, 12)
		title.BackgroundTransparency = 1
		title.Text = Config.BrandName .. " • Đang Tải Menu"
		title.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(title, "BuilderSans", Enum.Font.SourceSansBold)
		title.TextSize = 15
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Parent = card

		local pctLabel = Instance.new("TextLabel")
		pctLabel.Size = UDim2.new(0, 56, 0, 22)
		pctLabel.Position = UDim2.new(1, -70, 0, 12)
		pctLabel.BackgroundTransparency = 1
		pctLabel.Text = "0%"
		pctLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(pctLabel, "BuilderSans", Enum.Font.SourceSansBold)
		pctLabel.TextSize = 14
		pctLabel.TextXAlignment = Enum.TextXAlignment.Right
		pctLabel.Parent = card

		local stepLabel = Instance.new("TextLabel")
		stepLabel.Size = UDim2.new(1, -28, 0, 18)
		stepLabel.Position = UDim2.new(0, 14, 0, 36)
		stepLabel.BackgroundTransparency = 1
		stepLabel.Text = "Đang khởi tạo..."
		stepLabel.TextColor3 = Color3.fromRGB(175, 175, 175)
		applySafeFont(stepLabel, "RobotoMedium", Enum.Font.SourceSans)
		stepLabel.TextSize = 12
		stepLabel.TextXAlignment = Enum.TextXAlignment.Left
		stepLabel.TextTruncate = Enum.TextTruncate.AtEnd
		stepLabel.Parent = card

		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, -28, 0, 10)
		track.Position = UDim2.new(0, 14, 0, 64)
		track.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
		track.BorderSizePixel = 0
		track.Parent = card
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local footHint = Instance.new("TextLabel")
		footHint.Size = UDim2.new(1, -28, 0, 18)
		footHint.Position = UDim2.new(0, 14, 1, -26)
		footHint.BackgroundTransparency = 1
		footHint.Text = "Tiếng Việt Zin • Monochrome Theme"
		footHint.TextColor3 = Color3.fromRGB(125, 125, 125)
		applySafeFont(footHint, "RobotoMedium", Enum.Font.SourceSans)
		footHint.TextSize = 11
		footHint.TextXAlignment = Enum.TextXAlignment.Left
		footHint.Parent = card

		local function setProgress(pct, msg)
			pct = math.clamp(math.floor(pct), 0, 100)
			pctLabel.Text = tostring(pct) .. "%"
			if msg then
				stepLabel.Text = msg
			end
			TweenService:Create(fill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(pct / 100, 0, 1, 0)
			}):Play()
		end

		local function closeLoading(isSuccess)
			if isSuccess then
				setProgress(100, "Hoàn tất! Đang mở " .. Config.BrandName .. "...")
				task.wait(0.35)
			end
			if loadGui and loadGui.Parent then
				loadGui:Destroy()
			end
		end

		return {
			SetProgress = setProgress,
			Close = closeLoading
		}
	end

	local function openDuyAhHub(uiParent, logoAssetUri)
		if _ENV.DuyAhHubLoaded then return end
		_ENV.DuyAhHubLoaded = true

		task.spawn(function()
			local loaderBar = showHubLoadingBar(uiParent, logoAssetUri)
			loaderBar.SetProgress(20, "Đang đồng bộ giao diện Monochrome...")

			local hubUrl = fetchDynamicTargetHubUrl()
			loaderBar.SetProgress(48, "Đang tải mã nguồn Hub...")

			local okGet, source = safeHttpGetNoCache(hubUrl)
			if not okGet then
				_ENV.DuyAhHubLoaded = false
				loaderBar.SetProgress(0, "Lỗi tải script: " .. tostring(source))
				task.wait(1.2)
				loaderBar.Close(false)
				warn("[" .. Config.BrandName .. "] Lỗi tải script:", source)
				return
			end

			loaderBar.SetProgress(76, "Đang biên dịch & mở menu...")
			local fn, syntaxErr = loadstring(source)
			if type(fn) ~= "function" then
				_ENV.DuyAhHubLoaded = false
				loaderBar.SetProgress(0, "Lỗi biên dịch script!")
				task.wait(1.2)
				loaderBar.Close(false)
				warn("[" .. Config.BrandName .. "] Lỗi biên dịch:", syntaxErr)
				return
			end

			local preGuis = snapshotExecutorGuis()
			applyBrandAndMonochromeTheme(logoAssetUri, preGuis)

			loaderBar.SetProgress(92, "Đang khởi chạy " .. Config.BrandName .. "...")
			task.spawn(function()
				local okRun, runErr = pcall(fn)
				if not okRun then
					warn("[" .. Config.BrandName .. "] Cảnh báo chạy script:", runErr)
				end
			end)

			task.wait(0.55)
			loaderBar.Close(true)
		end)
	end

	local function setupAutoLoadOnTeleport()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or _ENV.FirebaseKeyLoader_Queued or type(qtp) ~= "function" then
			return
		end
		if Config.LoaderUrl == "" then return end

		_ENV.FirebaseKeyLoader_Queued = true
		pcall(qtp, ([[
			if not game:IsLoaded() then game.Loaded:Wait() end
			task.wait(1)
			loadstring(game:HttpGet("%s", true))()
		]]):format(Config.LoaderUrl))
	end

	local function destroyKeyGui()
		for _, c in ipairs(getExecutorContainers()) do
			local oldGui = c:FindFirstChild("FirebaseKeySystemGui")
			if oldGui then oldGui:Destroy() end
		end
	end

	createKeyUI = function(uiParent, initialStatus, prefillKey, logoAssetUri, isErrorState)
		destroyKeyGui()

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "FirebaseKeySystemGui"
		screenGui.ResetOnSpawn = false
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 1000
		screenGui.Parent = uiParent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local cardW = isMobile and 330 or 390
		local cardH = isMobile and 255 or 268

		local mainFrame = Instance.new("Frame")
		mainFrame.Name = "MainCard"
		mainFrame.Size = UDim2.new(0, cardW, 0, cardH)
		mainFrame.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		mainFrame.BackgroundTransparency = 0.03
		mainFrame.BorderSizePixel = 0
		mainFrame.Active = true
		mainFrame.Draggable = true
		mainFrame.Parent = screenGui

		Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 14)

		local cardStroke = Instance.new("UIStroke")
		cardStroke.Thickness = 1.6
		cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		cardStroke.Color = Color3.fromRGB(235, 235, 235)
		cardStroke.Parent = mainFrame

		local topAccent = Instance.new("Frame")
		topAccent.Size = UDim2.new(1, 0, 0, 2)
		topAccent.Position = UDim2.new(0, 0, 0, 0)
		topAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		topAccent.BorderSizePixel = 0
		topAccent.Parent = mainFrame

		local headerFrame = Instance.new("Frame")
		headerFrame.Size = UDim2.new(1, -28, 0, 52)
		headerFrame.Position = UDim2.new(0, 14, 0, 12)
		headerFrame.BackgroundTransparency = 1
		headerFrame.Parent = mainFrame

		local avatarRing = Instance.new("Frame")
		avatarRing.Size = UDim2.new(0, 44, 0, 44)
		avatarRing.Position = UDim2.new(0, 0, 0.5, -22)
		avatarRing.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
		avatarRing.BorderSizePixel = 0
		avatarRing.Parent = headerFrame
		Instance.new("UICorner", avatarRing).CornerRadius = UDim.new(1, 0)

		local ringStroke = Instance.new("UIStroke")
		ringStroke.Thickness = 1.6
		ringStroke.Color = Color3.fromRGB(255, 255, 255)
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
			fallbackLetter.TextColor3 = Color3.fromRGB(255, 255, 255)
			applySafeFont(fallbackLetter, "BuilderSans", Enum.Font.SourceSansBold)
			fallbackLetter.TextSize = 22
			fallbackLetter.Parent = avatarRing
		end

		local titleLabel = Instance.new("TextLabel")
		titleLabel.Size = UDim2.new(1, -92, 0, 24)
		titleLabel.Position = UDim2.new(0, 54, 0, 4)
		titleLabel.BackgroundTransparency = 1
		titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(titleLabel, "BuilderSans", Enum.Font.SourceSansBold)
		titleLabel.TextSize = 18
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Text = Config.BrandName
		titleLabel.Parent = headerFrame

		local subTitle = Instance.new("TextLabel")
		subTitle.Size = UDim2.new(1, -92, 0, 16)
		subTitle.Position = UDim2.new(0, 54, 0, 27)
		subTitle.BackgroundTransparency = 1
		subTitle.TextColor3 = Color3.fromRGB(165, 165, 165)
		applySafeFont(subTitle, "RobotoMedium", Enum.Font.SourceSansBold)
		subTitle.TextSize = 11
		subTitle.TextXAlignment = Enum.TextXAlignment.Left
		subTitle.Text = Config.BrandSub
		subTitle.Parent = headerFrame

		local closeBtn = Instance.new("TextButton")
		closeBtn.Size = UDim2.new(0, 28, 0, 28)
		closeBtn.Position = UDim2.new(1, -28, 0.5, -14)
		closeBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
		closeBtn.TextColor3 = Color3.fromRGB(230, 230, 230)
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
		statusBanner.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		statusBanner.BorderSizePixel = 0
		statusBanner.Parent = mainFrame
		Instance.new("UICorner", statusBanner).CornerRadius = UDim.new(0, 8)

		local statusStroke = Instance.new("UIStroke")
		statusStroke.Thickness = 1
		statusStroke.Color = isErrorState and Color3.fromRGB(255, 120, 120) or Color3.fromRGB(70, 70, 70)
		statusStroke.Parent = statusBanner

		local statusLabel = Instance.new("TextLabel")
		statusLabel.Size = UDim2.new(1, -16, 1, 0)
		statusLabel.Position = UDim2.new(0, 8, 0, 0)
		statusLabel.BackgroundTransparency = 1
		statusLabel.TextColor3 = isErrorState and Color3.fromRGB(255, 140, 140) or Color3.fromRGB(225, 225, 225)
		applySafeFont(statusLabel, "RobotoMedium", Enum.Font.SourceSans)
		statusLabel.TextSize = 12
		statusLabel.TextXAlignment = Enum.TextXAlignment.Left
		statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
		statusLabel.Text = initialStatus or "Hoàn thành nhiệm vụ trên web để lấy Key."
		statusLabel.Parent = statusBanner

		local function setStatus(text, stateType)
			statusLabel.Text = text
			if stateType == "error" then
				statusStroke.Color = Color3.fromRGB(255, 120, 120)
				statusLabel.TextColor3 = Color3.fromRGB(255, 140, 140)
			elseif stateType == "success" then
				statusStroke.Color = Color3.fromRGB(255, 255, 255)
				statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			else
				statusStroke.Color = Color3.fromRGB(110, 110, 110)
				statusLabel.TextColor3 = Color3.fromRGB(215, 215, 215)
			end
		end

		local inputWrap = Instance.new("Frame")
		inputWrap.Size = UDim2.new(1, -28, 0, 44)
		inputWrap.Position = UDim2.new(0, 14, 0, 110)
		inputWrap.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
		inputWrap.BorderSizePixel = 0
		inputWrap.Parent = mainFrame
		Instance.new("UICorner", inputWrap).CornerRadius = UDim.new(0, 10)

		local inputStroke = Instance.new("UIStroke")
		inputStroke.Thickness = 1.2
		inputStroke.Color = Color3.fromRGB(75, 75, 75)
		inputStroke.Parent = inputWrap

		local keyBox = Instance.new("TextBox")
		keyBox.Size = UDim2.new(1, -66, 1, 0)
		keyBox.Position = UDim2.new(0, 12, 0, 0)
		keyBox.BackgroundTransparency = 1
		keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		keyBox.PlaceholderColor3 = Color3.fromRGB(125, 125, 125)
		keyBox.PlaceholderText = "BANANA-RONALDO-DUYAHVNX-XXXXXX"
		keyBox.Text = prefillKey or ""
		keyBox.ClearTextOnFocus = false
		applySafeFont(keyBox, "RobotoMedium", Enum.Font.SourceSansBold)
		keyBox.TextSize = 13
		keyBox.TextXAlignment = Enum.TextXAlignment.Left
		keyBox.Parent = inputWrap

		keyBox.Focused:Connect(function()
			inputStroke.Color = Color3.fromRGB(255, 255, 255)
		end)
		keyBox.FocusLost:Connect(function()
			inputStroke.Color = Color3.fromRGB(75, 75, 75)
		end)

		local clearInputBtn = Instance.new("TextButton")
		clearInputBtn.Size = UDim2.new(0, 48, 0, 28)
		clearInputBtn.Position = UDim2.new(1, -54, 0.5, -14)
		clearInputBtn.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
		clearInputBtn.TextColor3 = Color3.fromRGB(235, 235, 235)
		applySafeFont(clearInputBtn, "BuilderSans", Enum.Font.SourceSansBold)
		clearInputBtn.TextSize = 11
		clearInputBtn.Text = "XÓA"
		clearInputBtn.Parent = inputWrap
		Instance.new("UICorner", clearInputBtn).CornerRadius = UDim.new(0, 6)

		clearInputBtn.MouseButton1Click:Connect(function()
			keyBox.Text = ""
			clearSavedKey()
			setStatus("Đã xóa Key đã lưu. Hãy dán Key mới.", "info")
		end)

		local btnRow = Instance.new("Frame")
		btnRow.Size = UDim2.new(1, -28, 0, 44)
		btnRow.Position = UDim2.new(0, 14, 0, 166)
		btnRow.BackgroundTransparency = 1
		btnRow.Parent = mainFrame

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.45, -5, 1, 0)
		getKeyBtn.Position = UDim2.new(0, 0, 0, 0)
		getKeyBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
		getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "LẤY KEY"
		getKeyBtn.Parent = btnRow
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local getKeyStroke = Instance.new("UIStroke")
		getKeyStroke.Thickness = 1.3
		getKeyStroke.Color = Color3.fromRGB(220, 220, 220)
		getKeyStroke.Parent = getKeyBtn

		local verifyBtn = Instance.new("TextButton")
		verifyBtn.Size = UDim2.new(0.55, -5, 1, 0)
		verifyBtn.Position = UDim2.new(0.45, 5, 0, 0)
		verifyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		verifyBtn.TextColor3 = Color3.fromRGB(10, 10, 10)
		applySafeFont(verifyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		verifyBtn.TextSize = 13
		verifyBtn.Text = "MỞ SCRIPT"
		verifyBtn.Parent = btnRow
		Instance.new("UICorner", verifyBtn).CornerRadius = UDim.new(0, 10)

		local footerLabel = Instance.new("TextLabel")
		footerLabel.Size = UDim2.new(1, -28, 0, 20)
		footerLabel.Position = UDim2.new(0, 14, 1, -28)
		footerLabel.BackgroundTransparency = 1
		footerLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
		applySafeFont(footerLabel, "RobotoMedium", Enum.Font.SourceSans)
		footerLabel.TextSize = 11
		footerLabel.Text = "Thiết bị: " .. getOrCreateDeviceId() .. "  •  Đồng bộ Realtime"
		footerLabel.Parent = mainFrame

		mainFrame.BackgroundTransparency = 1
		TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0.03
		}):Play()

		getKeyBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				setStatus("Đã copy link lấy Key! Mở trình duyệt làm nhiệm vụ.", "info")
			else
				setStatus("Link: " .. Config.GetKeyWebUrl, "info")
			end
		end)

		local busy = false
		verifyBtn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			verifyBtn.Text = "ĐANG KIỂM TRA..."

			local cleaned = string.upper(trimKey(keyBox.Text))
			local isValid, msg = verifyKeyFromFirebase(cleaned, true)
			if not isValid then
				clearSavedKey()
				keyBox.Text = ""
				setStatus(msg, "error")
				verifyBtn.Text = "MỞ SCRIPT"
				busy = false
				return
			end

			saveKeyToDevice(cleaned)
			registerDeviceToFirebase(cleaned)
			setupAutoLoadOnTeleport()
			startBackgroundKeySync(uiParent, cleaned, logoAssetUri)

			setStatus("Thành công! Đang mở " .. Config.BrandName .. "...", "success")
			task.wait(0.2)

			screenGui:Destroy()
			openDuyAhHub(uiParent, logoAssetUri)
		end)
	end

	-- Khởi chạy chính
	task.spawn(function()
		local uiParent = getPrimaryUiParent()
		if not uiParent then
			warn("[" .. Config.BrandName .. "] Không tìm thấy khung UI.")
			return
		end

		local logoAssetUri = resolveCustomLogoAsset()
		local savedKey = loadKeyFromDevice()
		if savedKey then
			createKeyUI(uiParent, "Đã có Key lưu sẵn. Bấm MỞ SCRIPT để xác thực!", savedKey, logoAssetUri, false)
		else
			createKeyUI(uiParent, "Bấm LẤY KEY, làm nhiệm vụ rồi dán Key vào.", "", logoAssetUri, false)
		end
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Lỗi khởi động:", bootErr)
end'''

with open("DuyAhVNX_Loader_VN_Fixed.lua", "w", encoding="utf-8") as f:
    f.write(clean_loader_vn)

print("Wrote DuyAhVNX_Loader_VN_Fixed.lua successfully! Bytes:", len(clean_loader_vn))
