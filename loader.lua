-- ============================================================================
-- DUYAH VNX • MONOCHROME (BLACK & WHITE) + LOADING BAR + FULL BUGFIX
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
		BrandSub = "MONOCHROME • LICENSE SYSTEM",
		CustomLogoUrl = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg",

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetHubUrl = "https://raw.githubusercontent.com/redzx999/bananahub/refs/heads/main/main.lua",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua",

		SaveFileName = "duyah_firebase_key.json",
		DeviceIdFile = "duyah_device_id.txt",
		AutoLoadOnTeleport = true,
		AutoVerifySavedKeyOnBoot = true,
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		EnforceDeviceLimit = true
	}

	local function trimKey(val)
		return tostring(val or ""):gsub("^%s+", ""):gsub("%s+$", "")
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

	local ViToEnPairs = {
		{ "Lần xuất hiện tiếp theo của Fist of Darkness hoặc God's Chalice", "Next spawn of Fist of Darkness or God's Chalice" },
		{ "Lần xuất hiện tiếp theo của", "Next spawn of" },
		{ "Trái, đột kích và hầm ngục", "Fruit, Raid & Dungeon" },
		{ "Dịch chuyển đến Biển 1", "Teleport to Sea 1" },
		{ "Dịch chuyển đến Biển 2", "Teleport to Sea 2" },
		{ "Dịch chuyển đến Biển 3", "Teleport to Sea 3" },
		{ "Trạng thái và máy chủ", "Status & Server" },
		{ "Chọn và giữ kỹ năng", "Select & Hold Skills" },
		{ "Các kiểu cày khác", "Other Farm Modes" },
		{ "Cửa hàng tổng hợp", "General Shop" },
		{ "Đổi tộc ngẫu nhiên", "Random Race Reroll" },
		{ "Mua Dual Flintlock", "Buy Dual Flintlock" },
		{ "Thời gian máy chủ", "Server Time" },
		{ "Thời gian chơi", "Play Time" },
		{ "Cài đặt cày", "Farm Settings" },
		{ "Cày kết hợp", "Combo Farm" },
		{ "Sự kiện biển", "Sea Events" },
		{ "Bắt đầu cày", "Start Farm" },
		{ "Đảo Ảo Ảnh", "Mirage Island" },
		{ "Trái ác quỷ", "Devil Fruit" },
		{ "Chọn vũ khí", "Select Weapon" },
		{ "Đánh quái gần", "Kill Aura / Farm Nearby" },
		{ "Tự động cày", "Auto Farm" },
		{ "Cửa hàng", "Shop" },
		{ "Nhân vật", "Player" },
		{ "Trạng thái", "Status" },
		{ "Săn Elite", "Elite Hunter" },
		{ "Mắt Tyrant", "Tyrant Eyes" },
		{ "Đổi mã", "Redeem Codes" },
		{ "Cài đặt", "Settings" },
		{ "Đột kích", "Raid" },
		{ "Hầm ngục", "Dungeon" },
		{ "Dịch chuyển", "Teleport" },
		{ "Tự động", "Auto" },
		{ "Vũ khí", "Weapon" },
		{ "Kỹ năng", "Skill" },
		{ "Cấp độ", "Level" },
		{ "Máy chủ", "Server" },
		{ "Cày", "Farm" },
		{ "Mua", "Buy" },
		{ "giờ", "h" },
		{ "phút", "m" },
		{ "giây", "s" }
	}

	local function escapePattern(s)
		return s:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
	end

	local function translateAndBrandText(rawText)
		local txt = tostring(rawText or "")
		if txt == "" then return txt end

		txt = txt:gsub("[Bb]anana%s*[Cc]at%s*[Hh]ub", Config.BrandName)
		txt = txt:gsub("[Bb]anana%s*[Hh]ub", Config.BrandName)

		for _, pair in ipairs(ViToEnPairs) do
			if string.find(txt, pair[1], 1, true) then
				txt = txt:gsub(escapePattern(pair[1]), pair[2])
			end
		end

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

	local function applyBrandAndMonochromeTheme(customAssetUri, preExistingGuis)
		if _ENV.DuyAhBrandHooked then return end
		_ENV.DuyAhBrandHooked = true

		local hookedText = setmetatable({}, { __mode = "k" })
		local hookedImages = setmetatable({}, { __mode = "k" })
		local hubScreenGuis = setmetatable({}, { __mode = "k" })
		local knownLogoAssetIds = {}

		local function isSmallLogoIcon(imgObj)
			local cur = tostring(imgObj.Image or "")
			if cur == "" or cur == customAssetUri then return false end
			if string.find(cur, "^rbxasset://") or string.find(cur, "^rbxthumb://") then
				return false
			end
			if imgObj.ScaleType == Enum.ScaleType.Slice or imgObj.ScaleType == Enum.ScaleType.Tile then
				return false
			end

			local sz = imgObj.AbsoluteSize
			if sz.X == 0 and sz.Y == 0 then
				local ud = imgObj.Size
				if ud.X.Scale == 0 and ud.Y.Scale == 0 then
					sz = Vector2.new(ud.X.Offset, ud.Y.Offset)
				else
					return false
				end
			end

			if sz.X >= 24 and sz.X <= 82 and sz.Y >= 24 and sz.Y <= 82 then
				return math.abs(sz.X - sz.Y) <= 8
			end
			return false
		end

		local function replaceLogoOnly(imgObj)
			if not customAssetUri then return end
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
			elseif not hookedImages[imgObj] then
				hookedImages[imgObj] = true
				imgObj:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					if tostring(imgObj.Image or "") ~= customAssetUri and isSmallLogoIcon(imgObj) then
						knownLogoAssetIds[tostring(imgObj.Image or "")] = true
						imgObj.Image = customAssetUri
					end
				end)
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

			if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				replaceLogoOnly(obj)
				return
			end

			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				local currentText = tostring(obj.Text or "")
				local updated = translateAndBrandText(currentText)
				if updated ~= currentText then
					obj.Text = updated
				end

				if not hookedText[obj] then
					hookedText[obj] = true
					obj:GetPropertyChangedSignal("Text"):Connect(function()
						local t = tostring(obj.Text or "")
						local nextText = translateAndBrandText(t)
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
			local deadline = os.clock() + 15
			while os.clock() < deadline do
				for _, container in ipairs(getExecutorContainers()) do
					for _, desc in ipairs(container:GetDescendants()) do
						pcall(patchHubDescendant, desc)
					end
				end
				task.wait(0.4)
			end
		end)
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

	-- Quy đổi chuẩn ISO UTC (có đuôi Z) sang Unix Timestamp chính xác không bị lệch múi giờ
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
				return false, "This key has expired."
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
					createKeyUI(uiParent, "Key revoked: " .. reason, "", logoAssetUri, true)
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

	-- ========================================================================
	-- THANH LOADING HIỆN ĐẠI (MONOCHROME) KHI NHẬP KEY XONG
	-- ========================================================================
	local function showHubLoadingBar(uiParent, logoAssetUri)
		for _, c in ipairs(getExecutorContainers()) do
			local oldLoad = c:FindFirstChild("DuyAhLoadingScreenGui")
			if oldLoad then oldLoad:Destroy() end
		end

		local loadGui = Instance.new("ScreenGui")
		loadGui.Name = "DuyAhLoadingScreenGui"
		loadGui.ResetOnSpawn = false
		loadGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		loadGui.DisplayOrder = 999999
		loadGui.Parent = uiParent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local boxW = isMobile and 310 or 370
		local boxH = 148

		local card = Instance.new("Frame")
		card.Name = "LoadingCard"
		card.Size = UDim2.new(0, boxW, 0, boxH)
		card.Position = UDim2.new(0.5, -math.floor(boxW / 2), 0.5, -math.floor(boxH / 2))
		card.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		card.BackgroundTransparency = 0.03
		card.BorderSizePixel = 0
		card.Parent = loadGui

		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1.6
		stroke.Color = Color3.fromRGB(235, 235, 235)
		stroke.Parent = card

		local topLine = Instance.new("Frame")
		topLine.Size = UDim2.new(1, 0, 0, 2)
		topLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		topLine.BorderSizePixel = 0
		topLine.Parent = card

		-- Avatar nhỏ góc trái
		local avatarWrap = Instance.new("Frame")
		avatarWrap.Size = UDim2.new(0, 38, 0, 38)
		avatarWrap.Position = UDim2.new(0, 16, 0, 16)
		avatarWrap.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
		avatarWrap.BorderSizePixel = 0
		avatarWrap.Parent = card
		Instance.new("UICorner", avatarWrap).CornerRadius = UDim.new(1, 0)

		local avStroke = Instance.new("UIStroke")
		avStroke.Thickness = 1.4
		avStroke.Color = Color3.fromRGB(255, 255, 255)
		avStroke.Parent = avatarWrap

		if logoAssetUri then
			local img = Instance.new("ImageLabel")
			img.Size = UDim2.new(1, -4, 1, -4)
			img.Position = UDim2.new(0, 2, 0, 2)
			img.BackgroundTransparency = 1
			img.Image = logoAssetUri
			img.Parent = avatarWrap
			Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
		else
			local txt = Instance.new("TextLabel")
			txt.Size = UDim2.new(1, 0, 1, 0)
			txt.BackgroundTransparency = 1
			txt.Text = "D"
			txt.TextColor3 = Color3.fromRGB(255, 255, 255)
			applySafeFont(txt, "BuilderSans", Enum.Font.SourceSansBold)
			txt.TextSize = 18
			txt.Parent = avatarWrap
		end

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -110, 0, 22)
		title.Position = UDim2.new(0, 64, 0, 15)
		title.BackgroundTransparency = 1
		title.Text = Config.BrandName
		title.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(title, "BuilderSans", Enum.Font.SourceSansBold)
		title.TextSize = 17
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Parent = card

		local pctLabel = Instance.new("TextLabel")
		pctLabel.Size = UDim2.new(0, 54, 0, 22)
		pctLabel.Position = UDim2.new(1, -70, 0, 15)
		pctLabel.BackgroundTransparency = 1
		pctLabel.Text = "0%"
		pctLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(pctLabel, "BuilderSans", Enum.Font.SourceSansBold)
		pctLabel.TextSize = 15
		pctLabel.TextXAlignment = Enum.TextXAlignment.Right
		pctLabel.Parent = card

		local stepLabel = Instance.new("TextLabel")
		stepLabel.Size = UDim2.new(1, -76, 0, 18)
		stepLabel.Position = UDim2.new(0, 64, 0, 36)
		stepLabel.BackgroundTransparency = 1
		stepLabel.Text = "Initializing core environment..."
		stepLabel.TextColor3 = Color3.fromRGB(170, 170, 170)
		applySafeFont(stepLabel, "RobotoMedium", Enum.Font.SourceSans)
		stepLabel.TextSize = 12
		stepLabel.TextXAlignment = Enum.TextXAlignment.Left
		stepLabel.TextTruncate = Enum.TextTruncate.AtEnd
		stepLabel.Parent = card

		-- Thanh Track nền tối
		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, -32, 0, 10)
		track.Position = UDim2.new(0, 16, 0, 74)
		track.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
		track.BorderSizePixel = 0
		track.Parent = card
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local trackStroke = Instance.new("UIStroke")
		trackStroke.Thickness = 1
		trackStroke.Color = Color3.fromRGB(70, 70, 70)
		trackStroke.Parent = track

		-- Thanh Fill trắng sáng chạy mượt
		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local grad = Instance.new("UIGradient")
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 190, 190)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 220, 220))
		})
		grad.Parent = fill

		local footHint = Instance.new("TextLabel")
		footHint.Size = UDim2.new(1, -32, 0, 18)
		footHint.Position = UDim2.new(0, 16, 1, -28)
		footHint.BackgroundTransparency = 1
		footHint.Text = "Monochrome Theme • English Override Ready"
		footHint.TextColor3 = Color3.fromRGB(120, 120, 120)
		applySafeFont(footHint, "RobotoMedium", Enum.Font.SourceSans)
		footHint.TextSize = 11
		footHint.Parent = card

		local currentPct = 0
		local function setProgress(pct, msg)
			pct = math.clamp(math.floor(pct), 0, 100)
			currentPct = pct
			pctLabel.Text = tostring(pct) .. "%"
			if msg then
				stepLabel.Text = msg
			end
			TweenService:Create(fill, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(pct / 100, 0, 1, 0)
			}):Play()
		end

		local function closeLoading(isSuccess)
			if isSuccess then
				setProgress(100, "Loaded! Opening " .. Config.BrandName .. "...")
				task.wait(0.45)
			end
			TweenService:Create(card, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				BackgroundTransparency = 1
			}):Play()
			task.wait(0.24)
			if loadGui and loadGui.Parent then
				loadGui:Destroy()
			end
		end

		return {
			SetProgress = setProgress,
			GetProgress = function() return currentPct end,
			Close = closeLoading
		}
	end

	local function openDuyAhHub(uiParent, logoAssetUri)
		if _ENV.DuyAhHubLoaded then return end
		_ENV.DuyAhHubLoaded = true

		task.spawn(function()
			local loaderBar = showHubLoadingBar(uiParent, logoAssetUri)
			loaderBar.SetProgress(15, "Setting English language & monochrome theme...")

			_ENV.Language = "English"
			_ENV.Lang = "English"
			_ENV.language = "English"
			if _G then
				_G.Language = "English"
				_G.Lang = "English"
			end

			task.wait(0.15)
			loaderBar.SetProgress(35, "Fetching latest Hub endpoint from server...")
			local hubUrl = fetchDynamicTargetHubUrl()

			loaderBar.SetProgress(55, "Downloading script modules...")
			local okGet, source = safeHttpGetNoCache(hubUrl)
			if not okGet then
				_ENV.DuyAhHubLoaded = false
				loaderBar.SetProgress(0, "Failed: " .. tostring(source))
				task.wait(1.5)
				loaderBar.Close(false)
				warn("[" .. Config.BrandName .. "] Failed to fetch script:", source)
				return
			end

			loaderBar.SetProgress(78, "Compiling script & hooking UI...")
			local fn, syntaxErr = loadstring(source)
			if type(fn) ~= "function" then
				_ENV.DuyAhHubLoaded = false
				loaderBar.SetProgress(0, "Compile error!")
				task.wait(1.5)
				loaderBar.Close(false)
				warn("[" .. Config.BrandName .. "] Syntax error:", syntaxErr)
				return
			end

			local preGuis = snapshotExecutorGuis()
			applyBrandAndMonochromeTheme(logoAssetUri, preGuis)

			loaderBar.SetProgress(92, "Launching " .. Config.BrandName .. " interface...")
			task.spawn(function()
				local okRun, runErr = pcall(fn)
				if not okRun then
					warn("[" .. Config.BrandName .. "] Runtime warning:", runErr)
				end
			end)

			-- Đợi giao diện Hub bắt đầu khởi tạo rồi hoàn tất thanh 100% và đóng mượt
			task.wait(0.65)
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
		screenGui.DisplayOrder = 999999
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
		statusLabel.Text = initialStatus or "Complete tasks on website to get your key."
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
		clearInputBtn.Text = "CLEAR"
		clearInputBtn.Parent = inputWrap
		Instance.new("UICorner", clearInputBtn).CornerRadius = UDim.new(0, 6)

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
		getKeyBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
		getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "GET KEY"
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
		verifyBtn.Text = "LAUNCH SCRIPT"
		verifyBtn.Parent = btnRow
		Instance.new("UICorner", verifyBtn).CornerRadius = UDim.new(0, 10)

		local footerLabel = Instance.new("TextLabel")
		footerLabel.Size = UDim2.new(1, -28, 0, 20)
		footerLabel.Position = UDim2.new(0, 14, 1, -28)
		footerLabel.BackgroundTransparency = 1
		footerLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
		applySafeFont(footerLabel, "RobotoMedium", Enum.Font.SourceSans)
		footerLabel.TextSize = 11
		footerLabel.Text = "Device ID: " .. getOrCreateDeviceId() .. "  •  Realtime Sync"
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
		local function runVerifyAndLaunch(rawKey)
			if busy then return end
			busy = true
			verifyBtn.Text = "SYNCING..."

			local cleaned = string.upper(trimKey(rawKey))
			local isValid, msg = verifyKeyFromFirebase(cleaned, true)
			if not isValid then
				clearSavedKey()
				keyBox.Text = ""
				setStatus(msg, "error")
				verifyBtn.Text = "LAUNCH SCRIPT"
				busy = false
				return
			end

			saveKeyToDevice(cleaned)
			registerDeviceToFirebase(cleaned)
			setupAutoLoadOnTeleport()
			startBackgroundKeySync(uiParent, cleaned, logoAssetUri)

			setStatus("Verified! Preparing " .. Config.BrandName .. "...", "success")
			task.wait(0.2)

			screenGui:Destroy()
			openDuyAhHub(uiParent, logoAssetUri)
		end

		verifyBtn.MouseButton1Click:Connect(function()
			runVerifyAndLaunch(keyBox.Text)
		end)

		if Config.AutoVerifySavedKeyOnBoot and prefillKey and trimKey(prefillKey) ~= "" and not isErrorState then
			task.spawn(function()
				setStatus("Auto-verifying saved key...", "info")
				runVerifyAndLaunch(prefillKey)
			end)
		end
	end

	-- Main startup
	task.spawn(function()
		local uiParent = getPrimaryUiParent()
		if not uiParent then
			warn("[" .. Config.BrandName .. "] Could not find UI container.")
			return
		end

		local logoAssetUri = resolveCustomLogoAsset()
		local savedKey = loadKeyFromDevice()
		if savedKey then
			createKeyUI(uiParent, "Checking saved key...", savedKey, logoAssetUri, false)
		else
			createKeyUI(uiParent, "Click GET KEY, finish tasks, and paste key.", "", logoAssetUri, false)
		end
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Startup error:", bootErr)
end
