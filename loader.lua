-- ============================================================================
-- DUYAH VNX • DYNAMIC ISLAND PILL + MIDNIGHT CYAN + PLAYER AVATAR + BLUR UI
-- ============================================================================
local okBoot, bootErr = pcall(function()
	local Players = game:GetService("Players")
	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")
	local CoreGui = game:GetService("CoreGui")

	local _ENV = (getgenv and getgenv()) or (getrenv and getrenv()) or getfenv()

	local Config = {
		BrandName = "DuyAh VNX",
		BrandSub = "DYNAMIC ISLAND • LICENSE SYSTEM",
		FallbackLogoUrl = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg",

		-- Giảm hiệu ứng đồ họa & làm trong suốt map để đỡ lag
		ReduceGraphics = true,
		TransparentMap = true,
		MapFloorTransparency = 0.45,
		HideMapDecorations = true,

		-- Khoảng cách từ mép trên màn hình xuống viên thuốc (không sát mép)
		IslandTopOffset = 12,

		-- Có thể điền key dự phòng trực tiếp ở đây nếu không truyền qua getgenv().Key
		PresetKey = "",
		AutoLaunchWithKey = true,

		-- Bảng màu Midnight Cyan dịu mắt, không nhuộm đỏ toàn bộ chữ
		Theme = {
			IslandBg = Color3.fromRGB(7, 9, 15),
			CardBg = Color3.fromRGB(11, 15, 25),
			PanelBg = Color3.fromRGB(18, 25, 40),
			InputBg = Color3.fromRGB(14, 20, 33),
			PrimaryAccent = Color3.fromRGB(56, 189, 248),
			SecondaryAccent = Color3.fromRGB(129, 140, 248),
			BeliColor = Color3.fromRGB(74, 222, 128),
			FragColor = Color3.fromRGB(192, 132, 252),
			LevelColor = Color3.fromRGB(250, 204, 21),
			TextMain = Color3.fromRGB(248, 250, 252),
			TextSub = Color3.fromRGB(148, 163, 184),
			BtnLaunchBg = Color3.fromRGB(14, 165, 233),
			BtnLaunchText = Color3.fromRGB(255, 255, 255)
		},

		GetKeyWebUrl = "https://duyahvnx.github.io/bananahub/",
		FirebaseBaseUrl = "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
		TargetHubUrl = "https://raw.githubusercontent.com/xinchaotoilahuy/Real_VNTK/refs/heads/main/Free3nn.lua",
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

	local function getPresetKey()
		local gKey = trimKey(_ENV.Key or (_G and _G.Key))
		if gKey ~= "" then return gKey end
		local cKey = trimKey(Config.PresetKey)
		if cKey ~= "" then return cKey end
		return nil
	end

	local function shouldAutoLaunch()
		if _ENV.AutoLaunchWithKey ~= nil then
			return not not _ENV.AutoLaunchWithKey
		end
		if _G and _G.AutoLaunchWithKey ~= nil then
			return not not _ENV.AutoLaunchWithKey
		end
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
		return list
	end

	local function waitForGameAndPlayerGui(timeoutSec)
		local deadline = os.clock() + (timeoutSec or 25)
		if not game:IsLoaded() then
			pcall(function()
				game.Loaded:Wait()
			end)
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
				local okImg, raw = pcall(function()
					return game:HttpGet(url, true)
				end)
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
				TweenService:Create(blur, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = targetSize or 16
				}):Play()
			else
				if blur then
					local tw = TweenService:Create(blur, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						Size = 0
					})
					tw:Play()
					tw.Completed:Connect(function()
						if blur and blur.Parent and blur.Size <= 0.1 then
							blur:Destroy()
						end
					end)
				end
			end
		end)
	end

	local function applyMapPerformanceAndTransparency(obj)
		pcall(function()
			local ancModel = obj:FindFirstAncestorOfClass("Model")
			local isCharacterOrEntity = ancModel and (ancModel:FindFirstChildOfClass("Humanoid") ~= nil)
			if isCharacterOrEntity then return end

			if obj:IsA("BasePart") then
				if Config.ReduceGraphics then
					obj.CastShadow = false
					obj.Material = Enum.Material.SmoothPlastic
					obj.Reflectance = 0
				end

				if Config.TransparentMap then
					local lowName = string.lower(tostring(obj.Name or ""))
					local isFloor = lowName:find("ground", 1, true)
						or lowName:find("floor", 1, true)
						or lowName:find("island", 1, true)
						or lowName:find("base", 1, true)
						or lowName:find("sand", 1, true)
						or lowName:find("grass", 1, true)
						or lowName:find("road", 1, true)
						or lowName:find("bridge", 1, true)
						or lowName:find("dock", 1, true)
					local isDecoration = Config.HideMapDecorations and (
						lowName:find("tree", 1, true)
						or lowName:find("leaf", 1, true)
						or lowName:find("leaves", 1, true)
						or lowName:find("bush", 1, true)
						or lowName:find("rock", 1, true)
						or lowName:find("cloud", 1, true)
						or lowName:find("flower", 1, true)
						or lowName:find("decor", 1, true)
						or lowName:find("foliage", 1, true)
					)

					if isDecoration and not isFloor then
						obj.Transparency = 1
						obj.CanCollide = false
					elseif isFloor then
						local targetTrans = math.clamp(tonumber(Config.MapFloorTransparency) or 0.45, 0, 0.92)
						if obj.Transparency < targetTrans then
							obj.Transparency = targetTrans
						end
					end
				end
			elseif Config.ReduceGraphics and (obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance")) then
				obj:Destroy()
			elseif Config.ReduceGraphics and (
				obj:IsA("ParticleEmitter")
				or obj:IsA("Trail")
				or obj:IsA("Beam")
				or obj:IsA("Smoke")
				or obj:IsA("Fire")
				or obj:IsA("Sparkles")
			) then
				obj.Enabled = false
			end
		end)
	end

	local function optimizeGraphicsPerformance()
		if (not Config.ReduceGraphics and not Config.TransparentMap) or _ENV.DuyAhGraphicsReduced then
			return
		end
		_ENV.DuyAhGraphicsReduced = true

		task.spawn(function()
			if Config.ReduceGraphics then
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
						if eff:IsA("PostEffect") and eff.Name ~= "DuyAhScreenBlur" then
							eff.Enabled = false
						elseif eff:IsA("Sky") or eff:IsA("Atmosphere") or eff:IsA("Clouds") then
							eff:Destroy()
						end
					end
				end)
			end

			if Config.TransparentMap and not _ENV.DuyAhMapAddedHooked then
				_ENV.DuyAhMapAddedHooked = true
				workspace.DescendantAdded:Connect(function(desc)
					task.defer(function()
						applyMapPerformanceAndTransparency(desc)
					end)
				end)
			end

			local stepCount = 0
			for _, obj in ipairs(workspace:GetDescendants()) do
				applyMapPerformanceAndTransparency(obj)
				stepCount = stepCount + 1
				if stepCount % 400 == 0 then
					task.wait()
				end
			end
		end)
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

	local function toMidnightThemeColor(c, isTextOrStroke)
		local _, s, v = c:ToHSV()
		if s > 0.28 then
			if isTextOrStroke then
				return (v > 0.75) and Config.Theme.TextMain or Config.Theme.PrimaryAccent
			else
				return (v > 0.55) and Config.Theme.PrimaryAccent or Config.Theme.PanelBg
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

	local function applyBrandAndMidnightTheme(customAssetUri, preExistingGuis)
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
				elseif imgObj.Parent and imgObj.Parent:IsA("GuiObject") then
					sz = imgObj.Parent.AbsoluteSize
				end
			end

			if sz.X >= 22 and sz.X <= 85 and sz.Y >= 22 and sz.Y <= 85 then
				return math.abs(sz.X - sz.Y) <= 10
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

		local function styleHubObjectMidnight(obj)
			if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
				obj.TextColor3 = toMidnightThemeColor(obj.TextColor3, true)
				if obj.BackgroundTransparency < 1 then
					obj.BackgroundColor3 = toMidnightThemeColor(obj.BackgroundColor3, false)
				end
			elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
				if obj.BackgroundTransparency < 1 then
					local sz = obj.AbsoluteSize
					local isThinLine = (sz.Y > 0 and sz.Y <= 4) or (sz.X > 0 and sz.X <= 4)
					obj.BackgroundColor3 = toMidnightThemeColor(obj.BackgroundColor3, isThinLine)
				end
			elseif obj:IsA("UIStroke") then
				obj.Color = toMidnightThemeColor(obj.Color, true)
			elseif obj:IsA("UIGradient") then
				obj.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Config.Theme.PrimaryAccent),
					ColorSequenceKeypoint.new(1, Config.Theme.SecondaryAccent)
				})
			end
		end

		local function patchHubDescendant(obj)
			local parentGui = obj:FindFirstAncestorWhichIsA("ScreenGui")
			if not parentGui
				or parentGui.Name == "FirebaseKeySystemGui"
				or parentGui.Name == "DuyAhLoadingBarGui"
				or parentGui.Name == "DuyAhDynamicIslandGui"
			then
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
						pcall(styleHubObjectMidnight, obj)
					end)
				end
			end

			pcall(styleHubObjectMidnight, obj)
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

	local function createDynamicIslandHud(uiParent, avatarUri)
		for _, c in ipairs(getExecutorContainers()) do
			local old = c:FindFirstChild("DuyAhDynamicIslandGui")
			if old then old:Destroy() end
		end

		local hudGui = Instance.new("ScreenGui")
		hudGui.Name = "DuyAhDynamicIslandGui"
		hudGui.ResetOnSpawn = false
		hudGui.IgnoreGuiInset = true
		hudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		hudGui.DisplayOrder = 500
		hudGui.Parent = uiParent

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local topPad = Config.IslandTopOffset or 12

		local pillW = isMobile and 136 or 154
		local pillH = isMobile and 30 or 32
		local expW = isMobile and 430 or 548
		local expH = isMobile and 42 or 44

		local island = Instance.new("Frame")
		island.Name = "DynamicIslandPill"
		island.Size = UDim2.new(0, pillW, 0, pillH)
		island.Position = UDim2.new(0.5, -math.floor(pillW / 2), 0, topPad)
		island.BackgroundColor3 = Config.Theme.IslandBg
		island.BackgroundTransparency = 0.04
		island.BorderSizePixel = 0
		island.ClipsDescendants = true
		island.Parent = hudGui

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = island

		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 1.4
		stroke.Color = Config.Theme.PrimaryAccent
		stroke.Parent = island

		local strokeGrad = Instance.new("UIGradient")
		strokeGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.PrimaryAccent),
			ColorSequenceKeypoint.new(0.5, Config.Theme.SecondaryAccent),
			ColorSequenceKeypoint.new(1, Config.Theme.PrimaryAccent)
		})
		strokeGrad.Parent = stroke

		task.spawn(function()
			local rot = 0
			while hudGui and hudGui.Parent do
				rot = (rot + 3) % 360
				strokeGrad.Rotation = rot
				task.wait(0.04)
			end
		end)

		local hitBtn = Instance.new("TextButton")
		hitBtn.Name = "IslandToggleButton"
		hitBtn.Size = UDim2.new(1, 0, 1, 0)
		hitBtn.BackgroundTransparency = 1
		hitBtn.Text = ""
		hitBtn.AutoButtonColor = false
		hitBtn.ZIndex = 10
		hitBtn.Parent = island

		local compactRow = Instance.new("Frame")
		compactRow.Name = "CompactView"
		compactRow.Size = UDim2.new(1, -14, 1, 0)
		compactRow.Position = UDim2.new(0, 7, 0, 0)
		compactRow.BackgroundTransparency = 1
		compactRow.Parent = island

		local dot = Instance.new("Frame")
		dot.Size = UDim2.new(0, 8, 0, 8)
		dot.Position = UDim2.new(0, 4, 0.5, -4)
		dot.BackgroundColor3 = Config.Theme.BeliColor
		dot.BorderSizePixel = 0
		dot.Parent = compactRow
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

		local compactLbl = Instance.new("TextLabel")
		compactLbl.Size = UDim2.new(1, -20, 1, 0)
		compactLbl.Position = UDim2.new(0, 18, 0, 0)
		compactLbl.BackgroundTransparency = 1
		compactLbl.TextColor3 = Config.Theme.TextMain
		applySafeFont(compactLbl, "BuilderSans", Enum.Font.SourceSansBold)
		compactLbl.TextSize = 11
		compactLbl.TextXAlignment = Enum.TextXAlignment.Left
		compactLbl.Text = Config.BrandName .. "  ▾"
		compactLbl.Parent = compactRow

		local expandedRow = Instance.new("Frame")
		expandedRow.Name = "ExpandedView"
		expandedRow.Size = UDim2.new(1, -16, 1, 0)
		expandedRow.Position = UDim2.new(0, 8, 0, 0)
		expandedRow.BackgroundTransparency = 1
		expandedRow.Visible = false
		expandedRow.Parent = island

		local avtHolder = Instance.new("Frame")
		avtHolder.Size = UDim2.new(0, 28, 0, 28)
		avtHolder.Position = UDim2.new(0, 2, 0.5, -14)
		avtHolder.BackgroundColor3 = Config.Theme.PanelBg
		avtHolder.BorderSizePixel = 0
		avtHolder.Parent = expandedRow
		Instance.new("UICorner", avtHolder).CornerRadius = UDim.new(1, 0)

		local avtStroke = Instance.new("UIStroke")
		avtStroke.Thickness = 1.3
		avtStroke.Color = Config.Theme.PrimaryAccent
		avtStroke.Parent = avtHolder

		if avatarUri then
			local avtImg = Instance.new("ImageLabel")
			avtImg.Size = UDim2.new(1, -2, 1, -2)
			avtImg.Position = UDim2.new(0, 1, 0, 1)
			avtImg.BackgroundTransparency = 1
			avtImg.Image = avatarUri
			avtImg.Parent = avtHolder
			Instance.new("UICorner", avtImg).CornerRadius = UDim.new(1, 0)
		end

		local statsFrame = Instance.new("Frame")
		statsFrame.Size = UDim2.new(1, -56, 1, 0)
		statsFrame.Position = UDim2.new(0, 36, 0, 0)
		statsFrame.BackgroundTransparency = 1
		statsFrame.Parent = expandedRow

		local listLayout = Instance.new("UIListLayout")
		listLayout.FillDirection = Enum.FillDirection.Horizontal
		listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		listLayout.Padding = UDim.new(0, isMobile and 7 or 12)
		listLayout.Parent = statsFrame

		local function makeStatLabel(initText, colorVal)
			local lbl = Instance.new("TextLabel")
			lbl.AutomaticSize = Enum.AutomaticSize.X
			lbl.Size = UDim2.new(0, 0, 1, 0)
			lbl.BackgroundTransparency = 1
			lbl.TextColor3 = colorVal
			applySafeFont(lbl, "BuilderSans", Enum.Font.SourceSansBold)
			lbl.TextSize = isMobile and 11 or 12
			lbl.Text = initText
			lbl.Parent = statsFrame
			return lbl
		end

		local lp = Players.LocalPlayer
		local defaultAcc = lp and (tostring(lp.DisplayName) .. " (@" .. tostring(lp.Name) .. ")") or "Player"
		local accLbl = makeStatLabel(defaultAcc, Config.Theme.TextMain)
		local sep1 = makeStatLabel("•", Config.Theme.TextSub)
		local lvLbl = makeStatLabel("Lv. ---", Config.Theme.LevelColor)
		local sep2 = makeStatLabel("•", Config.Theme.TextSub)
		local beliLbl = makeStatLabel("$ ---", Config.Theme.BeliColor)
		local sep3 = makeStatLabel("•", Config.Theme.TextSub)
		local fragLbl = makeStatLabel("ƒ ---", Config.Theme.FragColor)
		local _ = { sep1, sep2, sep3 }

		local collapseHint = Instance.new("TextLabel")
		collapseHint.Size = UDim2.new(0, 18, 1, 0)
		collapseHint.Position = UDim2.new(1, -18, 0, 0)
		collapseHint.BackgroundTransparency = 1
		collapseHint.TextColor3 = Config.Theme.TextSub
		applySafeFont(collapseHint, "BuilderSans", Enum.Font.SourceSansBold)
		collapseHint.TextSize = 11
		collapseHint.Text = "▴"
		collapseHint.Parent = expandedRow

		local isExpanded = false
		local pinnedOpen = false

		local function setExpanded(openState)
			isExpanded = openState
			local targetW = openState and expW or pillW
			local targetH = openState and expH or pillH
			local targetRadius = openState and UDim.new(0, 16) or UDim.new(1, 0)

			compactRow.Visible = not openState
			expandedRow.Visible = openState

			TweenService:Create(corner, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				CornerRadius = targetRadius
			}):Play()
			TweenService:Create(island, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Size = UDim2.new(0, targetW, 0, targetH),
				Position = UDim2.new(0.5, -math.floor(targetW / 2), 0, topPad)
			}):Play()
		end

		hitBtn.MouseButton1Click:Connect(function()
			local nextState = not isExpanded
			pinnedOpen = nextState
			setExpanded(nextState)
		end)
		hitBtn.MouseEnter:Connect(function()
			if not isMobile and not isExpanded then
				setExpanded(true)
			end
		end)
		hitBtn.MouseLeave:Connect(function()
			if not isMobile and not pinnedOpen and isExpanded then
				setExpanded(false)
			end
		end)

		task.spawn(function()
			while hudGui and hudGui.Parent do
				local plr = Players.LocalPlayer
				if plr then
					accLbl.Text = tostring(plr.DisplayName or plr.Name) .. " (@" .. tostring(plr.Name) .. ")"
					local dataFolder = plr:FindFirstChild("Data")
					local leaderstats = plr:FindFirstChild("leaderstats")

					local lvVal = (dataFolder and dataFolder:FindFirstChild("Level") and dataFolder.Level.Value)
						or (leaderstats and leaderstats:FindFirstChild("Lvl") and leaderstats.Lvl.Value)
					local beliVal = (dataFolder and dataFolder:FindFirstChild("Beli") and dataFolder.Beli.Value)
						or (leaderstats and leaderstats:FindFirstChild("Beli") and leaderstats.Beli.Value)
					local fragVal = (dataFolder and dataFolder:FindFirstChild("Fragments") and dataFolder.Fragments.Value)
						or (leaderstats and leaderstats:FindFirstChild("Fragments") and leaderstats.Fragments.Value)

					if lvVal ~= nil then
						lvLbl.Text = "Lv. " .. formatNumber(lvVal)
					end
					if beliVal ~= nil then
						beliLbl.Text = "$ " .. formatNumber(beliVal)
					end
					if fragVal ~= nil then
						fragLbl.Text = "ƒ " .. formatNumber(fragVal)
					end
				end
				task.wait(0.8)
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
	local activateVerifiedSession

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

	local function showBlurredLoadingOverlay(uiParent, avatarUri)
		for _, c in ipairs(getExecutorContainers()) do
			local oldBar = c:FindFirstChild("DuyAhLoadingBarGui")
			if oldBar then oldBar:Destroy() end
		end

		setScreenBlur(true, 18)

		local barGui = Instance.new("ScreenGui")
		barGui.Name = "DuyAhLoadingBarGui"
		barGui.ResetOnSpawn = false
		barGui.IgnoreGuiInset = true
		barGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		barGui.DisplayOrder = 1000000
		barGui.Parent = uiParent

		local backdrop = Instance.new("Frame")
		backdrop.Name = "BlurBackdrop"
		backdrop.Size = UDim2.new(1, 0, 1, 0)
		backdrop.BackgroundColor3 = Color3.fromRGB(5, 8, 15)
		backdrop.BackgroundTransparency = 1
		backdrop.BorderSizePixel = 0
		backdrop.Parent = barGui

		TweenService:Create(backdrop, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 0.42
		}):Play()

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local w = isMobile and 310 or 370
		local h = 128

		local box = Instance.new("Frame")
		box.Name = "LoadingBox"
		box.Size = UDim2.new(0, w, 0, h)
		box.Position = UDim2.new(0.5, -math.floor(w / 2), 0.5, -math.floor(h / 2))
		box.BackgroundColor3 = Config.Theme.CardBg
		box.BackgroundTransparency = 0.05
		box.BorderSizePixel = 0
		box.Parent = backdrop
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 14)

		local st = Instance.new("UIStroke")
		st.Thickness = 1.6
		st.Color = Config.Theme.PrimaryAccent
		st.Parent = box

		local stGrad = Instance.new("UIGradient")
		stGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.PrimaryAccent),
			ColorSequenceKeypoint.new(1, Config.Theme.SecondaryAccent)
		})
		stGrad.Parent = st

		local avtFrame = Instance.new("Frame")
		avtFrame.Size = UDim2.new(0, 42, 0, 42)
		avtFrame.Position = UDim2.new(0, 16, 0, 16)
		avtFrame.BackgroundColor3 = Config.Theme.PanelBg
		avtFrame.BorderSizePixel = 0
		avtFrame.Parent = box
		Instance.new("UICorner", avtFrame).CornerRadius = UDim.new(1, 0)

		local avtStroke = Instance.new("UIStroke")
		avtStroke.Thickness = 1.6
		avtStroke.Color = Config.Theme.PrimaryAccent
		avtStroke.Parent = avtFrame

		if avatarUri then
			local img = Instance.new("ImageLabel")
			img.Size = UDim2.new(1, -4, 1, -4)
			img.Position = UDim2.new(0, 2, 0, 2)
			img.BackgroundTransparency = 1
			img.Image = avatarUri
			img.Parent = avtFrame
			Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
		end

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -76, 0, 22)
		title.Position = UDim2.new(0, 68, 0, 16)
		title.BackgroundTransparency = 1
		title.TextColor3 = Config.Theme.TextMain
		applySafeFont(title, "BuilderSans", Enum.Font.SourceSansBold)
		title.TextSize = 15
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Text = Config.BrandName .. " • Initializing"
		title.Parent = box

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -76, 0, 18)
		lbl.Position = UDim2.new(0, 68, 0, 38)
		lbl.BackgroundTransparency = 1
		lbl.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(lbl, "RobotoMedium", Enum.Font.SourceSansBold)
		lbl.TextSize = 12
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Text = "Preparing environment... 0%"
		lbl.Parent = box

		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, -32, 0, 10)
		track.Position = UDim2.new(0, 16, 0, 78)
		track.BackgroundColor3 = Config.Theme.PanelBg
		track.BorderSizePixel = 0
		track.Parent = box
		Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

		local fill = Instance.new("Frame")
		fill.Size = UDim2.new(0, 0, 1, 0)
		fill.BackgroundColor3 = Config.Theme.PrimaryAccent
		fill.BorderSizePixel = 0
		fill.Parent = track
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

		local fillGrad = Instance.new("UIGradient")
		fillGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.PrimaryAccent),
			ColorSequenceKeypoint.new(1, Config.Theme.SecondaryAccent)
		})
		fillGrad.Parent = fill

		local pctText = Instance.new("TextLabel")
		pctText.Size = UDim2.new(1, -32, 0, 16)
		pctText.Position = UDim2.new(0, 16, 0, 94)
		pctText.BackgroundTransparency = 1
		pctText.TextColor3 = Config.Theme.TextSub
		applySafeFont(pctText, "RobotoMedium", Enum.Font.SourceSans)
		pctText.TextSize = 11
		pctText.TextXAlignment = Enum.TextXAlignment.Right
		pctText.Text = "0%"
		pctText.Parent = box

		local function setPct(pct, note)
			pct = math.clamp(math.floor(pct), 0, 100)
			lbl.Text = note or ("Loading " .. Config.BrandName)
			pctText.Text = tostring(pct) .. "%"
			TweenService:Create(fill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(pct / 100, 0, 1, 0)
			}):Play()
		end

		local function finishAndClose()
			setPct(100, "Completed! Launching Hub...")
			task.wait(0.35)
			setScreenBlur(false)
			if backdrop and backdrop.Parent then
				TweenService:Create(backdrop, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundTransparency = 1
				}):Play()
				task.wait(0.22)
			end
			if barGui and barGui.Parent then
				barGui:Destroy()
			end
		end

		return { SetPct = setPct, Close = finishAndClose }
	end

	local function openDuyAhHub(uiParent, logoAssetUri)
		if _ENV.DuyAhHubLoaded then return end
		_ENV.DuyAhHubLoaded = true

		task.spawn(function()
			local bar = showBlurredLoadingOverlay(uiParent, logoAssetUri)
			bar.SetPct(18, "Checking game & PlayerGui...")
			waitForGameAndPlayerGui(25)

			bar.SetPct(36, "Setting language & theme...")
			_ENV.Language = "English"
			_ENV.Lang = "English"
			_ENV.language = "English"
			if _G then
				_G.Language = "English"
				_G.Lang = "English"
			end

			bar.SetPct(62, "Downloading script package...")
			local okGet, source = safeHttpGetNoCache(Config.TargetHubUrl)
			if not okGet then
				_ENV.DuyAhHubLoaded = false
				bar.Close()
				warn("[" .. Config.BrandName .. "] Failed to fetch script:", source)
				return
			end

			bar.SetPct(84, "Compiling script...")
			local fn, syntaxErr = loadstring(source)
			if type(fn) ~= "function" then
				_ENV.DuyAhHubLoaded = false
				bar.Close()
				warn("[" .. Config.BrandName .. "] Syntax error:", syntaxErr)
				return
			end

			local preGuis = snapshotExecutorGuis()
			applyBrandAndMidnightTheme(logoAssetUri, preGuis)
			createDynamicIslandHud(uiParent, logoAssetUri)
			optimizeGraphicsPerformance()

			bar.SetPct(95, "Starting Hub...")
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
		if not Config.AutoLoadOnTeleport or _ENV.FirebaseKeyLoader_Queued or type(qtp) ~= "function" then
			return
		end
		if Config.LoaderUrl == "" then return end

		local presetK = getPresetKey()
		local presetPrefix = ""
		if presetK then
			presetPrefix = ([[
				getgenv().Key = %q
				getgenv().AutoLaunchWithKey = %s
			]]):format(presetK, tostring(shouldAutoLaunch()))
		end

		_ENV.FirebaseKeyLoader_Queued = true
		pcall(qtp, ([[
			repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")
			task.wait(1)
			%s
			loadstring(game:HttpGet("%s", true))()
		]]):format(presetPrefix, Config.LoaderUrl))
	end

	local function destroyKeyGui()
		setScreenBlur(false)
		for _, c in ipairs(getExecutorContainers()) do
			local oldGui = c:FindFirstChild("FirebaseKeySystemGui")
			if oldGui then oldGui:Destroy() end
		end
		local lp = Players.LocalPlayer
		local pg = lp and lp:FindFirstChildOfClass("PlayerGui")
		if pg then
			local oldPg = pg:FindFirstChild("FirebaseKeySystemGui")
			if oldPg then oldPg:Destroy() end
		end
	end

	activateVerifiedSession = function(uiParent, cleanedKey, logoAssetUri, screenGui)
		saveKeyToDevice(cleanedKey)
		registerDeviceToFirebase(cleanedKey)
		setupAutoLoadOnTeleport()
		startBackgroundKeySync(uiParent, cleanedKey, logoAssetUri)
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
		openDuyAhHub(uiParent, logoAssetUri)
	end

	createKeyUI = function(uiParent, initialStatus, prefillKey, logoAssetUri, isErrorState)
		destroyKeyGui()
		setScreenBlur(true, 14)

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "FirebaseKeySystemGui"
		screenGui.ResetOnSpawn = false
		screenGui.IgnoreGuiInset = true
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 999999
		screenGui.Parent = uiParent

		local dimBg = Instance.new("Frame")
		dimBg.Size = UDim2.new(1, 0, 1, 0)
		dimBg.BackgroundColor3 = Color3.fromRGB(6, 10, 18)
		dimBg.BackgroundTransparency = 0.45
		dimBg.BorderSizePixel = 0
		dimBg.Parent = screenGui

		local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local cardW = isMobile and 340 or 405
		local cardH = isMobile and 272 or 285

		local mainFrame = Instance.new("Frame")
		mainFrame.Name = "MainCard"
		mainFrame.Size = UDim2.new(0, cardW, 0, cardH)
		mainFrame.Position = UDim2.new(0.5, -math.floor(cardW / 2), 0.5, -math.floor(cardH / 2))
		mainFrame.BackgroundColor3 = Config.Theme.CardBg
		mainFrame.BackgroundTransparency = 0.03
		mainFrame.BorderSizePixel = 0
		mainFrame.Active = true
		mainFrame.Draggable = true
		mainFrame.Parent = screenGui

		Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 15)

		local cardStroke = Instance.new("UIStroke")
		cardStroke.Thickness = 1.7
		cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		cardStroke.Color = Config.Theme.PrimaryAccent
		cardStroke.Parent = mainFrame

		local cardGrad = Instance.new("UIGradient")
		cardGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.PrimaryAccent),
			ColorSequenceKeypoint.new(0.5, Config.Theme.SecondaryAccent),
			ColorSequenceKeypoint.new(1, Config.Theme.PrimaryAccent)
		})
		cardGrad.Parent = cardStroke

		local topAccent = Instance.new("Frame")
		topAccent.Size = UDim2.new(1, 0, 0, 3)
		topAccent.Position = UDim2.new(0, 0, 0, 0)
		topAccent.BackgroundColor3 = Config.Theme.PrimaryAccent
		topAccent.BorderSizePixel = 0
		topAccent.Parent = mainFrame

		local topGrad = Instance.new("UIGradient")
		topGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Config.Theme.PrimaryAccent),
			ColorSequenceKeypoint.new(1, Config.Theme.SecondaryAccent)
		})
		topGrad.Parent = topAccent

		local headerFrame = Instance.new("Frame")
		headerFrame.Size = UDim2.new(1, -28, 0, 56)
		headerFrame.Position = UDim2.new(0, 14, 0, 12)
		headerFrame.BackgroundTransparency = 1
		headerFrame.Parent = mainFrame

		local avatarRing = Instance.new("Frame")
		avatarRing.Size = UDim2.new(0, 48, 0, 48)
		avatarRing.Position = UDim2.new(0, 0, 0.5, -24)
		avatarRing.BackgroundColor3 = Config.Theme.PanelBg
		avatarRing.BorderSizePixel = 0
		avatarRing.Parent = headerFrame
		Instance.new("UICorner", avatarRing).CornerRadius = UDim.new(1, 0)

		local ringStroke = Instance.new("UIStroke")
		ringStroke.Thickness = 1.8
		ringStroke.Color = Config.Theme.PrimaryAccent
		ringStroke.Parent = avatarRing

		if logoAssetUri then
			local avatarImg = Instance.new("ImageLabel")
			avatarImg.Name = "PlayerAccountAvatar"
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
			fallbackLetter.TextColor3 = Config.Theme.PrimaryAccent
			applySafeFont(fallbackLetter, "BuilderSans", Enum.Font.SourceSansBold)
			fallbackLetter.TextSize = 22
			fallbackLetter.Parent = avatarRing
		end

		local lp = Players.LocalPlayer
		local displayUser = lp and (tostring(lp.DisplayName) .. " (@" .. tostring(lp.Name) .. ")") or "Player"

		local titleLabel = Instance.new("TextLabel")
		titleLabel.Size = UDim2.new(1, -96, 0, 22)
		titleLabel.Position = UDim2.new(0, 58, 0, 2)
		titleLabel.BackgroundTransparency = 1
		titleLabel.TextColor3 = Config.Theme.TextMain
		applySafeFont(titleLabel, "BuilderSans", Enum.Font.SourceSansBold)
		titleLabel.TextSize = 17
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Text = Config.BrandName
		titleLabel.Parent = headerFrame

		local accSubLabel = Instance.new("TextLabel")
		accSubLabel.Size = UDim2.new(1, -96, 0, 15)
		accSubLabel.Position = UDim2.new(0, 58, 0, 23)
		accSubLabel.BackgroundTransparency = 1
		accSubLabel.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(accSubLabel, "RobotoMedium", Enum.Font.SourceSansBold)
		accSubLabel.TextSize = 11
		accSubLabel.TextXAlignment = Enum.TextXAlignment.Left
		accSubLabel.TextTruncate = Enum.TextTruncate.AtEnd
		accSubLabel.Text = displayUser
		accSubLabel.Parent = headerFrame

		local subTitle = Instance.new("TextLabel")
		subTitle.Size = UDim2.new(1, -96, 0, 14)
		subTitle.Position = UDim2.new(0, 58, 0, 39)
		subTitle.BackgroundTransparency = 1
		subTitle.TextColor3 = Config.Theme.TextSub
		applySafeFont(subTitle, "RobotoMedium", Enum.Font.SourceSans)
		subTitle.TextSize = 10
		subTitle.TextXAlignment = Enum.TextXAlignment.Left
		subTitle.Text = Config.BrandSub
		subTitle.Parent = headerFrame

		local closeBtn = Instance.new("TextButton")
		closeBtn.Size = UDim2.new(0, 28, 0, 28)
		closeBtn.Position = UDim2.new(1, -28, 0.5, -14)
		closeBtn.BackgroundColor3 = Config.Theme.PanelBg
		closeBtn.TextColor3 = Config.Theme.TextMain
		applySafeFont(closeBtn, "BuilderSans", Enum.Font.SourceSansBold)
		closeBtn.TextSize = 13
		closeBtn.Text = "✕"
		closeBtn.Parent = headerFrame
		Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
		closeBtn.MouseButton1Click:Connect(function()
			setScreenBlur(false)
			screenGui:Destroy()
		end)

		local statusBanner = Instance.new("Frame")
		statusBanner.Size = UDim2.new(1, -28, 0, 32)
		statusBanner.Position = UDim2.new(0, 14, 0, 76)
		statusBanner.BackgroundColor3 = Config.Theme.PanelBg
		statusBanner.BorderSizePixel = 0
		statusBanner.Parent = mainFrame
		Instance.new("UICorner", statusBanner).CornerRadius = UDim.new(0, 8)

		local statusStroke = Instance.new("UIStroke")
		statusStroke.Thickness = 1
		statusStroke.Color = isErrorState and Color3.fromRGB(248, 113, 113) or Color3.fromRGB(51, 65, 85)
		statusStroke.Parent = statusBanner

		local statusLabel = Instance.new("TextLabel")
		statusLabel.Size = UDim2.new(1, -16, 1, 0)
		statusLabel.Position = UDim2.new(0, 8, 0, 0)
		statusLabel.BackgroundTransparency = 1
		statusLabel.TextColor3 = isErrorState and Color3.fromRGB(252, 165, 165) or Config.Theme.TextMain
		applySafeFont(statusLabel, "RobotoMedium", Enum.Font.SourceSans)
		statusLabel.TextSize = 12
		statusLabel.TextXAlignment = Enum.TextXAlignment.Left
		statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
		statusLabel.Text = initialStatus or "Complete tasks on website to get your key."
		statusLabel.Parent = statusBanner

		local function setStatus(text, stateType)
			statusLabel.Text = text
			if stateType == "error" then
				statusStroke.Color = Color3.fromRGB(248, 113, 113)
				statusLabel.TextColor3 = Color3.fromRGB(252, 165, 165)
			elseif stateType == "success" then
				statusStroke.Color = Config.Theme.BeliColor
				statusLabel.TextColor3 = Config.Theme.BeliColor
			else
				statusStroke.Color = Config.Theme.PrimaryAccent
				statusLabel.TextColor3 = Config.Theme.TextMain
			end
		end

		local inputWrap = Instance.new("Frame")
		inputWrap.Size = UDim2.new(1, -28, 0, 44)
		inputWrap.Position = UDim2.new(0, 14, 0, 118)
		inputWrap.BackgroundColor3 = Config.Theme.InputBg
		inputWrap.BorderSizePixel = 0
		inputWrap.Parent = mainFrame
		Instance.new("UICorner", inputWrap).CornerRadius = UDim.new(0, 10)

		local inputStroke = Instance.new("UIStroke")
		inputStroke.Thickness = 1.2
		inputStroke.Color = Color3.fromRGB(51, 65, 85)
		inputStroke.Parent = inputWrap

		local keyBox = Instance.new("TextBox")
		keyBox.Size = UDim2.new(1, -66, 1, 0)
		keyBox.Position = UDim2.new(0, 12, 0, 0)
		keyBox.BackgroundTransparency = 1
		keyBox.TextColor3 = Config.Theme.TextMain
		keyBox.PlaceholderColor3 = Config.Theme.TextSub
		keyBox.PlaceholderText = "BANANA-RONALDO-DUYAHVNX-XXXXXX"
		keyBox.Text = prefillKey or ""
		keyBox.ClearTextOnFocus = false
		applySafeFont(keyBox, "RobotoMedium", Enum.Font.SourceSansBold)
		keyBox.TextSize = 13
		keyBox.TextXAlignment = Enum.TextXAlignment.Left
		keyBox.Parent = inputWrap

		keyBox.Focused:Connect(function()
			inputStroke.Color = Config.Theme.PrimaryAccent
		end)
		keyBox.FocusLost:Connect(function()
			inputStroke.Color = Color3.fromRGB(51, 65, 85)
		end)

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
			setStatus("Cleared saved key. Paste a new key.", "info")
		end)

		local btnRow = Instance.new("Frame")
		btnRow.Size = UDim2.new(1, -28, 0, 44)
		btnRow.Position = UDim2.new(0, 14, 0, 174)
		btnRow.BackgroundTransparency = 1
		btnRow.Parent = mainFrame

		local getKeyBtn = Instance.new("TextButton")
		getKeyBtn.Size = UDim2.new(0.45, -5, 1, 0)
		getKeyBtn.Position = UDim2.new(0, 0, 0, 0)
		getKeyBtn.BackgroundColor3 = Config.Theme.PanelBg
		getKeyBtn.TextColor3 = Config.Theme.PrimaryAccent
		applySafeFont(getKeyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		getKeyBtn.TextSize = 13
		getKeyBtn.Text = "GET KEY"
		getKeyBtn.Parent = btnRow
		Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 10)

		local getKeyStroke = Instance.new("UIStroke")
		getKeyStroke.Thickness = 1.3
		getKeyStroke.Color = Config.Theme.PrimaryAccent
		getKeyStroke.Parent = getKeyBtn

		local verifyBtn = Instance.new("TextButton")
		verifyBtn.Size = UDim2.new(0.55, -5, 1, 0)
		verifyBtn.Position = UDim2.new(0.45, 5, 0, 0)
		verifyBtn.BackgroundColor3 = Config.Theme.BtnLaunchBg
		verifyBtn.TextColor3 = Config.Theme.BtnLaunchText
		applySafeFont(verifyBtn, "BuilderSans", Enum.Font.SourceSansBold)
		verifyBtn.TextSize = 13
		verifyBtn.Text = "LAUNCH SCRIPT"
		verifyBtn.Parent = btnRow
		Instance.new("UICorner", verifyBtn).CornerRadius = UDim.new(0, 10)

		local footerLabel = Instance.new("TextLabel")
		footerLabel.Size = UDim2.new(1, -28, 0, 20)
		footerLabel.Position = UDim2.new(0, 14, 1, -28)
		footerLabel.BackgroundTransparency = 1
		footerLabel.TextColor3 = Config.Theme.TextSub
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
		verifyBtn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			verifyBtn.Text = "SYNCING..."

			local cleaned = string.upper(trimKey(keyBox.Text))
			local isValid, msg = verifyKeyFromFirebase(cleaned, true)
			if not isValid then
				clearSavedKey()
				keyBox.Text = ""
				setStatus(msg, "error")
				verifyBtn.Text = "LAUNCH SCRIPT"
				busy = false
				return
			end

			setStatus("Verified! Launching " .. Config.BrandName .. "...", "success")
			task.wait(0.2)
			activateVerifiedSession(uiParent, cleaned, logoAssetUri, screenGui)
		end)

		if shouldAutoLaunch() and trimKey(prefillKey) ~= "" then
			task.spawn(function()
				busy = true
				verifyBtn.Text = "AUTO KEY..."
				setStatus("Checking preset key...", "info")
				local cleaned = string.upper(trimKey(prefillKey))
				local isValid, msg = verifyKeyFromFirebase(cleaned, true)
				if isValid then
					setStatus("Verified! Launching " .. Config.BrandName .. "...", "success")
					task.wait(0.2)
					activateVerifiedSession(uiParent, cleaned, logoAssetUri, screenGui)
				else
					setStatus(msg .. " — Enter key manually.", "error")
					verifyBtn.Text = "LAUNCH SCRIPT"
					busy = false
				end
			end)
		end
	end

	-- Main startup
	task.spawn(function()
		waitForGameAndPlayerGui(25)
		local uiParent = getPrimaryUiParent()
		if not uiParent then
			warn("[" .. Config.BrandName .. "] Could not find UI container.")
			return
		end

		local playerAvatarUri = resolvePlayerAvatarAsset()
		local presetKey = getPresetKey()
		local savedKey = loadKeyFromDevice()
		local initialKey = presetKey or savedKey or ""

		if presetKey then
			createKeyUI(uiParent, "Preset key detected. Verifying...", initialKey, playerAvatarUri, false)
		elseif savedKey then
			createKeyUI(uiParent, "Saved key ready. Click Launch Script to verify!", initialKey, playerAvatarUri, false)
		else
			createKeyUI(uiParent, "Click GET KEY, finish tasks, and paste key.", "", playerAvatarUri, false)
		end
	end)
end)

if not okBoot then
	warn("[DuyAh VNX] Startup error:", bootErr)
end
