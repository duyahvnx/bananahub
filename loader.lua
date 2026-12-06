local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local RunService = game:GetService("RunService")
	local CoreGui = game:GetService("CoreGui")

	local G = (getgenv and getgenv()) or _G
	local SH = (type(shared) == "table" and shared) or G
	local nowClock = os.clock()

	-- Chỉ chặn nếu đã chạy thành công hub trong phiên này hoặc đang chạy ngay lúc này
	if G.DuyAh_HubActive == true or SH.DuyAh_HubActive == true then
		return
	end
	if G.DuyAh_Booting == true and G.DuyAh_BootStart and (nowClock - G.DuyAh_BootStart) < 12 then
		return
	end

	G.DuyAh_Booting = true
	SH.DuyAh_Booting = true
	G.DuyAh_BootStart = nowClock

	local function resetBootState()
		G.DuyAh_Booting = false
		SH.DuyAh_Booting = false
		G.DuyAh_HubStarted = false
		SH.DuyAh_HubStarted = false
	end

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "IPHONE DYNAMIC ISLAND • BLEND",
		IslandTopOffset = 12,
		EnableBlendColors = true,
		DefaultMenuVideoUrl = "",
		MenuVideoShadeTransparency = 0.44,
		MenuBlendBgTransparency = 0.24,
		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetHubUrl = "https://raw.githubusercontent.com/xinchaotoilahuy/Real_VNTK/refs/heads/main/Free3nn.lua",
		LoaderUrl = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua",
		SaveFileName = "duyah_firebase_key.json",
		DeviceIdFile = "duyah_device_id.txt",
		MenuMp4CacheFile = "duyah_menu_bg.mp4",
		AutoLoadOnTeleport = true,
		SyncIntervalSeconds = 20,
		MarkAsUsedOnSuccess = true,
		Theme = {
			Bg = Color3.fromRGB(8, 10, 18),
			Panel = Color3.fromRGB(14, 18, 34),
			SensorBg = Color3.fromRGB(13, 17, 34),
			LensCore = Color3.fromRGB(56, 189, 248),
			LensGlint = Color3.fromRGB(186, 230, 253),
			Beli = Color3.fromRGB(74, 222, 128),
			Frag = Color3.fromRGB(192, 132, 252),
			Lv = Color3.fromRGB(250, 204, 21),
			Text = Color3.fromRGB(248, 250, 252),
			Sub = Color3.fromRGB(168, 178, 205),
			BlendPalette = {
				Color3.fromRGB(45, 212, 191),
				Color3.fromRGB(167, 139, 250),
				Color3.fromRGB(244, 114, 182),
				Color3.fromRGB(56, 189, 248),
				Color3.fromRGB(129, 140, 248)
			}
		}
	}

	local blendStrokes = {}
	local blendFills = {}
	local blendGradients = {}
	local themedMenuFrames = {}
	local themedMenuStrokes = {}
	local lastBgWarning = nil

	local function applyMenuColorsNow()
		for fr, _ in pairs(themedMenuFrames) do
			if fr and fr.Parent then
				fr.BackgroundColor3 = Config.Theme.Panel
			else
				themedMenuFrames[fr] = nil
			end
		end
		if not Config.EnableBlendColors then
			for st, _ in pairs(themedMenuStrokes) do
				if st and st.Parent then
					st.Color = Config.Theme.LensCore
				else
					themedMenuStrokes[st] = nil
				end
			end
		end
	end

	if not G.DuyAh_BlendLoop then
		G.DuyAh_BlendLoop = true
		task.spawn(function()
			local palette = Config.Theme.BlendPalette
			local count = #palette
			local pos = 0
			local rot = 0

			while true do
				if Config.EnableBlendColors then
					pos = (pos + 0.0035) % count
					rot = (rot + 0.35) % 360

					local i1 = math.floor(pos) + 1
					local i2 = (i1 % count) + 1
					local frac = pos - math.floor(pos)
					local smoothT = frac * frac * (3 - 2 * frac)

					local cMain = palette[i1]:Lerp(palette[i2], smoothT)
					local cShift = palette[(i1 % count) + 1]:Lerp(palette[(i2 % count) + 1], smoothT)

					for s, _ in pairs(blendStrokes) do
						if s and s.Parent then
							s.Color = cMain
						else
							blendStrokes[s] = nil
						end
					end

					for f, _ in pairs(blendFills) do
						if f and f.Parent then
							f.BackgroundColor3 = cShift
						else
							blendFills[f] = nil
						end
					end

					for g, _ in pairs(blendGradients) do
						if g and g.Parent then
							g.Rotation = rot
						else
							blendGradients[g] = nil
						end
					end
				end

				RunService.Heartbeat:Wait()
			end
		end)
	end

	local function registerBlendStroke(inst)
		if inst then
			themedMenuStrokes[inst] = true
			if Config.EnableBlendColors then
				blendStrokes[inst] = true
			else
				inst.Color = Config.Theme.LensCore
			end
		end
		return inst
	end

	local function registerBlendFill(inst)
		if inst then
			if Config.EnableBlendColors then
				blendFills[inst] = true
			else
				inst.BackgroundColor3 = Config.Theme.LensCore
			end
		end
		return inst
	end

	local function registerBlendGradient(inst)
		if inst and Config.EnableBlendColors then blendGradients[inst] = true end
		return inst
	end

	local function createSoftMultiColorSequence()
		local p = Config.Theme.BlendPalette
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0.0, p[1]),
			ColorSequenceKeypoint.new(0.35, p[2]),
			ColorSequenceKeypoint.new(0.7, p[3]),
			ColorSequenceKeypoint.new(1.0, p[4])
		})
	end

	local function trim(s)
		return tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
	end

	local function hexToColor3(hexStr, fallback)
		local clean = trim(hexStr):gsub("^#", "")
		if #clean ~= 6 or clean:match("[^0-9a-fA-F]") then
			return fallback
		end
		local n = tonumber(clean, 16)
		if not n then return fallback end
		local r = math.floor(n / 65536) % 256
		local g = math.floor(n / 256) % 256
		local b = n % 256
		return Color3.fromRGB(r, g, b)
	end

	local function isValidMp4Url(url)
		local u = trim(url)
		if u == "" then return false end
		if u:find("^rbxassetid://") then return true end
		local noQuery = u:split("?")[1]:lower()
		return noQuery:sub(-4) == ".mp4"
	end

	local function getPresetKey()
		local gKey = trim(G.Key or (SH and SH.Key))
		return gKey ~= "" and gKey or nil
	end

	local function shouldAutoLaunch()
		if G.AutoLaunchWithKey ~= nil then return not not G.AutoLaunchWithKey end
		if SH and SH.AutoLaunchWithKey ~= nil then return not not SH.AutoLaunchWithKey end
		return false
	end

	local function fmtNum(n)
		local num = tonumber(n)
		if not num then return tostring(n or "0") end
		local out = tostring(math.floor(num))
		while true do
			local k
			out, k = out:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
			if k == 0 then break end
		end
		return out
	end

	local function getUiParent()
		if type(gethui) == "function" then
			local ok, h = pcall(gethui)
			if ok and h then return h end
		end
		local okC = pcall(function() return CoreGui.Name end)
		if okC then return CoreGui end
		local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
		return lp:WaitForChild("PlayerGui", 15)
	end

	local function cleanupPreviousUi(parent)
		if not parent then return end
		for _, name in ipairs({ "DuyAhKeyGui", "DuyAhBlurLoadGui", "DuyAhIphoneIslandGui" }) do
			local old = parent:FindFirstChild(name)
			if old then pcall(function() old:Destroy() end) end
		end
		local oldBlur = Lighting:FindFirstChild("DuyAhBlur")
		if oldBlur then pcall(function() oldBlur:Destroy() end) end
	end

	local function waitReady()
		if not game:IsLoaded() then pcall(function() game.Loaded:Wait() end) end
		local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
		while not lp:FindFirstChild("PlayerGui") do task.wait(0.1) end
		return lp, lp.PlayerGui
	end

	local function getReqFn()
		return (syn and syn.request) or request or http_request or (http and http.request)
	end

	local function httpGetFresh(url)
		local sep = url:find("?", 1, true) and "&" or "?"
		local fullUrl = url .. sep .. "t=" .. tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))
		local req = getReqFn()
		if type(req) == "function" then
			local ok, r = pcall(function() return req({ Url = fullUrl, Method = "GET" }) end)
			if ok and type(r) == "table" and type(r.Body) == "string" and #r.Body > 0 then
				return true, r.Body
			end
		end
		local okG, res = pcall(function() return game:HttpGet(fullUrl, true) end)
		if okG and type(res) == "string" and #res > 0 then return true, res end
		return false, tostring(res)
	end

	local function sendFb(method, path, dataTable)
		local req = getReqFn()
		if type(req) ~= "function" then return false end
		local ok, r = pcall(function()
			return req({
				Url = Config.FirebaseBaseUrl .. path,
				Method = method,
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode(dataTable)
			})
		end)
		return ok and type(r) == "table" and (r.StatusCode == 200 or r.StatusCode == 204)
	end

	local function getAvatarUri(lp)
		if lp and lp.UserId and lp.UserId > 0 then
			local ok, uri = pcall(function()
				return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
			end)
			if ok and type(uri) == "string" and #uri > 0 then return uri end
			return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(lp.UserId) .. "&w=150&h=150"
		end
		return nil
	end

	local function setBlur(active, size)
		pcall(function()
			local b = Lighting:FindFirstChild("DuyAhBlur")
			if active then
				if not b then
					b = Instance.new("BlurEffect")
					b.Name = "DuyAhBlur"
					b.Size = 0
					b.Parent = Lighting
				end
				TweenService:Create(b, TweenInfo.new(0.22), { Size = size or 16 }):Play()
			elseif b then
				local tw = TweenService:Create(b, TweenInfo.new(0.2), { Size = 0 })
				tw:Play()
				tw.Completed:Connect(function()
					if b and b.Parent and b.Size <= 0.1 then b:Destroy() end
				end)
			end
		end)
	end

	local function fetchMenuMp4FromWeb()
		lastBgWarning = nil
		local rawUrl = trim(Config.DefaultMenuVideoUrl)
		local shadeAlpha = math.clamp(Config.MenuVideoShadeTransparency or 0.44, 0.15, 0.85)

		local ok, body = httpGetFresh(Config.FirebaseBaseUrl .. "/settings/getkey.json")
		if ok and trim(body) ~= "null" then
			local okJ, cfg = pcall(function() return HttpService:JSONDecode(body) end)
			if okJ and type(cfg) == "table" then
				if trim(cfg.menuBrandName or "") ~= "" then
					Config.BrandName = trim(cfg.menuBrandName)
				end
				if trim(cfg.menuHubUrl or "") ~= "" then
					Config.TargetHubUrl = trim(cfg.menuHubUrl)
				end
				if cfg.menuBgColor and trim(cfg.menuBgColor) ~= "" then
					local menuCol = hexToColor3(cfg.menuBgColor, Config.Theme.Panel)
					Config.Theme.Panel = menuCol
					Config.Theme.Bg = menuCol
				end
				if cfg.menuAccentColor and trim(cfg.menuAccentColor) ~= "" then
					Config.Theme.LensCore = hexToColor3(cfg.menuAccentColor, Config.Theme.LensCore)
				end

				if tonumber(cfg.menuBlendTrans) then
					Config.MenuBlendBgTransparency = math.clamp(tonumber(cfg.menuBlendTrans) / 100, 0.05, 0.7)
				end
				if tonumber(cfg.menuVideoShade) then
					shadeAlpha = math.clamp(tonumber(cfg.menuVideoShade) / 100, 0.15, 0.85)
					Config.MenuVideoShadeTransparency = shadeAlpha
				end
				if cfg.menuEnableBlend ~= nil then
					Config.EnableBlendColors = not not cfg.menuEnableBlend
				end

				rawUrl = trim(cfg.menuBgUrl or "")
			end
		end

		applyMenuColorsNow()

		if rawUrl == "" then
			return nil, shadeAlpha
		end

		if not isValidMp4Url(rawUrl) then
			lastBgWarning = "Menu chi nhan link .mp4 truc tiep (hien tai khong phai .mp4)."
			return nil, shadeAlpha
		end

		if rawUrl:find("^rbxassetid://") then
			return rawUrl, shadeAlpha
		end

		local getAssetFn = getcustomasset or getsynasset
		if type(getAssetFn) ~= "function" or type(writefile) ~= "function" then
			lastBgWarning = "Executor khong ho tro tai file .mp4 local."
			return nil, shadeAlpha
		end

		local mp4Bytes = nil
		local req = getReqFn()
		if type(req) == "function" then
			local okR, resp = pcall(function()
				return req({
					Url = rawUrl,
					Method = "GET",
					Headers = { ["User-Agent"] = "Mozilla/5.0" }
				})
			end)
			if okR and type(resp) == "table" and type(resp.Body) == "string" and #resp.Body > 1024 then
				mp4Bytes = resp.Body
			end
		end

		if not mp4Bytes then
			local okG, rawBytes = pcall(function() return game:HttpGet(rawUrl, true) end)
			if okG and type(rawBytes) == "string" and #rawBytes > 1024 then
				mp4Bytes = rawBytes
			end
		end

		if mp4Bytes and pcall(writefile, Config.MenuMp4CacheFile, mp4Bytes) then
			local okA, assetUri = pcall(getAssetFn, Config.MenuMp4CacheFile)
			if okA and type(assetUri) == "string" and #assetUri > 0 then
				return assetUri, shadeAlpha
			end
		end

		lastBgWarning = "Khong tai duoc file .mp4 tu link da nhap."
		return nil, shadeAlpha
	end

	local function applySoftMultiColorMenuBg(hubRootFrame)
		if not hubRootFrame then return end
		themedMenuFrames[hubRootFrame] = true
		hubRootFrame.BackgroundColor3 = Config.Theme.Panel

		local oldBlend = hubRootFrame:FindFirstChild("DuyAhSoftBlendBg")
		if oldBlend then
			oldBlend.BackgroundColor3 = Config.Theme.Panel
			oldBlend.BackgroundTransparency = math.clamp(Config.MenuBlendBgTransparency or 0.24, 0.05, 0.7)
			return
		end

		hubRootFrame.ClipsDescendants = true

		local blendLayer = Instance.new("Frame")
		blendLayer.Name = "DuyAhSoftBlendBg"
		blendLayer.Size = UDim2.new(1, 0, 1, 0)
		blendLayer.Position = UDim2.new(0, 0, 0, 0)
		blendLayer.BackgroundColor3 = Config.Theme.Panel
		blendLayer.BackgroundTransparency = math.clamp(Config.MenuBlendBgTransparency or 0.24, 0.05, 0.7)
		blendLayer.BorderSizePixel = 0
		blendLayer.ZIndex = 0
		blendLayer.Parent = hubRootFrame

		if Config.EnableBlendColors then
			local grad = Instance.new("UIGradient")
			grad.Color = createSoftMultiColorSequence()
			grad.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.62),
				NumberSequenceKeypoint.new(0.5, 0.45),
				NumberSequenceKeypoint.new(1, 0.68)
			})
			grad.Parent = blendLayer
			registerBlendGradient(grad)
		end

		for _, child in ipairs(hubRootFrame:GetDescendants()) do
			if child ~= blendLayer and (child:IsA("Frame") or child:IsA("ScrollingFrame")) and child.BackgroundTransparency < 0.25 then
				local sz = child.AbsoluteSize
				if sz.X >= 140 and sz.Y >= 90 then
					child.BackgroundTransparency = math.max(child.BackgroundTransparency, 0.35)
				end
			end
		end
	end

	local function attachMp4BackgroundToHubWindow(hubRootFrame, mp4AssetUri, shadeAlpha)
		if not hubRootFrame then return end
		themedMenuFrames[hubRootFrame] = true
		hubRootFrame.BackgroundColor3 = Config.Theme.Panel

		if mp4AssetUri and mp4AssetUri ~= "" then
			if hubRootFrame:FindFirstChild("DuyAhMenuMediaBg") then return end
			hubRootFrame.ClipsDescendants = true
			for _, child in ipairs(hubRootFrame:GetDescendants()) do
				if (child:IsA("Frame") or child:IsA("ScrollingFrame")) and child.BackgroundTransparency < 0.25 then
					local sz = child.AbsoluteSize
					if sz.X >= 140 and sz.Y >= 90 then
						child.BackgroundTransparency = math.max(child.BackgroundTransparency, 0.34)
					end
				end
			end

			local vf = Instance.new("VideoFrame")
			vf.Name = "DuyAhMenuMediaBg"
			vf.Size = UDim2.new(1, 0, 1, 0)
			vf.Position = UDim2.new(0, 0, 0, 0)
			vf.BackgroundTransparency = 1
			vf.Video = mp4AssetUri
			vf.Looped = true
			vf.Volume = 0
			vf.ZIndex = 0
			vf.Parent = hubRootFrame
			pcall(function() vf:Play() end)

			local shade = Instance.new("Frame")
			shade.Name = "DuyAhMenuMediaShade"
			shade.Size = UDim2.new(1, 0, 1, 0)
			shade.BackgroundColor3 = Color3.fromRGB(8, 10, 18)
			shade.BackgroundTransparency = math.clamp(shadeAlpha or Config.MenuVideoShadeTransparency or 0.44, 0.15, 0.85)
			shade.BorderSizePixel = 0
			shade.ZIndex = 0
			shade.Parent = hubRootFrame
		else
			applySoftMultiColorMenuBg(hubRootFrame)
		end
	end

	local function applyLightBrandAvatarAndBg(brandName, avatarUri, mp4AssetUri, shadeAlpha)
		if G.DuyAh_UiPatched then return end
		G.DuyAh_UiPatched = true

		local containers = {}
		if type(gethui) == "function" then
			local ok, h = pcall(gethui)
			if ok and h then table.insert(containers, h) end
		end
		pcall(function() table.insert(containers, CoreGui) end)

		local knownBananaIds = {}
		local hookedImgs = setmetatable({}, { __mode = "k" })

		local function isHubLogoIcon(imgObj)
			local cur = tostring(imgObj.Image or "")
			if cur == "" or cur == avatarUri or cur == mp4AssetUri then return false end
			if cur:find("^rbxasset://") or cur:find("^rbxthumb://") then return false end
			if imgObj.ScaleType == Enum.ScaleType.Slice or imgObj.ScaleType == Enum.ScaleType.Tile then return false end

			local sz = imgObj.AbsoluteSize
			if sz.X == 0 and sz.Y == 0 then
				local ud = imgObj.Size
				if ud.X.Scale == 0 and ud.Y.Scale == 0 then
					sz = Vector2.new(ud.X.Offset, ud.Y.Offset)
				elseif imgObj.Parent and imgObj.Parent:IsA("GuiObject") then
					sz = imgObj.Parent.AbsoluteSize
				end
			end

			if sz.X >= 20 and sz.X <= 90 and sz.Y >= 20 and sz.Y <= 90 then
				return math.abs(sz.X - sz.Y) <= 12
			end
			return false
		end

		local function findMainMenuFrame(titleLabel)
			local cur = titleLabel.Parent
			local candidate = nil
			while cur and not cur:IsA("ScreenGui") do
				if cur:IsA("Frame") then
					local sz = cur.AbsoluteSize
					if sz.X >= 360 and sz.Y >= 220 then
						candidate = cur
					end
				end
				cur = cur.Parent
			end
			return candidate
		end

		local function patchObj(obj)
			local sg = obj:FindFirstAncestorWhichIsA("ScreenGui")
			if not sg or sg.Name == "DuyAhIphoneIslandGui" or sg.Name == "DuyAhKeyGui" or sg.Name == "DuyAhBlurLoadGui" then
				return
			end

			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				local t = tostring(obj.Text or "")
				if t ~= "" then
					local nextT = t:gsub("[Bb]anana%s*[Cc]at%s*[Hh]ub", brandName):gsub("[Bb]anana%s*[Hh]ub", brandName)
					if nextT ~= t then obj.Text = nextT end
					if tostring(obj.Text):find(brandName, 1, true) then
						task.defer(function()
							local mainWin = findMainMenuFrame(obj)
							if mainWin then
								attachMp4BackgroundToHubWindow(mainWin, mp4AssetUri, shadeAlpha)
							end
						end)
					end
				end
			elseif avatarUri and (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then
				local cur = tostring(obj.Image or "")
				if cur ~= "" and cur ~= avatarUri and cur ~= mp4AssetUri then
					if knownBananaIds[cur] or isHubLogoIcon(obj) then
						knownBananaIds[cur] = true
						obj.Image = avatarUri
					end
					if not hookedImgs[obj] then
						hookedImgs[obj] = true
						obj:GetPropertyChangedSignal("Image"):Connect(function()
							local c2 = tostring(obj.Image or "")
							if c2 ~= "" and c2 ~= avatarUri and (knownBananaIds[c2] or isHubLogoIcon(obj)) then
								knownBananaIds[c2] = true
								obj.Image = avatarUri
							end
						end)
						obj:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
							local c2 = tostring(obj.Image or "")
							if c2 ~= "" and c2 ~= avatarUri and isHubLogoIcon(obj) then
								knownBananaIds[c2] = true
								obj.Image = avatarUri
							end
						end)
					end
				end
			end
		end

		for _, c in ipairs(containers) do
			for _, d in ipairs(c:GetDescendants()) do pcall(patchObj, d) end
			c.DescendantAdded:Connect(function(d)
				task.defer(function() pcall(patchObj, d) end)
			end)
		end
	end

	local function getDeviceId()
		if type(isfile) == "function" and type(readfile) == "function" then
			local ok, v = pcall(function() return isfile(Config.DeviceIdFile) and readfile(Config.DeviceIdFile) end)
			if ok and type(v) == "string" and #trim(v) >= 6 then return trim(v) end
		end
		local id = "DEV-" .. tostring(math.random(100000, 999999))
		if type(gethwid) == "function" then
			local okH, hw = pcall(gethwid)
			if okH and type(hw) == "string" and #hw > 0 then
				id = "DEV-" .. hw:gsub("[^%w]", ""):sub(1, 10):upper()
			end
		end
		if type(writefile) == "function" then pcall(writefile, Config.DeviceIdFile, id) end
		return id
	end

	local function loadSavedKey()
		if type(isfile) == "function" and type(readfile) == "function" then
			local ok, raw = pcall(function() return isfile(Config.SaveFileName) and readfile(Config.SaveFileName) end)
			if ok and type(raw) == "string" then
				local okJ, d = pcall(function() return HttpService:JSONDecode(raw) end)
				if okJ and type(d) == "table" and trim(d.key) ~= "" then return trim(d.key) end
			end
		end
		return trim(G.SavedFirebaseKey) ~= "" and trim(G.SavedFirebaseKey) or nil
	end

	local function saveKey(k)
		local c = trim(k)
		if c == "" then return end
		G.SavedFirebaseKey = c
		if type(writefile) == "function" then
			pcall(writefile, Config.SaveFileName, HttpService:JSONEncode({ key = c, savedAt = os.time() }))
		end
	end

	local function clearKey()
		G.SavedFirebaseKey = nil
		G.ActiveVerifiedKey = nil
		if type(isfile) == "function" and type(delfile) == "function" then
			pcall(function() if isfile(Config.SaveFileName) then delfile(Config.SaveFileName) end end)
		end
	end

	local function verifyKey(inputKey, markUsed)
		local cleaned = trim(inputKey):upper()
		if cleaned == "" then return false, "Please enter a key." end
		local ok, raw = httpGetFresh(Config.FirebaseBaseUrl .. "/keys.json")
		if not ok or trim(raw) == "null" then return false, "Key not found." end
		local okJ, keys = pcall(function() return HttpService:JSONDecode(raw) end)
		if not okJ or type(keys) ~= "table" then return false, "Database error." end

		for kId, item in pairs(keys) do
			if type(item) == "table" and trim(item.license_key):upper() == cleaned then
				local st = tostring(item.status or ""):lower()
				if st == "banned" then return false, "Key banned." end
				if markUsed and Config.MarkAsUsedOnSuccess and st == "unused" then
					task.spawn(function() sendFb("PATCH", "/keys/" .. tostring(kId) .. ".json", { status = "used" }) end)
				end
				return true, "Key verified!"
			end
		end
		return false, "Invalid key."
	end

	local function setupTeleport()
		local qtp = queue_on_teleport or (syn and syn.queue_on_teleport)
		if not Config.AutoLoadOnTeleport or G.DuyAh_TeleportHooked or type(qtp) ~= "function" then return end
		local presetK = getPresetKey()
		local prefix = presetK and (([[
			getgenv().Key = %q
			getgenv().AutoLaunchWithKey = %s
		]]):format(presetK, tostring(shouldAutoLaunch()))) or ""

		G.DuyAh_TeleportHooked = true
		pcall(qtp, ([[
			repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
			task.wait(1)
			getgenv().DuyAh_HubActive = false
			shared.DuyAh_HubActive = false
			getgenv().DuyAh_Booting = false
			shared.DuyAh_Booting = false
			%s
			loadstring(game:HttpGet("%s", true))()
		]]):format(prefix, Config.LoaderUrl))
	end

	local function mountDynamicIsland(parent, avatarUri, lp)
		local old = parent:FindFirstChild("DuyAhIphoneIslandGui")
		if old then old:Destroy() end

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhIphoneIslandGui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 500
		gui.Parent = parent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local yPos = Config.IslandTopOffset or 12
		local closedW, closedH = 148, 34
		local openW, openH = (isMobile and 430 or 540), 42

		local pill = Instance.new("Frame")
		pill.Size = UDim2.new(0, closedW, 0, closedH)
		pill.Position = UDim2.new(0.5, -closedW / 2, 0, yPos)
		pill.BackgroundColor3 = Config.Theme.Bg
		pill.BackgroundTransparency = 0.02
		pill.ClipsDescendants = true
		pill.Parent = gui
		themedMenuFrames[pill] = true
		Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = Config.EnableBlendColors and 1.5 or 1
		stroke.Color = Config.Theme.LensCore
		stroke.Parent = pill
		registerBlendStroke(stroke)

		local sensorRing = Instance.new("Frame")
		sensorRing.Name = "CameraSensor"
		sensorRing.Size = UDim2.new(0, 22, 0, 22)
		sensorRing.Position = UDim2.new(1, -28, 0.5, -11)
		sensorRing.BackgroundColor3 = Config.Theme.SensorBg
		sensorRing.BorderSizePixel = 0
		sensorRing.ZIndex = 6
		sensorRing.Parent = pill
		Instance.new("UICorner", sensorRing).CornerRadius = UDim.new(1, 0)

		local lensCore = Instance.new("Frame")
		lensCore.Size = UDim2.new(0, 8, 0, 8)
		lensCore.Position = UDim2.new(0.5, -4, 0.5, -4)
		lensCore.BackgroundColor3 = Config.Theme.LensCore
		lensCore.BorderSizePixel = 0
		lensCore.ZIndex = 7
		lensCore.Parent = sensorRing
		Instance.new("UICorner", lensCore).CornerRadius = UDim.new(1, 0)

		local lensGlint = Instance.new("Frame")
		lensGlint.Size = UDim2.new(0, 3, 0, 3)
		lensGlint.Position = UDim2.new(0.5, -3, 0.5, -3)
		lensGlint.BackgroundColor3 = Config.Theme.LensGlint
		lensGlint.BorderSizePixel = 0
		lensGlint.ZIndex = 8
		lensGlint.Parent = sensorRing
		Instance.new("UICorner", lensGlint).CornerRadius = UDim.new(1, 0)

		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 1, 0)
		btn.BackgroundTransparency = 1
		btn.Text = ""
		btn.ZIndex = 12
		btn.Parent = pill

		local detail = Instance.new("Frame")
		detail.Size = UDim2.new(1, -44, 1, 0)
		detail.Position = UDim2.new(0, 8, 0, 0)
		detail.BackgroundTransparency = 1
		detail.Visible = false
		detail.ZIndex = 5
		detail.Parent = pill

		if avatarUri then
			local avt = Instance.new("ImageLabel")
			avt.Size = UDim2.new(0, 26, 0, 26)
			avt.Position = UDim2.new(0, 2, 0.5, -13)
			avt.BackgroundTransparency = 1
			avt.Image = avatarUri
			avt.Parent = detail
			Instance.new("UICorner", avt).CornerRadius = UDim.new(1, 0)
		end

		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, -34, 1, 0)
		row.Position = UDim2.new(0, 32, 0, 0)
		row.BackgroundTransparency = 1
		row.Parent = detail

		local layout = Instance.new("UIListLayout")
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout.VerticalAlignment = Enum.VerticalAlignment.Center
		layout.Padding = UDim.new(0, 10)
		layout.Parent = row

		local function stat(txt, col)
			local l = Instance.new("TextLabel")
			l.AutomaticSize = Enum.AutomaticSize.X
			l.Size = UDim2.new(0, 0, 1, 0)
			l.BackgroundTransparency = 1
			l.TextColor3 = col
			l.Font = Enum.Font.BuilderSans
			l.TextSize = 12
			l.Text = txt
			l.Parent = row
			return l
		end

		local nameL = stat((lp and lp.Name) or "Player", Config.Theme.Text)
		local lvL = stat("Lv. ---", Config.Theme.Lv)
		local beliL = stat("$ ---", Config.Theme.Beli)
		local fragL = stat("ƒ ---", Config.Theme.Frag)

		local expanded, pinned = false, false
		local function setOpen(v)
			expanded = v
			detail.Visible = v
			local tw = v and openW or closedW
			local th = v and openH or closedH
			TweenService:Create(pill, TweenInfo.new(0.22, Enum.EasingStyle.Quint), {
				Size = UDim2.new(0, tw, 0, th),
				Position = UDim2.new(0.5, -tw / 2, 0, yPos)
			}):Play()
		end

		btn.MouseButton1Click:Connect(function()
			pinned = not expanded
			setOpen(not expanded)
		end)
		btn.MouseEnter:Connect(function()
			if not isMobile and not expanded then setOpen(true) end
		end)
		btn.MouseLeave:Connect(function()
			if not isMobile and not pinned and expanded then setOpen(false) end
		end)

		task.spawn(function()
			while gui and gui.Parent do
				local p = Players.LocalPlayer
				if p then
					nameL.Text = tostring(p.DisplayName or p.Name) .. " (@" .. tostring(p.Name) .. ")"
					local d, ls = p:FindFirstChild("Data"), p:FindFirstChild("leaderstats")
					local lv = (d and d:FindFirstChild("Level") and d.Level.Value) or (ls and ls:FindFirstChild("Lvl") and ls.Lvl.Value)
					local beli = (d and d:FindFirstChild("Beli") and d.Beli.Value) or (ls and ls:FindFirstChild("Beli") and ls.Beli.Value)
					local frag = (d and d:FindFirstChild("Fragments") and d.Fragments.Value) or (ls and ls:FindFirstChild("Fragments") and ls.Fragments.Value)
					if lv then lvL.Text = "Lv. " .. fmtNum(lv) end
					if beli then beliL.Text = "$ " .. fmtNum(beli) end
					if frag then fragL.Text = "ƒ " .. fmtNum(frag) end
				end
				task.wait(1.0)
			end
		end)
	end

	local function runBlurLoadingAndHub(parent, avatarUri, lp)
		if G.DuyAh_HubStarted == true then return end
		G.DuyAh_HubStarted = true
		setBlur(true, 16)

		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhBlurLoadGui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 1000000
		gui.Parent = parent

		local dim = Instance.new("Frame")
		dim.Size = UDim2.new(1, 0, 1, 0)
		dim.BackgroundColor3 = Color3.fromRGB(4, 6, 12)
		dim.BackgroundTransparency = 0.45
		dim.Parent = gui

		local box = Instance.new("Frame")
		box.Size = UDim2.new(0, 340, 0, 114)
		box.Position = UDim2.new(0.5, -170, 0.5, -57)
		box.BackgroundColor3 = Config.Theme.Bg
		box.Parent = dim
		themedMenuFrames[box] = true
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)
		registerBlendStroke(Instance.new("UIStroke", box)).Thickness = 1.6

		if avatarUri then
			local avt = Instance.new("ImageLabel")
			avt.Size = UDim2.new(0, 38, 0, 38)
			avt.Position = UDim2.new(0, 14, 0, 14)
			avt.BackgroundTransparency = 1
			avt.Image = avatarUri
			avt.Parent = box
			Instance.new("UICorner", avt).CornerRadius = UDim.new(1, 0)
		end

		local status = Instance.new("TextLabel")
		status.Size = UDim2.new(1, -70, 0, 38)
		status.Position = UDim2.new(0, 60, 0, 14)
		status.BackgroundTransparency = 1
		status.TextColor3 = Config.Theme.Text
		status.Font = Enum.Font.BuilderSans
		status.TextSize = 13
		status.TextXAlignment = Enum.TextXAlignment.Left
		status.Text = "Loading " .. Config.BrandName .. "... 20%"
		status.Parent = box

		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, -28, 0, 10)
		track.Position = UDim2.new(0, 14, 0, 72)
		track.BackgroundColor3 = Config.Theme.Panel
		track.Parent = box
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0.2, 0, 1, 0)
		fill.BackgroundColor3 = Config.Theme.LensCore
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
		registerBlendFill(fill)

		local function step(pct, msg)
			status.Text = msg .. " (" .. tostring(pct) .. "%)"
			TweenService:Create(fill, TweenInfo.new(0.2), { Size = UDim2.new(pct / 100, 0, 1, 0) }):Play()
		end

		task.spawn(function()
			waitReady()
			step(40, "Syncing Menu Style")
			local mp4AssetUri, shadeAlpha = fetchMenuMp4FromWeb()
			box.BackgroundColor3 = Config.Theme.Bg
			track.BackgroundColor3 = Config.Theme.Panel

			step(68, "Fetching Hub")
			local ok, src = httpGetFresh(Config.TargetHubUrl)
			if not ok then
				warn("[DuyAh VNX] Fetch Hub failed:", Config.TargetHubUrl, src)
				mountDynamicIsland(parent, avatarUri, lp)
				resetBootState()
				setBlur(false)
				gui:Destroy()
				return
			end

			local fn, synErr = loadstring(src)
			if type(fn) ~= "function" then
				warn("[DuyAh VNX] Compile Hub error:", synErr)
				mountDynamicIsland(parent, avatarUri, lp)
				resetBootState()
				setBlur(false)
				gui:Destroy()
				return
			end

			step(92, "Starting Hub")
			G.DuyAh_HubActive = true
			SH.DuyAh_HubActive = true
			G.DuyAh_Booting = false
			SH.DuyAh_Booting = false

			mountDynamicIsland(parent, avatarUri, lp)
			applyLightBrandAvatarAndBg(Config.BrandName, avatarUri, mp4AssetUri, shadeAlpha)
			if lastBgWarning then
				warn("[DuyAh VNX]", lastBgWarning)
			end

			local okRun, runErr = pcall(fn)
			if not okRun then
				warn("[DuyAh VNX] Hub runtime error:", runErr)
			end

			step(100, "Ready")
			task.wait(0.35)
			setBlur(false)
			gui:Destroy()
		end)
	end

	local function openKeyUi(parent, avatarUri, lp, savedKey, errMsg)
		if G.DuyAh_HubActive == true or G.DuyAh_HubStarted == true then return end
		local existingKeyGui = parent:FindFirstChild("DuyAhKeyGui")
		if existingKeyGui then
			pcall(function() existingKeyGui:Destroy() end)
		end

		setBlur(true, 14)
		local gui = Instance.new("ScreenGui")
		gui.Name = "DuyAhKeyGui"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 999999
		gui.Parent = parent

		local dim = Instance.new("Frame")
		dim.Size = UDim2.new(1, 0, 1, 0)
		dim.BackgroundColor3 = Color3.fromRGB(5, 7, 14)
		dim.BackgroundTransparency = 0.45
		dim.Parent = gui

		local card = Instance.new("Frame")
		card.Size = UDim2.new(0, 380, 0, 245)
		card.Position = UDim2.new(0.5, -190, 0.5, -122)
		card.BackgroundColor3 = Config.Theme.Bg
		card.Active = true
		card.Draggable = true
		card.Parent = dim
		themedMenuFrames[card] = true
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
		registerBlendStroke(Instance.new("UIStroke", card)).Thickness = 1.6

		if avatarUri then
			local avt = Instance.new("ImageLabel")
			avt.Size = UDim2.new(0, 44, 0, 44)
			avt.Position = UDim2.new(0, 14, 0, 14)
			avt.BackgroundTransparency = 1
			avt.Image = avatarUri
			avt.Parent = card
			Instance.new("UICorner", avt).CornerRadius = UDim.new(1, 0)
		end

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -74, 0, 22)
		title.Position = UDim2.new(0, 66, 0, 14)
		title.BackgroundTransparency = 1
		title.TextColor3 = Config.Theme.Text
		title.Font = Enum.Font.BuilderSans
		title.TextSize = 16
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Text = Config.BrandName .. " • " .. ((lp and lp.Name) or "Player")
		title.Parent = card

		local info = Instance.new("TextLabel")
		info.Size = UDim2.new(1, -28, 0, 26)
		info.Position = UDim2.new(0, 14, 0, 68)
		info.BackgroundColor3 = Config.Theme.Panel
		info.TextColor3 = errMsg and Color3.fromRGB(252, 165, 165) or Config.Theme.Sub
		info.Font = Enum.Font.BuilderSans
		info.TextSize = 12
		info.Text = errMsg or "Paste key or click Get Key."
		info.Parent = card
		themedMenuFrames[info] = true
		Instance.new("UICorner", info).CornerRadius = UDim.new(0, 8)

		local box = Instance.new("TextBox")
		box.Size = UDim2.new(1, -28, 0, 38)
		box.Position = UDim2.new(0, 14, 0, 104)
		box.BackgroundColor3 = Config.Theme.Panel
		box.TextColor3 = Config.Theme.Text
		box.PlaceholderColor3 = Config.Theme.Sub
		box.PlaceholderText = "DUYAH-VNX-XXXXX"
		box.Text = savedKey or ""
		box.ClearTextOnFocus = false
		box.Font = Enum.Font.BuilderSans
		box.TextSize = 13
		box.Parent = card
		themedMenuFrames[box] = true
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

		local getBtn = Instance.new("TextButton")
		getBtn.Size = UDim2.new(0.45, -17, 0, 38)
		getBtn.Position = UDim2.new(0, 14, 0, 154)
		getBtn.BackgroundColor3 = Config.Theme.Panel
		getBtn.TextColor3 = Config.Theme.Text
		getBtn.Font = Enum.Font.BuilderSans
		getBtn.TextSize = 13
		getBtn.Text = "GET KEY"
		getBtn.Parent = card
		themedMenuFrames[getBtn] = true
		Instance.new("UICorner", getBtn).CornerRadius = UDim.new(0, 8)
		registerBlendStroke(Instance.new("UIStroke", getBtn)).Thickness = 1.2

		local goBtn = Instance.new("TextButton")
		goBtn.Size = UDim2.new(0.55, -17, 0, 38)
		goBtn.Position = UDim2.new(0.45, 3, 0, 154)
		goBtn.BackgroundColor3 = Config.Theme.LensCore
		goBtn.TextColor3 = Config.Theme.Text
		goBtn.Font = Enum.Font.BuilderSans
		goBtn.TextSize = 13
		goBtn.Text = "LAUNCH"
		goBtn.Parent = card
		Instance.new("UICorner", goBtn).CornerRadius = UDim.new(0, 8)
		registerBlendFill(goBtn)

		local foot = Instance.new("TextLabel")
		foot.Size = UDim2.new(1, -28, 0, 20)
		foot.Position = UDim2.new(0, 14, 1, -28)
		foot.BackgroundTransparency = 1
		foot.TextColor3 = Config.Theme.Sub
		foot.Font = Enum.Font.BuilderSans
		foot.TextSize = 11
		foot.Text = "ID: " .. getDeviceId()
		foot.Parent = card

		getBtn.MouseButton1Click:Connect(function()
			if type(setclipboard) == "function" then
				pcall(setclipboard, Config.GetKeyWebUrl)
				info.Text = "Copied Get Key link!"
			else
				info.Text = Config.GetKeyWebUrl
			end
		end)

		local function tryLaunch(keyText)
			if G.DuyAh_HubStarted == true then return true end
			local okV, msg = verifyKey(keyText, true)
			if not okV then
				if msg == "Key banned." then
					clearKey()
				end
				info.Text = msg
				info.TextColor3 = Color3.fromRGB(252, 165, 165)
				goBtn.Text = "LAUNCH"
				return false
			end
			saveKey(keyText)
			setupTeleport()
			G.ActiveVerifiedKey = trim(keyText):upper()
			if not G.DuyAh_SyncStarted then
				G.DuyAh_SyncStarted = true
				task.spawn(function()
					while task.wait(Config.SyncIntervalSeconds) do
						local curK = G.ActiveVerifiedKey
						if not curK then break end
						local validNow, reasonNow = verifyKey(curK, false)
						if not validNow and (reasonNow == "Key banned." or reasonNow == "Invalid key." or reasonNow == "Key not found.") then
							clearKey()
							G.DuyAh_HubActive = false
							SH.DuyAh_HubActive = false
							resetBootState()
							G.DuyAh_SyncStarted = false
							openKeyUi(parent, avatarUri, lp, "", "Key expired or revoked.")
							break
						end
					end
				end)
			end
			if gui and gui.Parent then gui:Destroy() end
			runBlurLoadingAndHub(parent, avatarUri, lp)
			return true
		end

		local busy = false
		goBtn.MouseButton1Click:Connect(function()
			if busy or G.DuyAh_HubStarted == true then return end
			busy = true
			goBtn.Text = "CHECKING..."
			if not tryLaunch(box.Text) then busy = false end
		end)

		if shouldAutoLaunch() and trim(savedKey) ~= "" then
			task.spawn(function()
				if G.DuyAh_HubStarted == true then return end
				busy = true
				goBtn.Text = "AUTO..."
				info.Text = "Auto launching with key..."
				if not tryLaunch(savedKey) then busy = false end
			end)
		end
	end

	task.spawn(function()
		local lp = waitReady()
		local parent = getUiParent()
		if not parent then
			resetBootState()
			return
		end
		cleanupPreviousUi(parent)
		local avt = getAvatarUri(lp)
		local preset = getPresetKey()
		local saved = loadSavedKey()
		local chosen = preset or saved or ""
		G.DuyAh_Booting = false
		SH.DuyAh_Booting = false
		openKeyUi(parent, avt, lp, chosen, chosen ~= "" and "Key loaded." or nil)
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Boot error:", bootErr)
end
