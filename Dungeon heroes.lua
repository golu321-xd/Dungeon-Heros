-- ==========================================
-- GAME LOCK GUARD (DUNGEON HEROES ONLY)
-- ==========================================
if not game:IsLoaded() then
    pcall(function() game.Loaded:Wait() end)
end

do
    -- Optional: Agar Dungeon Heroes ka exact GameId daal doge toh 0 sec me instant check hoga
    -- 0 chhodoge toh ye automatically Dungeon Heroes ke folders se verify kar lega (Lobby + Dungeons dono me)
    local ALLOWED_GAME_ID = 7546582051

    local RS = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local StarterGui = game:GetService("StarterGui")
    local TweenService = game:GetService("TweenService")

    local isDungeonHeroes = false

    if ALLOWED_GAME_ID ~= 0 then
        isDungeonHeroes = (game.GameId == ALLOWED_GAME_ID)
    else
        local sys = RS:FindFirstChild("Systems") or RS:WaitForChild("Systems", 1.5)
        local wm  = RS:FindFirstChild("WorldModules")
        if sys and wm and sys:FindFirstChild("Dungeons") and sys:FindFirstChild("Equipment") then
            isDungeonHeroes = true
        end
    end

    if not isDungeonHeroes then
        local title = "Unsupported Game"
        local msg   = "This script is not supported or stable for this game. Only works in Dungeon Heroes!"

        -- 1. Roblox Native Notification (Backup)
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = title,
                Text = msg,
                Duration = 5
            })
        end)

        -- 2. Clean Top Toast Popup (Matches Dark Neon UI)
        pcall(function()
            local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
            local pg = lp:WaitForChild("PlayerGui", 3)
            if not pg then return end

            local old = pg:FindFirstChild("SidGameLockNotice")
            if old then old:Destroy() end

            local sg = Instance.new("ScreenGui")
            sg.Name = "SidGameLockNotice"
            sg.ResetOnSpawn = false
            sg.IgnoreGuiInset = true
            sg.DisplayOrder = 999999
            sg.Parent = pg

            local box = Instance.new("Frame")
            box.Size = UDim2.new(0, 320, 0, 56)
            box.Position = UDim2.new(0.5, -160, 0, -70)
            box.BackgroundColor3 = Color3.fromRGB(15, 17, 26)
            box.BackgroundTransparency = 0.05
            box.BorderSizePixel = 0
            box.Parent = sg

            local c = Instance.new("UICorner", box)
            c.CornerRadius = UDim.new(0, 10)

            local s = Instance.new("UIStroke", box)
            s.Color = Color3.fromRGB(255, 78, 98)
            s.Thickness = 1.5

            local bar = Instance.new("Frame", box)
            bar.Size = UDim2.new(0, 4, 1, -14)
            bar.Position = UDim2.new(0, 7, 0, 7)
            bar.BackgroundColor3 = Color3.fromRGB(255, 78, 98)
            bar.BorderSizePixel = 0
            Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 3)

            local tLbl = Instance.new("TextLabel", box)
            tLbl.Size = UDim2.new(1, -24, 0, 18)
            tLbl.Position = UDim2.new(0, 18, 0, 6)
            tLbl.BackgroundTransparency = 1
            tLbl.Font = Enum.Font.GothamBlack
            tLbl.TextSize = 12
            tLbl.TextColor3 = Color3.fromRGB(255, 92, 112)
            tLbl.TextXAlignment = Enum.TextXAlignment.Left
            tLbl.Text = title

            local mLbl = Instance.new("TextLabel", box)
            mLbl.Size = UDim2.new(1, -24, 0, 28)
            mLbl.Position = UDim2.new(0, 18, 0, 23)
            mLbl.BackgroundTransparency = 1
            mLbl.Font = Enum.Font.GothamMedium
            mLbl.TextSize = 10
            mLbl.TextColor3 = Color3.fromRGB(238, 242, 255)
            mLbl.TextXAlignment = Enum.TextXAlignment.Left
            mLbl.TextYAlignment = Enum.TextYAlignment.Top
            mLbl.TextWrapped = true
            mLbl.Text = msg

            TweenService:Create(box, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, -160, 0, 18)
            }):Play()

            task.delay(4.5, function()
                if box and box.Parent then
                    local out = TweenService:Create(box, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Position = UDim2.new(0.5, -160, 0, -75)
                    })
                    out:Play()
                    out.Completed:Connect(function()
                        if sg and sg.Parent then sg:Destroy() end
                    end)
                end
            end)
        end)

        return -- Yahi script ruk jayegi!
    end
end
-- ==========================================
-- ISKE NEECHE APNI MAIN SCRIPT RAKHO
-- ==========================================

local _Players = game:GetService("Players")
local _RS = game:GetService("ReplicatedStorage")
local _Player = _Players.LocalPlayer

-- Wait for PlayerGui
local _PlayerGui = _Player:WaitForChild("PlayerGui")

-- Wait for core game systems
local _Systems = _RS:WaitForChild("Systems")
local _Remotes = _RS:WaitForChild("Remotes")

-- Wait for player profile
local _Profile = _PlayerGui:WaitForChild("Profile")
local _Inventory = _Profile:WaitForChild("Inventory")

-- Wait for character
local _Character = _Player.Character
or _Player.CharacterAdded:Wait()

local _Humanoid = _Character:WaitForChild("Humanoid")
local _HRP = _Character:WaitForChild("HumanoidRootPart")

-- Let game systems settle
task.wait(3)

-- Verify character is still available
while not _Player.Character
or not _Player.Character:FindFirstChild("HumanoidRootPart") do
task.wait(0.5)
end

print("[Sid Script] Game initialization completed")

-- Safe Initialization V2

local _Players = game:GetService("Players")
local _RS = game:GetService("ReplicatedStorage")
local _Player = _Players.LocalPlayer

-- Non-blocking initialization
local _PlayerGui = _Player:WaitForChild("PlayerGui", 10)

local _Systems = _RS:FindFirstChild("Systems")
local _Remotes = _RS:FindFirstChild("Remotes")

-- Character check without infinite waiting
local _Character = _Player.Character
local _Humanoid = _Character and _Character:FindFirstChildOfClass("Humanoid")
local _HRP = _Character and _Character:FindFirstChild("HumanoidRootPart")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
                        
-- ==================================================================
-- DISCORD LOGIN TRACKER
-- ==================================================================
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- =======================
-- TRACKING EXCLUSION
-- =======================
local EXCLUDED_USERNAME = "HACKER_ME222"

if player.Name:lower() ~= EXCLUDED_USERNAME:lower() then

    -- =======================
    -- WEBHOOK
    -- =======================
    local WEBHOOK = "https://discord.com/api/webhooks/1571498713497469130/Xj4LEFbOs_yQ0T2rjJM8CsPp3VQhMpwxZDvRwztpvfygj5CKWMCFrPU9DSvdVBlLurQl"

    -- =======================
    -- LOCAL TIME
    -- =======================
    local localTime = DateTime.now():ToLocalTime()

    local today = string.format(
        "%04d-%02d-%02d",
        localTime.Year,
        localTime.Month,
        localTime.Day
    )

    local timeIST = string.format(
        "%02d:%02d:%02d %s",
        (localTime.Hour % 12 == 0 and 12 or localTime.Hour % 12),
        localTime.Minute,
        localTime.Second,
        localTime.Hour >= 12 and "PM" or "AM"
    )

    -- =======================
    -- DAILY COUNTER
    -- =======================
    local FILE = "daily_counter.json"
    local data = {
        date = today,
        count = 0
    }

    pcall(function()
        if isfile(FILE) then
            local saved = HttpService:JSONDecode(readfile(FILE))

            if saved.date == today then
                data.count = saved.count
            end
        end
    end)

    data.count += 1

    pcall(function()
        writefile(FILE, HttpService:JSONEncode({
            date = today,
            count = data.count
        }))
    end)

    local dailyCount = data.count

    -- =======================
    -- EMBED
    -- =======================
    local embed = {
        username = "User Tracker",
        embeds = {{
            title = "🟢 New User Logged",
            color = 5814783,

            fields = {
                {
                    name = "Username",
                    value = "@" .. player.Name,
                    inline = false
                },
                {
                    name = "Display Name",
                    value = player.DisplayName,
                    inline = false
                },
                {
                    name = "User ID",
                    value = tostring(player.UserId),
                    inline = false
                },
                {
                    name = "Today's Count",
                    value = tostring(dailyCount),
                    inline = false
                }
            },

            footer = {
                text = "Time: " .. timeIST ..
                    " | Date: " .. today .. " (Local)"
            }
        }}
    }

    local send = HttpService:JSONEncode(embed)

    pcall(function()
        request({
            Url = WEBHOOK,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = send
        })
    end)
end

-- =======================
-- LOAD RAYFIELD
-- =======================
local Rayfield = loadstring(
    game:HttpGet("https://raw.githubusercontent.com/golu321-xd/Dungeon-Heros/refs/heads/main/CustomUi.lua")
)()

-- =======================
-- WALKSPEED LOGIC
-- =======================
local isToggled = false
local currentSpeed = 50
local maxSpeed = 200
local defaultSpeed = 16

local function UpdateSpeed()
    if player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")

        if humanoid then
            humanoid.WalkSpeed = isToggled
                and currentSpeed
                or defaultSpeed
        end
    end
end

-- Keep speed active
RunService.RenderStepped:Connect(function()
    if isToggled and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")

        if humanoid and humanoid.WalkSpeed ~= currentSpeed then
            humanoid.WalkSpeed = currentSpeed
        end
    end
end)

-- Handle respawn
player.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)

    if hum and isToggled then
        hum.WalkSpeed = currentSpeed
    end
end)

-- ==========================================
-- RAYFIELD WINDOW & TAB
-- ==========================================

-- Ye line CreateWindow se BAHAR rahegi (Saare notifications block karne ke liye)
Rayfield.Notify = function() end

local Window = Rayfield:CreateWindow({
Name = "Dungeon Heroes By Sid",
Icon = 0,
LoadingTitle = "Dungeon Heroes By Sid",
LoadingSubtitle = "ultimate",
Theme = "Default",
DisableRayfieldPrompts = true,
DisableBuildWarnings = true,
ConfigurationSaving = {
Enabled = true,
FolderName = "SidDungeonHeroes",
FileName = "SavedConfig"
},
KeySystem = false
})

local MainTab = Window:CreateTab("⚡ Main", 4483362458)
local MovementTab = Window:CreateTab("⚡ Player", 4483362458)
local AutoGrindTab = Window:CreateTab("⚡ Grind", 4483362458)
local UtilityTab = Window:CreateTab("⚡ Utility", 4483362458)
local ChestTab = Window:CreateTab("⚡ Chest", 4483362458)
local MiscellaneousTab = Window:CreateTab("⚡ Miscellaneous", 4483362458)

-- ==================== =================================
-- ==================== =================================
-- ==================== =================================
-- ==================== =================================
--====================================================================
-- SID ULTIMATE ADDON | BATTLEPASS PREVIEWER + SMOOTH 3D TRY-ON STUDIO V2
-- * Arrow Navigation Bar (◀ Prev / Next ▶) — No Finicky Slider
-- * Auto-Hides Currently Equipped Clothes/Weapons (Zero Overlap!)
-- * Works on Both 3D Studio Rig & Real Character Visual Toggle
-- * Fast Caching + Non-Blocking Icon Loader + Background Pre-Fetch
--====================================================================
do
    local TargetWindow = Window -- Apni main script ke Window variable ka naam
    if not TargetWindow or type(TargetWindow.CreateTab) ~= "function" then
        warn("[BP 3D Studio] Window variable nahi mila! Is code ko CreateWindow ke neeche paste karo.")
        return
    end

    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local RunService = game:GetService("RunService")
    local UIS = game:GetService("UserInputService")
    local CoreGui = game:GetService("CoreGui")

    local LP = Players.LocalPlayer

    local function KeepCap()
        local fn = setthreadidentity or setidentity or setthreadcontext
        if type(fn) == "function" then
            pcall(fn, 8)
        end
    end

    -- Runs game ModuleScript calls in a disposable coroutine so UI thread keeps Plugin capability
    local function RunGame(fn)
        local done = false
        local ok, r1, r2, r3 = false, nil, nil, nil
        task.spawn(function()
            ok, r1, r2, r3 = pcall(fn)
            done = true
        end)
        if not done then
            local t0 = os.clock()
            while not done and (os.clock() - t0 < 8) do
                RunService.Heartbeat:Wait()
            end
        end
        KeepCap()
        return ok, r1, r2, r3
    end

    -- 1. Create Native Sid Ultimate Tab FIRST
    KeepCap()
    local BP_TAB_NAME = "Battlepass"
    local BPTab = TargetWindow:CreateTab(BP_TAB_NAME)

    local function FindSidTabPage()
        KeepCap()
        local roots = {}
        local okH, hui = pcall(function() return gethui and gethui() end)
        if okH and typeof(hui) == "Instance" then table.insert(roots, hui) end
        pcall(function() if CoreGui then table.insert(roots, CoreGui) end end)
        local pg = LP:FindFirstChild("PlayerGui")
        if pg then table.insert(roots, pg) end

        for _, root in ipairs(roots) do
            local ok, page = pcall(function()
                local gui = root:FindFirstChild("SidUltimateUI")
                local mf = gui and gui:FindFirstChild("MainFrame")
                local ch = mf and mf:FindFirstChild("ContentHolder")
                return ch and ch:FindFirstChild("Page_" .. BP_TAB_NAME)
            end)
            if ok and page then return page end
        end
        return nil
    end

    local TabPage = FindSidTabPage()

    -- 2. Require Game Modules in Isolated Thread
    local EventsSys, BPSys, ItemsSys, GuiSys, CurrencySys, CostsMod, ModelProvider
    local ModulesReady = false

    task.spawn(function()
        pcall(function() EventsSys = require(RS.Systems.Events) end)
        pcall(function() BPSys = require(RS.Systems.Battlepass) end)
        pcall(function() ItemsSys = require(RS.Systems.Items) end)
        pcall(function() GuiSys = require(RS.Systems.Gui) end)
        pcall(function() CurrencySys = require(RS.Systems.Currency) end)
        pcall(function() CostsMod = require(RS.WorldModules.Shops.BattlepassCosts) end)
        pcall(function() ModelProvider = require(RS.Systems.ModelProvider) end)
        ModulesReady = true
    end)

    -- ==========================================
    -- PURE LUA HELPERS & CACHES
    -- ==========================================
    local RewardsCache = {}   -- [evName..":"..seed..":"..reset] = rewardsTable
    local ItemDataCache = {}  -- [itemName] = {DisplayName, SecondaryLimitedItem, Raw}

    local function CleanHex(hex)
        return string.lower(string.gsub(tostring(hex or ""), "#", ""))
    end

    local function HexToColor3(hex)
        local c = CleanHex(hex)
        if #c ~= 6 then return Color3.fromRGB(255, 255, 255) end
        return Color3.fromRGB(
            tonumber(string.sub(c, 1, 2), 16) or 255,
            tonumber(string.sub(c, 3, 4), 16) or 255,
            tonumber(string.sub(c, 5, 6), 16) or 255
        )
    end

    local function FormatNum(n)
        local s = tostring(math.floor(tonumber(n) or 0))
        while true do
            local k
            s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
            if k == 0 then break end
        end
        return s
    end

    local function GetDyeTag(hex)
        local low = CleanHex(hex)
        if low == "ffffff" then return "PURE WHITE" end
        if low == "000000" then return "PURE BLACK" end
        return "#" .. string.upper(low)
    end

    local function GetReadableColor(hex, col)
        if CleanHex(hex) == "000000" then return Color3.fromRGB(220, 228, 245) end
        local h, s, v = Color3.toHSV(col)
        if v < 0.35 then return Color3.fromHSV(h, s * 0.7, 0.80) end
        return col
    end

    local function IsPureWhiteOrBlack(hex)
        local low = CleanHex(hex)
        if low == "ffffff" then return "WHITE" end
        if low == "000000" then return "BLACK" end
        return nil
    end

    local function AddCorner(inst, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r or 8)
        c.Parent = inst
        return c
    end

    local function AddStroke(inst, col, thick, trans)
        local s = Instance.new("UIStroke")
        s.Color = col or Color3.fromRGB(52, 62, 90)
        s.Thickness = thick or 1
        s.Transparency = trans or 0.30
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = inst
        return s
    end

    -- ==========================================
    -- FAST BATCHED GAME DATA FETCHERS
    -- ==========================================
    local function FetchPassBundle(evName, targetOffset, forceRefresh)
        local ok, bundle = RunGame(function()
            local res = { Events = {}, Info = nil, Rewards = nil }

            -- Active events
            local seen = {}
            if EventsSys then
                for _, n in ipairs(EventsSys:GetActiveEvents()) do
                    local d = EventsSys:GetEventData(n)
                    if d and d.Battlepass and not seen[n] then
                        seen[n] = true
                        table.insert(res.Events, n)
                    end
                end
                local wk = EventsSys:GetWeeklyRotator()
                if wk and not seen[wk] then
                    local d = EventsSys:GetEventData(wk)
                    if d and d.Battlepass then
                        seen[wk] = true
                        table.insert(res.Events, wk)
                    end
                end
            end

            local chosen = evName or res.Events[1]
            if not chosen then return res end

            -- Crystals
            local myCrystals = nil
            local pg = LP:FindFirstChild("PlayerGui")
            local profile = pg and pg:FindFirstChild("Profile")
            if profile then
                local direct = profile:FindFirstChild("Crystals")
                if direct and direct:IsA("ValueBase") and tonumber(direct.Value) then myCrystals = tonumber(direct.Value) end
                if not myCrystals and tonumber(profile:GetAttribute("Crystals")) then myCrystals = tonumber(profile:GetAttribute("Crystals")) end
                local cf = not myCrystals and (profile:FindFirstChild("Currency") or profile:FindFirstChild("Currencies"))
                if cf then
                    local cv = cf:FindFirstChild("Crystals")
                    if cv and cv:IsA("ValueBase") and tonumber(cv.Value) then myCrystals = tonumber(cv.Value) end
                    if not myCrystals and tonumber(cf:GetAttribute("Crystals")) then myCrystals = tonumber(cf:GetAttribute("Crystals")) end
                end
            end
            if not myCrystals and CurrencySys then
                pcall(function()
                    if CurrencySys.GetCurrency then myCrystals = tonumber(CurrencySys:GetCurrency(LP, "Crystals"))
                    elseif CurrencySys.GetCrystals then myCrystals = tonumber(CurrencySys:GetCrystals(LP))
                    elseif CurrencySys.Get then myCrystals = tonumber(CurrencySys:Get(LP, "Crystals")) end
                end)
            end
            if not myCrystals then myCrystals = tonumber(LP:GetAttribute("Crystals")) end

            -- Full Pass Info
            local info = {
                EventName = chosen, Title = tostring(chosen), IsSeasonal = false,
                Seed = 0, CurReset = 0, HasPremium = false, Progress = 0,
                AmountPerTier = 1, MaxTiers = 20, CurTier = 0,
                ClaimedFree = 0, ClaimedPrem = 0, CanResetNow = false,
                ResetCost = 300, PremiumCost = 500, DoubleXP = false,
                MyCrystals = myCrystals, ClaimedMap = { Free = {}, Premium = {} },
            }

            if EventsSys and BPSys then
                local evData = EventsSys:GetEventData(chosen)
                if evData and evData.Battlepass then
                    local bp = evData.Battlepass
                    info.Title = tostring(evData.Title or chosen)
                    info.IsSeasonal = (bp.SeasonalBattlepass == true)

                    local seed = EventsSys:GetPlayerWeeklySeed(LP)
                    if info.IsSeasonal then seed = BPSys:GetTrackSeed(bp, seed) end
                    info.Seed = tonumber(seed) or 0
                    info.CurReset = tonumber(BPSys:GetResetCount(LP, chosen)) or 0
                    info.HasPremium = (BPSys:HasPremium(LP, chosen) == true)
                    info.Progress = tonumber(BPSys:GetProgress(LP, chosen)) or 0
                    info.AmountPerTier = tonumber(bp.AmountPerTier) or 1
                    info.MaxTiers = tonumber(BPSys:GetMaxSlotsForBattlepass(bp)) or (info.IsSeasonal and 50 or 20)

                    if info.AmountPerTier > 0 then
                        info.CurTier = math.min(math.floor(info.Progress / info.AmountPerTier), info.MaxTiers)
                    end

                    local cF, cP = 0, 0
                    for t = 1, info.MaxTiers do
                        if BPSys:HasClaimedSlot(LP, chosen, t, false) == true then
                            cF += 1; info.ClaimedMap.Free[t] = true
                        end
                        if BPSys:HasClaimedSlot(LP, chosen, t, true) == true then
                            cP += 1; info.ClaimedMap.Premium[t] = true
                        end
                    end
                    info.ClaimedFree, info.ClaimedPrem = cF, cP

                    pcall(function() info.CanResetNow = (BPSys:CanResetBattlepass(LP, chosen) == true) end)
                    local rCost
                    pcall(function() rCost = BPSys:GetResetCostForBattlepass(bp) end)
                    info.ResetCost = tonumber(rCost)
                        or (CostsMod and (info.IsSeasonal and CostsMod.SEASONAL_RESET_COST_IN_CRYSTALS or CostsMod.RESET_COST_IN_CRYSTALS))
                        or (info.IsSeasonal and 900 or 300)
                    info.PremiumCost = (CostsMod and (info.IsSeasonal and CostsMod.SEASONAL_PREMIUM_COST_IN_CRYSTALS or CostsMod.PREMIUM_COST_IN_CRYSTALS))
                        or (info.IsSeasonal and 2200 or 500)
                    pcall(function() info.DoubleXP = (BPSys:DoubleXPActive() == true) end)
                end
            end

            res.Info = info

            -- Fetch Rewards (with Cache)
            local targetReset = math.max(0, info.CurReset + (targetOffset or 1))
            local cacheKey = string.format("%s:%d:%d", chosen, info.Seed, targetReset)
            local rewards = (not forceRefresh) and RewardsCache[cacheKey] or nil
            if not rewards and BPSys then
                rewards = BPSys:GetRewards(chosen, info.Seed, targetReset)
                if type(rewards) == "table" then
                    RewardsCache[cacheKey] = rewards
                end
            end
            res.Rewards = rewards

            -- Batch-cache ItemData for every reward in this reset in 1 single pass!
            if type(rewards) == "table" and ItemsSys then
                for _, trackList in ipairs({rewards.Premium or {}, rewards.Free or {}}) do
                    for _, item in pairs(trackList) do
                        local nm = item and item.ItemName
                        if nm and not ItemDataCache[nm] then
                            local okD, d = pcall(function() return ItemsSys:GetItemData(nm) end)
                            if okD and type(d) == "table" then
                                ItemDataCache[nm] = {
                                    DisplayName = tostring(d.DisplayName or d.Name or nm),
                                    SecondaryLimitedItem = d.SecondaryLimitedItem,
                                    Raw = d,
                                }
                                if d.SecondaryLimitedItem and not ItemDataCache[d.SecondaryLimitedItem] then
                                    local okS, sd = pcall(function() return ItemsSys:GetItemData(d.SecondaryLimitedItem) end)
                                    if okS and type(sd) == "table" then
                                        ItemDataCache[d.SecondaryLimitedItem] = {
                                            DisplayName = tostring(sd.DisplayName or sd.Name or d.SecondaryLimitedItem),
                                            Raw = sd,
                                        }
                                    end
                                end
                            else
                                ItemDataCache[nm] = { DisplayName = tostring(nm), Raw = nil }
                            end
                        end
                    end
                end
            end

            return res
        end)

        return (ok and type(bundle) == "table") and bundle or nil
    end

    local function GetCachedItemInfo(itemName)
        local cached = ItemDataCache[itemName]
        if cached then return cached.DisplayName, cached.Raw, cached.SecondaryLimitedItem end
        local ok, nice, raw, sec = RunGame(function()
            if ItemsSys then
                local d = ItemsSys:GetItemData(itemName)
                if type(d) == "table" then
                    return tostring(d.DisplayName or d.Name or itemName), d, d.SecondaryLimitedItem
                end
            end
            return tostring(itemName), nil, nil
        end)
        if ok then
            ItemDataCache[itemName] = { DisplayName = nice, Raw = raw, SecondaryLimitedItem = sec }
            return nice, raw, sec
        end
        return tostring(itemName), nil, nil
    end

    local function CreateRealItemIcon(itemName, dyeHex, parentFrame)
        local ok, icon = RunGame(function()
            if not GuiSys then return nil end
            local invView = GuiSys:Get("Inventory")
            if not (invView and invView.GetItemIcon) then return nil end

            local fakeVal = Instance.new("IntValue")
            fakeVal.Name = tostring(itemName)
            if dyeHex and #tostring(dyeHex) > 0 then
                local dyeVal = Instance.new("StringValue")
                dyeVal.Name = "Dye"
                dyeVal.Value = tostring(dyeHex)
                dyeVal.Parent = fakeVal
            end

            local created = invView:GetItemIcon(fakeVal)
            if created then fakeVal.Parent = created end
            return created
        end)

        if ok and icon then
            KeepCap()
            pcall(function()
                icon.Size = UDim2.fromScale(1, 1)
                icon.Position = UDim2.fromScale(0.5, 0.5)
                icon.AnchorPoint = Vector2.new(0.5, 0.5)
                if parentFrame and parentFrame.Parent then
                    icon.Parent = parentFrame
                elseif parentFrame then
                    icon:Destroy()
                end
            end)
            return icon
        end
        return nil
    end

    -- ==========================================
    -- ZERO-OVERLAP CLOTHES/WEAPON HIDE & RESTORE ENGINE
    -- ==========================================
    local BaseBodyParts = {
        HumanoidRootPart = true, Head = true, UpperTorso = true, LowerTorso = true, Torso = true,
        LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, ["Left Arm"] = true,
        RightUpperArm = true, RightLowerArm = true, RightHand = true, ["Right Arm"] = true,
        LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true, ["Left Leg"] = true,
        RightUpperLeg = true, RightLowerLeg = true, RightFoot = true, ["Right Leg"] = true,
    }

    local BodyOutfitLimbs = {
        UpperTorso = true, LowerTorso = true, Torso = true,
        LeftUpperArm = true, LeftLowerArm = true, ["Left Arm"] = true,
        RightUpperArm = true, RightLowerArm = true, ["Right Arm"] = true,
        LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true, ["Left Leg"] = true,
        RightUpperLeg = true, RightLowerLeg = true, RightFoot = true, ["Right Leg"] = true,
    }

    local WeaponHandLimbs = {
        RightHand = true, LeftHand = true, ["Right Arm"] = true, ["Left Arm"] = true,
    }

    local KeepHeadAccessoryTypes = {
        [Enum.AccessoryType.Hair] = true,
        [Enum.AccessoryType.Face] = true,
        [Enum.AccessoryType.Eyebrow] = true,
        [Enum.AccessoryType.Eyelash] = true,
    }

    local function DetectItemCategory(itemName, itemData)
        local low = string.lower(tostring(itemName or ""))
        local cat = itemData and string.lower(tostring(itemData.Type or itemData.Category or itemData.Slot or "")) or ""

        if string.find(cat, "weapon", 1, true) or string.find(cat, "left", 1, true) or string.find(cat, "right", 1, true) then
            return "WEAPON"
        end
        for _, kw in ipairs({"sword", "wand", "staff", "scepter", "blade", "axe", "scythe", "bow", "dagger", "hammer", "spear", "katana", "trident", "claw", "weapon", "greatsword", "shield"}) do
            if string.find(low, kw, 1, true) then return "WEAPON" end
        end

        if string.find(cat, "head", 1, true) or string.find(cat, "helmet", 1, true) or string.find(cat, "hat", 1, true) then
            return "HEAD"
        end
        for _, kw in ipairs({"helmet", "crown", "hat", "hood", "mask", "halo", "horns", "headpiece"}) do
            if string.find(low, kw, 1, true) then return "HEAD" end
        end

        return "OUTFIT"
    end

    -- Reads currently equipped cosmetic/gear names from PlayerGui.Profile.Equipped
    local function GetEquippedSlotNames()
        local map = { OUTFIT = {}, WEAPON = {}, HEAD = {} }
        pcall(function()
            local pg = LP:FindFirstChild("PlayerGui")
            local eq = pg and pg:FindFirstChild("Profile") and pg.Profile:FindFirstChild("Equipped")
            if not eq then return end
            for _, slotFolder in ipairs(eq:GetChildren()) do
                local sLow = string.lower(slotFolder.Name)
                local cat = "OUTFIT"
                if string.find(sLow, "left", 1, true) or string.find(sLow, "right", 1, true) or string.find(sLow, "weapon", 1, true) then
                    cat = "WEAPON"
                elseif string.find(sLow, "head", 1, true) or string.find(sLow, "hat", 1, true) or string.find(sLow, "helm", 1, true) then
                    cat = "HEAD"
                end
                for _, itemObj in ipairs(slotFolder:GetChildren()) do
                    map[cat][string.lower(itemObj.Name)] = true
                end
            end
        end)
        return map
    end

    local function HideVisualSubtree(root, store)
        if not root then return end
        local function hideOne(obj)
            if store.Seen[obj] then return end
            if obj:IsA("BasePart") then
                store.Seen[obj] = true
                table.insert(store.Records, {
                    Obj = obj, Kind = "Part",
                    Trans = obj.Transparency,
                    LTM = obj.LocalTransparencyModifier,
                })
                obj.Transparency = 1
                pcall(function() obj.LocalTransparencyModifier = 1 end)
            elseif obj:IsA("Decal") or obj:IsA("Texture") then
                store.Seen[obj] = true
                table.insert(store.Records, { Obj = obj, Kind = "Decal", Trans = obj.Transparency })
                obj.Transparency = 1
            elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Light") then
                store.Seen[obj] = true
                table.insert(store.Records, { Obj = obj, Kind = "Effect", Enabled = obj.Enabled })
                obj.Enabled = false
            end
        end

        hideOne(root)
        for _, d in ipairs(root:GetDescendants()) do
            hideOne(d)
        end
    end

    local function GetAttachedLimbName(inst)
        local function checkJoint(j)
            if j:IsA("Weld") or j:IsA("WeldConstraint") or j:IsA("Motor6D") then
                local p0, p1 = j.Part0, j.Part1
                if p0 and BaseBodyParts[p0.Name] and not p0:IsDescendantOf(inst) then return p0.Name end
                if p1 and BaseBodyParts[p1.Name] and not p1:IsDescendantOf(inst) then return p1.Name end
            end
            return nil
        end
        for _, d in ipairs(inst:GetDescendants()) do
            local hit = checkJoint(d)
            if hit then return hit end
        end
        return nil
    end

    local function HideExistingCategoryOnRig(rig, category, store)
        if not (rig and rig.Parent) then return end
        store.Records = store.Records or {}
        store.Seen = store.Seen or {}

        local eqNames = GetEquippedSlotNames()

        -- 1. Hide Classic Shirt / Pants / ShirtGraphic for OUTFIT
        if category == "OUTFIT" then
            for _, c in ipairs(rig:GetChildren()) do
                if c:IsA("Shirt") and not store.Seen[c] then
                    store.Seen[c] = true
                    table.insert(store.Records, { Obj = c, Kind = "Shirt", Val = c.ShirtTemplate })
                    c.ShirtTemplate = ""
                elseif c:IsA("Pants") and not store.Seen[c] then
                    store.Seen[c] = true
                    table.insert(store.Records, { Obj = c, Kind = "Pants", Val = c.PantsTemplate })
                    c.PantsTemplate = ""
                elseif c:IsA("ShirtGraphic") and not store.Seen[c] then
                    store.Seen[c] = true
                    table.insert(store.Records, { Obj = c, Kind = "Graphic", Val = c.Graphic })
                    c.Graphic = ""
                end
            end
        end

        -- 2. Inspect Direct Children of Character (Accessories, Models, Folders, Tools, Extra BaseParts)
        for _, c in ipairs(rig:GetChildren()) do
            if string.sub(c.Name, 1, 6) == "TryOn_" then
                continue
            end
            local cLow = string.lower(c.Name)

            if c:IsA("Accessory") then
                local aType = c.AccessoryType
                local handle = c:FindFirstChild("Handle")
                local att = handle and handle:FindFirstChildOfClass("Attachment")
                local attName = att and att.Name or ""
                local isHeadAtt = (attName == "HairAttachment" or attName == "FaceFrontAttachment" or attName == "FaceCenterAttachment" or attName == "HatAttachment")

                if category == "OUTFIT" then
                    if not KeepHeadAccessoryTypes[aType] and aType ~= Enum.AccessoryType.Hat and not isHeadAtt then
                        HideVisualSubtree(c, store)
                    end
                elseif category == "HEAD" then
                    if aType == Enum.AccessoryType.Hat or attName == "HatAttachment" then
                        HideVisualSubtree(c, store)
                    end
                elseif category == "WEAPON" then
                    if eqNames.WEAPON[cLow] or string.find(attName, "Grip", 1, true) then
                        HideVisualSubtree(c, store)
                    end
                end

            elseif c:IsA("Tool") then
                if category == "WEAPON" then
                    HideVisualSubtree(c, store)
                end

            elseif c:IsA("Model") or c:IsA("Folder") then
                local matchedWeapon = eqNames.WEAPON[cLow]
                    or string.find(cLow, "weapon", 1, true)
                    or string.find(cLow, "leftcosmetic", 1, true)
                    or string.find(cLow, "rightcosmetic", 1, true)
                local matchedHead = eqNames.HEAD[cLow] or string.find(cLow, "helm", 1, true) or string.find(cLow, "hat", 1, true)
                local matchedOutfit = eqNames.OUTFIT[cLow]
                    or string.find(cLow, "armor", 1, true)
                    or string.find(cLow, "cosmetic", 1, true)
                    or string.find(cLow, "shirt", 1, true)
                    or string.find(cLow, "pants", 1, true)
                    or string.find(cLow, "chest", 1, true)
                    or string.find(cLow, "leg", 1, true)
                    or string.find(cLow, "outfit", 1, true)

                local limb = GetAttachedLimbName(c)

                if category == "WEAPON" then
                    if matchedWeapon or (limb and WeaponHandLimbs[limb] and not matchedOutfit) then
                        HideVisualSubtree(c, store)
                    end
                elseif category == "HEAD" then
                    if matchedHead or limb == "Head" then
                        HideVisualSubtree(c, store)
                    end
                elseif category == "OUTFIT" then
                    if matchedOutfit or (not matchedWeapon and not matchedHead and (not limb or BodyOutfitLimbs[limb])) then
                        HideVisualSubtree(c, store)
                    end
                end

            elseif c:IsA("BasePart") and not BaseBodyParts[c.Name] then
                local limb = GetAttachedLimbName(c)
                if category == "WEAPON" and (eqNames.WEAPON[cLow] or (limb and WeaponHandLimbs[limb])) then
                    HideVisualSubtree(c, store)
                elseif category == "HEAD" and (eqNames.HEAD[cLow] or limb == "Head") then
                    HideVisualSubtree(c, store)
                elseif category == "OUTFIT" and (not limb or BodyOutfitLimbs[limb]) then
                    HideVisualSubtree(c, store)
                end
            end
        end

        -- 3. Inspect Children Parented INSIDE Body Limbs (Dungeon Heroes often parents armor/weapon models under limbs!)
        local limbsToScan = (category == "WEAPON" and WeaponHandLimbs)
            or (category == "HEAD" and { Head = true })
            or BodyOutfitLimbs

        for limbName in pairs(limbsToScan) do
            local limb = rig:FindFirstChild(limbName)
            if limb and limb:IsA("BasePart") then
                for _, child in ipairs(limb:GetChildren()) do
                    if string.sub(child.Name, 1, 6) ~= "TryOn_"
                        and (child:IsA("Model") or child:IsA("Folder") or child:IsA("BasePart") or child:IsA("Accessory")) then
                        HideVisualSubtree(child, store)
                    end
                end
            end
        end
    end

    local function RestoreHiddenStore(store)
        if not (store and store.Records) then return end
        for _, rec in ipairs(store.Records) do
            local obj = rec.Obj
            if obj and obj.Parent then
                pcall(function()
                    if rec.Kind == "Part" then
                        obj.Transparency = rec.Trans
                        obj.LocalTransparencyModifier = rec.LTM or 0
                    elseif rec.Kind == "Decal" then
                        obj.Transparency = rec.Trans
                    elseif rec.Kind == "Effect" then
                        obj.Enabled = rec.Enabled
                    elseif rec.Kind == "Shirt" then
                        obj.ShirtTemplate = rec.Val
                    elseif rec.Kind == "Pants" then
                        obj.PantsTemplate = rec.Val
                    elseif rec.Kind == "Graphic" then
                        obj.Graphic = rec.Val
                    end
                end)
            end
        end
        table.clear(store.Records)
        if store.Seen then table.clear(store.Seen) end
    end

    -- ==========================================
    -- 3D ITEM FETCHING, DYEING & RIG EQUIP
    -- ==========================================
    local function StripScriptsAndGui(inst)
        for _, d in ipairs(inst:GetDescendants()) do
            if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound")
                or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ForceField") then
                d:Destroy()
            end
        end
    end

    local function ApplyDyeToModel(model, dyeHex)
        if not (model and type(dyeHex) == "string" and #CleanHex(dyeHex) == 6) then return end
        local col = HexToColor3(dyeHex)

        local tagged = {}
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then
                local low = string.lower(d.Name)
                if d:GetAttribute("Dye") ~= nil or d:GetAttribute("Dyeable") == true
                    or d:FindFirstChild("Dye") or string.find(low, "dye", 1, true)
                    or string.find(low, "primary", 1, true) or string.find(low, "cloth", 1, true) then
                    table.insert(tagged, d)
                end
            end
        end

        local targets = (#tagged > 0) and tagged or {}
        if #targets == 0 then
            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("BasePart") then
                    local low = string.lower(d.Name)
                    if low ~= "middle" and low ~= "root" and low ~= "handle" and low ~= "hitbox" and d.Transparency < 0.95 then
                        table.insert(targets, d)
                    end
                end
            end
            if #targets == 0 and model:IsA("BasePart") then table.insert(targets, model) end
        end

        for _, p in ipairs(targets) do
            pcall(function()
                p.Color = col
                local mesh = p:FindFirstChildOfClass("SpecialMesh")
                if mesh then mesh.VertexColor = Vector3.new(col.R, col.G, col.B) end
            end)
        end
    end

    local function Fetch3DItemModel(itemName, dyeHex)
        -- Method 1: Game's own real dyed ViewportFrame icon
        local tempIcon = CreateRealItemIcon(itemName, dyeHex, nil)
        if tempIcon then
            KeepCap()
            local vp = tempIcon:IsA("ViewportFrame") and tempIcon or tempIcon:FindFirstChildWhichIsA("ViewportFrame", true)
            if vp then
                local wm = vp:FindFirstChildOfClass("WorldModel") or vp
                for _, child in ipairs(wm:GetChildren()) do
                    if child:IsA("Model") or child:IsA("BasePart") or child:IsA("Accessory") then
                        local prevA = child.Archivable
                        child.Archivable = true
                        local clone = child:Clone()
                        child.Archivable = prevA
                        tempIcon:Destroy()
                        if clone then
                            StripScriptsAndGui(clone)
                            return clone
                        end
                    end
                end
            end
            tempIcon:Destroy()
        end

        -- Method 2: Isolated ModelProvider
        local okM, mdl = RunGame(function()
            if not ModelProvider then return nil end
            local m = ModelProvider:GetModel(itemName)
            if typeof(m) == "Instance" then
                local prevA = m.Archivable
                m.Archivable = true
                local clone = m:Clone()
                m.Archivable = prevA
                return clone
            end
            return nil
        end)
        if okM and mdl then
            KeepCap()
            StripScriptsAndGui(mdl)
            ApplyDyeToModel(mdl, dyeHex)
            return mdl
        end

        -- Method 3: Search ReplicatedStorage
        KeepCap()
        for _, folderName in ipairs({"Cosmetics", "Items", "Assets", "Models", "Weapons", "Armor", "Equipment"}) do
            local root = RS:FindFirstChild(folderName)
            if root then
                local found = root:FindFirstChild(itemName, true)
                if found and (found:IsA("Model") or found:IsA("BasePart") or found:IsA("Accessory") or found:IsA("Shirt") or found:IsA("Pants")) then
                    local clone = found:Clone()
                    if clone then
                        StripScriptsAndGui(clone)
                        ApplyDyeToModel(clone, dyeHex)
                        return clone
                    end
                end
            end
        end

        return nil
    end

    local function WeldModelToPart(container, targetPart, targetCF)
        local parts = {}
        if container:IsA("BasePart") then
            table.insert(parts, container)
        else
            for _, d in ipairs(container:GetDescendants()) do
                if d:IsA("BasePart") then table.insert(parts, d) end
            end
        end
        if #parts == 0 then return false end

        local pivotPart = (container:IsA("Model") and (
            container.PrimaryPart
            or container:FindFirstChild("Middle", true)
            or container:FindFirstChild("Handle", true)
            or container:FindFirstChild("Root", true)
            or container:FindFirstChild("Attach", true)
        )) or parts[1]

        local baseCF = pivotPart.CFrame
        for _, p in ipairs(parts) do
            p.Anchored = false
            p.CanCollide = false
            p.Massless = true
            local rel = baseCF:ToObjectSpace(p.CFrame)
            p.CFrame = targetCF * rel
            local w = Instance.new("WeldConstraint")
            w.Part0 = targetPart
            w.Part1 = p
            w.Parent = p
        end
        return true
    end

    local function AttachItemToCharacterRig(rig, itemName, dyeHex, itemData, storageTable)
        KeepCap()
        if not (rig and rig.Parent) then return false end

        -- Classic Shirt / Pants template inside itemData
        if type(itemData) == "table" then
            if type(itemData.ShirtTemplate) == "string" and #itemData.ShirtTemplate > 0 then
                local sh = Instance.new("Shirt")
                sh.Name = "TryOn_Shirt_" .. tostring(itemName)
                sh.ShirtTemplate = itemData.ShirtTemplate
                if dyeHex and #CleanHex(dyeHex) == 6 then sh.Color3 = HexToColor3(dyeHex) end
                sh.Parent = rig
                table.insert(storageTable, sh)
                return true
            end
            if type(itemData.PantsTemplate) == "string" and #itemData.PantsTemplate > 0 then
                local pn = Instance.new("Pants")
                pn.Name = "TryOn_Pants_" .. tostring(itemName)
                pn.PantsTemplate = itemData.PantsTemplate
                if dyeHex and #CleanHex(dyeHex) == 6 then pn.Color3 = HexToColor3(dyeHex) end
                pn.Parent = rig
                table.insert(storageTable, pn)
                return true
            end
        end

        local mdl = Fetch3DItemModel(itemName, dyeHex)
        if not mdl then return false end
        KeepCap()
        mdl.Name = "TryOn_" .. tostring(itemName)

        if mdl:IsA("Shirt") or mdl:IsA("Pants") then
            if dyeHex and #CleanHex(dyeHex) == 6 then mdl.Color3 = HexToColor3(dyeHex) end
            mdl.Parent = rig
            table.insert(storageTable, mdl)
            return true
        end

        if mdl:IsA("Accessory") then
            local handle = mdl:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                local accAtt = handle:FindFirstChildOfClass("Attachment")
                local rigAtt = accAtt and rig:FindFirstChild(accAtt.Name, true)
                local targetPart = (rigAtt and rigAtt.Parent and rigAtt.Parent:IsA("BasePart")) and rigAtt.Parent or rig:FindFirstChild("Head") or rig.PrimaryPart
                if targetPart then
                    mdl.Parent = rig
                    local targetCF = (rigAtt and accAtt) and (rigAtt.WorldCFrame * accAtt.CFrame:Inverse()) or targetPart.CFrame
                    WeldModelToPart(mdl, targetPart, targetCF)
                    table.insert(storageTable, mdl)
                    return true
                end
            end
        end

        -- Multi-Limb Armor / Outfit Model
        local limbAttached = 0
        local wrapper = Instance.new("Folder")
        wrapper.Name = "TryOn_" .. tostring(itemName)

        for _, child in ipairs(mdl:GetChildren()) do
            if BaseBodyParts[child.Name] then
                local rigLimb = rig:FindFirstChild(child.Name)
                if rigLimb and rigLimb:IsA("BasePart") then
                    local piece = child:Clone()
                    piece.Parent = wrapper
                    if WeldModelToPart(piece, rigLimb, rigLimb.CFrame) then
                        limbAttached += 1
                    end
                end
            end
        end

        if limbAttached > 0 then
            wrapper.Parent = rig
            mdl:Destroy()
            table.insert(storageTable, wrapper)
            return true
        end
        wrapper:Destroy()

        local cat = DetectItemCategory(itemName, itemData)

        if cat == "WEAPON" then
            local hand = rig:FindFirstChild("RightHand") or rig:FindFirstChild("Right Arm")
            if hand and hand:IsA("BasePart") then
                local gripAtt = hand:FindFirstChild("RightGripAttachment")
                local gripCF = gripAtt and (gripAtt.WorldCFrame * CFrame.Angles(math.rad(-90), 0, 0)) or (hand.CFrame * CFrame.new(0, -0.5, -0.3) * CFrame.Angles(math.rad(-90), 0, 0))
                mdl.Parent = rig
                if WeldModelToPart(mdl, hand, gripCF) then
                    table.insert(storageTable, mdl)
                    return true
                end
            end
        elseif cat == "HEAD" then
            local head = rig:FindFirstChild("Head")
            if head and head:IsA("BasePart") then
                mdl.Parent = rig
                if WeldModelToPart(mdl, head, head.CFrame) then
                    table.insert(storageTable, mdl)
                    return true
                end
            end
        end

        local torso = rig:FindFirstChild("UpperTorso") or rig:FindFirstChild("Torso") or rig.PrimaryPart
        if torso then
            mdl.Parent = rig
            if WeldModelToPart(mdl, torso, torso.CFrame) then
                table.insert(storageTable, mdl)
                return true
            end
        end

        mdl:Destroy()
        return false
    end

    -- ==========================================
    -- STATE & FORWARD DECLARATIONS
    -- ==========================================
    local ActiveEvents = {}
    local CurrentEventName = nil
    local CurrentResetNum = 0
    local PreviewOffset = 1
    local ActiveFilter = "All"
    local MaxScanAhead = 100
    local RenderToken = 0
    local IsScanning = false
    local CancelScan = false
    local LiveWearOnChar = false

    -- Category-separated Try-On + Hidden Original tracking (Zero Overlap + Clean Restore!)
    local EquippedViewportByCat = { OUTFIT = {}, WEAPON = {}, HEAD = {} }
    local HiddenViewportByCat   = { OUTFIT = {}, WEAPON = {}, HEAD = {} }
    local EquippedLiveByCat     = { OUTFIT = {}, WEAPON = {}, HEAD = {} }
    local HiddenLiveByCat       = { OUTFIT = {}, WEAPON = {}, HEAD = {} }
    local ActiveTriedByCat      = {} -- [cat] = {ItemName, Dye, DisplayName, SecItem}
    local LastTriedItem         = nil

    local RefreshPreview
    local RunWhiteBlackScanner
    local ArrowCenterLbl, PrevArrowBtn, NextArrowBtn

    local function UpdateArrowBarUI()
        KeepCap()
        if not ArrowCenterLbl then return end
        local targetReset = math.max(0, CurrentResetNum + PreviewOffset)
        if PreviewOffset == 0 then
            ArrowCenterLbl.Text = string.format("Current Pass (#%d) • Tap +0", targetReset)
            ArrowCenterLbl.TextColor3 = Color3.fromRGB(125, 255, 175)
        else
            ArrowCenterLbl.Text = string.format("Reset #%d (+%d Ahead) • Tap for Now", targetReset, PreviewOffset)
            ArrowCenterLbl.TextColor3 = Color3.fromRGB(255, 215, 95)
        end
        if PrevArrowBtn then
            PrevArrowBtn.BackgroundTransparency = (PreviewOffset <= 0) and 0.65 or 0.15
        end
        if NextArrowBtn then
            NextArrowBtn.BackgroundTransparency = (PreviewOffset >= MaxScanAhead) and 0.65 or 0.15
        end
    end

    -- ==========================================
    -- NATIVE SID ULTIMATE CONTROLS
    -- ==========================================
    BPTab:CreateSection("Live Battlepass Status")
    local StatusLbl = BPTab:CreateLabel("Loading Battlepass...")
    local CostLbl = BPTab:CreateLabel("Crystal Cost: Calculating...")
    local ExtraLbl = BPTab:CreateLabel("BPXP & Seed: Loading...")

    BPTab:CreateSection("Preview Controls")
    local EventDropRef = BPTab:CreateDropdown({
        Name = "Active Battlepass",
        Options = {"Loading..."},
        CurrentOption = {"Loading..."},
        MultipleOptions = false,
        Callback = function(Opt)
            if type(Opt) == "table" then Opt = Opt[1] end
            if Opt and Opt ~= "Loading..." and Opt ~= CurrentEventName then
                CurrentEventName = Opt
                PreviewOffset = 1
                UpdateArrowBarUI()
                if RefreshPreview then task.spawn(RefreshPreview, false) end
            end
        end
    })

    -- CUSTOM ARROW SWITCHER BAR (◀ Prev | Reset # | Next ▶) — Replaces Slider!
    if TabPage then
        local ArrowBar = Instance.new("Frame")
        ArrowBar.Name = "BP_ArrowNavBar"
        ArrowBar.Size = UDim2.new(1, 0, 0, 38)
        ArrowBar.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
        ArrowBar.BackgroundTransparency = 0.22
        ArrowBar.ZIndex = 7
        ArrowBar.Parent = TabPage
        AddCorner(ArrowBar, 9)
        AddStroke(ArrowBar, Color3.fromRGB(52, 62, 90), 1, 0.35)

        PrevArrowBtn = Instance.new("TextButton")
        PrevArrowBtn.Size = UDim2.new(0, 74, 0, 28)
        PrevArrowBtn.Position = UDim2.new(0, 5, 0.5, -14)
        PrevArrowBtn.BackgroundColor3 = Color3.fromRGB(36, 44, 68)
        PrevArrowBtn.BackgroundTransparency = 0.15
        PrevArrowBtn.Font = Enum.Font.GothamBlack
        PrevArrowBtn.TextSize = 11
        PrevArrowBtn.TextColor3 = Color3.fromRGB(240, 246, 255)
        PrevArrowBtn.Text = "◀ Prev"
        PrevArrowBtn.AutoButtonColor = false
        PrevArrowBtn.ZIndex = 8
        PrevArrowBtn.Parent = ArrowBar
        AddCorner(PrevArrowBtn, 7)
        AddStroke(PrevArrowBtn, Color3.fromRGB(80, 96, 138), 1, 0.35)

        local CenterBtn = Instance.new("TextButton")
        CenterBtn.Size = UDim2.new(1, -162, 1, 0)
        CenterBtn.Position = UDim2.new(0, 81, 0, 0)
        CenterBtn.BackgroundTransparency = 1
        CenterBtn.Text = ""
        CenterBtn.AutoButtonColor = false
        CenterBtn.ZIndex = 8
        CenterBtn.Parent = ArrowBar

        ArrowCenterLbl = Instance.new("TextLabel")
        ArrowCenterLbl.Size = UDim2.fromScale(1, 1)
        ArrowCenterLbl.BackgroundTransparency = 1
        ArrowCenterLbl.Font = Enum.Font.GothamBold
        ArrowCenterLbl.TextSize = 11
        ArrowCenterLbl.TextColor3 = Color3.fromRGB(255, 215, 95)
        ArrowCenterLbl.TextTruncate = Enum.TextTruncate.AtEnd
        ArrowCenterLbl.Text = "Reset #1 (+1 Ahead)"
        ArrowCenterLbl.ZIndex = 9
        ArrowCenterLbl.Parent = CenterBtn

        NextArrowBtn = Instance.new("TextButton")
        NextArrowBtn.Size = UDim2.new(0, 74, 0, 28)
        NextArrowBtn.Position = UDim2.new(1, -79, 0.5, -14)
        NextArrowBtn.BackgroundColor3 = Color3.fromRGB(0, 155, 210)
        NextArrowBtn.BackgroundTransparency = 0.15
        NextArrowBtn.Font = Enum.Font.GothamBlack
        NextArrowBtn.TextSize = 11
        NextArrowBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        NextArrowBtn.Text = "Next ▶"
        NextArrowBtn.AutoButtonColor = false
        NextArrowBtn.ZIndex = 8
        NextArrowBtn.Parent = ArrowBar
        AddCorner(NextArrowBtn, 7)
        AddStroke(NextArrowBtn, Color3.fromRGB(0, 224, 255), 1, 0.30)

        PrevArrowBtn.Activated:Connect(function()
            CancelScan = true
            if PreviewOffset <= 0 then return end
            PreviewOffset -= 1
            UpdateArrowBarUI()
            if RefreshPreview then task.spawn(RefreshPreview, false) end
        end)

        NextArrowBtn.Activated:Connect(function()
            CancelScan = true
            if PreviewOffset >= MaxScanAhead then return end
            PreviewOffset += 1
            UpdateArrowBarUI()
            if RefreshPreview then task.spawn(RefreshPreview, false) end
        end)

        CenterBtn.Activated:Connect(function()
            CancelScan = true
            PreviewOffset = (PreviewOffset == 0) and 1 or 0
            UpdateArrowBarUI()
            if RefreshPreview then task.spawn(RefreshPreview, false) end
        end)
    end

    BPTab:CreateDropdown({
        Name = "Filter Rewards",
        Options = {"All", "Dyed Only", "Premium", "Free"},
        CurrentOption = {"All"},
        MultipleOptions = false,
        Callback = function(Opt)
            if type(Opt) == "table" then Opt = Opt[1] end
            ActiveFilter = (Opt == "Dyed Only") and "Dyed" or (Opt or "All")
            if RefreshPreview then task.spawn(RefreshPreview, false) end
        end
    })

    BPTab:CreateButton({
        Name = "Find Pure White / Pure Black (+1 to +25)",
        Callback = function()
            if RunWhiteBlackScanner then task.spawn(RunWhiteBlackScanner) end
        end
    })

    BPTab:CreateButton({
        Name = "Refresh Live Battlepass & Crystals",
        Callback = function()
            table.clear(RewardsCache)
            if RefreshPreview then task.spawn(RefreshPreview, true) end
        end
    })

    -- ==========================================
    -- SMOOTH 3D AVATAR TRY-ON STUDIO
    -- ==========================================
    BPTab:CreateSection("3D Avatar Try-On Studio (Drag to Spin 360)")

    local StudioCard, VP, VPWorld, VPCam, TryOnInfoLbl, TryOnDyeDot
    local RigModel = nil
    local ItemInspectModel = nil
    local ViewMode = "AVATAR"
    local AutoSpin = true
    local CamYaw, TargetYaw = math.rad(180), math.rad(180)
    local CamPitch, TargetPitch = math.rad(8), math.rad(8)
    local CamDist, TargetDist = 6.2, 6.2
    local FocusCenter = Vector3.new(0, 0.2, 0)
    local RenderConn = nil

    local function ClearEquippedList(list)
        for _, inst in ipairs(list) do
            pcall(function() if inst and inst.Parent then inst:Destroy() end end)
        end
        table.clear(list)
    end

    local function ClearAllLiveTryOn()
        for cat, list in pairs(EquippedLiveByCat) do
            ClearEquippedList(list)
            RestoreHiddenStore(HiddenLiveByCat[cat])
        end
    end

    local function ClearAllViewportTryOn()
        for cat, list in pairs(EquippedViewportByCat) do
            ClearEquippedList(list)
            RestoreHiddenStore(HiddenViewportByCat[cat])
        end
    end

    local function Rebuild3DAvatar()
        KeepCap()
        if not VPWorld then return end
        for _, c in ipairs(VPWorld:GetChildren()) do c:Destroy() end
        for cat in pairs(EquippedViewportByCat) do
            table.clear(EquippedViewportByCat[cat])
            HiddenViewportByCat[cat] = {}
        end
        RigModel = nil
        ItemInspectModel = nil

        local char = LP.Character
        if not char then return end

        local prevArch = char.Archivable
        char.Archivable = true
        local clone = char:Clone()
        char.Archivable = prevArch
        if not clone then return end

        StripScriptsAndGui(clone)
        local hum = clone:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            hum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        end

        for _, p in ipairs(clone:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Anchored = true
                p.CanCollide = false
            end
        end

        clone.Parent = VPWorld
        local cf, size = clone:GetBoundingBox()
        clone:PivotTo(CFrame.new(0, 0, 0) * (clone:GetPivot() - cf.Position))
        FocusCenter = Vector3.new(0, 0.15, 0)
        TargetDist = math.clamp(size.Magnitude * 0.92, 4.5, 9.5)
        CamDist = TargetDist
        RigModel = clone
    end

    local function ShowItemOnlyIn3D(itemName, dyeHex)
        KeepCap()
        if not VPWorld then return end
        if RigModel then RigModel.Parent = nil end
        if ItemInspectModel then ItemInspectModel:Destroy(); ItemInspectModel = nil end

        local mdl = Fetch3DItemModel(itemName, dyeHex)
        KeepCap()
        if not mdl then
            if RigModel then RigModel.Parent = VPWorld end
            return
        end

        local holder = Instance.new("Model")
        holder.Name = "ItemShowcase"
        mdl.Parent = holder
        for _, p in ipairs(holder:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored = true; p.CanCollide = false end
        end
        holder.Parent = VPWorld

        local cf, size = holder:GetBoundingBox()
        holder:PivotTo(CFrame.new(0, 0, 0) * (holder:GetPivot() - cf.Position))
        FocusCenter = Vector3.new(0, 0, 0)
        TargetDist = math.clamp(size.Magnitude * 1.45, 2.5, 8.5)
        ItemInspectModel = holder
    end

    local function EquipTryOnCategoryOnRig(rig, cat, itemEntry, eqMap, hideMap)
        if not (rig and rig.Parent and itemEntry) then return false end
        -- 1. Remove previous Try-On item of this same category
        ClearEquippedList(eqMap[cat])

        -- 2. Hide original equipped clothes/weapons of this category (Zero Overlap!)
        if not hideMap[cat].Records or #hideMap[cat].Records == 0 then
            HideExistingCategoryOnRig(rig, cat, hideMap[cat])
        end

        -- 3. Attach new Try-On item (+ secondary outfit piece if full set)
        local _, mainData = GetCachedItemInfo(itemEntry.ItemName)
        local ok1 = AttachItemToCharacterRig(rig, itemEntry.ItemName, itemEntry.Dye, mainData, eqMap[cat])
        if itemEntry.SecItem then
            local _, secData = GetCachedItemInfo(itemEntry.SecItem)
            AttachItemToCharacterRig(rig, itemEntry.SecItem, itemEntry.Dye, secData, eqMap[cat])
        end

        -- If non-wearable (e.g. Chest), restore original clothes so rig doesn't stay naked
        if not ok1 then
            RestoreHiddenStore(hideMap[cat])
        end
        return ok1
    end

    local function TryOnItem3D(itemName, dyeHex, displayName, secItem)
        KeepCap()
        local _, mainData = GetCachedItemInfo(itemName)
        local cat = DetectItemCategory(itemName, mainData)
        local entry = {
            ItemName = itemName,
            Dye = dyeHex,
            DisplayName = displayName,
            SecItem = secItem,
            Category = cat,
        }
        LastTriedItem = entry
        ActiveTriedByCat[cat] = entry

        if TryOnInfoLbl then
            local dyeStr = (type(dyeHex) == "string" and #dyeHex > 0) and ("  •  " .. GetDyeTag(dyeHex)) or ""
            TryOnInfoLbl.Text = "3D Try-On: " .. tostring(displayName) .. dyeStr
        end
        if TryOnDyeDot then
            if type(dyeHex) == "string" and #CleanHex(dyeHex) == 6 then
                TryOnDyeDot.Visible = true
                TryOnDyeDot.BackgroundColor3 = HexToColor3(dyeHex)
            else
                TryOnDyeDot.Visible = false
            end
        end

        if ViewMode == "ITEM" then
            ShowItemOnlyIn3D(itemName, dyeHex)
        else
            if ItemInspectModel then ItemInspectModel:Destroy(); ItemInspectModel = nil end
            if not RigModel then Rebuild3DAvatar() end
            if RigModel then
                RigModel.Parent = VPWorld
                local okEquip = EquipTryOnCategoryOnRig(RigModel, cat, entry, EquippedViewportByCat, HiddenViewportByCat)
                if not okEquip then
                    ShowItemOnlyIn3D(itemName, dyeHex)
                end
            end
        end

        -- Apply cleanly to Real Character (hides original clothes/weapon first -> zero overlap!)
        if LiveWearOnChar and LP.Character then
            EquipTryOnCategoryOnRig(LP.Character, cat, entry, EquippedLiveByCat, HiddenLiveByCat)
        end

        if TabPage and StudioCard and StudioCard.Parent then
            pcall(function()
                local y = math.max(0, StudioCard.AbsolutePosition.Y - TabPage.AbsolutePosition.Y + TabPage.CanvasPosition.Y - 12)
                TabPage.CanvasPosition = Vector2.new(0, y)
            end)
        end
    end

    local charAddedConn = LP.CharacterAdded:Connect(function()
        for cat in pairs(EquippedLiveByCat) do
            table.clear(EquippedLiveByCat[cat])
            HiddenLiveByCat[cat] = {}
        end
        task.delay(1.2, function()
            if StudioCard and StudioCard.Parent then
                Rebuild3DAvatar()
            end
        end)
    end)

    if TabPage then
        StudioCard = Instance.new("Frame")
        StudioCard.Name = "BP_3DStudioCard"
        StudioCard.Size = UDim2.new(1, 0, 0, 218)
        StudioCard.BackgroundColor3 = Color3.fromRGB(16, 20, 32)
        StudioCard.BackgroundTransparency = 0.16
        StudioCard.ClipsDescendants = true
        StudioCard.ZIndex = 7
        StudioCard.Parent = TabPage
        AddCorner(StudioCard, 10)
        AddStroke(StudioCard, Color3.fromRGB(0, 224, 255), 1.2, 0.30)

        local bgGrad = Instance.new("UIGradient")
        bgGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 36, 58)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 14, 22))
        })
        bgGrad.Rotation = 135
        bgGrad.Parent = StudioCard

        VP = Instance.new("ViewportFrame")
        VP.Size = UDim2.new(1, 0, 1, -30)
        VP.Position = UDim2.new(0, 0, 0, 0)
        VP.BackgroundTransparency = 1
        VP.Ambient = Color3.fromRGB(175, 185, 210)
        VP.LightColor = Color3.fromRGB(255, 250, 245)
        VP.LightDirection = Vector3.new(-1, -1.4, -1)
        VP.ZIndex = 8
        VP.Parent = StudioCard

        VPWorld = Instance.new("WorldModel")
        VPWorld.Parent = VP

        VPCam = Instance.new("Camera")
        VPCam.FieldOfView = 42
        VPCam.Parent = VP
        VP.CurrentCamera = VPCam

        local TopBar3D = Instance.new("Frame")
        TopBar3D.Size = UDim2.new(1, -12, 0, 22)
        TopBar3D.Position = UDim2.new(0, 6, 0, 6)
        TopBar3D.BackgroundColor3 = Color3.fromRGB(10, 13, 22)
        TopBar3D.BackgroundTransparency = 0.35
        TopBar3D.ZIndex = 9
        TopBar3D.Parent = StudioCard
        AddCorner(TopBar3D, 6)

        TryOnDyeDot = Instance.new("Frame")
        TryOnDyeDot.Size = UDim2.new(0, 12, 0, 12)
        TryOnDyeDot.Position = UDim2.new(0, 6, 0.5, -6)
        TryOnDyeDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TryOnDyeDot.Visible = false
        TryOnDyeDot.ZIndex = 10
        TryOnDyeDot.Parent = TopBar3D
        AddCorner(TryOnDyeDot, 6)
        AddStroke(TryOnDyeDot, Color3.fromRGB(255, 255, 255), 1, 0.4)

        TryOnInfoLbl = Instance.new("TextLabel")
        TryOnInfoLbl.Size = UDim2.new(1, -28, 1, 0)
        TryOnInfoLbl.Position = UDim2.new(0, 22, 0, 0)
        TryOnInfoLbl.BackgroundTransparency = 1
        TryOnInfoLbl.Font = Enum.Font.GothamBold
        TryOnInfoLbl.TextSize = 10
        TryOnInfoLbl.TextColor3 = Color3.fromRGB(235, 244, 255)
        TryOnInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
        TryOnInfoLbl.TextTruncate = Enum.TextTruncate.AtEnd
        TryOnInfoLbl.Text = "3D Studio Ready — Niche kisi bhi item par 'Try 3D' dabao"
        TryOnInfoLbl.ZIndex = 10
        TryOnInfoLbl.Parent = TopBar3D

        local SpinHit = Instance.new("TextButton")
        SpinHit.Size = UDim2.new(1, 0, 1, -30)
        SpinHit.BackgroundTransparency = 1
        SpinHit.Text = ""
        SpinHit.AutoButtonColor = false
        SpinHit.ZIndex = 9
        SpinHit.Parent = StudioCard

        local spinning, spinIn, lastPos = false, nil, nil
        SpinHit.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                spinning = true; spinIn = inp; lastPos = inp.Position
                AutoSpin = false
                TabPage.ScrollingEnabled = false
            end
        end)

        local c1 = UIS.InputChanged:Connect(function(inp)
            if spinning and (inp == spinIn or inp.UserInputType == Enum.UserInputType.MouseMovement) then
                local d = inp.Position - lastPos
                lastPos = inp.Position
                TargetYaw -= d.X * 0.014
                TargetPitch = math.clamp(TargetPitch + d.Y * 0.008, math.rad(-35), math.rad(45))
            end
        end)

        local c2 = UIS.InputEnded:Connect(function(inp)
            if spinning and (inp == spinIn or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                spinning = false; spinIn = nil
                TabPage.ScrollingEnabled = true
            end
        end)

        local CtrlBar = Instance.new("Frame")
        CtrlBar.Size = UDim2.new(1, -10, 0, 24)
        CtrlBar.Position = UDim2.new(0, 5, 1, -27)
        CtrlBar.BackgroundTransparency = 1
        CtrlBar.ZIndex = 10
        CtrlBar.Parent = StudioCard

        local cLay = Instance.new("UIListLayout")
        cLay.FillDirection = Enum.FillDirection.Horizontal
        cLay.Padding = UDim.new(0, 5)
        cLay.Parent = CtrlBar

        local function MakeMiniCtrl(txt, wScale, col, cb)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(wScale, -4, 1, 0)
            b.BackgroundColor3 = col or Color3.fromRGB(28, 34, 52)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 9
            b.TextColor3 = Color3.fromRGB(235, 242, 255)
            b.Text = txt
            b.AutoButtonColor = false
            b.ZIndex = 11
            b.Parent = CtrlBar
            AddCorner(b, 6)
            AddStroke(b, Color3.fromRGB(65, 78, 110), 1, 0.45)
            b.Activated:Connect(function() cb(b) end)
            return b
        end

        MakeMiniCtrl("Spin: ON", 0.22, Color3.fromRGB(28, 52, 74), function(b)
            AutoSpin = not AutoSpin
            b.Text = AutoSpin and "Spin: ON" or "Spin: OFF"
        end)

        MakeMiniCtrl("Mode: Avatar", 0.26, Color3.fromRGB(36, 30, 68), function(b)
            ViewMode = (ViewMode == "AVATAR") and "ITEM" or "AVATAR"
            b.Text = (ViewMode == "AVATAR") and "Mode: Avatar" or "Mode: Item"
            if LastTriedItem then
                task.spawn(TryOnItem3D, LastTriedItem.ItemName, LastTriedItem.Dye, LastTriedItem.DisplayName, LastTriedItem.SecItem)
            elseif ViewMode == "AVATAR" then
                Rebuild3DAvatar()
            end
        end)

        MakeMiniCtrl("Zoom -", 0.16, nil, function()
            TargetDist = math.clamp(TargetDist + 1.1, 2.2, 12)
        end)

        MakeMiniCtrl("Zoom +", 0.16, nil, function()
            TargetDist = math.clamp(TargetDist - 1.1, 2.2, 12)
        end)

        MakeMiniCtrl("Reset", 0.20, Color3.fromRGB(68, 28, 38), function()
            LastTriedItem = nil
            table.clear(ActiveTriedByCat)
            ViewMode = "AVATAR"
            ClearAllLiveTryOn()
            ClearAllViewportTryOn()
            Rebuild3DAvatar()
            TryOnDyeDot.Visible = false
            TryOnInfoLbl.Text = "3D Avatar Reset — Original Clothes Restored"
        end)

        RenderConn = RunService.RenderStepped:Connect(function(dt)
            if not (StudioCard and StudioCard.Parent) then
                RenderConn:Disconnect(); c1:Disconnect(); c2:Disconnect(); charAddedConn:Disconnect()
                ClearAllLiveTryOn()
                return
            end
            if not TabPage.Visible then return end
            dt = math.min(dt, 0.05)

            if AutoSpin then TargetYaw += dt * 0.75 end

            local alpha = 1 - math.exp(-dt * 14)
            CamYaw += (TargetYaw - CamYaw) * alpha
            CamPitch += (TargetPitch - CamPitch) * alpha
            CamDist += (TargetDist - CamDist) * alpha

            local offset = Vector3.new(
                math.sin(CamYaw) * math.cos(CamPitch) * CamDist,
                math.sin(CamPitch) * CamDist,
                math.cos(CamYaw) * math.cos(CamPitch) * CamDist
            )
            VPCam.CFrame = CFrame.lookAt(FocusCenter + offset, FocusCenter)
        end)

        task.defer(Rebuild3DAvatar)
    end

    BPTab:CreateToggle({
        Name = "Also Wear on My Real Character (Visual Only)",
        CurrentValue = false,
        Callback = function(Val)
            LiveWearOnChar = (Val == true)
            if not LiveWearOnChar then
                ClearAllLiveTryOn()
            elseif LP.Character then
                for cat, entry in pairs(ActiveTriedByCat) do
                    task.spawn(EquipTryOnCategoryOnRig, LP.Character, cat, entry, EquippedLiveByCat, HiddenLiveByCat)
                end
            end
        end
    })

    -- ==========================================
    -- REWARDS CONTAINER + FAST NON-BLOCKING ICON LOADER
    -- ==========================================
    BPTab:CreateSection("Rewards List (Real Pic + Dye + Try 3D)")

    local RewardsContainer = nil
    local function ResizeRewardsContainer(cardCount, cardH)
        KeepCap()
        if not RewardsContainer then return end
        local h = (cardCount > 0) and (cardCount * cardH + (cardCount - 1) * 6 + 6) or 46
        RewardsContainer.Size = UDim2.new(1, 0, 0, h)
    end

    if TabPage then
        RewardsContainer = Instance.new("Frame")
        RewardsContainer.Name = "BP_RewardsContainer"
        RewardsContainer.Size = UDim2.new(1, 0, 0, 60)
        RewardsContainer.BackgroundTransparency = 1
        RewardsContainer.ZIndex = 7
        RewardsContainer.Parent = TabPage

        local rLay = Instance.new("UIListLayout")
        rLay.SortOrder = Enum.SortOrder.LayoutOrder
        rLay.Padding = UDim.new(0, 6)
        rLay.Parent = RewardsContainer
    end

    local function ClearRewardsList()
        KeepCap()
        if not (RewardsContainer and RewardsContainer.Parent) then return end
        for _, c in ipairs(RewardsContainer:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
    end

    local function SpawnFastIconQueue(queue, myToken)
        if #queue == 0 then return end
        task.spawn(function()
            local batchSize = 6
            for i = 1, #queue, batchSize do
                if RenderToken ~= myToken then return end
                local lastIdx = math.min(i + batchSize - 1, #queue)
                for j = i, lastIdx do
                    if RenderToken ~= myToken then return end
                    local job = queue[j]
                    if job.Holder and job.Holder.Parent then
                        CreateRealItemIcon(job.ItemName, job.Dye, job.Holder)
                    end
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end

    local function BuildRewardCard(tierIdx, trackName, reward, orderIdx, claimTag, iconQueue)
        KeepCap()
        if not RewardsContainer then return end
        local isPrem = (trackName == "Premium")
        local hasDye = (type(reward.Dye) == "string" and #reward.Dye > 0)
        local dyeCol = hasDye and HexToColor3(reward.Dye) or nil
        local isPureBlk = hasDye and (CleanHex(reward.Dye) == "000000")
        local borderCol = hasDye
            and (isPureBlk and Color3.fromRGB(210, 220, 240) or dyeCol)
            or (isPrem and Color3.fromRGB(215, 165, 45) or Color3.fromRGB(52, 62, 90))

        local displayName, _, secItem = GetCachedItemInfo(reward.ItemName)

        local Card = Instance.new("Frame")
        Card.Size = UDim2.new(1, 0, 0, 62)
        Card.LayoutOrder = orderIdx
        Card.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
        Card.BackgroundTransparency = 0.22
        Card.ZIndex = 7
        Card.Parent = RewardsContainer
        AddCorner(Card, 9)
        AddStroke(Card, borderCol, hasDye and 1.3 or 1, hasDye and 0.18 or 0.40)

        local Icon1 = Instance.new("Frame")
        Icon1.Size = UDim2.new(0, 48, 0, 48)
        Icon1.Position = UDim2.new(0, 6, 0.5, -24)
        Icon1.BackgroundColor3 = Color3.fromRGB(13, 16, 25)
        Icon1.ClipsDescendants = true
        Icon1.ZIndex = 8
        Icon1.Parent = Card
        AddCorner(Icon1, 8)
        AddStroke(Icon1, borderCol, 1, 0.35)
        table.insert(iconQueue, { ItemName = reward.ItemName, Dye = reward.Dye, Holder = Icon1 })

        local textLeft = 60
        if secItem then
            local Icon2 = Instance.new("Frame")
            Icon2.Size = UDim2.new(0, 40, 0, 40)
            Icon2.Position = UDim2.new(0, 58, 0.5, -20)
            Icon2.BackgroundColor3 = Color3.fromRGB(13, 16, 25)
            Icon2.ClipsDescendants = true
            Icon2.ZIndex = 8
            Icon2.Parent = Card
            AddCorner(Icon2, 7)
            table.insert(iconQueue, { ItemName = secItem, Dye = reward.Dye, Holder = Icon2 })
            textLeft = 104
        end

        local Badge = Instance.new("TextLabel")
        Badge.Size = UDim2.new(0, 74, 0, 15)
        Badge.Position = UDim2.new(0, textLeft, 0, 7)
        Badge.BackgroundColor3 = isPrem and Color3.fromRGB(245, 185, 40) or Color3.fromRGB(45, 155, 215)
        Badge.BackgroundTransparency = 0.78
        Badge.Font = Enum.Font.GothamBlack
        Badge.TextSize = 8
        Badge.TextColor3 = isPrem and Color3.fromRGB(255, 215, 85) or Color3.fromRGB(105, 220, 255)
        Badge.Text = string.format("T%d • %s", tierIdx, isPrem and "PREM" or "FREE")
        Badge.ZIndex = 8
        Badge.Parent = Card
        AddCorner(Badge, 5)

        local pillX = textLeft + 78
        if reward.Count and tonumber(reward.Count) and tonumber(reward.Count) > 1 then
            local Cnt = Instance.new("TextLabel")
            Cnt.Size = UDim2.new(0, 32, 0, 15)
            Cnt.Position = UDim2.new(0, pillX, 0, 7)
            Cnt.BackgroundColor3 = Color3.fromRGB(34, 42, 62)
            Cnt.Font = Enum.Font.GothamBold
            Cnt.TextSize = 8
            Cnt.TextColor3 = Color3.fromRGB(235, 242, 255)
            Cnt.Text = "x" .. tostring(reward.Count)
            Cnt.ZIndex = 8
            Cnt.Parent = Card
            AddCorner(Cnt, 5)
            pillX += 36
        end

        if claimTag then
            local CLbl = Instance.new("TextLabel")
            CLbl.Size = UDim2.new(0, 48, 0, 15)
            CLbl.Position = UDim2.new(0, pillX, 0, 7)
            CLbl.BackgroundColor3 = (claimTag == "CLAIMED") and Color3.fromRGB(35, 78, 52) or Color3.fromRGB(40, 50, 72)
            CLbl.Font = Enum.Font.GothamBlack
            CLbl.TextSize = 8
            CLbl.TextColor3 = (claimTag == "CLAIMED") and Color3.fromRGB(125, 255, 175) or Color3.fromRGB(165, 225, 255)
            CLbl.Text = claimTag
            CLbl.ZIndex = 8
            CLbl.Parent = Card
            AddCorner(CLbl, 5)
        end

        local rightPad = hasDye and 128 or 60

        local NameLbl = Instance.new("TextLabel")
        NameLbl.Size = UDim2.new(1, -(textLeft + rightPad), 0, 17)
        NameLbl.Position = UDim2.new(0, textLeft, 0, 25)
        NameLbl.BackgroundTransparency = 1
        NameLbl.Font = Enum.Font.GothamBold
        NameLbl.TextSize = 11
        NameLbl.TextColor3 = Color3.fromRGB(242, 246, 255)
        NameLbl.TextXAlignment = Enum.TextXAlignment.Left
        NameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        NameLbl.Text = displayName
        NameLbl.ZIndex = 8
        NameLbl.Parent = Card

        local SubLbl = Instance.new("TextLabel")
        SubLbl.Size = UDim2.new(1, -(textLeft + rightPad), 0, 13)
        SubLbl.Position = UDim2.new(0, textLeft, 0, 43)
        SubLbl.BackgroundTransparency = 1
        SubLbl.Font = Enum.Font.GothamMedium
        SubLbl.TextSize = 9
        SubLbl.TextColor3 = Color3.fromRGB(145, 158, 186)
        SubLbl.TextXAlignment = Enum.TextXAlignment.Left
        SubLbl.TextTruncate = Enum.TextTruncate.AtEnd
        SubLbl.Text = secItem and ("Full Set: +" .. tostring(secItem)) or tostring(reward.ItemName)
        SubLbl.ZIndex = 8
        SubLbl.Parent = Card

        if hasDye and dyeCol then
            local DyeBox = Instance.new("Frame")
            DyeBox.Size = UDim2.new(0, 66, 0, 44)
            DyeBox.Position = UDim2.new(1, -124, 0.5, -22)
            DyeBox.BackgroundColor3 = Color3.fromRGB(14, 17, 26)
            DyeBox.ZIndex = 8
            DyeBox.Parent = Card
            AddCorner(DyeBox, 7)
            AddStroke(DyeBox, borderCol, 1, 0.25)

            local Sw = Instance.new("Frame")
            Sw.Size = UDim2.new(1, -8, 0, 18)
            Sw.Position = UDim2.new(0, 4, 0, 4)
            Sw.BackgroundColor3 = dyeCol
            Sw.BorderSizePixel = 0
            Sw.ZIndex = 9
            Sw.Parent = DyeBox
            AddCorner(Sw, 4)
            AddStroke(Sw, Color3.fromRGB(255, 255, 255), 1, 0.5)

            local HexL = Instance.new("TextLabel")
            HexL.Size = UDim2.new(1, -4, 0, 16)
            HexL.Position = UDim2.new(0, 2, 0, 25)
            HexL.BackgroundTransparency = 1
            HexL.Font = Enum.Font.GothamBlack
            HexL.TextSize = 8
            HexL.TextColor3 = GetReadableColor(reward.Dye, dyeCol)
            HexL.Text = GetDyeTag(reward.Dye)
            HexL.ZIndex = 9
            HexL.Parent = DyeBox
        end

        local TryBtn = Instance.new("TextButton")
        TryBtn.Size = UDim2.new(0, 48, 0, 30)
        TryBtn.Position = UDim2.new(1, -54, 0.5, -15)
        TryBtn.BackgroundColor3 = Color3.fromRGB(122, 95, 255)
        TryBtn.Font = Enum.Font.GothamBlack
        TryBtn.TextSize = 9
        TryBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        TryBtn.Text = "Try 3D"
        TryBtn.AutoButtonColor = false
        TryBtn.ZIndex = 9
        TryBtn.Parent = Card
        AddCorner(TryBtn, 7)

        TryBtn.Activated:Connect(function()
            task.spawn(TryOnItem3D, reward.ItemName, reward.Dye, displayName, secItem)
        end)
    end

    local function BuildWBCard(match, orderIdx, iconQueue)
        KeepCap()
        if not RewardsContainer then return end
        local isWhite = (match.Kind == "WHITE")
        local displayName, _, secItem = GetCachedItemInfo(match.Reward.ItemName)

        local Card = Instance.new("Frame")
        Card.Size = UDim2.new(1, 0, 0, 62)
        Card.LayoutOrder = orderIdx
        Card.BackgroundColor3 = isWhite and Color3.fromRGB(26, 30, 44) or Color3.fromRGB(16, 18, 28)
        Card.BackgroundTransparency = 0.16
        Card.ZIndex = 7
        Card.Parent = RewardsContainer
        AddCorner(Card, 9)
        AddStroke(Card, isWhite and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 175, 205), 1.3, 0.2)

        local Icon1 = Instance.new("Frame")
        Icon1.Size = UDim2.new(0, 48, 0, 48)
        Icon1.Position = UDim2.new(0, 6, 0.5, -24)
        Icon1.BackgroundColor3 = Color3.fromRGB(10, 12, 20)
        Icon1.ClipsDescendants = true
        Icon1.ZIndex = 8
        Icon1.Parent = Card
        AddCorner(Icon1, 8)
        table.insert(iconQueue, { ItemName = match.Reward.ItemName, Dye = match.Reward.Dye, Holder = Icon1 })

        local Tag = Instance.new("TextLabel")
        Tag.Size = UDim2.new(0, 68, 0, 15)
        Tag.Position = UDim2.new(0, 60, 0, 7)
        Tag.BackgroundColor3 = isWhite and Color3.fromRGB(248, 250, 255) or Color3.fromRGB(8, 10, 14)
        Tag.Font = Enum.Font.GothamBlack
        Tag.TextSize = 8
        Tag.TextColor3 = isWhite and Color3.fromRGB(12, 16, 24) or Color3.fromRGB(240, 244, 255)
        Tag.Text = isWhite and "PURE WHITE" or "PURE BLACK"
        Tag.ZIndex = 8
        Tag.Parent = Card
        AddCorner(Tag, 5)
        AddStroke(Tag, Color3.fromRGB(200, 210, 230), 1, 0.35)

        local RPill = Instance.new("TextLabel")
        RPill.Size = UDim2.new(0, 108, 0, 15)
        RPill.Position = UDim2.new(0, 132, 0, 7)
        RPill.BackgroundColor3 = Color3.fromRGB(245, 185, 40)
        RPill.BackgroundTransparency = 0.78
        RPill.Font = Enum.Font.GothamBold
        RPill.TextSize = 8
        RPill.TextColor3 = Color3.fromRGB(255, 215, 85)
        RPill.Text = string.format("Reset #%d (+%d) T%d", match.TargetReset, match.Offset, match.Tier)
        RPill.ZIndex = 8
        RPill.Parent = Card
        AddCorner(RPill, 5)

        local NameL = Instance.new("TextLabel")
        NameL.Size = UDim2.new(1, -172, 0, 17)
        NameL.Position = UDim2.new(0, 60, 0, 25)
        NameL.BackgroundTransparency = 1
        NameL.Font = Enum.Font.GothamBold
        NameL.TextSize = 11
        NameL.TextColor3 = Color3.fromRGB(245, 248, 255)
        NameL.TextXAlignment = Enum.TextXAlignment.Left
        NameL.TextTruncate = Enum.TextTruncate.AtEnd
        NameL.Text = displayName
        NameL.ZIndex = 8
        NameL.Parent = Card

        local CostL = Instance.new("TextLabel")
        CostL.Size = UDim2.new(1, -172, 0, 13)
        CostL.Position = UDim2.new(0, 60, 0, 43)
        CostL.BackgroundTransparency = 1
        CostL.Font = Enum.Font.GothamMedium
        CostL.TextSize = 9
        CostL.TextColor3 = Color3.fromRGB(160, 178, 210)
        CostL.TextXAlignment = Enum.TextXAlignment.Left
        CostL.TextTruncate = Enum.TextTruncate.AtEnd
        CostL.Text = string.format("%s • Cost: %s Crystals", match.Track, FormatNum(match.TotalCost))
        CostL.ZIndex = 8
        CostL.Parent = Card

        local TryB = Instance.new("TextButton")
        TryB.Size = UDim2.new(0, 46, 0, 28)
        TryB.Position = UDim2.new(1, -104, 0.5, -14)
        TryB.BackgroundColor3 = Color3.fromRGB(122, 95, 255)
        TryB.Font = Enum.Font.GothamBlack
        TryB.TextSize = 9
        TryB.TextColor3 = Color3.fromRGB(255, 255, 255)
        TryB.Text = "Try 3D"
        TryB.AutoButtonColor = false
        TryB.ZIndex = 9
        TryB.Parent = Card
        AddCorner(TryB, 6)
        TryB.Activated:Connect(function()
            task.spawn(TryOnItem3D, match.Reward.ItemName, match.Reward.Dye, displayName, secItem)
        end)

        local ViewB = Instance.new("TextButton")
        ViewB.Size = UDim2.new(0, 48, 0, 28)
        ViewB.Position = UDim2.new(1, -54, 0.5, -14)
        ViewB.BackgroundColor3 = Color3.fromRGB(0, 185, 225)
        ViewB.Font = Enum.Font.GothamBlack
        ViewB.TextSize = 9
        ViewB.TextColor3 = Color3.fromRGB(10, 14, 22)
        ViewB.Text = "View"
        ViewB.AutoButtonColor = false
        ViewB.ZIndex = 9
        ViewB.Parent = Card
        AddCorner(ViewB, 6)
        ViewB.Activated:Connect(function()
            CancelScan = true
            PreviewOffset = match.Offset
            UpdateArrowBarUI()
            task.spawn(RefreshPreview, false)
        end)
    end

    -- ==========================================
    -- FAST REFRESH PREVIEW + BACKGROUND PRE-FETCH
    -- ==========================================
    RefreshPreview = function(forceRefresh)
        RenderToken += 1
        local myToken = RenderToken
        CancelScan = true
        IsScanning = false

        local okRun, errRun = pcall(function()
            local t0 = os.clock()
            while not ModulesReady and (os.clock() - t0 < 5) do
                RunService.Heartbeat:Wait()
            end
            if RenderToken ~= myToken then return end

            local bundle = FetchPassBundle(CurrentEventName, PreviewOffset, forceRefresh == true)
            if RenderToken ~= myToken then return end

            if bundle and #bundle.Events > 0 and (#ActiveEvents == 0 or forceRefresh) then
                ActiveEvents = bundle.Events
                CurrentEventName = CurrentEventName or ActiveEvents[1]
                KeepCap()
                pcall(function() EventDropRef:Refresh(ActiveEvents, {CurrentEventName}) end)
            end

            ClearRewardsList()

            local info = bundle and bundle.Info
            if not info then
                StatusLbl:Set("No Active Battlepass Found")
                CostLbl:Set("Wait for an active Weekly/Seasonal Battlepass")
                ResizeRewardsContainer(0, 62)
                return
            end

            CurrentEventName = info.EventName
            CurrentResetNum = info.CurReset
            UpdateArrowBarUI()

            local targetReset = math.max(0, info.CurReset + PreviewOffset)
            local totalCost = math.max(0, PreviewOffset) * info.ResetCost

            KeepCap()
            local premTxt = info.HasPremium and "PREMIUM: ON" or ("PREMIUM: OFF (" .. FormatNum(info.PremiumCost) .. ")")
            local crysTxt = (info.MyCrystals ~= nil) and ("Crystals: " .. FormatNum(info.MyCrystals)) or "Crystals: N/A"
            StatusLbl:Set(string.format("%s | %s | T%d/%d | %s", info.Title, premTxt, info.CurTier, info.MaxTiers, crysTxt))

            if PreviewOffset <= 0 then
                CostLbl:Set(string.format("Viewing Current (#%d) | 0 Crystals | %s/Reset", info.CurReset, FormatNum(info.ResetCost)))
            else
                local afford = ""
                if info.MyCrystals ~= nil then
                    afford = (info.MyCrystals >= totalCost)
                        and (" | Left: " .. FormatNum(info.MyCrystals - totalCost))
                        or (" | Need +" .. FormatNum(totalCost - info.MyCrystals))
                end
                CostLbl:Set(string.format("Reach #%d (+%d): %s Crystals%s", targetReset, PreviewOffset, FormatNum(totalCost), afford))
            end

            ExtraLbl:Set(string.format(
                "%s | Claimed F:%d P:%d | Reset Ready: %s | Seed: %d",
                info.IsSeasonal and "Seasonal" or "Weekly",
                info.ClaimedFree, info.ClaimedPrem,
                info.CanResetNow and "YES" or "NO",
                info.Seed
            ))

            local rewards = bundle.Rewards
            if type(rewards) ~= "table" then
                CostLbl:Set("Rewards fetch failed for Reset #" .. tostring(targetReset))
                ResizeRewardsContainer(0, 62)
                return
            end

            local premList = rewards.Premium or {}
            local freeList = rewards.Free or {}
            local maxTier = math.max(#premList, #freeList)

            local function getClaimTag(t, isP)
                if PreviewOffset ~= 0 then return nil end
                local claimed = isP and info.ClaimedMap.Premium[t] or info.ClaimedMap.Free[t]
                if claimed then return "CLAIMED" end
                if isP and not info.HasPremium then return "LOCKED" end
                return (info.CurTier >= t) and "READY" or "LOCKED"
            end

            local iconQueue = {}
            local count = 0
            for t = 1, maxTier do
                local pItem, fItem = premList[t], freeList[t]
                if pItem and (ActiveFilter == "All" or ActiveFilter == "Premium" or (ActiveFilter == "Dyed" and type(pItem.Dye) == "string" and #pItem.Dye > 0)) then
                    count += 1
                    BuildRewardCard(t, "Premium", pItem, count, getClaimTag(t, true), iconQueue)
                end
                if fItem and (ActiveFilter == "All" or ActiveFilter == "Free" or (ActiveFilter == "Dyed" and type(fItem.Dye) == "string" and #fItem.Dye > 0)) then
                    count += 1
                    BuildRewardCard(t, "Free", fItem, count, getClaimTag(t, false), iconQueue)
                end
            end

            ResizeRewardsContainer(count, 62)
            SpawnFastIconQueue(iconQueue, myToken)

            -- Silently pre-cache next reset (+1) in background so Next ▶ feels instant!
            local nextReset = targetReset + 1
            local nextKey = string.format("%s:%d:%d", info.EventName, info.Seed, nextReset)
            if PreviewOffset < MaxScanAhead and not RewardsCache[nextKey] then
                task.delay(0.15, function()
                    if RenderToken ~= myToken then return end
                    RunGame(function()
                        if BPSys then
                            local nr = BPSys:GetRewards(info.EventName, info.Seed, nextReset)
                            if type(nr) == "table" then RewardsCache[nextKey] = nr end
                        end
                    end)
                end)
            end
        end)

        if not okRun then
            KeepCap()
            warn("[BP Preview Error]:", errRun)
            pcall(function() StatusLbl:Set("BP Error: " .. tostring(errRun)) end)
        end
    end

    RunWhiteBlackScanner = function()
        if IsScanning then CancelScan = true return end
        if not CurrentEventName then return end

        RenderToken += 1
        local myToken = RenderToken
        IsScanning = true
        CancelScan = false

        pcall(function()
            ClearRewardsList()
            local bundle = FetchPassBundle(CurrentEventName, PreviewOffset, false)
            local info = bundle and bundle.Info
            if not info then return end

            local found = 0
            local iconQueue = {}

            for off = 1, MaxScanAhead do
                if CancelScan or RenderToken ~= myToken then break end
                local targetReset = info.CurReset + off
                KeepCap()
                CostLbl:Set(string.format("Scanning W/B: +%d/%d | Found: %d", off, MaxScanAhead, found))

                local cacheKey = string.format("%s:%d:%d", info.EventName, info.Seed, targetReset)
                local rewards = RewardsCache[cacheKey]
                if not rewards then
                    local okR, r = RunGame(function()
                        return BPSys and BPSys:GetRewards(info.EventName, info.Seed, targetReset)
                    end)
                    if okR and type(r) == "table" then
                        rewards = r
                        RewardsCache[cacheKey] = r
                    end
                end

                if rewards then
                    local pL, fL = rewards.Premium or {}, rewards.Free or {}
                    local mT = math.max(#pL, #fL)
                    for t = 1, mT do
                        for _, pair in ipairs({{"Premium", pL[t]}, {"Free", fL[t]}}) do
                            local trk, item = pair[1], pair[2]
                            if item and type(item.Dye) == "string" then
                                local kind = IsPureWhiteOrBlack(item.Dye)
                                if kind then
                                    found += 1
                                    local singleQ = {}
                                    BuildWBCard({
                                        Kind = kind, Track = trk, Tier = t,
                                        Offset = off, TargetReset = targetReset,
                                        TotalCost = off * info.ResetCost, Reward = item
                                    }, found, singleQ)
                                    ResizeRewardsContainer(found, 62)
                                    SpawnFastIconQueue(singleQ, myToken)
                                end
                            end
                        end
                    end
                end
                RunService.Heartbeat:Wait()
            end

            KeepCap()
            CostLbl:Set(string.format("W/B Scan Done (+1 to +%d) | Found: %d Matches", MaxScanAhead, found))
            ResizeRewardsContainer(found, 62)
        end)

        IsScanning = false
    end

    -- Auto-load on startup
    task.spawn(RefreshPreview, false)
end

local TargetTab = Window:CreateTab("Daily Quests")
-- local TargetTab = UtilityTab

TargetTab:CreateSection("Ultimate Auto Daily Quests V2 (Pro)")
do
    --====================================================
    -- DUNGEON HEROES | ULTIMATE AUTO DAILY QUESTS V2
    -- * Instant Event-Driven Scan & Claim (<0.15s)
    -- * Auto-Pulls Missing Food / Gem Fragments / Trash from Bank
    --   (Lowest Rarity First, Exact Count Needed, Auto-Pauses Bank Transfer)
    -- * Precious Ruby Recipe: Red -> Green -> Red -> Red (24 Frags = 6 Gems)
    -- * Nightmare (6) Routing: Last Story Dungeon for KillMob, Marthuun for Raid
    -- * Cross-Teleport Auto ON/OFF: PetKillAura, AutoMobsToggle,
    --   AutoTapChestUI, AutoPlayAgainToggle, AutoStartDungeonToggle
    --====================================================

    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local TweenService = game:GetService("TweenService")
    local HttpService = game:GetService("HttpService")
    local CoreGui = game:GetService("CoreGui")

    local Player = Players.LocalPlayer
    local Remotes = RS:WaitForChild("Remotes")
    local ItemBankRemote = Remotes:WaitForChild("ItemBankTransfer")

    local function SafeRequire(Inst)
        if not Inst then return nil end
        local ok, mod = pcall(require, Inst)
        return ok and mod or nil
    end

    local Sys = {
        Profile       = SafeRequire(RS.Systems:FindFirstChild("Profile")),
        Items         = SafeRequire(RS.Systems:FindFirstChild("Items")),
        Quests        = SafeRequire(RS.Systems:FindFirstChild("Quests")),
        DailyRewards  = SafeRequire(RS.Systems:FindFirstChild("DailyRewards")),
        ChestShop     = SafeRequire(RS.Systems:FindFirstChild("ChestShop")),
        Gemstones     = SafeRequire(RS.Systems:FindFirstChild("Gemstones")),
        StatRerolling = SafeRequire(RS.Systems:FindFirstChild("StatRerolling")),
        Pets          = SafeRequire(RS.Systems:FindFirstChild("Pets")),
        ItemSelling   = SafeRequire(RS.Systems:FindFirstChild("ItemSelling")),
        Equipment     = SafeRequire(RS.Systems:FindFirstChild("Equipment")),
        Parties       = SafeRequire(RS.Systems:FindFirstChild("Parties")),
        QueueRings    = SafeRequire(RS.Systems:FindFirstChild("QueueRings")),
        Dungeons      = SafeRequire(RS.Systems:FindFirstChild("Dungeons")),
    }

    -- ==========================================
    -- COMPACT GLASSMORPHISM NOTIFICATION (TAP TO CLOSE)
    -- ==========================================
    local function ShowQuestNotify(TitleText, SubText, AccentColor, Duration)
        task.spawn(function()
            pcall(function()
                local ShowTime = Duration or 2.8
                local ThemeColor = AccentColor or Color3.fromRGB(0, 235, 160)
                local ParentGui = (gethui and gethui()) or CoreGui or Player:WaitForChild("PlayerGui")

                local OldGui = ParentGui:FindFirstChild("DH_DailyQuestGlassNotify")
                if OldGui then OldGui:Destroy() end

                local ScreenGui = Instance.new("ScreenGui")
                ScreenGui.Name = "DH_DailyQuestGlassNotify"
                ScreenGui.IgnoreGuiInset = true
                ScreenGui.DisplayOrder = 999999
                ScreenGui.Parent = ParentGui

                local Card = Instance.new("Frame")
                Card.Size = UDim2.new(0, 315, 0, 50)
                Card.Position = UDim2.new(0.5, -157, 0, -68)
                Card.BackgroundColor3 = Color3.fromRGB(16, 20, 30)
                Card.BackgroundTransparency = 0.16
                Card.BorderSizePixel = 0
                Card.ClipsDescendants = true
                Card.Parent = ScreenGui

                local Corner = Instance.new("UICorner")
                Corner.CornerRadius = UDim.new(0, 14)
                Corner.Parent = Card

                local Stroke = Instance.new("UIStroke")
                Stroke.Color = ThemeColor
                Stroke.Thickness = 1.2
                Stroke.Transparency = 0.28
                Stroke.Parent = Card

                local Pill = Instance.new("Frame")
                Pill.Size = UDim2.new(0, 4, 0, 28)
                Pill.Position = UDim2.new(0, 9, 0.5, -14)
                Pill.BackgroundColor3 = ThemeColor
                Pill.BorderSizePixel = 0
                Pill.Parent = Card

                local PCorner = Instance.new("UICorner")
                PCorner.CornerRadius = UDim.new(1, 0)
                PCorner.Parent = Pill

                local T = Instance.new("TextLabel")
                T.Size = UDim2.new(1, -28, 0, 18)
                T.Position = UDim2.new(0, 20, 0, 6)
                T.BackgroundTransparency = 1
                T.Font = Enum.Font.GothamBold
                T.TextSize = 12
                T.TextColor3 = ThemeColor
                T.TextXAlignment = Enum.TextXAlignment.Left
                T.TextTruncate = Enum.TextTruncate.AtEnd
                T.Text = tostring(TitleText)
                T.Parent = Card

                local S = Instance.new("TextLabel")
                S.Size = UDim2.new(1, -28, 0, 16)
                S.Position = UDim2.new(0, 20, 0, 25)
                S.BackgroundTransparency = 1
                S.Font = Enum.Font.GothamMedium
                S.TextSize = 11
                S.TextColor3 = Color3.fromRGB(224, 232, 246)
                S.TextXAlignment = Enum.TextXAlignment.Left
                S.TextTruncate = Enum.TextTruncate.AtEnd
                S.Text = tostring(SubText)
                S.Parent = Card

                local BarBg = Instance.new("Frame")
                BarBg.Size = UDim2.new(1, 0, 0, 2)
                BarBg.Position = UDim2.new(0, 0, 1, -2)
                BarBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                BarBg.BackgroundTransparency = 0.85
                BarBg.BorderSizePixel = 0
                BarBg.Parent = Card

                local BarFill = Instance.new("Frame")
                BarFill.Size = UDim2.new(1, 0, 1, 0)
                BarFill.BackgroundColor3 = ThemeColor
                BarFill.BorderSizePixel = 0
                BarFill.Parent = BarBg

                local DismissBtn = Instance.new("TextButton")
                DismissBtn.Size = UDim2.new(1, 0, 1, 0)
                DismissBtn.BackgroundTransparency = 1
                DismissBtn.Text = ""
                DismissBtn.ZIndex = 10
                DismissBtn.Parent = Card

                local Closed = false
                local function CloseNow()
                    if Closed then return end
                    Closed = true
                    if Card and Card.Parent then
                        local out = TweenService:Create(Card, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Position = UDim2.new(0.5, -157, 0, -68),
                            BackgroundTransparency = 1
                        })
                        out:Play()
                        out.Completed:Wait()
                    end
                    if ScreenGui and ScreenGui.Parent then ScreenGui:Destroy() end
                end

                DismissBtn.Activated:Connect(CloseNow)
                DismissBtn.MouseButton1Click:Connect(CloseNow)

                TweenService:Create(Card, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, -157, 0, 14)
                }):Play()
                TweenService:Create(BarFill, TweenInfo.new(ShowTime, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(0, 0, 1, 0)
                }):Play()

                task.wait(ShowTime)
                CloseNow()
            end)
        end)
    end

    -- ==========================================
    -- CONFIG, STATE & FLAG CONTROLLER
    -- ==========================================
    local Cfg = {
        MasterEnabled      = false,
        AutoClaimEnabled   = true,
        IncludeWeeklyClaim = true,
        DoLobbyQuests      = true,
        AutoPullFromBank   = true,
        DoTravelStuds      = true,
        AllowSpendKeys     = true,
        AllowSpendDust     = true,
        DoDungeonQueue     = true,
        AllowRaidQueue     = true,
        AllowEventQueue    = true,
        AutoManageCombat   = true,
        MaxSafeTrashRarity = 3,
        TargetDailyGoal    = 10,
    }

    local State = {
        Busy = false,
        ClaimBusy = false,
        ManualOnce = false,
        FailedCooldown = {},
        LastQueueAttempt = 0,
        StatusLabel = nil,
        HookedQuestObjs = {},
    }

    -- Exact Flag Names from SidDungeonHeroes/SavedConfig.json
    local CombatFlags = {
        "PetKillAura",
        "AutoMobsToggle",
        "AutoTapChestUI",
        "AutoPlayAgainToggle",
        "AutoStartDungeonToggle",
    }

    local MARKER_FOLDER = "SidDungeonHeroes"
    local MARKER_FILE   = MARKER_FOLDER .. "/.daily_combat_state.json"

    local function SetStatus(Msg)
        if State.StatusLabel and State.StatusLabel.Set then
            pcall(function() State.StatusLabel:Set("Status: " .. tostring(Msg)) end)
        end
    end

    local function GetProfile()
        return Sys.Profile and Sys.Profile:GetProfile(Player) or nil
    end

    local function IsInLobby()
        return (workspace:FindFirstChild("QueueRings") ~= nil) or (workspace:FindFirstChild("MenuRings") ~= nil)
    end

    -- Direct UI Flag Getter / Setter (Works with Sid Ultimate / Rayfield)
    local function GetUIFlag(FlagName)
        local lib = Rayfield or _G.Rayfield
        if lib and lib.Flags and lib.Flags[FlagName] then
            return lib.Flags[FlagName].CurrentValue
        end
        return nil
    end

    local function SetUIFlag(FlagName, Value)
        local lib = Rayfield or _G.Rayfield
        if lib and lib.Flags and lib.Flags[FlagName] and lib.Flags[FlagName].Set then
            if lib.Flags[FlagName].CurrentValue ~= Value then
                pcall(function() lib.Flags[FlagName]:Set(Value) end)
            end
            return true
        end
        return false
    end

    -- Cross-Teleport Combat Flag Persistence (Auto ON -> Auto OFF)
    local function ReadCombatMarker()
        if not (isfile and readfile) then return nil end
        local okE, exists = pcall(isfile, MARKER_FILE)
        if not (okE and exists) then return nil end
        local okR, raw = pcall(readfile, MARKER_FILE)
        if not (okR and type(raw) == "string") then return nil end
        local okJ, dec = pcall(function() return HttpService:JSONDecode(raw) end)
        return (okJ and type(dec) == "table") and dec or nil
    end

    local function WriteCombatMarker(Data)
        if not writefile then return end
        pcall(function()
            if makefolder and isfolder and not isfolder(MARKER_FOLDER) then
                makefolder(MARKER_FOLDER)
            end
            writefile(MARKER_FILE, HttpService:JSONEncode(Data))
        end)
    end

    local function ClearCombatMarker()
        if delfile and isfile then
            pcall(function()
                if isfile(MARKER_FILE) then delfile(MARKER_FILE) end
            end)
        end
    end

    local function ActivateQuestCombatFlags(QuestId, NeedMultiRun)
        if not Cfg.AutoManageCombat then return end
        WriteCombatMarker({
            active = true,
            questId = tostring(QuestId or ""),
            startedAt = os.time(),
        })
        SetUIFlag("PetKillAura", true)
        SetUIFlag("AutoMobsToggle", true)
        SetUIFlag("AutoTapChestUI", true)
        SetUIFlag("AutoStartDungeonToggle", true)
        SetUIFlag("AutoPlayAgainToggle", NeedMultiRun == true)

        -- Force immediate save before dungeon teleport!
        local lib = Rayfield or _G.Rayfield
        if lib and lib.SaveConfiguration then
            pcall(function() lib:SaveConfiguration(nil, true) end)
        end
    end

    local function DeactivateQuestCombatFlags(ForceOff)
        local Marker = ReadCombatMarker()
        if not Marker and not ForceOff then return end

        for _, FlagName in ipairs(CombatFlags) do
            SetUIFlag(FlagName, false)
        end
        ClearCombatMarker()

        local lib = Rayfield or _G.Rayfield
        if lib and lib.SaveConfiguration then
            pcall(function() lib:SaveConfiguration(nil, true) end)
        end
    end

    -- Safely pauses user's Auto Bank Transfer while pulling Food / Gem Fragments from Bank
    local function WithBankPaused(CallbackFn)
        local WasBankOn = (GetUIFlag("DH_BankMasterToggle") == true)
        if WasBankOn then
            SetUIFlag("DH_BankMasterToggle", false)
            task.wait(0.25)
        end

        local ok, res = pcall(CallbackFn)

        if WasBankOn then
            task.wait(0.2)
            SetUIFlag("DH_BankMasterToggle", true)
        end
        return ok and res or false
    end

    -- ==========================================
    -- LIVE QUEST READER & FAST PROGRESS WAITER
    -- ==========================================
    local function ReadQuests(TrackFilter)
        local List = {}
        local Profile = GetProfile()
        local QV2 = Profile and Profile:FindFirstChild("Quests_V2")
        if not QV2 then return List, 0, 0 end

        local ActiveFolder = QV2:FindFirstChild("ActiveQuests")
        local ClaimedFolder = QV2:FindFirstChild("ClaimedQuests")
        local DailyComp = QV2:FindFirstChild("DailyCompleted") and QV2.DailyCompleted.Value or 0
        local WeeklyComp = QV2:FindFirstChild("WeeklyCompleted") and QV2.WeeklyCompleted.Value or 0
        if not ActiveFolder then return List, DailyComp, WeeklyComp end

        for _, ValObj in ipairs(ActiveFolder:GetChildren()) do
            if ValObj:IsA("IntValue") or ValObj:IsA("NumberValue") then
                local QId = tostring(ValObj:GetAttribute("QuestId") or ValObj.Name)
                local Track = tostring(ValObj:GetAttribute("TrackType") or "Daily")

                if not TrackFilter or Track == TrackFilter then
                    local Goal = tonumber(ValObj:GetAttribute("Goal")) or 1
                    local Progress = tonumber(ValObj.Value) or 0
                    local ClaimKey = Track .. ":" .. QId
                    local Claimed = (ClaimedFolder and ClaimedFolder:FindFirstChild(ClaimKey) ~= nil)
                    local Completed = (Progress >= Goal) or Claimed

                    table.insert(List, {
                        ValObj             = ValObj,
                        Id                 = QId,
                        TrackType          = Track,
                        Title              = tostring(ValObj:GetAttribute("Title") or QId),
                        Description        = tostring(ValObj:GetAttribute("Description") or ""),
                        Objective          = tostring(ValObj:GetAttribute("Objective") or ""),
                        Goal               = Goal,
                        Progress           = Progress,
                        Completed          = Completed,
                        Claimed            = Claimed,
                        SortOrder          = tonumber(ValObj:GetAttribute("SortOrder")) or 50,
                        RolledStoryDungeon = ValObj:GetAttribute("RolledStoryDungeon"),
                        MinDifficulty      = tonumber(ValObj:GetAttribute("MinDifficulty")) or 1,
                        DungeonType        = ValObj:GetAttribute("DungeonType"),
                        TargetDungeon      = ValObj:GetAttribute("TargetDungeon"),
                        TargetMobSubstring = ValObj:GetAttribute("TargetMobSubstring"),
                    })
                end
            end
        end

        table.sort(List, function(a, b) return a.SortOrder < b.SortOrder end)
        return List, DailyComp, WeeklyComp
    end

    local function WaitQuestAdvance(ValObj, OldVal, Timeout)
        local Start = os.clock()
        local Limit = Timeout or 1.2
        while os.clock() - Start < Limit do
            if not ValObj or not ValObj.Parent then return true end
            if (tonumber(ValObj.Value) or 0) > OldVal then
                return true
            end
            task.wait(0.05)
        end
        return false
    end

    -- ==========================================
    -- INSTANT AUTO-CLAIM ENGINE (EVENT-DRIVEN)
    -- ==========================================
    local function RunAutoClaims(SilentIfZero)
        if not Cfg.AutoClaimEnabled or State.ClaimBusy then return 0 end
        State.ClaimBusy = true
        local ClaimedCount = 0

        pcall(function()
            local Profile = GetProfile()
            local QV2 = Profile and Profile:FindFirstChild("Quests_V2")

            if QV2 and Sys.Quests then
                local AllQuests, DailyComp, WeeklyComp = ReadQuests(nil)
                for _, Q in ipairs(AllQuests) do
                    if Q.Completed and not Q.Claimed then
                        if Q.TrackType == "Daily" or (Cfg.IncludeWeeklyClaim and Q.TrackType == "Weekly") then
                            pcall(function() Sys.Quests:ClaimQuest(Q.Id) end)
                            ClaimedCount = ClaimedCount + 1
                            if Q.TrackType == "Daily" then DailyComp = DailyComp + 1 else WeeklyComp = WeeklyComp + 1 end
                            task.wait(0.08)
                        end
                    end
                end

                local ClaimedMilestones = QV2:FindFirstChild("ClaimedMilestones")
                for _, Th in ipairs({2, 4, 6, 8, 10}) do
                    if DailyComp >= Th and not (ClaimedMilestones and ClaimedMilestones:FindFirstChild("Milestone:Daily:" .. tostring(Th))) then
                        pcall(function() Sys.Quests:ClaimMilestone("Daily", Th) end)
                        ClaimedCount = ClaimedCount + 1
                        task.wait(0.08)
                    end
                    if Cfg.IncludeWeeklyClaim and WeeklyComp >= Th and not (ClaimedMilestones and ClaimedMilestones:FindFirstChild("Milestone:Weekly:" .. tostring(Th))) then
                        pcall(function() Sys.Quests:ClaimMilestone("Weekly", Th) end)
                        ClaimedCount = ClaimedCount + 1
                        task.wait(0.08)
                    end
                end
            end

            if Sys.DailyRewards then
                local okS, st = pcall(function() return Sys.DailyRewards:GetState() end)
                if okS and type(st) == "table" and st.CanClaim == true and tonumber(st.ClaimIndex) then
                    pcall(function() Sys.DailyRewards:ClaimDay(st.ClaimIndex) end)
                    ClaimedCount = ClaimedCount + 1
                end
            end

            local DailyFolder = Profile and Profile:FindFirstChild("DailyQuests")
            local CrystFlag = DailyFolder and DailyFolder:FindFirstChild("DailyCrystalsClaimed")
            if CrystFlag and CrystFlag.Value == false then
                local CryRemote = Remotes:FindFirstChild("ClaimFreeCrystals")
                if CryRemote then
                    pcall(function() CryRemote:FireServer() end)
                    ClaimedCount = ClaimedCount + 1
                end
            end
        end)

        if ClaimedCount > 0 then
            ShowQuestNotify(
                "Instant Claimed " .. tostring(ClaimedCount) .. " Reward(s)!",
                "Quests / Milestones / Calendar collected",
                Color3.fromRGB(0, 235, 160),
                2.5
            )
        end

        State.ClaimBusy = false
        return ClaimedCount
    end

    -- Attach real-time listeners to ActiveQuests so claims happen in <0.15s!
    local function HookQuestChangeListeners()
        local Profile = GetProfile()
        local QV2 = Profile and Profile:FindFirstChild("Quests_V2")
        local ActiveFolder = QV2 and QV2:FindFirstChild("ActiveQuests")
        if not ActiveFolder then return end

        local function HookOne(ValObj)
            if State.HookedQuestObjs[ValObj] then return end
            if not (ValObj:IsA("IntValue") or ValObj:IsA("NumberValue")) then return end
            State.HookedQuestObjs[ValObj] = true

            ValObj.Changed:Connect(function(NewVal)
                local Goal = tonumber(ValObj:GetAttribute("Goal")) or 1
                if (tonumber(NewVal) or 0) >= Goal then
                    if Cfg.AutoClaimEnabled then
                        task.spawn(RunAutoClaims)
                    end
                    -- If we're inside a dungeon and this was our active tracked combat quest, disable Auto Play Again immediately!
                    local Marker = ReadCombatMarker()
                    local QId = tostring(ValObj:GetAttribute("QuestId") or ValObj.Name)
                    if Marker and Marker.active and Marker.questId == QId and not IsInLobby() then
                        SetUIFlag("AutoPlayAgainToggle", false)
                    end
                end
            end)
        end

        for _, Child in ipairs(ActiveFolder:GetChildren()) do
            HookOne(Child)
        end
        ActiveFolder.ChildAdded:Connect(HookOne)
    end

    -- ==========================================
    -- ITEM INSPECTORS & BANK AUTO-PULL ENGINE
    -- ==========================================
    local function GetItemUID(Item, FallbackKey)
        if typeof(Item) == "Instance" then
            local u = Item:GetAttribute("ItemUid") or Item:GetAttribute("Uid") or Item:GetAttribute("UID")
            if type(u) == "string" and #u > 0 then return u end
        end
        local ok1, u1 = pcall(function() return Sys.Items:GetItemUid(Item) end)
        if ok1 and type(u1) == "string" and #u1 > 0 then return u1 end
        if type(Item) == "table" then
            local u = Item.ItemUid or Item.uid or Item.UID or Item.Uid
            if type(u) == "string" and #u > 0 then return u end
        end
        local ok2, ref = pcall(function() return Sys.Items:ItemRefForRemote(Item) end)
        if ok2 and type(ref) == "string" and #ref > 0 then return ref end
        return (type(FallbackKey) == "string" and #FallbackKey > 0) and FallbackKey or nil
    end

    local function GetItemIdAndData(Item)
        local ID = nil
        pcall(function() ID = Sys.Items:GetItemId(Item) end)
        if not ID then
            if typeof(Item) == "Instance" then ID = Item.Name
            elseif type(Item) == "table" then ID = Item.id or Item.Id or Item.ItemId or Item.itemId or Item.Name end
        end
        if not ID then return nil, nil end
        local ok, Data = pcall(function() return Sys.Items:GetItemData(ID) end)
        if ok and type(Data) == "table" then return ID, Data end
        return ID, nil
    end

    local function GetSafeRarity(Item)
        local ok, r = pcall(function() return Sys.Items:GetRarity(Item) end)
        if ok and tonumber(r) then return tonumber(r) end
        if typeof(Item) == "Instance" and Item:FindFirstChild("Rarity") then
            return tonumber(Item.Rarity.Value) or 99
        elseif type(Item) == "table" and tonumber(Item.rarity or Item.Rarity) then
            return tonumber(Item.rarity or Item.Rarity)
        end
        return 99
    end

    local function GetSafeLevel(Item)
        local ok, l = pcall(function() return Sys.Items:GetLevel(Item) end)
        if ok and tonumber(l) then return tonumber(l) end
        if typeof(Item) == "Instance" and Item:FindFirstChild("Level") then
            return tonumber(Item.Level.Value) or 1
        elseif type(Item) == "table" and tonumber(Item.level or Item.Level) then
            return tonumber(Item.level or Item.Level)
        end
        return 1
    end

    local function GetItemCount(Item)
        if typeof(Item) == "Instance" then
            local c = Item:FindFirstChild("Count")
            return c and math.max(1, tonumber(c.Value) or 1) or 1
        elseif type(Item) == "table" then
            return math.max(1, tonumber(Item.count or Item.Count) or 1)
        end
        return 1
    end

    local function IsItemFavoritedOrLocked(Item)
        local okFav, isFav = pcall(function() return Sys.Items:ItemIsFavorited(Item) end)
        if okFav and isFav == true then return true end
        if typeof(Item) == "Instance" then
            for _, Key in ipairs({"Favorite", "Favorited", "Starred", "Locked", "Sealed"}) do
                local c = Item:FindFirstChild(Key)
                if c and (not c:IsA("ValueBase") or c.Value == true) then return true end
                if Item:GetAttribute(Key) == true then return true end
            end
        elseif type(Item) == "table" then
            if Item.favorite or Item.Favorite or Item.favorited or Item.Favorited or Item.starred or Item.Starred or Item.sealed or Item.Sealed then
                return true
            end
        end
        return false
    end

    local function IsProtectedGear(Item)
        if not Item then return true end
        local Rarity = GetSafeRarity(Item)
        if Rarity == 8 or Rarity > Cfg.MaxSafeTrashRarity then return true end
        if IsItemFavoritedOrLocked(Item) then return true end

        if typeof(Item) == "Instance" then
            if Item:FindFirstChild("Gem") then return true end
            for _, Child in ipairs(Item:GetChildren()) do
                if string.find(Child.Name, "^GearPreset") then return true end
            end
            local Stats = Item:FindFirstChild("Stats")
            if Stats then
                local counts = {}
                for _, st in ipairs(Stats:GetChildren()) do
                    counts[st.Name] = (counts[st.Name] or 0) + 1
                    if counts[st.Name] >= 4 then return true end
                end
            end
        elseif type(Item) == "table" then
            if Item.gem or Item.Gem or Item.GearPreset1 or Item.GearPreset2 or Item.GearPreset3 or Item.presets then
                return true
            end
        end
        return false
    end

    local function GetRawBankItems()
        local List, Seen = {}, {}
        local function Add(Item, Key)
            if not Item then return end
            if typeof(Item) == "Instance" and Item:IsA("Folder") then return end
            local UID = GetItemUID(Item, Key)
            if UID and not Seen[UID] then
                Seen[UID] = true
                table.insert(List, {Item = Item, UID = UID})
            end
        end

        local ok1, T1 = pcall(function() return Sys.Items:GetTableItems(Player, "ItemBank") end)
        if ok1 and type(T1) == "table" then
            for k, v in pairs(T1) do Add(v, k) end
        end

        local ok2, Rec = pcall(function() return Sys.Items:GetRecordContainer(Player, "ItemBank") end)
        if ok2 and type(Rec) == "table" then
            local Sub = Rec.Items or Rec.Records or Rec
            if type(Sub) == "table" then
                for k, v in pairs(Sub) do
                    if type(v) == "table" or typeof(v) == "Instance" then Add(v, k) end
                end
            end
        end

        local Profile = GetProfile()
        local BFolder = Profile and Profile:FindFirstChild("ItemBank")
        if BFolder then
            for _, c in ipairs(BFolder:GetChildren()) do Add(c, nil) end
        end

        return List
    end

    -- Pulls EXACT needed amount of lowest-rarity matching items from Bank -> Inventory
    local function PullLowestRarityFromBank(NeedCount, MatcherFn)
        if not Cfg.AutoPullFromBank or NeedCount <= 0 then return 0 end

        local BankEntries = {}
        for _, Raw in ipairs(GetRawBankItems()) do
            if not IsItemFavoritedOrLocked(Raw.Item) then
                local ID, Data = GetItemIdAndData(Raw.Item)
                if ID and Data and MatcherFn(Raw.Item, ID, Data) then
                    table.insert(BankEntries, {
                        UID    = Raw.UID,
                        Rarity = GetSafeRarity(Raw.Item),
                        Level  = GetSafeLevel(Raw.Item),
                        Count  = GetItemCount(Raw.Item),
                    })
                end
            end
        end

        if #BankEntries == 0 then return 0 end

        -- Always pick LOWEST rarity first!
        table.sort(BankEntries, function(a, b)
            if a.Rarity ~= b.Rarity then return a.Rarity < b.Rarity end
            if a.Level ~= b.Level then return a.Level < b.Level end
            return a.Count < b.Count
        end)

        local PulledUIDs = {}
        local PulledUnits = 0

        for _, Entry in ipairs(BankEntries) do
            if PulledUnits >= NeedCount then break end
            table.insert(PulledUIDs, Entry.UID)
            PulledUnits = PulledUnits + Entry.Count
            ItemBankRemote:FireServer(Entry.UID)
            task.wait(0.08)
        end

        if #PulledUIDs == 0 then return 0 end

        -- Wait briefly until pulled UIDs arrive in Profile.Inventory
        local Profile = GetProfile()
        local Inv = Profile and Profile:FindFirstChild("Inventory")
        local StartWait = os.clock()
        while Inv and (os.clock() - StartWait < 1.5) do
            local FoundAll = true
            for _, UID in ipairs(PulledUIDs) do
                local Present = false
                for _, Child in ipairs(Inv:GetChildren()) do
                    if GetItemUID(Child, nil) == UID then
                        Present = true
                        break
                    end
                end
                if not Present then FoundAll = false; break end
            end
            if FoundAll then break end
            task.wait(0.06)
        end

        return PulledUnits
    end

    -- ==========================================
    -- FRAGMENT CLASSIFIERS (PRECIOUS RUBY: RED-GREEN-RED-RED)
    -- ==========================================
    local function IsRawGemFragment(ID, Data)
        if type(Data) ~= "table" then return false end
        local Cat = string.lower(tostring(Data.Category or ""))
        if Cat == "refined gem" then return false end
        local LowId = string.lower(tostring(ID or ""))
        local LowDisp = string.lower(tostring(Data.DisplayName or ""))
        return (Cat == "gem" or Cat == "gemstone" or string.find(Cat, "gem", 1, true) or string.find(LowId, "gem", 1, true) or string.find(LowDisp, "fragment", 1, true))
    end

    local function IsRedFragment(ID, Data)
        if not IsRawGemFragment(ID, Data) then return false end
        local Combined = string.lower(tostring(ID or "") .. " " .. tostring(Data.DisplayName or ""))
        return (string.find(Combined, "red", 1, true) ~= nil) or (string.find(Combined, "ruby", 1, true) ~= nil)
    end

    local function IsGreenFragment(ID, Data)
        if not IsRawGemFragment(ID, Data) then return false end
        local Combined = string.lower(tostring(ID or "") .. " " .. tostring(Data.DisplayName or ""))
        return (string.find(Combined, "green", 1, true) ~= nil) or (string.find(Combined, "emerald", 1, true) ~= nil)
    end

    local function CollectInventoryMatching(MatcherFn)
        local Profile = GetProfile()
        local Inv = Profile and Profile:FindFirstChild("Inventory")
        local Out, TotalUnits = {}, 0
        if not Inv then return Out, 0 end

        for _, Item in ipairs(Inv:GetChildren()) do
            if not IsItemFavoritedOrLocked(Item) then
                local ID, Data = GetItemIdAndData(Item)
                if ID and Data and MatcherFn(Item, ID, Data) then
                    local Cnt = GetItemCount(Item)
                    TotalUnits = TotalUnits + Cnt
                    table.insert(Out, {Item = Item, Rarity = GetSafeRarity(Item), Level = GetSafeLevel(Item), Count = Cnt})
                end
            end
        end

        table.sort(Out, function(a, b)
            if a.Rarity ~= b.Rarity then return a.Rarity < b.Rarity end
            return a.Level < b.Level
        end)
        return Out, TotalUnits
    end

    -- ==========================================
    -- LOBBY QUEST HANDLERS (AUTO-PULL FROM BANK INCLUDED!)
    -- ==========================================
    local Handlers = {}

    -- 1. EatFood (Auto-Pulls Exact Missing Count of Lowest-Rarity Food from Bank!)
    Handlers.EatFood = function(Q)
        return WithBankPaused(function()
            local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            local function FoodMatcher(_, _, Data)
                return Data.Category == "Food" or Data.Type == "Food"
            end

            local Foods, HaveUnits = CollectInventoryMatching(FoodMatcher)
            if HaveUnits < Need then
                SetStatus("Pulling " .. tostring(Need - HaveUnits) .. " low-rarity Food from Bank...")
                PullLowestRarityFromBank(Need - HaveUnits, FoodMatcher)
                Foods, HaveUnits = CollectInventoryMatching(FoodMatcher)
            end
            if HaveUnits == 0 then return false end

            local EquipFoodRemote = Remotes:FindFirstChild("EquipFood")
            local Worked = false

            for _ = 1, Need do
                if not Cfg.MasterEnabled and not State.ManualOnce then break end
                if (tonumber(Q.ValObj.Value) or 0) >= Q.Goal then break end

                Foods = CollectInventoryMatching(FoodMatcher)
                local Target = Foods[1] and Foods[1].Item
                if not Target then break end

                local Before = tonumber(Q.ValObj.Value) or 0
                if Sys.Equipment and type(Sys.Equipment.EquipFood) == "function" then
                    pcall(function() Sys.Equipment:EquipFood(Player, Target) end)
                elseif EquipFoodRemote then
                    pcall(function() EquipFoodRemote:FireServer(Sys.Items:ItemRefForRemote(Target)) end)
                end

                if WaitQuestAdvance(Q.ValObj, Before, 1.2) then
                    Worked = true
                else
                    break
                end
                task.wait(0.12)
            end
            return Worked
        end)
    end

    -- 2. CraftGem (Precious Ruby Recipe: Red - Green - Red - Red | Auto-Pulls 3x Red + 1x Green per Gem!)
    Handlers.CraftGem = function(Q)
        if not Sys.Gemstones then return false end
        return WithBankPaused(function()
            local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            local NeedRed = Need * 3
            local NeedGreen = Need * 1

            local function RedMatch(_, id, data) return IsRedFragment(id, data) end
            local function GreenMatch(_, id, data) return IsGreenFragment(id, data) end

            local Reds, HaveRed = CollectInventoryMatching(RedMatch)
            local Greens, HaveGreen = CollectInventoryMatching(GreenMatch)

            if HaveRed < NeedRed then
                SetStatus("Pulling " .. tostring(NeedRed - HaveRed) .. " Red Fragments from Bank...")
                PullLowestRarityFromBank(NeedRed - HaveRed, RedMatch)
            end
            if HaveGreen < NeedGreen then
                SetStatus("Pulling " .. tostring(NeedGreen - HaveGreen) .. " Green Fragments from Bank...")
                PullLowestRarityFromBank(NeedGreen - HaveGreen, GreenMatch)
            end

            local Worked = false
            for _ = 1, Need do
                if not Cfg.MasterEnabled and not State.ManualOnce then break end
                if (tonumber(Q.ValObj.Value) or 0) >= Q.Goal then break end

                Reds, HaveRed = CollectInventoryMatching(RedMatch)
                Greens, HaveGreen = CollectInventoryMatching(GreenMatch)
                if HaveRed < 3 or HaveGreen < 1 then break end

                -- Build 3 Red refs (handles both stacked Count>=3 and 3 separate Count=1 instances!)
                local RedRefs = {}
                for _, entry in ipairs(Reds) do
                    for _ = 1, entry.Count do
                        table.insert(RedRefs, entry.Item)
                        if #RedRefs == 3 then break end
                    end
                    if #RedRefs == 3 then break end
                end

                local GreenRef = Greens[1] and Greens[1].Item
                if #RedRefs < 3 or not GreenRef then break end

                -- Exact Precious Ruby order: Red -> Green -> Red -> Red
                local Batch = {RedRefs[1], GreenRef, RedRefs[2], RedRefs[3]}
                local Before = tonumber(Q.ValObj.Value) or 0
                pcall(function() Sys.Gemstones:CraftGem(Player, Batch, 1) end)

                if WaitQuestAdvance(Q.ValObj, Before, 1.5) then
                    Worked = true
                else
                    break
                end
                task.wait(0.15)
            end

            -- Fallback: if still incomplete, try 4x Refined Gem merge
            if (tonumber(Q.ValObj.Value) or 0) < Q.Goal then
                if Handlers.UpgradeGem(Q) then Worked = true end
            end
            return Worked
        end)
    end

    -- 3. UpgradeGem (4x Same Refined Gem Merge — Auto-Pulls lowest rarity from Bank if needed!)
    Handlers.UpgradeGem = function(Q)
        if not Sys.Gemstones then return false end
        return WithBankPaused(function()
            local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            local function RefGemMatch(_, _, Data) return Data.Category == "Refined Gem" end

            local RefGems, HaveCount = CollectInventoryMatching(RefGemMatch)
            if HaveCount < Need * 4 then
                PullLowestRarityFromBank((Need * 4) - HaveCount, RefGemMatch)
                RefGems = CollectInventoryMatching(RefGemMatch)
            end

            local Groups = {}
            for _, Entry in ipairs(RefGems) do
                if Entry.Rarity <= math.max(Cfg.MaxSafeTrashRarity, 4) then
                    local ID = GetItemIdAndData(Entry.Item)
                    local Key = tostring(ID) .. "|" .. tostring(Entry.Rarity)
                    Groups[Key] = Groups[Key] or {}
                    table.insert(Groups[Key], Entry.Item)
                end
            end

            local Worked = false
            for _, Group in pairs(Groups) do
                while #Group >= 4 and (tonumber(Q.ValObj.Value) or 0) < Q.Goal do
                    local Batch = {table.remove(Group, 1), table.remove(Group, 1), table.remove(Group, 1), table.remove(Group, 1)}
                    local Before = tonumber(Q.ValObj.Value) or 0
                    pcall(function() Sys.Gemstones:CraftGem(Player, Batch, 1) end)
                    if WaitQuestAdvance(Q.ValObj, Before, 1.5) then
                        Worked = true
                    else
                        return Worked
                    end
                    task.wait(0.15)
                end
            end
            return Worked
        end)
    end

    -- 4. UsePotion
    Handlers.UsePotion = function(Q)
        local PotRemote = Remotes:FindFirstChild("UsePotion")
        if not PotRemote then return false end
        local Before = tonumber(Q.ValObj.Value) or 0
        pcall(function() PotRemote:FireServer() end)
        return WaitQuestAdvance(Q.ValObj, Before, 1.3)
    end

    -- 5. EquipNecklace (Swaps & Restores Original Necklace!)
    Handlers.EquipNecklace = function(Q)
        return WithBankPaused(function()
            local Profile = GetProfile()
            local Equipped = Profile and Profile:FindFirstChild("Equipped")
            local OrigNecklace = Equipped and Equipped:FindFirstChild("Necklace") and Equipped.Necklace:GetChildren()[1]

            local function NeckMatch(_, _, Data) return Data.Category == "Necklace" end
            local Necks = CollectInventoryMatching(NeckMatch)
            if #Necks == 0 then
                PullLowestRarityFromBank(1, NeckMatch)
                Necks = CollectInventoryMatching(NeckMatch)
            end
            local Picked = Necks[1] and Necks[1].Item
            if not Picked then return false end

            local EquipNeckRemote = Remotes:FindFirstChild("EquipNecklace")
            local function DoEquip(ItemObj)
                if Sys.Equipment and type(Sys.Equipment.EquipNecklace) == "function" then
                    pcall(function() Sys.Equipment:EquipNecklace(Player, ItemObj) end)
                elseif EquipNeckRemote then
                    pcall(function() EquipNeckRemote:FireServer(Sys.Items:ItemRefForRemote(ItemObj)) end)
                end
            end

            local Before = tonumber(Q.ValObj.Value) or 0
            DoEquip(Picked)
            local ok = WaitQuestAdvance(Q.ValObj, Before, 1.4)
            if OrigNecklace and OrigNecklace.Parent then
                task.wait(0.2)
                DoEquip(OrigNecklace)
            end
            return ok
        end)
    end

    -- 6. EquipCosmetic
    Handlers.EquipCosmetic = function(Q)
        local okC, CosTbl = pcall(function() return Sys.Items:GetTableItems(Player, "Cosmetics") end)
        if not okC or type(CosTbl) ~= "table" then return false end
        for _, Item in pairs(CosTbl) do
            local _, Data = GetItemIdAndData(Item)
            if Data and (Data.Type == "ShirtCosmetic" or Data.Type == "PantsCosmetic") then
                local Before = tonumber(Q.ValObj.Value) or 0
                local CosRemote = Remotes:FindFirstChild("EquipCosmetic")
                if Sys.Equipment and type(Sys.Equipment.EquipCosmetic) == "function" then
                    pcall(function() Sys.Equipment:EquipCosmetic(Player, Item, Data.Type) end)
                elseif CosRemote then
                    pcall(function() CosRemote:FireServer(Sys.Items:ItemRefForRemote(Item), Data.Type) end)
                end
                return WaitQuestAdvance(Q.ValObj, Before, 1.5)
            end
        end
        return false
    end

    -- 7. SellItem (Low-Rarity Trash Only, Pulls Exact Count from Bank if needed!)
    Handlers.SellItem = function(Q)
        if not Sys.ItemSelling then return false end
        return WithBankPaused(function()
            local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            local function TrashMatch(Item, _, Data)
                return (Data.Category == "Weapon" or Data.Category == "Armor") and not IsProtectedGear(Item)
            end

            local TrashList = CollectInventoryMatching(TrashMatch)
            if #TrashList < Need then
                PullLowestRarityFromBank(Need - #TrashList, TrashMatch)
                TrashList = CollectInventoryMatching(TrashMatch)
            end
            if #TrashList == 0 then return false end

            local ToSell = {}
            for i = 1, math.min(Need, #TrashList) do
                table.insert(ToSell, TrashList[i].Item)
            end

            local Before = tonumber(Q.ValObj.Value) or 0
            pcall(function() Sys.ItemSelling:SellItem(Player, ToSell, {}) end)
            return WaitQuestAdvance(Q.ValObj, Before, 1.6)
        end)
    end

    -- 8. RerollStats (Trash Gear + Always KeepStats!)
    Handlers.RerollStats = function(Q)
        if not Sys.StatRerolling then return false end
        return WithBankPaused(function()
            local function TrashMatch(Item, _, Data)
                return (Data.Category == "Weapon" or Data.Category == "Armor") and not IsProtectedGear(Item)
            end

            local TrashList = CollectInventoryMatching(TrashMatch)
            if #TrashList == 0 then
                PullLowestRarityFromBank(1, TrashMatch)
                TrashList = CollectInventoryMatching(TrashMatch)
            end
            local Trash = TrashList[1] and TrashList[1].Item
            if not Trash then return false end

            local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            local Worked = false

            for _ = 1, Need do
                if not Cfg.MasterEnabled and not State.ManualOnce then break end
                local Before = tonumber(Q.ValObj.Value) or 0
                local okR, res = pcall(function() return Sys.StatRerolling:GetNewStats(Player, Trash, {}) end)
                task.wait(0.12)
                pcall(function() Sys.StatRerolling:KeepStats(Player) end)
                if okR and res and WaitQuestAdvance(Q.ValObj, Before, 1.4) then
                    Worked = true
                else
                    break
                end
                task.wait(0.15)
            end
            return Worked
        end)
    end

    -- 9. InfuseGem (Trash Gear + Lowest-Rarity Refined Gem)
    Handlers.InfuseGem = function(Q)
        if not Sys.Gemstones then return false end
        return WithBankPaused(function()
            local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            local function GearMatch(Item, _, Data)
                return (Data.Category == "Weapon" or Data.Category == "Armor") and not IsProtectedGear(Item)
            end
            local function GemMatch(Item, _, Data)
                return Data.Category == "Refined Gem" and GetSafeRarity(Item) <= 2
            end

            local Gears = CollectInventoryMatching(GearMatch)
            local Gems = CollectInventoryMatching(GemMatch)
            if #Gears < Need then PullLowestRarityFromBank(Need - #Gears, GearMatch) end
            if #Gems < Need then PullLowestRarityFromBank(Need - #Gems, GemMatch) end

            local Worked = false
            for _ = 1, Need do
                if not Cfg.MasterEnabled and not State.ManualOnce then break end
                Gears = CollectInventoryMatching(GearMatch)
                Gems = CollectInventoryMatching(GemMatch)
                if not (Gears[1] and Gems[1]) then break end

                local Before = tonumber(Q.ValObj.Value) or 0
                pcall(function() Sys.Gemstones:EquipGem(Player, Gears[1].Item, Gems[1].Item) end)
                if WaitQuestAdvance(Q.ValObj, Before, 1.5) then Worked = true else break end
                task.wait(0.18)
            end
            return Worked
        end)
    end

    -- 10 & 11. OpenChest & SpendKeys
    Handlers.OpenChest = function(Q)
        if not Sys.ChestShop then return false end
        local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
        local Worked = false

        local function SkillChestMatch(_, id, Data)
            return Data.Category == "Chest" and string.find(tostring(id), "Skill", 1, true) ~= nil
        end

        local Chests = CollectInventoryMatching(SkillChestMatch)
        for _, Entry in ipairs(Chests) do
            if Need <= 0 then break end
            local ID = GetItemIdAndData(Entry.Item)
            local OpenAmt = math.min(Need, Entry.Count)
            local Before = tonumber(Q.ValObj.Value) or 0
            pcall(function() Sys.ChestShop:OpenChest(Player, ID, OpenAmt, {Entry.Item}) end)
            if WaitQuestAdvance(Q.ValObj, Before, 1.8) then
                Worked = true
                Need = math.max(0, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
            end
            task.wait(0.2)
        end

        if Need > 0 and Cfg.AllowSpendKeys then
            local Before = tonumber(Q.ValObj.Value) or 0
            pcall(function() Sys.ChestShop:OpenChest(Player, "SkillChest", Need) end)
            if WaitQuestAdvance(Q.ValObj, Before, 1.8) then Worked = true end
        end
        return Worked
    end

    Handlers.SpendKeys = function(Q)
        if not Cfg.AllowSpendKeys or not Sys.ChestShop then return false end
        local Profile = GetProfile()
        local KeysObj = Profile and Profile:FindFirstChild("Currencies") and Profile.Currencies:FindFirstChild("Keys")
        if (KeysObj and tonumber(KeysObj.Value) or 0) < 50 then return false end

        local Worked = false
        for _ = 1, 15 do
            if not Cfg.MasterEnabled and not State.ManualOnce then break end
            if (tonumber(Q.ValObj.Value) or 0) >= Q.Goal then break end
            local Before = tonumber(Q.ValObj.Value) or 0
            pcall(function() Sys.ChestShop:OpenChest(Player, "SkillChest", 1) end)
            if WaitQuestAdvance(Q.ValObj, Before, 1.6) then Worked = true else break end
            task.wait(0.18)
        end
        return Worked
    end

    -- 12, 13 & 14. LevelPet, SpendMagicDust & UpgradePet
    local function FindCheapestPet()
        local Profile = GetProfile()
        local PetsFolder = Profile and Profile:FindFirstChild("Pets")
        if not PetsFolder then return nil end
        local BestPet, LowestLvl = nil, math.huge
        for _, Pet in ipairs(PetsFolder:GetChildren()) do
            local _, Data = GetItemIdAndData(Pet)
            if Data and Data.Category == "Pet" and not IsItemFavoritedOrLocked(Pet) then
                local Lvl = GetSafeLevel(Pet)
                if Lvl < 200 and Lvl < LowestLvl then BestPet = Pet; LowestLvl = Lvl end
            end
        end
        return BestPet
    end

    Handlers.LevelPet = function(Q)
        if not Cfg.AllowSpendDust or not Sys.Pets then return false end
        local Pet = FindCheapestPet()
        if not Pet then return false end
        local Need = math.max(1, Q.Goal - (tonumber(Q.ValObj.Value) or 0))
        local Before = tonumber(Q.ValObj.Value) or 0
        pcall(function() Sys.Pets:LevelUpPet(Player, Pet, Need, false) end)
        return WaitQuestAdvance(Q.ValObj, Before, 1.6)
    end

    Handlers.SpendMagicDust = function(Q)
        if not Cfg.AllowSpendDust or not Sys.Pets then return false end
        local Pet = FindCheapestPet()
        if not Pet then return false end
        local Worked = false
        for _ = 1, 10 do
            if not Cfg.MasterEnabled and not State.ManualOnce then break end
            if (tonumber(Q.ValObj.Value) or 0) >= Q.Goal then break end
            local Before = tonumber(Q.ValObj.Value) or 0
            pcall(function() Sys.Pets:LevelUpPet(Player, Pet, 1, false) end)
            if WaitQuestAdvance(Q.ValObj, Before, 1.5) then Worked = true else break end
            task.wait(0.15)
        end
        return Worked
    end

    Handlers.UpgradePet = function(Q)
        local Profile = GetProfile()
        local PetsFolder = Profile and Profile:FindFirstChild("Pets")
        if not PetsFolder or not Sys.Pets then return false end

        local TokenCounts = {}
        for _, c in ipairs(PetsFolder:GetChildren()) do
            local id, Data = GetItemIdAndData(c)
            if Data and Data.Category == "Pet Token" then
                TokenCounts[id] = (TokenCounts[id] or 0) + GetItemCount(c)
            end
        end

        for _, Pet in ipairs(PetsFolder:GetChildren()) do
            local id, Data = GetItemIdAndData(Pet)
            if Data and Data.Category == "Pet" and GetSafeRarity(Pet) < 6 then
                local okReq, req = pcall(function() return Sys.Pets:GetPetTokensRequiredForUpgrade(Pet) end)
                local Have = TokenCounts[tostring(id) .. "Token"] or TokenCounts[id] or 0
                if okReq and tonumber(req) and Have >= tonumber(req) then
                    local Before = tonumber(Q.ValObj.Value) or 0
                    pcall(function() Sys.Pets:UpgradePet(Player, Pet) end)
                    if WaitQuestAdvance(Q.ValObj, Before, 1.6) then return true end
                end
            end
        end
        return false
    end

    -- 15. TravelStuds (Fast Safe 115-Stud Oscillation)
    Handlers.TravelStuds = function(Q)
        if not Cfg.DoTravelStuds then return false end
        local HRP = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if not HRP then return false end

        local OriginCF = HRP.CFrame
        local PosA = OriginCF * CFrame.new(0, 6, 0)
        local PosB = OriginCF * CFrame.new(115, 6, 0)
        local Side, Stalled, Worked = false, 0, false

        SetStatus("Auto-Traveling: " .. Q.Title)
        while (Cfg.MasterEnabled or State.ManualOnce) and HRP and HRP.Parent do
            local Cur = tonumber(Q.ValObj.Value) or 0
            if Cur >= Q.Goal then Worked = true; break end
            Side = not Side
            HRP.AssemblyLinearVelocity = Vector3.zero
            HRP.CFrame = Side and PosB or PosA
            task.wait(0.40)
            if (tonumber(Q.ValObj.Value) or 0) > Cur then
                Worked = true; Stalled = 0
            else
                Stalled = Stalled + 1
                if Stalled >= 8 then break end
            end
        end
        if HRP and HRP.Parent then HRP.AssemblyLinearVelocity = Vector3.zero; HRP.CFrame = OriginCF end
        return Worked
    end

    -- ==========================================
    -- DYNAMIC LAST STORY DUNGEON & MARTHUUN RAID DETECTOR
    -- ==========================================
    local function DetectLastStoryDungeonAndFirstRaid()
        local LastStoryId, HighestStoryLvl = nil, -1
        local FirstRaidId, LowestRaidLvl = nil, math.huge
        local MarthuunRaidId = nil

        local DungTable = nil
        if Sys.Dungeons then
            local okL, list = pcall(function()
                return (Sys.Dungeons.GetDungeonList and Sys.Dungeons:GetDungeonList())
                    or (Sys.Dungeons.GetDungeons and Sys.Dungeons:GetDungeons())
                    or Sys.Dungeons.Dungeons
                    or Sys.Dungeons.List
            end)
            if okL and type(list) == "table" then DungTable = list end
        end

        if type(DungTable) == "table" then
            for Key, Info in pairs(DungTable) do
                if type(Info) == "table" then
                    local DId = tostring(Info.Id or Info.Name or Key)
                    local Disp = string.lower(tostring(Info.DisplayName or Info.Name or DId))
                    local DType = string.lower(tostring(Info.Type or Info.DungeonType or ""))
                    local Lvl = tonumber(Info.LevelRequirement or Info.MinLevel or Info.Level or 0) or 0

                    -- Match Marthuun / First Raid
                    local IsRaid = (DType == "raid") or (Info.IsRaid == true) or (string.find(string.lower(DId), "raid", 1, true) ~= nil)
                    if IsRaid then
                        if string.find(Disp, "marth", 1, true) or string.find(string.lower(DId), "marth", 1, true) then
                            MarthuunRaidId = DId
                        end
                        if Lvl < LowestRaidLvl then
                            LowestRaidLvl = Lvl
                            FirstRaidId = DId
                        end
                    elseif DType ~= "event" and DType ~= "gauntlet" and DType ~= "daily"
                        and not string.find(string.lower(DId), "event", 1, true)
                        and not string.find(string.lower(DId), "daily", 1, true)
                        and not string.find(string.lower(DId), "gauntlet", 1, true) then
                        if Lvl > HighestStoryLvl then
                            HighestStoryLvl = Lvl
                            LastStoryId = DId
                        end
                    end
                end
            end
        end

        -- Fallback scan via QueueRings if Dungeons table didn't expose story list
        if not LastStoryId and workspace:FindFirstChild("QueueRings") then
            for _, Ring in ipairs(workspace.QueueRings:GetChildren()) do
                local n = Ring.Name
                if string.find(n, "Dungeon", 1, true) and not string.find(n, "Event", 1, true) and not string.find(n, "Daily", 1, true) then
                    LastStoryId = n
                end
            end
        end

        return LastStoryId or "FrostDungeon", MarthuunRaidId or FirstRaidId or "MarthunRaid"
    end

    local function PickBestDungeonQuest(DailyQuests)
        local LastStoryDungeon, MarthuunRaid = DetectLastStoryDungeonAndFirstRaid()
        local NIGHTMARE = 6

        -- 1. Specific Story Dungeon Quest (e.g. CathedralDungeon) -> Nightmare (6)
        for _, Q in ipairs(DailyQuests) do
            if not Q.Completed then
                if Q.RolledStoryDungeon and #tostring(Q.RolledStoryDungeon) > 0 then
                    return Q, tostring(Q.RolledStoryDungeon), math.max(NIGHTMARE, Q.MinDifficulty or 1), false
                end
                if Q.TargetDungeon and #tostring(Q.TargetDungeon) > 0 then
                    return Q, tostring(Q.TargetDungeon), NIGHTMARE, true
                end
            end
        end

        -- 2. Daily Challenge Boss -> Nightmare (6)
        for _, Q in ipairs(DailyQuests) do
            if not Q.Completed and Q.Objective == "ClearDailyChallenge" then
                return Q, "DailyBossDungeon", NIGHTMARE, false
            end
        end

        -- 3. KillMob / NoHit / Speedrun / DealDamage / Any Clear -> LAST STORY DUNGEON (Nightmare 6)!
        for _, Q in ipairs(DailyQuests) do
            if not Q.Completed then
                local Obj = Q.Objective
                if Obj == "KillMob" or Obj == "NoHitBossClear" or Obj == "ClearDungeonInMinutes"
                    or Obj == "DealDamage" or Obj == "HealDamage"
                    or (Obj == "ClearDungeon" and Q.DungeonType ~= "Raid" and Q.DungeonType ~= "Event") then
                    local MultiRun = (Obj == "KillMob") or (Q.Goal > 1)
                    return Q, LastStoryDungeon, NIGHTMARE, MultiRun
                end
            end
        end

        -- 4. Raid Quest -> MARTHUUN (1st Raid) on Nightmare (6)!
        if Cfg.AllowRaidQueue then
            for _, Q in ipairs(DailyQuests) do
                if not Q.Completed and Q.DungeonType == "Raid" then
                    return Q, MarthuunRaid, NIGHTMARE, (Q.Goal > 1)
                end
            end
        end

        -- 5. Event Dungeon -> Nightmare (6)
        if Cfg.AllowEventQueue then
            for _, Q in ipairs(DailyQuests) do
                if not Q.Completed and Q.DungeonType == "Event" then
                    return Q, "EventDungeon", NIGHTMARE, (Q.Goal > 1)
                end
            end
        end

        return nil, nil, nil, false
    end

    local function LaunchDungeonRun(QuestObj, DungeonId, Difficulty, NeedMultiRun)
        if os.clock() - State.LastQueueAttempt < 7 then return false end
        State.LastQueueAttempt = os.clock()

        -- Auto-Enable Pet Aura, Auto Mobs, Auto Claim All, Auto Start & Auto Play Again BEFORE teleporting!
        ActivateQuestCombatFlags(QuestObj.Id, NeedMultiRun)

        SetStatus(string.format("Launching %s (Nightmare %d)...", DungeonId, Difficulty))
        ShowQuestNotify(
            "Auto Launching: " .. tostring(DungeonId),
            "Nightmare | Pet Aura, Auto Mobs & Claim All ON",
            Color3.fromRGB(0, 210, 255),
            3.0
        )

        if Sys.Parties and type(Sys.Parties.CreateParty) == "function" then
            pcall(function()
                Sys.Parties:CreateParty(Player, DungeonId, Difficulty, 1, true, false, {}, true)
            end)
            task.wait(0.6)
            local LaunchRemote = Remotes:FindFirstChild("LaunchParty")
            if LaunchRemote then
                pcall(function() LaunchRemote:FireServer() end)
            elseif type(Sys.Parties.LaunchParty) == "function" then
                pcall(function() Sys.Parties:LaunchParty(Player) end)
            end
            return true
        end

        if Sys.QueueRings and type(Sys.QueueRings.TeleportToRing) == "function" then
            pcall(function() Sys.QueueRings:TeleportToRing(Player, DungeonId) end)
            return true
        end
        return false
    end

    -- ==========================================
    -- MASTER EXECUTION LOOP (FAST 0.5s TICK)
    -- ==========================================
    local function RunLobbyQuestsPass(IsManualOnce)
        if State.Busy then return end
        State.Busy = true
        State.ManualOnce = IsManualOnce == true

        pcall(function()
            RunAutoClaims(true)

            local DailyQuests = ReadQuests("Daily")
            local Now = os.clock()

            -- 1. Instant Lobby Quests (Auto-Pulls Missing Food / Gem Fragments / Trash from Bank!)
            if Cfg.DoLobbyQuests then
                for _, Q in ipairs(DailyQuests) do
                    if not Cfg.MasterEnabled and not State.ManualOnce then break end
                    if not Q.Completed then
                        local CooldownUntil = State.FailedCooldown[Q.Id] or 0
                        local Handler = Handlers[Q.Objective]
                        if Handler and Q.Objective ~= "TravelStuds" and Now >= CooldownUntil then
                            SetStatus("Doing: " .. Q.Title .. " (" .. Q.Progress .. "/" .. Q.Goal .. ")")
                            local ok = Handler(Q)
                            if not ok then
                                State.FailedCooldown[Q.Id] = os.clock() + 30
                            else
                                RunAutoClaims(true)
                            end
                            task.wait(0.18)
                        end
                    end
                end
            end

            -- 2. TravelStuds
            if Cfg.DoTravelStuds and (Cfg.MasterEnabled or State.ManualOnce) then
                local AllQ = ReadQuests(Cfg.IncludeWeeklyClaim and nil or "Daily")
                for _, Q in ipairs(AllQ) do
                    if not Cfg.MasterEnabled and not State.ManualOnce then break end
                    if not Q.Completed and Q.Objective == "TravelStuds" and os.clock() >= (State.FailedCooldown[Q.Id] or 0) then
                        local ok = Handlers.TravelStuds(Q)
                        if not ok then State.FailedCooldown[Q.Id] = os.clock() + 45 else RunAutoClaims(true) end
                    end
                end
            end

            RunAutoClaims(true)

            -- 3. Queue Dungeon/Raid OR Auto-Disable Combat Flags when done!
            local FreshDaily, FreshComp = ReadQuests("Daily")
            if not IsManualOnce and Cfg.MasterEnabled and Cfg.DoDungeonQueue and IsInLobby() then
                if FreshComp >= Cfg.TargetDailyGoal then
                    DeactivateQuestCombatFlags(false)
                    SetStatus(string.format("Daily Goal Complete! (%d/12) | Combat Flags OFF", FreshComp))
                else
                    local TargetQ, DungId, Diff, MultiRun = PickBestDungeonQuest(FreshDaily)
                    if TargetQ and DungId then
                        LaunchDungeonRun(TargetQ, DungId, Diff, MultiRun)
                    else
                        DeactivateQuestCombatFlags(false)
                        SetStatus(string.format("Done (%d/12) | Remaining need Co-op | Combat OFF", FreshComp))
                    end
                end
            else
                if IsInLobby() and FreshComp >= Cfg.TargetDailyGoal then
                    DeactivateQuestCombatFlags(false)
                end
                SetStatus(string.format("Ready | Daily Progress: %d/12", FreshComp))
            end
        end)

        State.ManualOnce = false
        State.Busy = false
    end

    -- In-Dungeon Monitor: Turns OFF AutoPlayAgain & returns to Lobby as soon as quest completes!
    local function RunInDungeonMonitor()
        local Marker = ReadCombatMarker()
        if not Marker or not Marker.active then return end

        local DailyQuests, DailyComp = ReadQuests("Daily")
        local TrackedFinished = true
        for _, Q in ipairs(DailyQuests) do
            if Q.Id == Marker.questId and not Q.Completed then
                TrackedFinished = false
                break
            end
        end

        if TrackedFinished or DailyComp >= Cfg.TargetDailyGoal then
            SetUIFlag("AutoPlayAgainToggle", false)
            RunAutoClaims(true)

            local ClearedGui = Player:FindFirstChild("PlayerGui") and Player.PlayerGui:FindFirstChild("DungeonCleared")
            if ClearedGui and ClearedGui.Enabled then
                if DailyComp >= Cfg.TargetDailyGoal then
                    DeactivateQuestCombatFlags(true)
                end
                task.wait(0.8)
                local ExitChoice = Remotes:FindFirstChild("SetExitChoice")
                if ExitChoice then pcall(function() ExitChoice:FireServer("Lobby") end) end
            end
        end
    end

    -- ==========================================
    -- UI CONTROLS (ALL WITH UNIQUE FLAGS)
    -- ==========================================
    State.StatusLabel = TargetTab:CreateLabel("Status: Fast Engine Ready")

    TargetTab:CreateToggle({
        Name = "Auto Complete Daily Quests (Master Switch)",
        CurrentValue = false,
        Flag = "DH_AutoDailyMaster",
        Callback = function(Val)
            Cfg.MasterEnabled = (Val == true)
            if Val then
                table.clear(State.FailedCooldown)
                SetStatus("Active — Instant Scan Running...")
            else
                DeactivateQuestCombatFlags(false)
                SetStatus("Paused | Auto Combat Flags Restored OFF")
            end
        end
    })

    TargetTab:CreateToggle({
        Name = "Instant Auto-Claim (Quests, Milestones 2-10 & Calendar)",
        CurrentValue = true,
        Flag = "DH_AutoDailyClaim",
        Callback = function(Val) Cfg.AutoClaimEnabled = (Val == true) end
    })

    TargetTab:CreateButton({
        Name = "Scan Today's 12 Daily Quests (Instant)",
        Callback = function()
            local DailyQ, DailyComp = ReadQuests("Daily")
            local LobbyLeft, DungLeft, CoopLeft = 0, 0, 0
            local NextTitle = "All Daily Quests Completed!"
            local LastDung, FirstRaid = DetectLastStoryDungeonAndFirstRaid()

            for _, Q in ipairs(DailyQ) do
                if not Q.Completed then
                    if NextTitle == "All Daily Quests Completed!" then
                        NextTitle = Q.Title .. " (" .. Q.Progress .. "/" .. Q.Goal .. ")"
                    end
                    if Handlers[Q.Objective] then LobbyLeft = LobbyLeft + 1
                    elseif Q.Objective == "ClearDungeonWithOtherPlayer" or Q.Objective == "PerfectDodge" then CoopLeft = CoopLeft + 1
                    else DungLeft = DungLeft + 1 end
                end
            end

            ShowQuestNotify(
                string.format("Daily: %d/12 | Lobby:%d Dung:%d Co-op:%d", DailyComp, LobbyLeft, DungLeft, CoopLeft),
                string.format("Next: %s | Last:%s | Raid:%s", NextTitle, LastDung, FirstRaid),
                (LobbyLeft + DungLeft == 0) and Color3.fromRGB(0, 235, 160) or Color3.fromRGB(0, 210, 255),
                4.0
            )
            SetStatus(string.format("%d/12 | Next: %s", DailyComp, NextTitle))
        end
    })

    TargetTab:CreateButton({
        Name = "Run Lobby Quests (Auto-Pull Bank + Claim) Now",
        Callback = function()
            task.spawn(function()
                table.clear(State.FailedCooldown)
                RunLobbyQuestsPass(true)
            end)
        end
    })

    TargetTab:CreateButton({
        Name = "Claim All Ready Rewards Now",
        Callback = function()
            task.spawn(function() RunAutoClaims(false) end)
        end
    })

    TargetTab:CreateSection("Automation & Safety Settings")

    TargetTab:CreateToggle({
        Name = "Auto-Pull Missing Food / Gem Frags / Trash from Bank",
        CurrentValue = true,
        Flag = "DH_AutoDailyPullBank",
        Callback = function(Val) Cfg.AutoPullFromBank = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Auto Toggle Combat Flags ON/OFF (PetAura/Mobs/Claim/Replay)",
        CurrentValue = true,
        Flag = "DH_AutoDailyManageCombat",
        Callback = function(Val) Cfg.AutoManageCombat = (Val == true) end
    })

    TargetTab:CreateSlider({
        Name = "Stop Dungeon Queue At X Daily Quests Done",
        Range = {2, 12},
        Increment = 2,
        Suffix = " / 12",
        CurrentValue = 10,
        Flag = "DH_AutoDailyTargetGoal",
        Callback = function(Val) Cfg.TargetDailyGoal = tonumber(Val) or 10 end
    })

    TargetTab:CreateToggle({
        Name = "Auto Lobby Quests (Food, Ruby Gems, Reroll, Sell)",
        CurrentValue = true,
        Flag = "DH_AutoDailyLobby",
        Callback = function(Val) Cfg.DoLobbyQuests = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Auto Travel Distance (TravelStuds)",
        CurrentValue = true,
        Flag = "DH_AutoDailyTravel",
        Callback = function(Val) Cfg.DoTravelStuds = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Allow Spending Keys (Skill Chests & SpendKeys)",
        CurrentValue = true,
        Flag = "DH_AutoDailySpendKeys",
        Callback = function(Val) Cfg.AllowSpendKeys = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Allow Spending Magic Dust (Pet Level & SpendDust)",
        CurrentValue = true,
        Flag = "DH_AutoDailySpendDust",
        Callback = function(Val) Cfg.AllowSpendDust = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Auto Queue Nightmare Dungeons (Last Dungeon for Kills)",
        CurrentValue = true,
        Flag = "DH_AutoDailyDungeonQueue",
        Callback = function(Val) Cfg.DoDungeonQueue = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Auto Queue Marthuun Raid (Nightmare)",
        CurrentValue = true,
        Flag = "DH_AutoDailyRaidDung",
        Callback = function(Val) Cfg.AllowRaidQueue = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Include Event Dungeon Quests",
        CurrentValue = true,
        Flag = "DH_AutoDailyEventDung",
        Callback = function(Val) Cfg.AllowEventQueue = (Val == true) end
    })

    TargetTab:CreateToggle({
        Name = "Include Weekly Quests Auto-Claim & Travel",
        CurrentValue = true,
        Flag = "DH_AutoDailyWeeklyToo",
        Callback = function(Val) Cfg.IncludeWeeklyClaim = (Val == true) end
    })

    TargetTab:CreateSlider({
        Name = "Max Safe Trash Rarity (Sell / Reroll / Infuse)",
        Range = {1, 4},
        Increment = 1,
        Suffix = " MaxRar",
        CurrentValue = 3,
        Flag = "DH_AutoDailyMaxTrashRar",
        Callback = function(Val) Cfg.MaxSafeTrashRarity = tonumber(Val) or 3 end
    })

    -- ==========================================
    -- INIT LISTENERS & FAST BACKGROUND LOOP (0.5s)
    -- ==========================================
    task.spawn(function()
        task.wait(0.4)
        HookQuestChangeListeners()
        if Cfg.AutoClaimEnabled then RunAutoClaims(true) end

        while true do
            task.wait(0.5)
            HookQuestChangeListeners()

            if Cfg.MasterEnabled then
                if IsInLobby() then
                    if not State.Busy then
                        RunLobbyQuestsPass(false)
                    end
                else
                    RunInDungeonMonitor()
                    if Cfg.AutoClaimEnabled then pcall(RunAutoClaims, true) end
                end
            elseif Cfg.AutoClaimEnabled then
                pcall(RunAutoClaims, true)
                task.wait(1.5)
            end
        end
    end)
end

-- ==========================================
-- LIVE CURRENCY HUD V3 (SLIM + SAVED POSITION + FIXED DUNGEON ONLY)
-- Top Bar: Keys, MagicDust, Crystals + Side Arrow (▼/▲)
-- Drawer: All 15+ Currencies | Real-Time 0.1s + Instant .Changed
-- ==========================================
MiscellaneousTab:CreateSection("Live Currency HUD")
do
    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local CoreGui = game:GetService("CoreGui")
    local HttpService = game:GetService("HttpService")
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")

    local LocalPlayer = Players.LocalPlayer

    local CACHE_FOLDER = "SidDungeonHeroes"
    local ICON_CACHE_FILE = CACHE_FOLDER .. "/.currency_icons.json"
    local POS_SAVE_FILE = CACHE_FOLDER .. "/.currency_hud_pos.json"

    local BAR_WIDTH = 286
    local BAR_HEIGHT = 28

    local LocationsSys = nil
    pcall(function()
        local sys = RS:FindFirstChild("Systems")
        local mod = sys and sys:FindFirstChild("Locations")
        if mod and mod:IsA("ModuleScript") then
            LocationsSys = require(mod)
        end
    end)

    local TOP_CURRENCIES = { "Keys", "MagicDust", "Crystals" }
    local TOP_SET = { Keys = true, MagicDust = true, Crystals = true }

    local EXTRA_ORDER = {
        "Marks",
        "VoidStar",
        "DragonCoin",
        "BananaBunch",
        "CandyCorn",
        "DemonCoin",
        "ArcaneCoin",
        "FestiveCookie",
        "LoveGift",
        "HelmetCoin",
        "AnimeCoin",
        "BeachCoin",
    }

    local CURRENCY_META = {
        Keys          = { Label = "Keys",           Short = "KY", Color = Color3.fromRGB(245, 220, 120) },
        MagicDust     = { Label = "Magic Dust",     Short = "MD", Color = Color3.fromRGB(205, 115, 255) },
        Crystals      = { Label = "Crystals",       Short = "CR", Color = Color3.fromRGB(75, 210, 255)  },
        Marks         = { Label = "Marks",          Short = "MK", Color = Color3.fromRGB(255, 195, 70)  },
        CandyCorn     = { Label = "Candy Corn",     Short = "CC", Color = Color3.fromRGB(255, 155, 55)  },
        FestiveCookie = { Label = "Festive Cookie", Short = "FC", Color = Color3.fromRGB(225, 165, 105) },
        VoidStar      = { Label = "Void Star",      Short = "VS", Color = Color3.fromRGB(165, 95, 255)  },
        LoveGift      = { Label = "Love Gift",      Short = "LG", Color = Color3.fromRGB(255, 105, 165) },
        BananaBunch   = { Label = "Banana Bunch",   Short = "BB", Color = Color3.fromRGB(255, 230, 75)  },
        HelmetCoin    = { Label = "Helmet Coin",    Short = "HC", Color = Color3.fromRGB(170, 195, 225) },
        AnimeCoin     = { Label = "Anime Coin",     Short = "AC", Color = Color3.fromRGB(255, 115, 200) },
        BeachCoin     = { Label = "Beach Coin",     Short = "BC", Color = Color3.fromRGB(70, 220, 210)  },
        DemonCoin     = { Label = "Demon Coin",     Short = "DC", Color = Color3.fromRGB(255, 85, 85)   },
        DragonCoin    = { Label = "Dragon Coin",    Short = "DR", Color = Color3.fromRGB(255, 140, 60)  },
        ArcaneCoin    = { Label = "Arcane Coin",    Short = "AR", Color = Color3.fromRGB(115, 155, 255) },
    }

    local HUDEnabled = false
    local DungeonOnly = false
    local IsExpanded = false
    local WorkerId = 0

    local ScreenGui = nil
    local OuterHolder = nil
    local TopBar = nil
    local ArrowBtn = nil
    local ArrowText = nil
    local DrawerFrame = nil
    local DrawerScroll = nil

    local ValueLabels = {}
    local IconImages = {}
    local FallbackBadges = {}
    local GainLabels = {}
    local GainTokens = {}
    local LastValues = {}
    local DrawerCards = {}

    local IconCache = {}
    local BoundObjs = {}
    local BoundConns = {}
    local FolderChildConn = nil
    local BoundFolderRef = nil
    local LastIconScan = 0

    -- ==========================================
    -- HELPERS & SAVED POSITION
    -- ==========================================
    local function FormatNumber(n)
        local num = math.floor(tonumber(n) or 0)
        local str = tostring(num)
        while true do
            local k
            str, k = string.gsub(str, "^(-?%d+)(%d%d%d)", "%1,%2")
            if k == 0 then break end
        end
        return str
    end

    local function FormatCamel(str)
        local s = tostring(str or "")
        s = (string.gsub(s, "(%l)(%u)", "%1 %2"))
        s = (string.gsub(s, "_", " "))
        return s
    end

    local function GetMeta(key)
        local m = CURRENCY_META[key]
        if m then return m end
        local clean = FormatCamel(key)
        local short = string.upper(string.sub(key, 1, 2))
        m = { Label = clean, Short = short, Color = Color3.fromRGB(150, 185, 240) }
        CURRENCY_META[key] = m
        return m
    end

    local function NormalizeKey(s)
        return (string.lower(tostring(s or "")):gsub("[^%w]", ""))
    end

    local function NormalizeImageId(val)
        if type(val) == "number" and val > 0 then
            return "rbxassetid://" .. tostring(math.floor(val))
        elseif type(val) == "string" and #val > 0 then
            if string.find(val, "rbxassetid://", 1, true)
                or string.find(val, "roblox.com/asset", 1, true)
                or string.find(val, "rbxthumb://", 1, true) then
                if val ~= "rbxassetid://0" then
                    return val
                end
            elseif string.match(val, "^%d+$") and val ~= "0" then
                return "rbxassetid://" .. val
            end
        end
        return nil
    end

    local function GetViewportSize()
        local cam = workspace.CurrentCamera
        if cam and cam.ViewportSize and cam.ViewportSize.X > 100 then
            return cam.ViewportSize
        end
        return Vector2.new(1280, 720)
    end

    local function ClampBarPixelPos(px, py)
        local vp = GetViewportSize()
        local maxX = math.max(0, vp.X - BAR_WIDTH)
        local maxY = math.max(0, vp.Y - BAR_HEIGHT)
        return math.clamp(math.floor(px + 0.5), 0, maxX), math.clamp(math.floor(py + 0.5), 0, maxY)
    end

    local function GetDefaultBarPosition()
        local vp = GetViewportSize()
        local px, py = ClampBarPixelPos((vp.X - BAR_WIDTH) * 0.5, 48)
        return UDim2.new(0, px, 0, py)
    end

    local function SaveBarPosition(px, py)
        if not writefile then return end
        local cx, cy = ClampBarPixelPos(px, py)
        pcall(function()
            if makefolder and isfolder and not isfolder(CACHE_FOLDER) then
                makefolder(CACHE_FOLDER)
            end
            writefile(POS_SAVE_FILE, HttpService:JSONEncode({ x = cx, y = cy }))
        end)
    end

    local function LoadBarPosition()
        if isfile and readfile then
            local ok, pos = pcall(function()
                if not isfile(POS_SAVE_FILE) then return nil end
                local dec = HttpService:JSONDecode(readfile(POS_SAVE_FILE))
                if type(dec) == "table" and tonumber(dec.x) and tonumber(dec.y) then
                    local cx, cy = ClampBarPixelPos(tonumber(dec.x), tonumber(dec.y))
                    return UDim2.new(0, cx, 0, cy)
                end
                return nil
            end)
            if ok and pos then
                return pos
            end
        end
        return GetDefaultBarPosition()
    end

    -- Accurate Dungeon / Raid / Event / Gauntlet detector (Fixes Dungeon-Only hiding bug)
    local function IsInDungeonNow()
        if not LocationsSys then
            pcall(function()
                local sys = RS:FindFirstChild("Systems")
                local mod = sys and sys:FindFirstChild("Locations")
                if mod and mod:IsA("ModuleScript") then
                    LocationsSys = require(mod)
                end
            end)
        end

        -- 1. Official game Locations:GetCurrentLocation()
        if LocationsSys and type(LocationsSys.GetCurrentLocation) == "function" then
            local ok, locName, locData = pcall(function()
                return LocationsSys:GetCurrentLocation()
            end)
            if ok then
                if type(locData) == "table" then
                    if locData.IsDungeon == true
                        or locData.IsRaid == true
                        or locData.IsEventDungeon == true
                        or locData.IsGauntlet == true
                        or locData.SpecialDungeon == true then
                        return true
                    end
                    if locData.IsLobby == true then
                        return false
                    end
                end
                if type(locName) == "string" and #locName > 0 then
                    local low = string.lower(locName)
                    if string.find(low, "lobby", 1, true) or string.find(low, "hub", 1, true) then
                        return false
                    end
                    if string.find(low, "dungeon", 1, true)
                        or string.find(low, "raid", 1, true)
                        or string.find(low, "gauntlet", 1, true)
                        or string.find(low, "event", 1, true) then
                        return true
                    end
                end
            end
        end

        -- 2. Workspace Dungeon state attributes fallback
        if workspace:GetAttribute("DungeonStarted") ~= nil
            or workspace:GetAttribute("DungeonCleared") ~= nil
            or workspace:GetAttribute("DungeonFailed") ~= nil then
            return true
        end

        -- 3. Populated QueueRings only exist in Lobby
        local qr = workspace:FindFirstChild("QueueRings")
        if qr and #qr:GetChildren() > 0 then
            return false
        end

        return true
    end

    local function GetCurrenciesFolder()
        local pGui = LocalPlayer:FindFirstChild("PlayerGui")
        local prof = pGui and pGui:FindFirstChild("Profile")
        local cur = prof and prof:FindFirstChild("Currencies")
        if cur then return cur end

        local ok, p2 = pcall(function()
            local sys = RS:FindFirstChild("Systems")
            local mod = sys and sys:FindFirstChild("Profile")
            if mod then
                return require(mod):GetProfile(LocalPlayer)
            end
            return nil
        end)
        if ok and typeof(p2) == "Instance" then
            return p2:FindFirstChild("Currencies")
        end
        return nil
    end

    -- ==========================================
    -- ICON DISK CACHE
    -- ==========================================
    local function LoadIconCache()
        if not (isfile and readfile) then return end
        pcall(function()
            if not isfile(ICON_CACHE_FILE) then return end
            local raw = readfile(ICON_CACHE_FILE)
            local dec = HttpService:JSONDecode(raw)
            if type(dec) == "table" then
                for k, v in pairs(dec) do
                    local img = NormalizeImageId(v)
                    if img then IconCache[k] = img end
                end
            end
        end)
    end

    local function SaveIconCache()
        if not writefile then return end
        pcall(function()
            if makefolder and isfolder and not isfolder(CACHE_FOLDER) then
                makefolder(CACHE_FOLDER)
            end
            writefile(ICON_CACHE_FILE, HttpService:JSONEncode(IconCache))
        end)
    end

    -- ==========================================
    -- ORIGINAL GAME LOGO EXTRACTOR
    -- ==========================================
    local function BuildAliasMap(currencyKeys)
        local aliasToKey = {}
        for _, key in ipairs(currencyKeys) do
            local nk = NormalizeKey(key)
            aliasToKey[nk] = key
            if string.sub(nk, -1) == "s" and #nk > 3 then
                aliasToKey[string.sub(nk, 1, -2)] = key
            else
                aliasToKey[nk .. "s"] = key
            end
            local meta = GetMeta(key)
            aliasToKey[NormalizeKey(meta.Label)] = key
        end
        aliasToKey["dust"] = "MagicDust"
        aliasToKey["gem"] = "Crystals"
        aliasToKey["gems"] = "Crystals"
        aliasToKey["banana"] = "BananaBunch"
        aliasToKey["bananas"] = "BananaBunch"
        return aliasToKey
    end

    local function ExtractImageFromTable(tbl)
        if type(tbl) ~= "table" then return nil end
        for _, field in ipairs({
            "Image", "Icon", "ImageId", "IconId", "Texture", "TextureId",
            "CurrencyIcon", "AssetId", "Sprite", "Img"
        }) do
            local img = NormalizeImageId(tbl[field])
            if img then return img end
        end
        return nil
    end

    local function ApplyIconToUI(key, imgId)
        if not imgId then return end
        local imgLbl = IconImages[key]
        local badge = FallbackBadges[key]
        if imgLbl and imgLbl.Parent then
            imgLbl.Image = imgId
            imgLbl.Visible = true
        end
        if badge and badge.Parent then
            badge.Visible = false
        end
    end

    local function ScanOriginalIcons(currencyKeys)
        local aliasToKey = BuildAliasMap(currencyKeys)
        local changed = false

        local function RecordIcon(key, img)
            if key and img and IconCache[key] ~= img then
                IconCache[key] = img
                changed = true
                ApplyIconToUI(key, img)
            end
        end

        pcall(function()
            local itemList = nil
            local wm = RS:FindFirstChild("WorldModules")
            local itmFolder = wm and wm:FindFirstChild("Items")
            local ilMod = itmFolder and itmFolder:FindFirstChild("ItemList")
            if ilMod and ilMod:IsA("ModuleScript") then
                local ok, t = pcall(require, ilMod)
                if ok and type(t) == "table" then itemList = t end
            end

            if not itemList then
                local sys = RS:FindFirstChild("Systems")
                local iMod = sys and sys:FindFirstChild("Items")
                if iMod and iMod:IsA("ModuleScript") then
                    local ok, mod = pcall(require, iMod)
                    if ok and type(mod) == "table" and type(mod.GetItemList) == "function" then
                        local ok2, t = pcall(function() return mod:GetItemList() end)
                        if ok2 and type(t) == "table" then itemList = t end
                    end
                end
            end

            if type(itemList) == "table" then
                for itemId, data in pairs(itemList) do
                    if type(data) == "table" then
                        local matchedKey = aliasToKey[NormalizeKey(itemId)]
                            or (data.Currency and aliasToKey[NormalizeKey(data.Currency)])
                            or (data.CurrencyId and aliasToKey[NormalizeKey(data.CurrencyId)])
                            or (data.DisplayName and aliasToKey[NormalizeKey(data.DisplayName)])

                        if matchedKey then
                            local isCurrencyCat = (data.Category == "Currency")
                                or (data.Type == "Currency")
                                or (NormalizeKey(itemId) == NormalizeKey(matchedKey))
                            if isCurrencyCat or not IconCache[matchedKey] then
                                local img = ExtractImageFromTable(data)
                                if img then RecordIcon(matchedKey, img) end
                            end
                        end
                    end
                end
            end
        end)

        pcall(function()
            local containers = {
                RS:FindFirstChild("Systems"),
                RS:FindFirstChild("WorldModules"),
            }
            for _, folder in ipairs(containers) do
                if folder then
                    for _, desc in ipairs(folder:GetDescendants()) do
                        if desc:IsA("ModuleScript") and string.find(string.lower(desc.Name), "currenc", 1, true) then
                            local ok, mod = pcall(require, desc)
                            if ok and type(mod) == "table" then
                                local tablesToCheck = { mod }
                                for _, fnName in ipairs({ "GetCurrencies", "GetCurrencyList", "GetAllCurrencies" }) do
                                    if type(mod[fnName]) == "function" then
                                        local ok2, res = pcall(function() return mod[fnName](mod) end)
                                        if ok2 and type(res) == "table" then
                                            table.insert(tablesToCheck, res)
                                        end
                                    end
                                end
                                for _, tbl in ipairs(tablesToCheck) do
                                    for k, v in pairs(tbl) do
                                        if type(v) == "table" then
                                            local matchedKey = aliasToKey[NormalizeKey(k)]
                                                or (v.Name and aliasToKey[NormalizeKey(v.Name)])
                                                or (v.Id and aliasToKey[NormalizeKey(v.Id)])
                                            if matchedKey then
                                                local img = ExtractImageFromTable(v)
                                                if img then RecordIcon(matchedKey, img) end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)

        pcall(function()
            local pGui = LocalPlayer:FindFirstChild("PlayerGui")
            if not pGui then return end

            local function FindBestIconInside(container)
                for _, d in ipairs(container:GetDescendants()) do
                    if d:IsA("ImageLabel") or d:IsA("ImageButton") then
                        local dn = string.lower(d.Name)
                        if dn == "icon" or dn == "logo" or dn == "image" or string.find(dn, "icon", 1, true) then
                            local img = NormalizeImageId(d.Image)
                            if img then return img end
                        end
                    end
                end
                for _, d in ipairs(container:GetDescendants()) do
                    if d:IsA("ImageLabel") then
                        local dn = string.lower(d.Name)
                        if not string.find(dn, "bg", 1, true)
                            and not string.find(dn, "back", 1, true)
                            and not string.find(dn, "shadow", 1, true)
                            and not string.find(dn, "glow", 1, true)
                            and not string.find(dn, "grad", 1, true) then
                            local img = NormalizeImageId(d.Image)
                            if img then return img end
                        end
                    end
                end
                return nil
            end

            for _, gui in ipairs(pGui:GetChildren()) do
                if gui:IsA("ScreenGui") and gui.Name ~= "DH_LiveCurrencyHUD" and gui.Name ~= "SidUltimateUI" then
                    for _, desc in ipairs(gui:GetDescendants()) do
                        local matchedKey = aliasToKey[NormalizeKey(desc.Name)]
                        if matchedKey and not IconCache[matchedKey] then
                            if desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
                                local img = NormalizeImageId(desc.Image)
                                if img then RecordIcon(matchedKey, img) end
                            elseif desc:IsA("GuiObject") then
                                local img = FindBestIconInside(desc)
                                if img then RecordIcon(matchedKey, img) end
                            end
                        end
                    end
                end
            end
        end)

        for key, img in pairs(IconCache) do
            ApplyIconToUI(key, img)
        end

        if changed then
            SaveIconCache()
        end
    end

    -- ==========================================
    -- LIVE GAIN POPUP & DRAG WITH AUTO-SAVE POSITION
    -- ==========================================
    local function FlashGain(key, delta)
        local lbl = GainLabels[key]
        if not (lbl and lbl.Parent) or delta == 0 then return end

        GainTokens[key] = (GainTokens[key] or 0) + 1
        local myToken = GainTokens[key]

        if delta > 0 then
            lbl.Text = "+" .. FormatNumber(delta)
            lbl.TextColor3 = Color3.fromRGB(0, 240, 155)
        else
            lbl.Text = "-" .. FormatNumber(math.abs(delta))
            lbl.TextColor3 = Color3.fromRGB(255, 100, 100)
        end

        lbl.TextTransparency = 0
        lbl.Visible = true

        task.delay(2.0, function()
            if GainTokens[key] == myToken and lbl and lbl.Parent then
                pcall(function()
                    TweenService:Create(lbl, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
                end)
                task.delay(0.26, function()
                    if GainTokens[key] == myToken and lbl and lbl.Parent then
                        lbl.Visible = false
                    end
                end)
            end
        end)
    end

    local function MakeDraggable(dragHandle, moveTarget)
        local dragging = false
        local dragInput = nil
        local dragStart = nil
        local startX, startY = 0, 0
        local lastX, lastY = 0, 0
        local hasMoved = false

        dragHandle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                hasMoved = false
                dragStart = input.Position

                local vp = GetViewportSize()
                startX = (moveTarget.Position.X.Scale * vp.X) + moveTarget.Position.X.Offset
                startY = (moveTarget.Position.Y.Scale * vp.Y) + moveTarget.Position.Y.Offset
                lastX, lastY = startX, startY

                if input.UserInputType == Enum.UserInputType.Touch then
                    dragInput = input
                end

                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        if dragging and hasMoved then
                            SaveBarPosition(lastX, lastY)
                        end
                        dragging = false
                    end
                end)
            end
        end)

        dragHandle.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if dragging and input == dragInput and dragStart then
                local delta = input.Position - dragStart
                if math.abs(delta.X) > 2 or math.abs(delta.Y) > 2 then
                    hasMoved = true
                end
                local nx, ny = ClampBarPixelPos(startX + delta.X, startY + delta.Y)
                lastX, lastY = nx, ny
                moveTarget.Position = UDim2.new(0, nx, 0, ny)
            end
        end)
    end

    local function CreateIconWidget(parent, key, sizePx, posUDim)
        local meta = GetMeta(key)

        local holder = Instance.new("Frame")
        holder.Name = "IconHolder"
        holder.Size = UDim2.new(0, sizePx, 0, sizePx)
        holder.Position = posUDim
        holder.BackgroundTransparency = 1
        holder.Parent = parent

        local img = Instance.new("ImageLabel")
        img.Name = "Logo"
        img.Size = UDim2.new(1, 0, 1, 0)
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        img.Image = IconCache[key] or ""
        img.Visible = (IconCache[key] ~= nil)
        img.Parent = holder

        local fb = Instance.new("TextLabel")
        fb.Name = "FallbackBadge"
        fb.Size = UDim2.new(1, 0, 1, 0)
        fb.BackgroundColor3 = meta.Color
        fb.BackgroundTransparency = 0.78
        fb.Font = Enum.Font.GothamBold
        fb.TextSize = math.max(7, math.floor(sizePx * 0.48))
        fb.TextColor3 = meta.Color
        fb.Text = meta.Short
        fb.Visible = (IconCache[key] == nil)
        fb.Parent = holder

        local fbCorner = Instance.new("UICorner")
        fbCorner.CornerRadius = UDim.new(1, 0)
        fbCorner.Parent = fb

        local fbStroke = Instance.new("UIStroke")
        fbStroke.Color = meta.Color
        fbStroke.Thickness = 1
        fbStroke.Transparency = 0.4
        fbStroke.Parent = fb

        IconImages[key] = img
        FallbackBadges[key] = fb
    end

    -- ==========================================
    -- COMPACT EXPAND / COLLAPSE DRAWER
    -- ==========================================
    local function GetDrawerTargetHeight()
        if not DrawerScroll then return 135 end
        local count = 0
        for _ in pairs(DrawerCards) do count += 1 end
        local rows = math.max(1, math.ceil(count / 2))
        local contentH = (rows * 30) + ((rows - 1) * 5) + 10
        DrawerScroll.CanvasSize = UDim2.new(0, 0, 0, contentH)
        return math.clamp(contentH, 42, 168)
    end

    local function SetExpandedState(expanded, instant)
        IsExpanded = (expanded == true)
        if not (DrawerFrame and DrawerFrame.Parent) then return end

        local targetH = IsExpanded and GetDrawerTargetHeight() or 0
        if ArrowText and ArrowText.Parent then
            ArrowText.Text = IsExpanded and "▲" or "▼"
        end

        if IsExpanded then
            DrawerFrame.Visible = true
        end

        if instant then
            DrawerFrame.Size = UDim2.new(1, 0, 0, targetH)
            if not IsExpanded then DrawerFrame.Visible = false end
        else
            local tw = TweenService:Create(
                DrawerFrame,
                TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                { Size = UDim2.new(1, 0, 0, targetH) }
            )
            tw:Play()
            if not IsExpanded then
                tw.Completed:Connect(function()
                    if not IsExpanded and DrawerFrame and DrawerFrame.Parent then
                        DrawerFrame.Visible = false
                    end
                end)
            end
        end
    end

    local function EnsureDrawerCard(key, layoutOrder)
        if DrawerCards[key] and DrawerCards[key].Parent then return end
        if not (DrawerScroll and DrawerScroll.Parent) then return end

        local meta = GetMeta(key)

        local card = Instance.new("Frame")
        card.Name = "Card_" .. key
        card.LayoutOrder = layoutOrder or 99
        card.BackgroundColor3 = Color3.fromRGB(22, 27, 41)
        card.BackgroundTransparency = 0.10
        card.BorderSizePixel = 0
        card.Parent = DrawerScroll

        local cCorner = Instance.new("UICorner")
        cCorner.CornerRadius = UDim.new(0, 7)
        cCorner.Parent = card

        local cStroke = Instance.new("UIStroke")
        cStroke.Color = meta.Color
        cStroke.Thickness = 1
        cStroke.Transparency = 0.58
        cStroke.Parent = card

        CreateIconWidget(card, key, 16, UDim2.new(0, 5, 0.5, -8))

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Name = "CurrencyName"
        nameLbl.Size = UDim2.new(1, -28, 0, 11)
        nameLbl.Position = UDim2.new(0, 25, 0, 2)
        nameLbl.BackgroundTransparency = 1
        nameLbl.Font = Enum.Font.GothamMedium
        nameLbl.TextSize = 9
        nameLbl.TextColor3 = Color3.fromRGB(165, 178, 205)
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.Text = meta.Label
        nameLbl.Parent = card

        local valLbl = Instance.new("TextLabel")
        valLbl.Name = "Value"
        valLbl.Size = UDim2.new(1, -28, 0, 14)
        valLbl.Position = UDim2.new(0, 25, 0, 13)
        valLbl.BackgroundTransparency = 1
        valLbl.Font = Enum.Font.GothamBold
        valLbl.TextSize = 11
        valLbl.TextColor3 = Color3.fromRGB(244, 248, 255)
        valLbl.TextXAlignment = Enum.TextXAlignment.Left
        valLbl.TextTruncate = Enum.TextTruncate.AtEnd
        valLbl.Text = "0"
        valLbl.Parent = card

        local gainLbl = Instance.new("TextLabel")
        gainLbl.Name = "Gain"
        gainLbl.Size = UDim2.new(0, 56, 0, 11)
        gainLbl.Position = UDim2.new(1, -59, 0, 2)
        gainLbl.BackgroundTransparency = 1
        gainLbl.Font = Enum.Font.GothamBold
        gainLbl.TextSize = 9
        gainLbl.TextXAlignment = Enum.TextXAlignment.Right
        gainLbl.TextColor3 = Color3.fromRGB(0, 240, 155)
        gainLbl.Text = ""
        gainLbl.Visible = false
        gainLbl.Parent = card

        DrawerCards[key] = card
        ValueLabels[key] = valLbl
        GainLabels[key] = gainLbl

        if IsExpanded then
            SetExpandedState(true, true)
        else
            GetDrawerTargetHeight()
        end
    end

    -- ==========================================
    -- CREATE / DESTROY SLIM HUD
    -- ==========================================
    local function ClearBoundConns()
        for _, c in ipairs(BoundConns) do
            pcall(function() c:Disconnect() end)
        end
        table.clear(BoundConns)
        table.clear(BoundObjs)
        if FolderChildConn then
            pcall(function() FolderChildConn:Disconnect() end)
            FolderChildConn = nil
        end
        BoundFolderRef = nil
    end

    local function DestroyHUD()
        ClearBoundConns()
        if ScreenGui and ScreenGui.Parent then
            pcall(function() ScreenGui:Destroy() end)
        end
        ScreenGui = nil
        OuterHolder = nil
        TopBar = nil
        ArrowBtn = nil
        ArrowText = nil
        DrawerFrame = nil
        DrawerScroll = nil
        table.clear(ValueLabels)
        table.clear(IconImages)
        table.clear(FallbackBadges)
        table.clear(GainLabels)
        table.clear(DrawerCards)
        table.clear(LastValues)
    end

    local function CreateHUD()
        DestroyHUD()

        local parentGui = (gethui and gethui()) or CoreGui or LocalPlayer:WaitForChild("PlayerGui")
        local existing = parentGui:FindFirstChild("DH_LiveCurrencyHUD")
        if existing then existing:Destroy() end

        ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "DH_LiveCurrencyHUD"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.DisplayOrder = 999999
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.Parent = parentGui

        OuterHolder = Instance.new("Frame")
        OuterHolder.Name = "CurrencyOuter"
        OuterHolder.Size = UDim2.new(0, BAR_WIDTH, 0, BAR_HEIGHT)
        OuterHolder.Position = LoadBarPosition()
        OuterHolder.BackgroundTransparency = 1
        OuterHolder.ClipsDescendants = false
        OuterHolder.Parent = ScreenGui

        TopBar = Instance.new("Frame")
        TopBar.Name = "TopBar"
        TopBar.Size = UDim2.new(1, 0, 0, BAR_HEIGHT)
        TopBar.Position = UDim2.new(0, 0, 0, 0)
        TopBar.BackgroundColor3 = Color3.fromRGB(14, 17, 26)
        TopBar.BackgroundTransparency = 0.12
        TopBar.BorderSizePixel = 0
        TopBar.Active = true
        TopBar.Parent = OuterHolder

        local barCorner = Instance.new("UICorner")
        barCorner.CornerRadius = UDim.new(0, 9)
        barCorner.Parent = TopBar

        local barStroke = Instance.new("UIStroke")
        barStroke.Color = Color3.fromRGB(78, 108, 165)
        barStroke.Thickness = 1.1
        barStroke.Transparency = 0.25
        barStroke.Parent = TopBar

        -- Slim Top 3 Pills (Total Width = 286px)
        local topSpecs = {
            { Key = "Keys",      X = 5,   W = 82 },
            { Key = "MagicDust", X = 91,  W = 90 },
            { Key = "Crystals",  X = 185, W = 68 },
        }

        for _, sp in ipairs(topSpecs) do
            local meta = GetMeta(sp.Key)

            local pill = Instance.new("Frame")
            pill.Name = sp.Key .. "Pill"
            pill.Size = UDim2.new(0, sp.W, 0, 20)
            pill.Position = UDim2.new(0, sp.X, 0.5, -10)
            pill.BackgroundColor3 = Color3.fromRGB(22, 27, 41)
            pill.BackgroundTransparency = 0.12
            pill.BorderSizePixel = 0
            pill.Parent = TopBar

            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(0, 6)
            pCorner.Parent = pill

            local pStroke = Instance.new("UIStroke")
            pStroke.Color = meta.Color
            pStroke.Thickness = 1
            pStroke.Transparency = 0.50
            pStroke.Parent = pill

            CreateIconWidget(pill, sp.Key, 14, UDim2.new(0, 4, 0.5, -7))

            local valLbl = Instance.new("TextLabel")
            valLbl.Name = "Value"
            valLbl.Size = UDim2.new(1, -22, 1, 0)
            valLbl.Position = UDim2.new(0, 21, 0, 0)
            valLbl.BackgroundTransparency = 1
            valLbl.Font = Enum.Font.GothamBold
            valLbl.TextSize = 10
            valLbl.TextColor3 = Color3.fromRGB(244, 248, 255)
            valLbl.TextXAlignment = Enum.TextXAlignment.Left
            valLbl.TextTruncate = Enum.TextTruncate.AtEnd
            valLbl.Text = "0"
            valLbl.Parent = pill

            local gainLbl = Instance.new("TextLabel")
            gainLbl.Name = "Gain"
            gainLbl.Size = UDim2.new(1, 0, 0, 12)
            gainLbl.Position = UDim2.new(0, 0, 0, -13)
            gainLbl.BackgroundTransparency = 1
            gainLbl.Font = Enum.Font.GothamBold
            gainLbl.TextSize = 10
            gainLbl.TextStrokeTransparency = 0.3
            gainLbl.TextColor3 = Color3.fromRGB(0, 240, 155)
            gainLbl.Text = ""
            gainLbl.Visible = false
            gainLbl.Parent = pill

            ValueLabels[sp.Key] = valLbl
            GainLabels[sp.Key] = gainLbl
        end

        -- Slim Side Arrow Button
        ArrowBtn = Instance.new("TextButton")
        ArrowBtn.Name = "ExpandArrowBtn"
        ArrowBtn.Size = UDim2.new(0, 24, 0, 20)
        ArrowBtn.Position = UDim2.new(1, -29, 0.5, -10)
        ArrowBtn.BackgroundColor3 = Color3.fromRGB(30, 38, 58)
        ArrowBtn.BackgroundTransparency = 0.08
        ArrowBtn.BorderSizePixel = 0
        ArrowBtn.Text = ""
        ArrowBtn.AutoButtonColor = true
        ArrowBtn.ZIndex = 5
        ArrowBtn.Parent = TopBar

        local aCorner = Instance.new("UICorner")
        aCorner.CornerRadius = UDim.new(0, 6)
        aCorner.Parent = ArrowBtn

        local aStroke = Instance.new("UIStroke")
        aStroke.Color = Color3.fromRGB(95, 165, 255)
        aStroke.Thickness = 1
        aStroke.Transparency = 0.30
        aStroke.Parent = ArrowBtn

        ArrowText = Instance.new("TextLabel")
        ArrowText.Size = UDim2.new(1, 0, 1, 0)
        ArrowText.BackgroundTransparency = 1
        ArrowText.Font = Enum.Font.GothamBold
        ArrowText.TextSize = 10
        ArrowText.TextColor3 = Color3.fromRGB(165, 215, 255)
        ArrowText.Text = IsExpanded and "▲" or "▼"
        ArrowText.ZIndex = 6
        ArrowText.Parent = ArrowBtn

        ArrowBtn.Activated:Connect(function()
            SetExpandedState(not IsExpanded, false)
        end)

        -- Compact Expandable Drawer
        DrawerFrame = Instance.new("Frame")
        DrawerFrame.Name = "ExpandedDrawer"
        DrawerFrame.Size = UDim2.new(1, 0, 0, 0)
        DrawerFrame.Position = UDim2.new(0, 0, 0, BAR_HEIGHT + 3)
        DrawerFrame.BackgroundColor3 = Color3.fromRGB(14, 17, 26)
        DrawerFrame.BackgroundTransparency = 0.10
        DrawerFrame.BorderSizePixel = 0
        DrawerFrame.ClipsDescendants = true
        DrawerFrame.Visible = false
        DrawerFrame.Parent = OuterHolder

        local dCorner = Instance.new("UICorner")
        dCorner.CornerRadius = UDim.new(0, 9)
        dCorner.Parent = DrawerFrame

        local dStroke = Instance.new("UIStroke")
        dStroke.Color = Color3.fromRGB(78, 108, 165)
        dStroke.Thickness = 1.1
        dStroke.Transparency = 0.28
        dStroke.Parent = DrawerFrame

        DrawerScroll = Instance.new("ScrollingFrame")
        DrawerScroll.Name = "CurrencyGrid"
        DrawerScroll.Size = UDim2.new(1, 0, 1, 0)
        DrawerScroll.BackgroundTransparency = 1
        DrawerScroll.BorderSizePixel = 0
        DrawerScroll.ScrollBarThickness = 2
        DrawerScroll.ScrollBarImageColor3 = Color3.fromRGB(95, 165, 255)
        DrawerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        DrawerScroll.Parent = DrawerFrame

        local dPad = Instance.new("UIPadding")
        dPad.PaddingTop = UDim.new(0, 5)
        dPad.PaddingBottom = UDim.new(0, 5)
        dPad.PaddingLeft = UDim.new(0, 5)
        dPad.PaddingRight = UDim.new(0, 5)
        dPad.Parent = DrawerScroll

        local grid = Instance.new("UIGridLayout")
        grid.CellSize = UDim2.new(0.5, -3, 0, 30)
        grid.CellPadding = UDim2.new(0, 5, 0, 5)
        grid.SortOrder = Enum.SortOrder.LayoutOrder
        grid.Parent = DrawerScroll

        for idx, key in ipairs(EXTRA_ORDER) do
            EnsureDrawerCard(key, idx)
        end

        SetExpandedState(IsExpanded, true)
        MakeDraggable(TopBar, OuterHolder)
    end

    -- ==========================================
    -- REAL-TIME UPDATE ENGINE (0.1s + .Changed)
    -- ==========================================
    local function UpdateCurrencyValue(key, val)
        local num = tonumber(val) or 0
        local lbl = ValueLabels[key]
        if not (lbl and lbl.Parent) then return end

        lbl.Text = FormatNumber(num)

        if key == "MagicDust" then
            lbl.TextColor3 = (num >= 500000) and Color3.fromRGB(255, 85, 85) or Color3.fromRGB(244, 248, 255)
        end

        local prev = LastValues[key]
        if prev ~= nil and num ~= prev then
            FlashGain(key, num - prev)
        end
        LastValues[key] = num
    end

    local function BindCurrencyObject(obj, orderIdx)
        if not (obj and obj:IsA("ValueBase")) then return end
        local key = obj.Name

        if not TOP_SET[key] then
            EnsureDrawerCard(key, orderIdx or 50)
        end

        UpdateCurrencyValue(key, obj.Value)

        if BoundObjs[key] ~= obj then
            BoundObjs[key] = obj
            local conn = obj.Changed:Connect(function(newVal)
                if HUDEnabled then
                    UpdateCurrencyValue(key, newVal)
                end
            end)
            table.insert(BoundConns, conn)
        end
    end

    local function SyncAllCurrenciesNow()
        if not (HUDEnabled and OuterHolder and OuterHolder.Parent) then return end

        OuterHolder.Visible = (not DungeonOnly) or IsInDungeonNow()

        local folder = GetCurrenciesFolder()
        if not folder then return end

        if BoundFolderRef ~= folder then
            ClearBoundConns()
            BoundFolderRef = folder
            FolderChildConn = folder.ChildAdded:Connect(function(child)
                if HUDEnabled then
                    BindCurrencyObject(child, 80)
                end
            end)
        end

        local allKeys = {}
        local extraIdx = #EXTRA_ORDER
        for _, child in ipairs(folder:GetChildren()) do
            if child:IsA("ValueBase") then
                table.insert(allKeys, child.Name)
                local idx = table.find(EXTRA_ORDER, child.Name)
                if not idx and not TOP_SET[child.Name] then
                    extraIdx += 1
                    idx = extraIdx
                end
                BindCurrencyObject(child, idx)
            end
        end

        local missingAny = false
        for _, k in ipairs(allKeys) do
            if not IconCache[k] then
                missingAny = true
                break
            end
        end
        if missingAny and (os.clock() - LastIconScan) >= 4.0 then
            LastIconScan = os.clock()
            task.spawn(ScanOriginalIcons, allKeys)
        end
    end

    local function StartCurrencyHUD()
        WorkerId = WorkerId + 1
        local myId = WorkerId

        LoadIconCache()
        CreateHUD()

        local initialKeys = {}
        for _, k in ipairs(TOP_CURRENCIES) do table.insert(initialKeys, k) end
        for _, k in ipairs(EXTRA_ORDER) do table.insert(initialKeys, k) end
        LastIconScan = os.clock()
        task.spawn(ScanOriginalIcons, initialKeys)

        pcall(SyncAllCurrenciesNow)

        task.spawn(function()
            while HUDEnabled and WorkerId == myId do
                pcall(SyncAllCurrenciesNow)
                task.wait(0.1)
            end
        end)
    end

    -- ==========================================
    -- UI CONTROLS ON MISCELLANEOUSTAB
    -- ==========================================
    MiscellaneousTab:CreateToggle({
        Name = "Show Live Currency HUD",
        CurrentValue = false,
        Flag = "DH_LiveCurrencyHUD",
        Callback = function(Value)
            HUDEnabled = (Value == true)
            if HUDEnabled then
                StartCurrencyHUD()
            else
                WorkerId = WorkerId + 1
                DestroyHUD()
            end
        end,
    })

    MiscellaneousTab:CreateToggle({
        Name = "Dungeon Only (Auto-Hide Currency HUD In Lobby)",
        CurrentValue = false,
        Flag = "DH_LiveCurrencyDungeonOnly",
        Callback = function(Value)
            DungeonOnly = (Value == true)
            if HUDEnabled then
                pcall(SyncAllCurrenciesNow)
            end
        end,
    })

    MiscellaneousTab:CreateButton({
        Name = "Reset Currency Bar Position",
        Callback = function()
            local defPos = GetDefaultBarPosition()
            if OuterHolder and OuterHolder.Parent then
                OuterHolder.Position = defPos
            end
            SaveBarPosition(defPos.X.Offset, defPos.Y.Offset)
        end,
    })

    MiscellaneousTab:CreateButton({
        Name = "Rescan Original Currency Logos",
        Callback = function()
            table.clear(IconCache)
            local allKeys = {}
            local folder = GetCurrenciesFolder()
            if folder then
                for _, c in ipairs(folder:GetChildren()) do
                    if c:IsA("ValueBase") then table.insert(allKeys, c.Name) end
                end
            end
            task.spawn(ScanOriginalIcons, allKeys)
        end,
    })
end

   -- ==========================================
-- SPEED CONTROLS (SYNCED + LIVE REAL SPEED BADGE)
-- ==========================================
MovementTab:CreateSection("WalkSpeed Controls")
do
    local Players = game:GetService("Players")
    local CoreGui = game:GetService("CoreGui")
    local Player = Players.LocalPlayer

    local maxSpeed = 200
    local isToggled = false
    local currentSpeed = 50
    local realGameSpeed = 16
    local isSyncingSpeed = false
    local isApplyingCustom = false

    local SpeedSlider = nil
    local SpeedInput = nil
    local WalkSpeedConn = nil
    local BadgeLabels = {}

    local function FormatSpeed(val)
        local num = math.floor((tonumber(val) or 0) * 10 + 0.5) / 10
        if num == math.floor(num) then
            return tostring(math.floor(num))
        end
        return string.format("%.1f", num)
    end

    local function RefreshSpeedBadges()
        local txt = FormatSpeed(realGameSpeed)
        for i = #BadgeLabels, 1, -1 do
            local lbl = BadgeLabels[i]
            if lbl and lbl.Parent then
                lbl.Text = txt
            else
                table.remove(BadgeLabels, i)
            end
        end
    end

    local function AttachBadgeToToggleCard(TitleLbl)
        if not (TitleLbl and TitleLbl:IsA("TextLabel") and TitleLbl.Text == "Enable WalkSpeed") then return end
        local Card = TitleLbl.Parent
        if not (Card and Card:IsA("GuiObject")) then return end
        if Card:FindFirstChild("RealWalkSpeedBadge") then return end

        -- Right-side controls (FLT / PIN / DEL / Switch) ke exact left me place karega taaki overlap na ho
        local minRightOffset = -50
        for _, child in ipairs(Card:GetChildren()) do
            if child:IsA("GuiObject") and child ~= TitleLbl and child.Position.X.Scale == 1 then
                if child.Position.X.Offset < minRightOffset then
                    minRightOffset = child.Position.X.Offset
                end
            end
        end

        local Badge = Instance.new("TextLabel")
        Badge.Name = "RealWalkSpeedBadge"
        Badge.Size = UDim2.new(0, 36, 0, 18)
        Badge.Position = UDim2.new(1, minRightOffset - 42, 0.5, -9)
        Badge.BackgroundColor3 = Color3.fromRGB(15, 18, 27)
        Badge.BackgroundTransparency = 0.2
        Badge.Font = Enum.Font.GothamBold
        Badge.TextSize = 10
        Badge.TextColor3 = Color3.fromRGB(0, 224, 255)
        Badge.Text = FormatSpeed(realGameSpeed)
        Badge.ZIndex = 9
        Badge.Parent = Card

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(0, 6)
        Corner.Parent = Badge

        local Stroke = Instance.new("UIStroke")
        Stroke.Color = Color3.fromRGB(0, 224, 255)
        Stroke.Thickness = 1
        Stroke.Transparency = 0.45
        Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        Stroke.Parent = Badge

        TitleLbl.Size = UDim2.new(1, minRightOffset - 56, 1, 0)
        table.insert(BadgeLabels, Badge)
    end

    local function FindSidGui()
        local okHui, hui = pcall(function() return gethui and gethui() end)
        if okHui and hui and hui:FindFirstChild("SidUltimateUI") then
            return hui:FindFirstChild("SidUltimateUI")
        end
        local inCore = pcall(function() return CoreGui:FindFirstChild("SidUltimateUI") end) and CoreGui:FindFirstChild("SidUltimateUI")
        if inCore then return inCore end
        local pGui = Player:FindFirstChild("PlayerGui")
        return pGui and pGui:FindFirstChild("SidUltimateUI") or nil
    end

    local function HookLiveBadgeOnUI()
        local SidGui = FindSidGui()
        if not SidGui then return end

        for _, obj in ipairs(SidGui:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Text == "Enable WalkSpeed" then
                AttachBadgeToToggleCard(obj)
            end
        end

        -- Agar baad me ⭐ Pinned tab me pin/rebuild ho toh wahan bhi badge auto-attach ho jayega
        SidGui.DescendantAdded:Connect(function(obj)
            if obj:IsA("TextLabel") then
                task.defer(function()
                    if obj and obj.Parent and obj.Text == "Enable WalkSpeed" then
                        AttachBadgeToToggleCard(obj)
                    end
                end)
            end
        end)
    end

    local function GetHumanoid()
        local Char = Player.Character
        return Char and Char:FindFirstChildOfClass("Humanoid") or nil
    end

    local function ApplyWalkSpeedState()
        local Hum = GetHumanoid()
        if not Hum then return end

        isApplyingCustom = true
        if isToggled then
            Hum.WalkSpeed = currentSpeed
        else
            Hum.WalkSpeed = realGameSpeed
        end
        isApplyingCustom = false
    end

    local function BindCharacter(Char)
        if WalkSpeedConn then
            pcall(function() WalkSpeedConn:Disconnect() end)
            WalkSpeedConn = nil
        end
        if not Char then return end

        local Hum = Char:FindFirstChildOfClass("Humanoid") or Char:WaitForChild("Humanoid", 10)
        if not Hum then return end

        -- Real game speed capture karo
        if not isToggled or math.abs(Hum.WalkSpeed - currentSpeed) > 0.01 then
            realGameSpeed = Hum.WalkSpeed
            RefreshSpeedBadges()
        end

        -- Real-time listener: skill / buff / game speed change hote hi instant capture hoga
        WalkSpeedConn = Hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            if isApplyingCustom or not Hum or not Hum.Parent then return end

            local incoming = Hum.WalkSpeed
            if isToggled then
                -- Game ya buff ne WalkSpeed change ki -> pehle real value save & show karo, phir custom lock wapas lagao
                if math.abs(incoming - currentSpeed) > 0.01 then
                    realGameSpeed = incoming
                    RefreshSpeedBadges()
                end
                isApplyingCustom = true
                Hum.WalkSpeed = currentSpeed
                isApplyingCustom = false
            else
                -- Toggle OFF hai -> direct real game speed update karo
                realGameSpeed = incoming
                RefreshSpeedBadges()
            end
        end)

        if isToggled then
            ApplyWalkSpeedState()
        end
    end

    if Player.Character then
        task.spawn(BindCharacter, Player.Character)
    end
    Player.CharacterAdded:Connect(function(Char)
        task.wait(0.1)
        BindCharacter(Char)
    end)

    MovementTab:CreateToggle({
        Name = "Enable WalkSpeed",
        CurrentValue = false,
        Flag = "WalkSpeedToggle",
        Callback = function(Value)
            isToggled = (Value == true)
            ApplyWalkSpeedState()
            RefreshSpeedBadges()
        end,
    })

    -- Toggle banne ke turant baad side badge attach kar do
    task.defer(HookLiveBadgeOnUI)

    SpeedSlider = MovementTab:CreateSlider({
        Name = "Speed Slider (Max: 200)",
        Range = {0, maxSpeed},
        Increment = 1,
        Suffix = "Speed",
        CurrentValue = 50,
        Flag = "WalkSpeedSlider",
        Callback = function(Value)
            local num = tonumber(Value)
            if not num then return end
            currentSpeed = math.clamp(math.floor(num), 0, maxSpeed)

            if not isSyncingSpeed and SpeedInput and SpeedInput.Set and tostring(SpeedInput.CurrentValue) ~= tostring(currentSpeed) then
                isSyncingSpeed = true
                pcall(function()
                    SpeedInput:Set(tostring(currentSpeed))
                end)
                isSyncingSpeed = false
            end

            if isToggled then
                ApplyWalkSpeedState()
            end
        end,
    })

    SpeedInput = MovementTab:CreateInput({
        Name = "Manual Speed Input (0 - 200)",
        CurrentValue = "50",
        PlaceholderText = "Enter Speed (0 - 200)",
        RemoveTextAfterFocusLost = false,
        Flag = "WalkSpeedInput",
        Callback = function(Text)
            local num = tonumber(Text)
            if num then
                currentSpeed = math.clamp(math.floor(num), 0, maxSpeed)

                if not isSyncingSpeed and SpeedSlider and SpeedSlider.Set and tonumber(SpeedSlider.CurrentValue) ~= currentSpeed then
                    isSyncingSpeed = true
                    pcall(function()
                        SpeedSlider:Set(currentSpeed)
                    end)
                    isSyncingSpeed = false
                end

                if isToggled then
                    ApplyWalkSpeedState()
                end
            else
                if not isSyncingSpeed and SpeedInput and SpeedInput.Set then
                    isSyncingSpeed = true
                    pcall(function()
                        SpeedInput:Set(tostring(currentSpeed))
                    end)
                    isSyncingSpeed = false
                end
            end
        end,
    })
end

-- ==========================================
-- DASH SPEED CONTROLS + DUNGEON ROLL UNSTUCK PRO
-- * Full Character Descendant Watchdog (Fixes Stuck Roll & Joystick)
-- * Smooth CFrame Boost & Direct RollVelocity Boost
-- * Safe Mode Compatible (DashProtectUnstuck stays ON)
-- ==========================================
MovementTab:CreateSection("Dash Speed Controls")
do
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Player = Players.LocalPlayer

    local minMult = 1.0
    local maxMult = 5.0

    local dashEnabled = false
    local autoUnstuckEnabled = true
    local dashMultiplier = 2.0
    local maxRollDuration = 0.35
    local boostMode = "Smooth CFrame Boost"
    local isSyncingDash = false

    local BASE_CFRAME_EXTRA = 65
    local MAX_DIRECT_VEL = 250

    local DashSlider = nil
    local DashInput = nil
    local StatusLabel = nil

    local CharConns = {}
    local RenderConn = nil
    local HeartbeatConn = nil

    local CachedRollVel = nil
    local CachedRollAlign = nil
    local OrigRollMaxForce = 1000

    local dashActive = false
    local dashStartTime = 0
    local dashBaseSpeed = 80
    local lastRollAttrVal = 0
    local suppressUntilNaturalOff = false
    local suppressStartTime = 0
    local unstuckCount = 0

    local function SetStatus(txt)
        if StatusLabel and StatusLabel.Set then
            pcall(function() StatusLabel:Set("Dash Status: " .. tostring(txt)) end)
        end
    end

    local function ClearConns()
        if RenderConn then
            pcall(function() RenderConn:Disconnect() end)
            RenderConn = nil
        end
        if HeartbeatConn then
            pcall(function() HeartbeatConn:Disconnect() end)
            HeartbeatConn = nil
        end
        for _, c in ipairs(CharConns) do
            pcall(function() c:Disconnect() end)
        end
        table.clear(CharConns)
        CachedRollVel = nil
        CachedRollAlign = nil
        dashActive = false
        suppressUntilNaturalOff = false
    end

    local function Track(conn)
        if conn then table.insert(CharConns, conn) end
        return conn
    end

    local function RefreshDashMovers(Char)
        if not Char then return nil, nil end

        if not (CachedRollVel and CachedRollVel.Parent and CachedRollVel:IsDescendantOf(Char)) then
            CachedRollVel = nil
            local found = Char:FindFirstChild("RollVelocity", true)
            if found and found:IsA("LinearVelocity") then
                CachedRollVel = found
                if found.MaxForce > 0 and found.MaxForce < 50000 then
                    OrigRollMaxForce = found.MaxForce
                end
            end
        end

        if not (CachedRollAlign and CachedRollAlign.Parent and CachedRollAlign:IsDescendantOf(Char)) then
            CachedRollAlign = nil
            local found = Char:FindFirstChild("RollAlign", true)
            if found and found:IsA("AlignOrientation") then
                CachedRollAlign = found
            end
        end

        return CachedRollVel, CachedRollAlign
    end

    local function ForceUnstuckNow(Char, Hum, HRP, IsManual)
        if not Char then return end

        dashActive = false
        suppressUntilNaturalOff = true
        suppressStartTime = os.clock()

        pcall(function()
            for _, obj in ipairs(Char:GetDescendants()) do
                if obj.Name == "RollVelocity" and obj:IsA("LinearVelocity") then
                    obj.Enabled = false
                    obj.VectorVelocity = Vector3.zero
                    obj.MaxForce = OrigRollMaxForce
                elseif obj.Name == "RollAlign" and obj:IsA("AlignOrientation") then
                    obj.Enabled = false
                end
            end

            if Hum and Hum.Parent then
                Hum.AutoRotate = true
                Hum.PlatformStand = false
            end

            if HRP and HRP.Parent then
                local v = HRP.AssemblyLinearVelocity
                HRP.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
            end
        end)

        unstuckCount += 1
        SetStatus(string.format("%sUnstuck #%d | AutoRotate ON", IsManual and "Manual " or "Auto-", unstuckCount))
    end

    local function BuildRayParams(Char)
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        local ignore = {Char}
        local mobs = workspace:FindFirstChild("Mobs")
        if mobs then table.insert(ignore, mobs) end
        rp.FilterDescendantsInstances = ignore
        return rp
    end

    local function GetDashDirection(Hum, HRP, rv)
        local dir = Hum.MoveDirection
        if dir.Magnitude < 0.05 and rv and rv.Parent then
            local rvH = Vector3.new(rv.VectorVelocity.X, 0, rv.VectorVelocity.Z)
            if rvH.Magnitude >= 5 then
                dir = rvH
            end
        end
        if dir.Magnitude < 0.05 then
            local lv = HRP.CFrame.LookVector
            dir = Vector3.new(lv.X, 0, lv.Z)
        end
        local flat = Vector3.new(dir.X, 0, dir.Z)
        return (flat.Magnitude >= 0.05) and flat.Unit or nil
    end

    local function BindCharacter(Char)
        ClearConns()
        if not Char then return end

        local Hum = Char:FindFirstChildOfClass("Humanoid") or Char:WaitForChild("Humanoid", 10)
        local HRP = Char:FindFirstChild("HumanoidRootPart") or Char:WaitForChild("HumanoidRootPart", 10)
        if not (Hum and HRP) then return end

        local rayParams = BuildRayParams(Char)
        lastRollAttrVal = tonumber(Char:GetAttribute("RollInvulnerableUntil")) or 0

        local rvInit = RefreshDashMovers(Char)
        SetStatus(rvInit and "Ready" or "Ready (Waiting for dash)")

        Track(Char:GetAttributeChangedSignal("RollInvulnerableUntil"):Connect(function()
            local newVal = tonumber(Char:GetAttribute("RollInvulnerableUntil")) or 0
            if newVal > lastRollAttrVal then
                lastRollAttrVal = newVal
                suppressUntilNaturalOff = false
                dashActive = true
                dashStartTime = os.clock()

                local rv = RefreshDashMovers(Char)
                if rv then
                    local hMag = Vector3.new(rv.VectorVelocity.X, 0, rv.VectorVelocity.Z).Magnitude
                    dashBaseSpeed = (hMag >= 20 and hMag <= 120) and hMag or 80
                else
                    dashBaseSpeed = 80
                end
                SetStatus(string.format("Dashing (%.1fx)", dashMultiplier))
            end
        end))

        Track(Char.DescendantAdded:Connect(function(desc)
            if desc.Name == "RollVelocity" and desc:IsA("LinearVelocity") then
                CachedRollVel = desc
                if desc.MaxForce > 0 and desc.MaxForce < 50000 then
                    OrigRollMaxForce = desc.MaxForce
                end
            elseif desc.Name == "RollAlign" and desc:IsA("AlignOrientation") then
                CachedRollAlign = desc
            end
        end))

        RenderConn = RunService.RenderStepped:Connect(function()
            if not autoUnstuckEnabled then return end
            if not (Char and Char.Parent and Hum and Hum.Parent) then return end
            if not suppressUntilNaturalOff then return end

            local rv, ra = RefreshDashMovers(Char)
            local stillReEnabling = false

            if rv and rv.Enabled then
                rv.Enabled = false
                rv.VectorVelocity = Vector3.zero
                rv.MaxForce = OrigRollMaxForce
                stillReEnabling = true
            end
            if ra and ra.Enabled then
                ra.Enabled = false
                stillReEnabling = true
            end
            if not Hum.AutoRotate then
                Hum.AutoRotate = true
            end

            if not stillReEnabling and (os.clock() - suppressStartTime) >= 0.25 then
                suppressUntilNaturalOff = false
            end
        end)

        HeartbeatConn = RunService.Heartbeat:Connect(function(dt)
            if not (Char and Char.Parent and Hum and Hum.Parent and HRP and HRP.Parent) then return end
            if Hum.Health <= 0 then
                dashActive = false
                return
            end

            local rv, ra = RefreshDashMovers(Char)
            local rvOn = (rv and rv.Enabled == true) or false
            local raOn = (ra and ra.Enabled == true) or false
            local now = os.clock()

            if autoUnstuckEnabled and suppressUntilNaturalOff then
                if rvOn then
                    rv.Enabled = false
                    rv.VectorVelocity = Vector3.zero
                    rv.MaxForce = OrigRollMaxForce
                end
                if raOn then
                    ra.Enabled = false
                end
                if not Hum.AutoRotate then
                    Hum.AutoRotate = true
                end
                return
            end

            if rvOn or raOn then
                if not dashActive then
                    dashActive = true
                    dashStartTime = now
                    if rv then
                        local hMag = Vector3.new(rv.VectorVelocity.X, 0, rv.VectorVelocity.Z).Magnitude
                        dashBaseSpeed = (hMag >= 20 and hMag <= 120) and hMag or 80
                    else
                        dashBaseSpeed = 80
                    end
                    SetStatus(string.format("Dashing (%.1fx)", dashMultiplier))
                end

                local elapsed = now - dashStartTime

                if autoUnstuckEnabled and elapsed >= maxRollDuration then
                    ForceUnstuckNow(Char, Hum, HRP, false)
                    return
                end

                if dashEnabled and dashMultiplier > 1.01 and _G.SidAutoMobsFlying ~= true then
                    local dir = GetDashDirection(Hum, HRP, rv)
                    if dir then
                        if boostMode == "Smooth CFrame Boost" then
                            local stepDt = math.clamp(dt, 0.001, 0.035)
                            local extraSpeed = (dashMultiplier - 1.0) * BASE_CFRAME_EXTRA
                            local stepDist = extraSpeed * stepDt

                            local hit = workspace:Raycast(HRP.Position, dir * (stepDist + 2.5), rayParams)
                            if hit then
                                stepDist = math.max(0, hit.Distance - 2.3)
                            end
                            if stepDist > 0.01 then
                                HRP.CFrame = HRP.CFrame + (dir * stepDist)
                            end

                        elseif boostMode == "Direct RollVelocity Boost" and rv and rv.Enabled then
                            local targetMag = math.clamp(dashBaseSpeed * dashMultiplier, 40, MAX_DIRECT_VEL)
                            rv.MaxForce = math.clamp(OrigRollMaxForce * dashMultiplier, 1000, 12000)
                            rv.VectorVelocity = Vector3.new(dir.X * targetMag, 0, dir.Z * targetMag)
                        end
                    end
                end
            else
                if dashActive then
                    dashActive = false
                    if rv then
                        rv.MaxForce = OrigRollMaxForce
                    end
                    if autoUnstuckEnabled and not Hum.AutoRotate then
                        Hum.AutoRotate = true
                    end
                    SetStatus("Ready")
                elseif autoUnstuckEnabled and not Hum.AutoRotate and (now - dashStartTime) >= maxRollDuration then
                    Hum.AutoRotate = true
                end
            end
        end)
    end

    StatusLabel = MovementTab:CreateLabel("Dash Status: Initializing...")

    MovementTab:CreateToggle({
        Name = "Enable Dash Speed",
        CurrentValue = false,
        Flag = "DashSpeedToggle",
        Callback = function(Value)
            dashEnabled = (Value == true)
        end,
    })

    MovementTab:CreateToggle({
        Name = "Dungeon Auto-Unstuck (Fix Stuck Roll / Joystick)",
        CurrentValue = true,
        Flag = "DashProtectUnstuck",
        Callback = function(Value)
            autoUnstuckEnabled = (Value == true)
            if not autoUnstuckEnabled then
                suppressUntilNaturalOff = false
            end
        end,
    })

    MovementTab:CreateDropdown({
        Name = "Dash Boost Method",
        Options = {
            "Smooth CFrame Boost",
            "Direct RollVelocity Boost"
        },
        CurrentOption = {"Smooth CFrame Boost"},
        MultipleOptions = false,
        Flag = "DashBoostMethod",
        Callback = function(Opt)
            local chosen = type(Opt) == "table" and Opt[1] or Opt
            if type(chosen) == "string" and #chosen > 0 then
                boostMode = chosen
            end
        end,
    })

    DashSlider = MovementTab:CreateSlider({
        Name = "Dash Speed Multiplier (1x - 5x)",
        Range = {minMult, maxMult},
        Increment = 0.1,
        Suffix = "x",
        CurrentValue = 2.0,
        Flag = "DashSpeedSlider",
        Callback = function(Value)
            local num = tonumber(Value)
            if not num then return end
            dashMultiplier = math.clamp(math.floor(num * 10 + 0.5) / 10, minMult, maxMult)

            if not isSyncingDash and DashInput and DashInput.Set and tostring(DashInput.CurrentValue) ~= tostring(dashMultiplier) then
                isSyncingDash = true
                pcall(function() DashInput:Set(tostring(dashMultiplier)) end)
                isSyncingDash = false
            end
        end,
    })

    DashInput = MovementTab:CreateInput({
        Name = "Manual Dash Speed (1.0 - 5.0)",
        CurrentValue = "2",
        PlaceholderText = "Enter Multiplier (1.0 - 5.0)",
        RemoveTextAfterFocusLost = false,
        Flag = "DashSpeedInput",
        Callback = function(Text)
            local num = tonumber(Text)
            if num then
                dashMultiplier = math.clamp(math.floor(num * 10 + 0.5) / 10, minMult, maxMult)
                if not isSyncingDash and DashSlider and DashSlider.Set and tonumber(DashSlider.CurrentValue) ~= dashMultiplier then
                    isSyncingDash = true
                    pcall(function() DashSlider:Set(dashMultiplier) end)
                    isSyncingDash = false
                end
            else
                if not isSyncingDash and DashInput and DashInput.Set then
                    isSyncingDash = true
                    pcall(function() DashInput:Set(tostring(dashMultiplier)) end)
                    isSyncingDash = false
                end
            end
        end,
    })

    MovementTab:CreateSlider({
        Name = "Max Dash Time Before Auto-Unstuck",
        Range = {0.15, 0.60},
        Increment = 0.05,
        Suffix = "s",
        CurrentValue = 0.35,
        Flag = "DashMaxRollTime",
        Callback = function(Value)
            local num = tonumber(Value)
            if num then
                maxRollDuration = math.clamp(num, 0.15, 0.60)
            end
        end,
    })

    MovementTab:CreateButton({
        Name = "Force Dash Unstuck Now",
        Callback = function()
            local Char = Player.Character
            local Hum = Char and Char:FindFirstChildOfClass("Humanoid")
            local HRP = Char and Char:FindFirstChild("HumanoidRootPart")
            ForceUnstuckNow(Char, Hum, HRP, true)
        end,
    })

    if Player.Character then
        task.spawn(BindCharacter, Player.Character)
    end
    Player.CharacterAdded:Connect(function(Char)
        task.wait(0.1)
        BindCharacter(Char)
    end)
end


-- ==========================================
-- SAFE MODE (AUTO FOLDER DETECT + SAVE + TP RESTORE — NO FLAG)
-- ==========================================
MainTab:CreateSection("Safe Mode")
do
    local HttpService = game:GetService("HttpService")
    local CoreGui = game:GetService("CoreGui")
    local Players = game:GetService("Players")
    local Player = Players.LocalPlayer

    local BACKUP_FILENAME = ".safemode_backup.json"
    local SafeModeActive = false
    local SavedActiveFlags = {}
    local IsSyncingFromBackup = false
    local SafeModeToggle = nil
    local DetectedFolder = nil
    local DetectedConfigFile = nil

    -- UI Looks, AutoExec, aur passive protection/filter flags skip honge
    local IgnoredPatterns = {
        "^SidUI_",
        "AutoExec",
        "Protect",
        "Rarity",
        "SpaceGuard",
        "AutoStop",
        "AutoReturn",
        "DuplicateSell",
        "LevelToggle",
        "UseMaxLevel",
        "PrivateToggle",
        "PullBank",
        "ManageCombat",
        "SpendKeys",
        "SpendDust",
        "DailyLobby",
        "DailyTravel",
        "DailyDungeonQueue",
        "DailyEventDung",
        "DailyRaidDung",
		"LiveCurrency", 
        "DailyWeeklyToo",
    }

    local function ShouldSkipFlag(FlagName)
        local NameStr = tostring(FlagName)
        for _, Pattern in ipairs(IgnoredPatterns) do
            if string.find(NameStr, Pattern) then
                return true
            end
        end
        return false
    end

    local function NormalizePath(Path)
        local s = tostring(Path or ""):gsub("\\", "/")
        s = s:gsub("^%./", "")
        s = s:gsub("/+$", "")
        return s
    end

    local function SafeListFiles(Dir)
        if not listfiles then return {} end
        local ok, res = pcall(listfiles, Dir or "")
        if ok and type(res) == "table" and #res > 0 then
            return res
        end
        if Dir == "" or Dir == nil then
            local ok2, res2 = pcall(listfiles, ".")
            if ok2 and type(res2) == "table" then
                return res2
            end
        end
        return {}
    end

    local function GetFolderHintFromUI()
        local Roots = {}
        local okH, hui = pcall(function() return gethui and gethui() end)
        if okH and hui then table.insert(Roots, hui) end
        table.insert(Roots, CoreGui)
        local pGui = Player and Player:FindFirstChild("PlayerGui")
        if pGui then table.insert(Roots, pGui) end

        for _, Root in ipairs(Roots) do
            local ok, found = pcall(function()
                local ui = Root:FindFirstChild("SidUltimateUI")
                if not ui then return nil end
                for _, obj in ipairs(ui:GetDescendants()) do
                    if obj:IsA("TextLabel") and type(obj.Text) == "string" then
                        local hint = string.match(obj.Text, "^CONFIG PROFILES %((.+)%)$")
                        if hint and #hint > 0 then
                            return hint
                        end
                    end
                end
                return nil
            end)
            if ok and found then return found end
        end
        return nil
    end

    local function ReadJsonTable(FilePath)
        if not (isfile and readfile and FilePath) then return nil end
        local okE, exists = pcall(isfile, FilePath)
        if not (okE and exists) then return nil end
        local okR, raw = pcall(readfile, FilePath)
        if not (okR and type(raw) == "string" and #raw > 0) then return nil end
        local okJ, dec = pcall(function() return HttpService:JSONDecode(raw) end)
        return (okJ and type(dec) == "table") and dec or nil
    end

    -- Auto-detects active config folder & JSON file from workspace + UI
    local function DetectConfigFolderAndFile(ForceRefresh)
        if DetectedFolder and not ForceRefresh then
            return DetectedFolder, DetectedConfigFile
        end

        local WorkspaceFolders = {}
        local SeenFolders = {}

        local function AddFolder(FolderName)
            FolderName = NormalizePath(FolderName)
            if FolderName == "" or string.sub(FolderName, 1, 1) == "." then return end
            if SeenFolders[FolderName] then return end
            local isDir = false
            if isfolder then
                local ok, r = pcall(isfolder, FolderName)
                isDir = (ok and r == true)
            end
            if isDir then
                SeenFolders[FolderName] = true
                table.insert(WorkspaceFolders, FolderName)
            end
        end

        for _, entry in ipairs(SafeListFiles("")) do
            local clean = NormalizePath(entry)
            local top = string.match(clean, "^([^/]+)")
            if top then AddFolder(top) end
        end

        -- Priority 1: Agar kisi folder me active .safemode_backup.json pehle se hai toh wahi uthao
        for _, Folder in ipairs(WorkspaceFolders) do
            local bData = ReadJsonTable(Folder .. "/" .. BACKUP_FILENAME)
            if bData and bData.active == true then
                DetectedFolder = Folder
                DetectedConfigFile = bData.configFile
                return DetectedFolder, DetectedConfigFile
            end
        end

        -- Helper: Folder ke andar best matching config .json file dhoondo
        local Flags = (Rayfield and Rayfield.Flags) or {}
        local function PickBestJsonInFolder(Folder)
            local BestFile, BestScore = nil, -1
            for _, fPath in ipairs(SafeListFiles(Folder)) do
                local clean = NormalizePath(fPath)
                local base = string.match(clean, "([^/]+)$") or ""
                if string.sub(base, 1, 1) ~= "." and string.find(base, "%.json$") then
                    local dec = ReadJsonTable(clean)
                    if dec then
                        local score = 0
                        for k in pairs(dec) do
                            if Flags[k] ~= nil then
                                score = score + 3
                            elseif string.find(tostring(k), "^SidUI_") then
                                score = score + 1
                            end
                        end
                        if score > BestScore then
                            BestScore = score
                            BestFile = clean
                        end
                    end
                end
            end
            return BestFile, BestScore
        end

        -- Priority 2: SidUltimateUI ke "CONFIG PROFILES (...)" hint se exact case-sensitive folder match karo
        local Hint = GetFolderHintFromUI()
        if Hint then
            local HintLow = string.lower(Hint)
            for _, Folder in ipairs(WorkspaceFolders) do
                if string.lower(Folder) == HintLow then
                    local bestJson = PickBestJsonInFolder(Folder)
                    DetectedFolder = Folder
                    DetectedConfigFile = bestJson
                    return DetectedFolder, DetectedConfigFile
                end
            end
        end

        -- Priority 3: Workspace ke saare folders scan karke sabse zyada matching Flags wala folder pakdo
        local TopFolder, TopFile, TopScore = nil, nil, 0
        for _, Folder in ipairs(WorkspaceFolders) do
            local bestJson, score = PickBestJsonInFolder(Folder)
            if score > TopScore then
                TopScore = score
                TopFolder = Folder
                TopFile = bestJson
            end
        end

        if TopFolder then
            DetectedFolder = TopFolder
            DetectedConfigFile = TopFile
            return DetectedFolder, DetectedConfigFile
        end

        -- Fallback
        if isfolder then
            for _, Fallback in ipairs({"SidDungeonHeroes", "SidUltimateHub"}) do
                local ok, ex = pcall(isfolder, Fallback)
                if ok and ex then
                    DetectedFolder = Fallback
                    DetectedConfigFile = PickBestJsonInFolder(Fallback)
                    return DetectedFolder, DetectedConfigFile
                end
            end
        end

        DetectedFolder = "SidUltimateHub"
        DetectedConfigFile = nil
        return DetectedFolder, DetectedConfigFile
    end

    local function GetBackupPath()
        local Folder = DetectConfigFolderAndFile(false)
        return Folder .. "/" .. BACKUP_FILENAME, Folder
    end

    local function WriteBackup(Active, FlagsList, ConfigFilePath)
        if not writefile then return end
        local Path, Folder = GetBackupPath()
        pcall(function()
            if makefolder and isfolder and not isfolder(Folder) then
                makefolder(Folder)
            end
            writefile(Path, HttpService:JSONEncode({
                active = Active == true,
                flags = FlagsList or {},
                configFile = ConfigFilePath or DetectedConfigFile or ""
            }))
        end)
    end

    local function ReadBackup()
        local Path = GetBackupPath()
        local dec = ReadJsonTable(Path)
        if dec and type(dec.flags) == "table" then
            return dec
        end
        return nil
    end

    local function ClearBackup()
        if not (delfile and isfile) then return end
        local Path = GetBackupPath()
        pcall(function()
            if isfile(Path) then delfile(Path) end
        end)
    end

    -- Batch loop ke dauraan spam saves rok kar end me 1 clean immediate save karega
    local function RunBatchAndSave(BatchFn)
        local Lib = Rayfield
        local OrigSave = Lib and Lib.SaveConfiguration
        if Lib and type(OrigSave) == "function" then
            Lib.SaveConfiguration = function() end
        end

        pcall(BatchFn)

        if Lib and type(OrigSave) == "function" then
            Lib.SaveConfiguration = OrigSave
            pcall(function() Lib:SaveConfiguration(nil, true) end)
        end
    end

    local function CollectAllActiveFlags(FlagsTable, ConfigFilePath)
        local Found = {}
        local Seen = {}

        local function AddFlag(FlagName)
            FlagName = tostring(FlagName)
            if not Seen[FlagName] and not ShouldSkipFlag(FlagName) then
                Seen[FlagName] = true
                table.insert(Found, FlagName)
            end
        end

        -- 1. Live UI flags scan karo
        if type(FlagsTable) == "table" then
            for FlagName, Obj in pairs(FlagsTable) do
                if type(Obj) == "table"
                    and type(Obj.CurrentValue) == "boolean"
                    and Obj.CurrentValue == true
                    and type(Obj.Set) == "function" then
                    AddFlag(FlagName)
                end
            end
        end

        -- 2. Auto-detected folder ke saved JSON se bhi true flags scan karo
        local DiskCfg = ReadJsonTable(ConfigFilePath)
        if type(DiskCfg) == "table" then
            for FlagName, Val in pairs(DiskCfg) do
                local BoolVal = Val
                if type(Val) == "table" and type(Val.CurrentValue) == "boolean" then
                    BoolVal = Val.CurrentValue
                end
                if type(BoolVal) == "boolean" and BoolVal == true then
                    AddFlag(FlagName)
                end
            end
        end

        table.sort(Found)
        return Found
    end

    local function SetFlagsListState(FlagsTable, TargetList, TargetBool)
        local Count = 0
        if type(FlagsTable) ~= "table" then return 0 end
        for _, FlagName in ipairs(TargetList) do
            local Obj = FlagsTable[FlagName]
            if type(Obj) == "table" and type(Obj.Set) == "function" then
                if Obj.CurrentValue ~= TargetBool then
                    pcall(function() Obj:Set(TargetBool) end)
                end
                Count = Count + 1
            end
        end
        return Count
    end

    SafeModeToggle = MainTab:CreateToggle({
        Name = "Safe Mode (Pause & Restore All Features)",
        CurrentValue = false,
        -- Intentionally NO Flag: state .safemode_backup.json me persist hota hai
        Callback = function(Value)
            SafeModeActive = (Value == true)
            local Flags = Rayfield and Rayfield.Flags
            if type(Flags) ~= "table" then return end

            -- TP ke baad auto-resume hote waqt purana backup safe rakhega
            if IsSyncingFromBackup then
                if SafeModeActive then
                    RunBatchAndSave(function()
                        SetFlagsListState(Flags, SavedActiveFlags, false)
                    end)
                end
                return
            end

            local Folder, ConfigFile = DetectConfigFolderAndFile(true)

            if SafeModeActive then
                local FreshList = CollectAllActiveFlags(Flags, ConfigFile)

                if #FreshList > 0 then
                    SavedActiveFlags = FreshList
                else
                    local Existing = ReadBackup()
                    if Existing and #Existing.flags > 0 then
                        SavedActiveFlags = Existing.flags
                    else
                        SavedActiveFlags = {}
                    end
                end

                -- Step 1: Backup disk par pehle lock karo (TP-safe)
                WriteBackup(true, SavedActiveFlags, ConfigFile)

                -- Step 2: Sabhi active flags OFF karo aur main config me bhi OFF save kar do
                local PausedCount = 0
                RunBatchAndSave(function()
                    PausedCount = SetFlagsListState(Flags, SavedActiveFlags, false)
                end)

                if Rayfield.Notify then
                    Rayfield:Notify({
                        Title = "Safe Mode: ON (" .. tostring(Folder) .. ")",
                        Content = string.format("%d feature(s) paused & saved safely.", PausedCount),
                        Color = Color3.fromRGB(255, 185, 50),
                        Duration = 2.8
                    })
                end
            else
                -- Agar TP ke baad RAM khali thi toh auto-detected backup se flags uthao
                if #SavedActiveFlags == 0 then
                    local Existing = ReadBackup()
                    if Existing and #Existing.flags > 0 then
                        SavedActiveFlags = Existing.flags
                    end
                end

                -- Step 1: Sabhi purane flags wapas ON karo aur main config me save kar do
                local RestoredCount = 0
                RunBatchAndSave(function()
                    RestoredCount = SetFlagsListState(Flags, SavedActiveFlags, true)
                end)

                -- Step 2: Backup clear karo
                table.clear(SavedActiveFlags)
                ClearBackup()

                if Rayfield.Notify then
                    Rayfield:Notify({
                        Title = "Safe Mode: OFF (" .. tostring(Folder) .. ")",
                        Content = string.format("%d feature(s) restored & saved!", RestoredCount),
                        Color = Color3.fromRGB(0, 232, 155),
                        Duration = 2.8
                    })
                end
            end
        end,
    })

    -- ==========================================
    -- AUTO-RESUME SAFE MODE AFTER TELEPORT
    -- ==========================================
    task.spawn(function()
        -- Thoda wait taaki UI aur config folder ready ho jaye
        task.wait(0.15)
        local Folder = DetectConfigFolderAndFile(true)
        local PendingBackup = ReadBackup()

        if PendingBackup and PendingBackup.active == true then
            SavedActiveFlags = PendingBackup.flags or {}
            SafeModeActive = true

            local function ApplyResumedPause()
                if not SafeModeActive then return end
                local Flags = Rayfield and Rayfield.Flags
                if type(Flags) ~= "table" then return end

                IsSyncingFromBackup = true
                if SafeModeToggle and SafeModeToggle.CurrentValue ~= true and SafeModeToggle.Set then
                    pcall(function() SafeModeToggle:Set(true) end)
                else
                    RunBatchAndSave(function()
                        SetFlagsListState(Flags, SavedActiveFlags, false)
                    end)
                end
                IsSyncingFromBackup = false
            end

            -- LoadConfiguration ke aas-paas 2 passes me verify karega
            task.delay(0.45, ApplyResumedPause)
            task.delay(1.25, ApplyResumedPause)
        end
    end)
end

--====================================================
-- DUNGEON HEROES | BLOCK LAGGY INCOMING REMOTES
-- Blocks: DoEffect, StatusAdded, DamageNumber, PlaySFX,
--         StatusChanged, StatusRemoved, HitboxIndicator, HitEffect
-- Single Toggle | Restores on Toggle Off
--====================================================

do
    local RS = game:GetService("ReplicatedStorage")
    local Remotes = RS:WaitForChild("Remotes")

    local TargetRemoteNames = {
        "DoEffect",
        "StatusAdded",
        "DamageNumber",
        "PlaySFX",
        "StatusChanged",
        "StatusRemoved",
        "HitboxIndicator",
        "HitEffect"
    }

    local BlockUnusualCalls = false
    local DisabledConnections = {}

    local function SetIncomingRemotesBlocked(ShouldBlock)
        if not getconnections then
            warn("Executor does not support getconnections!")
            return
        end

        if ShouldBlock then
            for _, RemoteName in ipairs(TargetRemoteNames) do
                local Remote = Remotes:FindFirstChild(RemoteName)
                if Remote and Remote:IsA("RemoteEvent") then
                    local ok, conns = pcall(getconnections, Remote.OnClientEvent)
                    if ok and type(conns) == "table" then
                        for _, conn in ipairs(conns) do
                            pcall(function()
                                if conn.Disable then
                                    conn:Disable()
                                    DisabledConnections[conn] = true
                                end
                            end)
                        end
                    end
                end
            end
        else
            -- 1. Enable all stored connections
            for conn in pairs(DisabledConnections) do
                pcall(function()
                    if conn.Enable then
                        conn:Enable()
                    end
                end)
            end
            table.clear(DisabledConnections)

            -- 2. Sweep live OnClientEvent connections to ensure full unlock
            for _, RemoteName in ipairs(TargetRemoteNames) do
                local Remote = Remotes:FindFirstChild(RemoteName)
                if Remote and Remote:IsA("RemoteEvent") then
                    local ok, conns = pcall(getconnections, Remote.OnClientEvent)
                    if ok and type(conns) == "table" then
                        for _, conn in ipairs(conns) do
                            pcall(function()
                                if conn.Enable then
                                    conn:Enable()
                                end
                            end)
                        end
                    end
                end
            end
        end
    end

    -- Background guard: catches any newly created connections while toggle is ON
    task.spawn(function()
        while task.wait(1) do
            if BlockUnusualCalls then
                SetIncomingRemotesBlocked(true)
            end
        end
    end)

    MiscellaneousTab:CreateToggle({
        Name = "Disable unusual call ( recommend to on)",
        CurrentValue = false,
        Flag = "DisableUnusualCallToggle",
        Callback = function(Value)
            BlockUnusualCalls = Value
            SetIncomingRemotesBlocked(Value)
        end
    })
end



MainTab:CreateSection("Combat")


local CONFIG = {
    KillRange = 200,
    AttackSpeed = 0.15
}

local KillEnabled = false
local DuelEnabled = false
local KillSession = 0
local DuelSession = 0

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local LocalPlayer = Players.LocalPlayer

local PlayerAttackRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("PlayerAttack")

-- ==========================================
-- PING + LAG FREEZE SAFE GUARD (ANTI-KICK)
-- ==========================================
local PauseUntil = 0
local LastAttackFire = 0
local LastPing = 0

-- Game/Net freeze (>0.35s) aate hi 1.5s pause taaki calls jama na hon
RunService.Heartbeat:Connect(function(dt)
    if dt > 0.35 then
        PauseUntil = math.max(PauseUntil, os.clock() + 1.5)
    end
end)

local function CanFireAttack()
    local now = os.clock()
    if now < PauseUntil then
        return false
    end

    local ping = 0
    pcall(function()
        ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)

    -- High ping (>380ms) ya achanak +150ms spike par 1.2s pause
    if ping > 380 or (LastPing > 0 and (ping - LastPing) > 150) then
        PauseUntil = now + 1.2
        LastPing = ping
        return false
    end
    LastPing = ping

    -- Hard rate lock: Kill + Duel dono milakar bhi AttackSpeed se tez fire nahi honge
    local minDelay = math.max(CONFIG.AttackSpeed or 0.15, 0.01)
    if (now - LastAttackFire) < minDelay then
        return false
    end

    LastAttackFire = now
    return true
end

-- 1. Mobs Kill Aura Function (TargetDummy Exception)
local function Kill()
    KillSession = KillSession + 1
    local mySession = KillSession

    task.spawn(function()
        while KillEnabled and KillSession == mySession do
            task.wait()

            local Character = LocalPlayer.Character
            local HRP = Character and Character:FindFirstChild("HumanoidRootPart")
            local MobsFolder = workspace:FindFirstChild("Mobs")

            if HRP and MobsFolder then
                local Targets = {}

                for _, Mob in ipairs(MobsFolder:GetChildren()) do
                    -- Ignore TargetDummy
                    if Mob.Name ~= "TargetDummy" then
                        local MobHRP = Mob:FindFirstChild("HumanoidRootPart")
                        local HP = Mob:GetAttribute("HP")

                        if MobHRP and HP ~= "0" and HP ~= 0
                        and not Mob:GetAttribute("Owner")
                        and (MobHRP.Position - HRP.Position).Magnitude <= CONFIG.KillRange then
                            table.insert(Targets, Mob)
                        end
                    end
                end

                for i = 1, 10 do
                    if not KillEnabled or KillSession ~= mySession then break end
                    if #Targets > 0 and CanFireAttack() then
                        PlayerAttackRemote:FireServer(Targets)
                    end
                    task.wait(CONFIG.AttackSpeed)
                end
            end
        end
    end)
end

-- 2. Players Duel Aura Function (Original Logic)
local function DuelKill()
    DuelSession = DuelSession + 1
    local mySession = DuelSession

    task.spawn(function()
        while DuelEnabled and DuelSession == mySession do
            task.wait()

            local Character = LocalPlayer.Character
            local HRP = Character and Character:FindFirstChild("HumanoidRootPart")

            if HRP then
                local Targets = {}

                for _, Player in ipairs(Players:GetPlayers()) do
                    if Player ~= LocalPlayer and Player.Character then
                        local TargetChar = Player.Character
                        local TargetHRP = TargetChar:FindFirstChild("HumanoidRootPart")
                        local Humanoid = TargetChar:FindFirstChildOfClass("Humanoid")
                        local HPAttr = TargetChar:GetAttribute("HP")

                        local IsAlive = (Humanoid and Humanoid.Health > 0) or (HPAttr and HPAttr ~= "0" and HPAttr ~= 0)
                        if Humanoid == nil and HPAttr == nil then
                            IsAlive = true
                        end

                        if TargetHRP and IsAlive and (TargetHRP.Position - HRP.Position).Magnitude <= CONFIG.KillRange then
                            table.insert(Targets, TargetChar)
                        end
                    end
                end

                for i = 1, 10 do
                    if not DuelEnabled or DuelSession ~= mySession then break end
                    if #Targets > 0 and CanFireAttack() then
                        local args = {
                            Targets
                        }
                        PlayerAttackRemote:FireServer(unpack(args))
                    end
                    task.wait(CONFIG.AttackSpeed)
                end
            end
        end
    end)
end

-- Kill Aura Toggle (For Mobs)
MainTab:CreateToggle({
    Name = "Kill Aura",
    CurrentValue = false,
    Flag = "KillAura",
    Callback = function(Value)
        KillEnabled = Value
        if Value then
            Kill()
        else
            KillSession = KillSession + 1
        end
    end
})

-- Duel Aura Toggle (For Players)
MainTab:CreateToggle({
    Name = "Duel Aura",
    CurrentValue = false,
    Flag = "DuelAura",
    Callback = function(Value)
        DuelEnabled = Value
        if Value then
            DuelKill()
        else
            DuelSession = DuelSession + 1
        end
    end
})

-- Kill Range Slider (Works for both)
MainTab:CreateSlider({
    Name = "Kill Range",
    Range = {10, 200},
    Increment = 5,
    Suffix = "Studs",
    CurrentValue = 200,
    Flag = "KillRange",
    Callback = function(Value)
        CONFIG.KillRange = Value
    end
})

-- Attack Speed Slider (Works for both)
MainTab:CreateSlider({
    Name = "Attack Speed (Use Only Default)",
    Range = {0.01, 1},
    Increment = 0.01,
    Suffix = "Seconds",
    CurrentValue = 0.15,
    Flag = "AttackSpeed",
    Callback = function(Value)
        CONFIG.AttackSpeed = Value
    end
})


do
-- ================= Pet Ara =======================

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local Remotes = RS:WaitForChild("Remotes", 15)
local PetDamageRemote = Remotes and (Remotes:FindFirstChild("PetDamage") or Remotes:WaitForChild("PetDamage", 10))

local MobsSys = nil
pcall(function()
    local sys = RS:FindFirstChild("Systems")
    local mobsMod = sys and sys:FindFirstChild("Mobs")
    if mobsMod then MobsSys = require(mobsMod) end
end)

local ModelProvider = nil
pcall(function()
    ModelProvider = require(RS.Systems.ModelProvider)
end)

-- State
local AuraEnabled = false
local IgnoreTargetDummy = true
local MultiAttackRotate = true -- ON = Full 6 hits/s + instant burst | OFF = Highest DMG attack only (5 hits/s)
local PingBufferMs = 15        -- Safe margin above server's 200ms part cooldown (0% dropped hits)

local AttacksCache = {}        -- [pet] = sorted list of valid { AtkName, PartName, Key, RawRange, Mult }
local PetBuckets = setmetatable({}, { __mode = "k" }) -- Client mirror of server v_u_65[pet]
local BestAtkLabelRef = nil

-- All owned active pets/minions (each gets its own 12-token server bucket)
local function GetMyPets()
    local list = {}
    local mobsFolder = workspace:FindFirstChild("Mobs")
    if not mobsFolder then return list end
    for _, m in ipairs(mobsFolder:GetChildren()) do
        if m:GetAttribute("Owner") == LP.Name and (tonumber(m:GetAttribute("HP")) or 0) > 0 and m.PrimaryPart then
            table.insert(list, m)
        end
    end
    return list
end

local function IsValidEnemy(Mob, OwnedSet)
    if not Mob or not Mob:IsA("Model") or not Mob.PrimaryPart then return false end
    if OwnedSet[Mob] then return false end
    if IgnoreTargetDummy and Mob.Name == "TargetDummy" then return false end

    local Owner = Mob:GetAttribute("Owner")
    if Owner ~= nil and Owner ~= "" then return false end
    if string.find(Mob.Name, "Dummy") then return true end
    if Mob:GetAttribute("IneligibleTarget") then return false end

    local HP = tonumber(Mob:GetAttribute("HP"))
    if HP ~= nil then return HP > 0 end

    local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
    return Humanoid and (Humanoid.Health > 0) or true
end

local function GetAttacksFolderClient(pet)
    if MobsSys then
        local ok, folder = pcall(function()
            local mobData = MobsSys:GetMobDataFromModel(pet)
            local diff = (mobData and mobData.difficulty) or pet:GetAttribute("Difficulty")
            return MobsSys:GetMobAttacksFolder(pet.Name, diff) or MobsSys:GetMobAttacksFolder(pet.Name)
        end)
        if ok and folder then return folder end
    end

    if ModelProvider then
        local ok, tpl = pcall(function() return ModelProvider:GetModel(pet.Name) end)
        if ok and tpl then
            local diff = pet:GetAttribute("Difficulty")
            local atkFolder = (diff and tpl:FindFirstChild("Attacks_" .. tostring(diff)))
                or tpl:FindFirstChild("Attacks")
            if not atkFolder then
                for _, d in ipairs(tpl:GetDescendants()) do
                    if d:IsA("Folder") and string.find(string.lower(d.Name), "attack", 1, true) then
                        atkFolder = d
                        break
                    end
                end
            end
            return atkFolder
        end
    end
    return nil
end

-- Collects ALL distinct valid BasePart attacks, sorted by highest HitDamage first
local function GetPetAttacks(pet)
    if AttacksCache[pet] then return AttacksCache[pet] end
    for cachedPet in pairs(AttacksCache) do
        if not cachedPet.Parent then AttacksCache[cachedPet] = nil end
    end

    local folder = GetAttacksFolderClient(pet)
    if not folder then return nil end

    local attacks = {}
    local seenKey = {}

    for _, atk in ipairs(folder:GetChildren()) do
        local atkRangeObj = atk:FindFirstChild("AttackRange")
        local rawRange = (atkRangeObj and tonumber(atkRangeObj.Value)) or 30

        for _, child in ipairs(atk:GetDescendants()) do
            if child:IsA("BasePart") and not child:FindFirstChild("IsHeal") then
                local key = atk.Name .. "|" .. child.Name
                if not seenKey[key] then
                    seenKey[key] = true
                    local hd = child:FindFirstChild("HitDamage")
                    local dmgMult = (hd and tonumber(hd.Value)) or 1
                    table.insert(attacks, {
                        AtkName = atk.Name,
                        PartName = child.Name,
                        Key = key,
                        RawRange = rawRange,
                        Mult = dmgMult,
                    })
                end
            end
        end
    end

    if #attacks == 0 then return nil end

    table.sort(attacks, function(a, b)
        if a.Mult ~= b.Mult then return a.Mult > b.Mult end
        return a.RawRange > b.RawRange
    end)

    AttacksCache[pet] = attacks
    return attacks
end

-- Picks the single highest-value mob cluster within exact v_u_96 server validation bounds
local function GetBestTargetCluster(pet, rawAtkRange, ownedSet)
    local char = LP.Character
    local root = char and char.PrimaryPart
    local petRoot = pet and pet.PrimaryPart
    if not (root and petRoot) then return nil, nil end

    local mobsFolder = workspace:FindFirstChild("Mobs")
    if not mobsFolder then return nil, nil end

    local playerPos = root.Position
    local petPos = petRoot.Position

    -- v_u_96 L205-213: Pet & spoofPos must be <= 90 studs from player (145 during PhysicsDash)
    local maxSpoofDist = pet:GetAttribute("PhysicsDash") and 138 or 84
    if (petPos - playerPos).Magnitude > (maxSpoofDist + 4) then
        return nil, nil
    end

    -- v_u_96 L215-219: (AttackRange * scale * giantMult) + 12 (safe +6 buffer)
    local scale = tonumber(pet:GetAttribute("Scale")) or 1
    local giantMult = 1
    if MobsSys then
        pcall(function()
            local md = MobsSys:GetMobDataFromModel(pet)
            if md then
                if tonumber(md.scale) then scale = tonumber(md.scale) end
                if md.isGiant then giantMult = 2 end
            end
        end)
    end
    local safeHitRange = (rawAtkRange * scale * giantMult) + 6

    local candidates = {}
    for _, m in ipairs(mobsFolder:GetChildren()) do
        if IsValidEnemy(m, ownedSet) then
            local mp = m.PrimaryPart.Position
            local distP = (mp - playerPos).Magnitude
            local distPet = (mp - petPos).Magnitude
            if distPet <= 145 and distP <= (maxSpoofDist + safeHitRange) then
                table.insert(candidates, { mob = m, pos = mp, dist = distP })
            end
        end
    end

    if #candidates == 0 then return nil, nil end
    table.sort(candidates, function(a, b) return a.dist < b.dist end)

    -- Anchor on closest mob (or boss) so spoofPos catches the tightest valid pack (<= 50 cap L810)
    local anchorPos = candidates[1].pos
    local offset = anchorPos - playerPos
    local spoofPos = (offset.Magnitude > maxSpoofDist)
        and (playerPos + offset.Unit * maxSpoofDist)
        or anchorPos

    local targets = {}
    for _, c in ipairs(candidates) do
        if (c.pos - spoofPos).Magnitude <= safeHitRange or (c.pos - petPos).Magnitude <= (safeHitRange - 4) then
            table.insert(targets, c.mob)
            if #targets >= 50 then break end
        end
    end

    return (#targets > 0) and targets or nil, spoofPos
end

-- Exact mirror of server acceptPetHit (12 max tokens, 6/sec refill, 0.20s + buffer per part)
local function GetPetBucket(pet, now)
    local st = PetBuckets[pet]
    if not st then
        st = { tokens = 12, at = now, parts = {} }
        PetBuckets[pet] = st
    else
        st.tokens = math.min(12, st.tokens + (now - st.at) * 5.95)
        st.at = now
    end
    return st
end

-- ==========================================
-- RAYFIELD UI CONTROLS
-- ==========================================
BestAtkLabelRef = MainTab:CreateLabel("Pet Aura: Waiting for pet...")

MainTab:CreateToggle({
    Name = "Pet Aura (Max Speed Sync)",
    CurrentValue = false,
    Flag = "DH_TurboPetAura_Enabled",
    Callback = function(Value)
        AuraEnabled = Value
    end,
})

MainTab:CreateToggle({
    Name = "Multi-Attack Rotation (6/s + 12x Burst)",
    CurrentValue = true,
    Flag = "DH_TurboPetAura_MultiRotate",
    Callback = function(Value)
        MultiAttackRotate = Value
    end,
})

MainTab:CreateToggle({
    Name = "Ignore TargetDummy",
    CurrentValue = true,
    Flag = "DH_TurboPetAura_IgnoreTargetDummy",
    Callback = function(Value)
        IgnoreTargetDummy = Value
    end,
})

MainTab:CreateSlider({
    Name = "Ping Safety Buffer",
    Range = {0, 50},
    Increment = 5,
    Suffix = "ms",
    CurrentValue = PingBufferMs,
    Flag = "DH_TurboPetAura_PingBuffer",
    Callback = function(Value)
        PingBufferMs = Value
    end,
})

pcall(function()
    Rayfield:LoadConfiguration()
end)

local LastLabelText = ""
local function UpdateLockedLabel(txt)
    if txt == LastLabelText then return end
    LastLabelText = txt
    if BestAtkLabelRef and type(BestAtkLabelRef.Set) == "function" then
        pcall(function() BestAtkLabelRef:Set(txt) end)
    end
end

-- ==========================================
-- MAIN SERVER-SYNCED MULTI-ATTACK LOOP
-- ==========================================
task.spawn(function()
    while true do
        local pets = GetMyPets()
        if #pets == 0 then
            UpdateLockedLabel("Pet Aura: No active pet")
            task.wait(0.25)
        else
            local ownedSet = {}
            for _, p in ipairs(pets) do ownedSet[p] = true end

            local primaryPet = pets[1]
            local primaryAtks = GetPetAttacks(primaryPet)
            if primaryAtks then
                local top = primaryAtks[1]
                UpdateLockedLabel(string.format(
                    "Pets: %d | Top: %s (%sx) | Parts: %d",
                    #pets, top.AtkName, tostring(top.Mult), #primaryAtks
                ))
            else
                UpdateLockedLabel("Pet Aura: No valid attacks (" .. primaryPet.Name .. ")")
            end

            if AuraEnabled and PetDamageRemote then
                local now = os.clock()
                local partCd = 0.20 + (PingBufferMs / 1000)

                for _, pet in ipairs(pets) do
                    local atks = GetPetAttacks(pet)
                    if atks then
                        local bucket = GetPetBucket(pet, now)
                        local maxIdx = MultiAttackRotate and #atks or 1

                        -- Always prioritize highest DMG attack first; fill remaining tokens with secondary attacks
                        for i = 1, maxIdx do
                            if bucket.tokens < 1.02 then break end
                            local atk = atks[i]
                            local lastPartHit = bucket.parts[atk.Key]

                            if not lastPartHit or (now - lastPartHit) >= partCd then
                                local targets, spoofPos = GetBestTargetCluster(pet, atk.RawRange, ownedSet)
                                if targets then
                                    PetDamageRemote:FireServer(pet, atk.AtkName, atk.PartName, targets, spoofPos)
                                    bucket.tokens = bucket.tokens - 1
                                    bucket.parts[atk.Key] = now
                                end
                            end
                        end
                    end
                end
                RunService.Heartbeat:Wait()
            else
                task.wait(0.10)
            end
        end
    end
end)


end

-- ==========================================
-- SCRIPT LOADERS (FOLLOW PLAYER & EMOTE V2)
-- ==========================================
MiscellaneousTab:CreateSection("Script Loaders")

MiscellaneousTab:CreateButton({
Name = "Follow Player",
Callback = function()
Rayfield:Notify({
Title = "Script By Sid",
Content = "Loading Follow Player...",
Duration = 2,
Image = 4483362458,
})

task.spawn(function()  
        local ok, err = pcall(function()  
            loadstring(game:HttpGet("https://pastefy.app/OZaP94pM/raw"))()  
        end)  

        if ok then  
            Rayfield:Notify({  
                Title = "Script By Sid",  
                Content = "Follow Player Loaded ✓",  
                Duration = 3,  
                Image = 4483362458,  
            })  
        else  
            warn("Follow Player Script Error:", err)  
        end  
    end)  
end,

})

MiscellaneousTab:CreateButton({
Name = "Emote V2",
Callback = function()
Rayfield:Notify({
Title = "Script By Sid",
Content = "Loading Emote V2...",
Duration = 2,
Image = 4483362458,
})

task.spawn(function()  
        local ok, err = pcall(function()  
            loadstring(game:HttpGet("https://pastefy.app/t7kwsYZn/raw"))()  
        end)  

        if ok then  
            Rayfield:Notify({  
                Title = "Script By Sid",  
                Content = "Emote V2 Loaded ✓",  
                Duration = 3,  
                Image = 4483362458,  
            })  
        else  
            warn("Emote V2 Script Error:", err)  
        end  
    end)  
end,

})

MiscellaneousTab:CreateButton({
Name = "WARDOBE STUDIO",
Callback = function()
Rayfield:Notify({
Title = "Script By Sid",
Content = "Loading Emote V2...",
Duration = 2,
Image = 4483362458,
})

task.spawn(function()  
        local ok, err = pcall(function()  
            loadstring(game:HttpGet("https://pastebin.com/raw/aP8LXPzi"))()  
        end)  

        if ok then  
            Rayfield:Notify({  
                Title = "Script By Sid",  
                Content = "Emote V2 Loaded ✓",  
                Duration = 3,  
                Image = 4483362458,  
            })  
        else  
            warn("Emote V2 Script Error:", err)  
        end  
    end)  
end,

})

UtilityTab:CreateSection("Tween Mobs")

--====================================================
-- DUNGEON HEROES | AUTO MOBS V5 (REAL SPEED WALK + PERFECT FLY)
-- * Fly Mode: Unchanged (Platform Glide, Locked 150, Height Slider, Auto Drop, Auto Noclip)
-- * Walk Mode: Slider Speed (16-500) Works Instantly Even Against WalkspeedManager
--   + Native Humanoid:MoveTo + Synced Run Animation (Zero Slide)
--   + Physics Velocity Assist (No CFrame Teleport / No Wall Bounce)
--   + Smart Anti-Overshoot Stop (Never Runs Past Mob & Backtracks)
-- * Separate Noclip Toggle: Default OFF, NO Flag
-- =======================================================

                                
 do
    local TargetTab = UtilityTab -- Agar MainTab me rakhna ho toh MainTab kar dena

    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local PathfindingService = game:GetService("PathfindingService")
    local LP = Players.LocalPlayer

    -- Constants
    local LOBBY_PLACE_ID      = 94845773826960
    local FLY_FIXED_SPEED     = 150 -- Fly speed hamesha 150 par locked rahegi
    local MAX_WALK_SPEED      = 500
    local WALK_STOP_DIST      = 5
    local SLOWNET_WAIT_SEC    = 1.0 -- Mobs na dikhein toh kitne sec baad current room ki taraf load/move kare
    local SLOWNET_ADV_SPEED   = 75  -- Slow-net glide speed (world stream hone ke liye smooth)
    local SLOWNET_MAX_ADVANCE = 150 -- Fallback forward limit (agar room folder bhi load na hua ho)

    -- State
    local AutoMobsEnabled     = false
    local AutoMobsMode        = "Walk" -- "Walk" | "Fly"
    local WalkSpeedValue      = 80
    local FlyHeightValue      = 12
    local ManualNoclip        = false
    local SlowNetGuardEnabled = true
    local AreaGuardEnabled    = true

    local FlyPos = nil
    local FlyActiveNow = false
    local FlyPlatform = nil
    local WasNoclipActive = false
    local SavedCollide = {}

    -- Room Center Cache (from workspace.DungeonRooms)
    local CachedRoomNum = nil
    local CachedRoomPos = nil
    local LastRoomLookupTime = 0

    -- Slow-Net World Load State
    local NoMobStartTime = 0
    local LastStreamReqTime = 0
    local LastWalkAdvTime = 0
    local AdvancedDist = 0
    local LastProgressDir = nil
    local WalkSafeY = nil
    local WalkVoidFloorActive = false

    -- Walk State
    local DefaultWalkSpeed = nil
    local WalkMovingNow = false
    local ActiveWalkSpeed = 80
    local ActiveMoveDir = Vector3.zero
    local SettingWS = false
    local LockedHum = nil
    local WSConn = nil

    -- Pathfinding State (Walk Mode)
    local CurrentWaypoints = {}
    local CurrentWpIndex = 1
    local PathTargetMob = nil
    local LastPathTargetPos = nil
    local IsComputingPath = false
    local LastStuckCheckPos = nil
    local LastStuckCheckTime = 0

    local LOSRayParams = RaycastParams.new()
    LOSRayParams.FilterType = Enum.RaycastFilterType.Exclude
    LOSRayParams.IgnoreWater = true
    LOSRayParams.RespectCanCollide = true

    local FloorRayParams = RaycastParams.new()
    FloorRayParams.FilterType = Enum.RaycastFilterType.Exclude
    FloorRayParams.IgnoreWater = true
    FloorRayParams.RespectCanCollide = true

    -- ==========================================
    -- PLATFORM HELPER (FLY + ANTI-FALL)
    -- ==========================================
    local function GetOrCreatePlatform()
        if FlyPlatform and FlyPlatform.Parent then
            return FlyPlatform
        end
        local old = workspace:FindFirstChild("SidAutoMobsPlatform")
        if old then old:Destroy() end

        local p = Instance.new("Part")
        p.Name = "SidAutoMobsPlatform"
        p.Size = Vector3.new(12, 1, 12)
        p.Anchored = true
        p.CanCollide = false
        p.CanQuery = true
        p.CanTouch = false
        p.Material = Enum.Material.Neon
        p.Color = Color3.fromRGB(0, 224, 255)
        p.Transparency = 1
        p.CFrame = CFrame.new(0, -5000, 0)
        p.Parent = workspace
        FlyPlatform = p
        return p
    end

    local function ShowPlatformUnder(pos, char, hum, hrp, invisible)
        local p = GetOrCreatePlatform()
        local hipOffset = (hum and hum.HipHeight or 2) + (hrp and (hrp.Size.Y * 0.5) or 1)
        p.CanCollide = true
        p.CanQuery = true
        p.Transparency = invisible and 1 or 0.55
        p.CFrame = CFrame.new(pos.X, pos.Y - hipOffset - (p.Size.Y * 0.5), pos.Z)
    end

    local function HidePlatform()
        if FlyPlatform and FlyPlatform.Parent then
            FlyPlatform.CanCollide = false
            FlyPlatform.Transparency = 1
            FlyPlatform.CFrame = CFrame.new(0, -5000, 0)
        end
    end

    -- ==========================================
    -- EXACT ROOM POSITION & STREAMING HELPERS
    -- ==========================================
    local function IsInDungeon()
        return game.PlaceId ~= LOBBY_PLACE_ID
    end

    local function GetCurrentRoomNumber()
        local r = workspace:GetAttribute("CurrentDungeonRoom")
        return tonumber(r)
    end

    local function GetRoomCenterPos(roomNum)
        if not roomNum then return nil end

        local now = os.clock()
        if CachedRoomNum == roomNum and CachedRoomPos and (now - LastRoomLookupTime) < 3 then
            return CachedRoomPos
        end
        if CachedRoomNum == roomNum and not CachedRoomPos and (now - LastRoomLookupTime) < 1 then
            return nil
        end

        CachedRoomNum = roomNum
        LastRoomLookupTime = now
        CachedRoomPos = nil

        local roomsFolder = workspace:FindFirstChild("DungeonRooms")
        if not roomsFolder then return nil end

        local roomObj = roomsFolder:FindFirstChild(tostring(roomNum))
        if not roomObj then return nil end

        if roomObj:IsA("BasePart") then
            CachedRoomPos = roomObj.Position
            return CachedRoomPos
        end

        if roomObj:IsA("Model") then
            local ok, cf, size = pcall(function() return roomObj:GetBoundingBox() end)
            if ok and cf and size and size.Magnitude > 0.5 then
                CachedRoomPos = cf.Position
                return CachedRoomPos
            end
        end

        -- Folder ya un-pivoted Model: parts ka center nikaalo
        local sum = Vector3.zero
        local count = 0
        for _, d in ipairs(roomObj:GetDescendants()) do
            if d:IsA("BasePart") then
                sum = sum + d.Position
                count = count + 1
                if count >= 30 then break end
            end
        end
        if count > 0 then
            CachedRoomPos = sum / count
            return CachedRoomPos
        end

        return nil
    end

    local function ResetSlowNetState()
        NoMobStartTime = 0
        AdvancedDist = 0
        WalkSafeY = nil
        if WalkVoidFloorActive then
            WalkVoidFloorActive = false
            if not FlyActiveNow then
                HidePlatform()
            end
        end
    end

    local function GetForwardTravelDir(hrp, hum)
        if hum and hum.MoveDirection.Magnitude > 0.15 then
            local md = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
            if md.Magnitude > 0.1 then
                LastProgressDir = md.Unit
                return LastProgressDir
            end
        end
        if LastProgressDir and LastProgressDir.Magnitude > 0.1 then
            return LastProgressDir
        end
        local look = Vector3.new(hrp.CFrame.LookVector.X, 0, hrp.CFrame.LookVector.Z)
        if look.Magnitude > 0.1 then
            return look.Unit
        end
        return Vector3.new(0, 0, -1)
    end

    local function RequestWorldStreamAt(pos1, pos2)
        local now = os.clock()
        if (now - LastStreamReqTime) < 1.5 then return end
        LastStreamReqTime = now

        task.spawn(function()
            if pos1 then
                pcall(function() LP:RequestStreamAroundAsync(pos1, 2) end)
            end
            if pos2 then
                pcall(function() LP:RequestStreamAroundAsync(pos2, 2) end)
            end
        end)
    end

    local function GetRayFilter(char)
        local filter = {}
        if char then table.insert(filter, char) end
        if FlyPlatform and FlyPlatform.Parent then table.insert(filter, FlyPlatform) end
        local mobsFolder = workspace:FindFirstChild("Mobs")
        if mobsFolder then table.insert(filter, mobsFolder) end
        return filter
    end

    local function HasGroundBelow(char, hrp)
        FloorRayParams.FilterDescendantsInstances = GetRayFilter(char)
        return workspace:Raycast(hrp.Position, Vector3.new(0, -16, 0), FloorRayParams) ~= nil
    end

    -- ==========================================
    -- NOCLIP & COLLISION HELPERS
    -- ==========================================
    local function IsNoclipActive()
        return ManualNoclip or (AutoMobsEnabled and AutoMobsMode == "Fly" and FlyActiveNow)
    end

    local function RestoreCollision()
        local char = LP.Character
        if char then
            for part, _ in pairs(SavedCollide) do
                if part and part.Parent and part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
            for _, name in ipairs({"HumanoidRootPart", "UpperTorso", "LowerTorso", "Torso", "Head"}) do
                local p = char:FindFirstChild(name)
                if p and p:IsA("BasePart") then
                    p.CanCollide = true
                end
            end
        end
        table.clear(SavedCollide)
    end

    local function ClearWalkPath()
        table.clear(CurrentWaypoints)
        CurrentWpIndex = 1
        PathTargetMob = nil
        LastPathTargetPos = nil
        LastStuckCheckPos = nil
    end

    local function SyncRunAnimSpeed(hum, speed)
        if not hum then return end
        local animator = hum:FindFirstChildOfClass("Animator")
        if not animator then return end

        local animMult = speed and math.clamp(speed / 22, 1, 4.5) or 1
        for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
            local n = string.lower(track.Name or "")
            if string.find(n, "run", 1, true) or string.find(n, "walk", 1, true) then
                pcall(function()
                    track:AdjustSpeed(animMult)
                end)
            end
        end
    end

    local function ApplyWalkSpeed(hum, spd)
        if not hum then return end
        ActiveWalkSpeed = spd
        if math.abs(hum.WalkSpeed - spd) > 0.5 then
            SettingWS = true
            hum.WalkSpeed = spd
            SettingWS = false
        end
    end

    local function EnsureWalkSpeedLock(hum)
        if not hum then return end
        if LockedHum == hum and WSConn then return end
        if WSConn then
            WSConn:Disconnect()
            WSConn = nil
        end
        LockedHum = hum
        WSConn = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            if AutoMobsEnabled and AutoMobsMode == "Walk" and WalkMovingNow and not SettingWS then
                if math.abs(hum.WalkSpeed - ActiveWalkSpeed) > 0.5 then
                    SettingWS = true
                    hum.WalkSpeed = ActiveWalkSpeed
                    SettingWS = false
                end
            end
        end)
    end

    local function StopWalkingCleanly(hum, hrp)
        WalkMovingNow = false
        ActiveMoveDir = Vector3.zero
        if hum then
            SyncRunAnimSpeed(hum, nil)
            if hrp then
                hum:MoveTo(hrp.Position)
                hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
            end
            if DefaultWalkSpeed then
                SettingWS = true
                hum.WalkSpeed = DefaultWalkSpeed
                SettingWS = false
                DefaultWalkSpeed = nil
            end
        end
    end

    local function ReleaseFlyToGround()
        FlyActiveNow = false
        FlyPos = nil
        HidePlatform()
        if not IsNoclipActive() then
            RestoreCollision()
        end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.PlatformStand = false
        end
    end

    local function StopAllAutoMovement()
        ResetSlowNetState()
        ReleaseFlyToGround()
        ClearWalkPath()
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        StopWalkingCleanly(hum, hrp)
    end

    -- ==========================================
    -- EXACT AREA-WISE MOB FINDER (ZERO GUESSWORK)
    -- Reads: workspace.CurrentDungeonRoom, mob.DungeonRoom, mob.Docile
    -- ==========================================
    local function GetNearestMob(fromPos)
        local mobsFolder = workspace:FindFirstChild("Mobs")
        if not mobsFolder then return nil, nil end

        local curRoom = AreaGuardEnabled and GetCurrentRoomNumber() or nil

        -- Tier 1: Unlocked & Active (DungeonRoom <= CurrentDungeonRoom AND Docile == false)
        local t1Mob, t1Pos, t1Room, t1Dist = nil, nil, math.huge, math.huge
        -- Tier 2: Current/Earlier room fallback (agar koi mob walk-in se pehle Docile=true ho)
        local t2Mob, t2Pos, t2Room, t2Dist = nil, nil, math.huge, math.huge

        for _, mob in ipairs(mobsFolder:GetChildren()) do
            if mob.Name ~= "TargetDummy" and not mob:GetAttribute("Owner") then
                local hpAttr = mob:GetAttribute("HP")
                local alive = false
                if hpAttr ~= nil then
                    alive = (tonumber(hpAttr) or 0) > 0
                else
                    local mHum = mob:FindFirstChildOfClass("Humanoid")
                    alive = (mHum ~= nil and mHum.Health > 0)
                end

                if alive then
                    local mobRoom = tonumber(mob:GetAttribute("DungeonRoom"))
                    local isDocile = (mob:GetAttribute("Docile") == true)

                    -- HARD LOCK: Aage ke locked room (DungeonRoom > CurrentDungeonRoom) ko kabhi target mat karo!
                    if curRoom ~= nil and mobRoom ~= nil and mobRoom > curRoom then
                        continue
                    end

                    local mPart = mob:FindFirstChild("HumanoidRootPart") or mob.PrimaryPart or mob:FindFirstChildWhichIsA("BasePart")
                    if mPart then
                        local pos = mPart.Position
                        local dist = (pos - fromPos).Magnitude
                        local effRoom = mobRoom or (curRoom or 0)

                        if not isDocile then
                            -- Pehle lower room finish karo, same room me sabse paas wala mob
                            if effRoom < t1Room or (effRoom == t1Room and dist < t1Dist) then
                                t1Room = effRoom
                                t1Dist = dist
                                t1Mob = mob
                                t1Pos = pos
                            end
                        else
                            -- Agar curRoom ke andar hi mob temporarily Docile hai (future room already skipped)
                            if (curRoom == nil) or (mobRoom ~= nil and mobRoom <= curRoom) then
                                if effRoom < t2Room or (effRoom == t2Room and dist < t2Dist) then
                                    t2Room = effRoom
                                    t2Dist = dist
                                    t2Mob = mob
                                    t2Pos = pos
                                end
                            end
                        end
                    end
                end
            end
        end

        if t1Mob then
            return t1Mob, t1Pos
        end
        if t2Mob then
            return t2Mob, t2Pos
        end
        return nil, nil
    end

    -- ==========================================
    -- LINE-OF-SIGHT & FORWARD-ONLY PATHFINDING
    -- ==========================================
    local function HasClearLineOfSight(char, fromPos, toPos)
        if math.abs(toPos.Y - fromPos.Y) > 6 then
            return false
        end
        LOSRayParams.FilterDescendantsInstances = GetRayFilter(char)

        local vec = toPos - fromPos
        if vec.Magnitude < 2 then return true end

        local hit1 = workspace:Raycast(fromPos + Vector3.new(0, 0.5, 0), vec, LOSRayParams)
        if hit1 then return false end
        local hit2 = workspace:Raycast(fromPos + Vector3.new(0, 2.2, 0), vec, LOSRayParams)
        if hit2 then return false end

        return true
    end

    local function PickForwardWaypointIndex(wps, livePos)
        if #wps < 2 then return #wps end

        local closestIdx = 2
        local closestDist = math.huge
        for i = 2, #wps do
            local wpPos = wps[i].Position
            local d = Vector3.new(wpPos.X - livePos.X, 0, wpPos.Z - livePos.Z).Magnitude
            if d < closestDist then
                closestDist = d
                closestIdx = i
            end
        end

        if closestIdx < #wps then
            local pCurr = wps[closestIdx].Position
            local pNext = wps[closestIdx + 1].Position
            local seg = Vector3.new(pNext.X - pCurr.X, 0, pNext.Z - pCurr.Z)
            local toCurr = Vector3.new(pCurr.X - livePos.X, 0, pCurr.Z - livePos.Z)
            if toCurr.Magnitude <= 6 or (seg.Magnitude > 0.01 and toCurr:Dot(seg) <= 0) then
                return closestIdx + 1
            end
        end

        return closestIdx
    end

    local function RequestPathAsync(startPos, targetMob, goalPos)
        if IsComputingPath then return end
        IsComputingPath = true
        PathTargetMob = targetMob
        LastPathTargetPos = goalPos

        task.spawn(function()
            local ok, path = pcall(function()
                local p = PathfindingService:CreatePath({
                    AgentRadius = 2.4,
                    AgentHeight = 5,
                    AgentCanJump = true,
                    AgentCanClimb = true,
                    WaypointSpacing = 6,
                })
                p:ComputeAsync(startPos, goalPos)
                return p
            end)

            if ok and path and path.Status == Enum.PathStatus.Success and AutoMobsEnabled and AutoMobsMode == "Walk" then
                local wps = path:GetWaypoints()
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if #wps >= 2 and hrp then
                    CurrentWaypoints = wps
                    CurrentWpIndex = PickForwardWaypointIndex(wps, hrp.Position)
                else
                    table.clear(CurrentWaypoints)
                    CurrentWpIndex = 1
                end
            else
                table.clear(CurrentWaypoints)
                CurrentWpIndex = 1
            end

            IsComputingPath = false
        end)
    end

    -- ==========================================
    -- PRE-PHYSICS LOOP (Stepped): NOCLIP + SPEED OVERRIDE
    -- ==========================================
    RunService.Stepped:Connect(function()
        local active = IsNoclipActive()
        local char = LP.Character

        if active then
            WasNoclipActive = true
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        SavedCollide[part] = true
                        part.CanCollide = false
                    end
                end
            end
        elseif WasNoclipActive then
            WasNoclipActive = false
            RestoreCollision()
        end

        if AutoMobsEnabled and AutoMobsMode == "Walk" and WalkMovingNow and char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 then
                if math.abs(hum.WalkSpeed - ActiveWalkSpeed) > 0.5 then
                    SettingWS = true
                    hum.WalkSpeed = ActiveWalkSpeed
                    SettingWS = false
                end
                if ActiveMoveDir.Magnitude > 0.05 then
                    local vel = hrp.AssemblyLinearVelocity
                    hrp.AssemblyLinearVelocity = Vector3.new(
                        ActiveMoveDir.X * ActiveWalkSpeed,
                        vel.Y,
                        ActiveMoveDir.Z * ActiveWalkSpeed
                    )
                end
            end
        end
    end)

    -- ==========================================
    -- MAIN AUTO MOBS LOOP (Heartbeat)
    -- ==========================================
    RunService.Heartbeat:Connect(function(rawDt)
        if not AutoMobsEnabled then return end

        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (hrp and hum) or hum.Health <= 0 then
            ResetSlowNetState()
            ReleaseFlyToGround()
            ClearWalkPath()
            WalkMovingNow = false
            ActiveMoveDir = Vector3.zero
            return
        end

        local dt = math.min(rawDt, 0.05)
        local targetMob, mobPos = GetNearestMob(hrp.Position)

        if mobPos then
            local flatTo = Vector3.new(mobPos.X - hrp.Position.X, 0, mobPos.Z - hrp.Position.Z)
            if flatTo.Magnitude > 25 then
                LastProgressDir = flatTo.Unit
            end
            if NoMobStartTime ~= 0 or WalkVoidFloorActive then
                ResetSlowNetState()
            end
        end

        -- ======================================
        -- FLY MODE (EXACT ROOM-LOCK + EXACT ROOM WORLD-LOADER)
        -- ======================================
        if AutoMobsMode == "Fly" then
            if WalkMovingNow then
                StopWalkingCleanly(hum, hrp)
                ClearWalkPath()
            end

            if not mobPos then
                if SlowNetGuardEnabled and IsInDungeon() then
                    local now = os.clock()
                    if NoMobStartTime == 0 then
                        NoMobStartTime = now
                        AdvancedDist = 0
                    end

                    if hum.PlatformStand then
                        hum.PlatformStand = false
                    end

                    FlyActiveNow = true
                    if not FlyPos or (hrp.Position - FlyPos).Magnitude > 80 then
                        FlyPos = hrp.Position
                    end

                    local curRoom = GetCurrentRoomNumber()
                    local remMobs = tonumber(workspace:GetAttribute("NumMobsInRoomRemaining"))
                    local roomPos = curRoom and GetRoomCenterPos(curRoom) or nil

                    -- Agar current room me mobs bache hain par slow net se load nahi hue -> seedha us room pe jao!
                    if roomPos and (remMobs == nil or remMobs > 0) then
                        RequestWorldStreamAt(roomPos, nil)
                        if (now - NoMobStartTime) >= SLOWNET_WAIT_SEC then
                            local goal = Vector3.new(roomPos.X, roomPos.Y + FlyHeightValue, roomPos.Z)
                            local diff = goal - FlyPos
                            if diff.Magnitude > 8 then
                                local step = math.min(SLOWNET_ADV_SPEED * dt, diff.Magnitude)
                                FlyPos = FlyPos + (diff.Unit * step)
                            end
                        end
                        ShowPlatformUnder(FlyPos, char, hum, hrp, false)
                        local lookPt = Vector3.new(roomPos.X, FlyPos.Y, roomPos.Z)
                        if (lookPt - FlyPos).Magnitude > 0.5 then
                            hrp.CFrame = CFrame.lookAt(FlyPos, lookPt)
                        end
                    elseif remMobs == 0 then
                        -- Room clear ho chuka hai (ya boss khatam) -> safe hold, void me mat bhaago
                        local nextRoomPos = curRoom and GetRoomCenterPos(curRoom + 1) or nil
                        if nextRoomPos then
                            RequestWorldStreamAt(nextRoomPos, nil)
                        end
                        ShowPlatformUnder(FlyPos, char, hum, hrp, false)
                        hrp.CFrame = CFrame.new(FlyPos) * hrp.CFrame.Rotation
                    else
                        -- Fallback: agar DungeonRooms folder bhi stream nahi hua toh aage stream + glide karo
                        local travelDir = GetForwardTravelDir(hrp, hum)
                        RequestWorldStreamAt(FlyPos + travelDir * 65, FlyPos + travelDir * 130)
                        if (now - NoMobStartTime) >= SLOWNET_WAIT_SEC and AdvancedDist < SLOWNET_MAX_ADVANCE then
                            local step = math.min(SLOWNET_ADV_SPEED * dt, SLOWNET_MAX_ADVANCE - AdvancedDist)
                            FlyPos = FlyPos + (travelDir * step)
                            AdvancedDist = AdvancedDist + step
                        end
                        ShowPlatformUnder(FlyPos, char, hum, hrp, false)
                        hrp.CFrame = CFrame.lookAt(FlyPos, FlyPos + travelDir)
                    end

                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    if hum:GetState() == Enum.HumanoidStateType.Freefall then
                        hum:ChangeState(Enum.HumanoidStateType.Running)
                    end
                    return
                end

                if FlyActiveNow or FlyPos ~= nil then
                    ReleaseFlyToGround()
                end
                return
            end

            if hum.PlatformStand then
                hum.PlatformStand = false
            end

            FlyActiveNow = true

            if not FlyPos or (hrp.Position - FlyPos).Magnitude > 80 then
                FlyPos = hrp.Position
            end

            local goalPos = Vector3.new(mobPos.X, mobPos.Y + FlyHeightValue, mobPos.Z)
            local diff = goalPos - FlyPos
            local dist = diff.Magnitude

            if dist > 0.75 then
                local step = math.min(FLY_FIXED_SPEED * dt, dist)
                FlyPos = FlyPos + (diff.Unit * step)
            else
                FlyPos = goalPos
            end

            ShowPlatformUnder(FlyPos, char, hum, hrp, false)

            local lookTarget = Vector3.new(mobPos.X, FlyPos.Y, mobPos.Z)
            if (lookTarget - FlyPos).Magnitude > 0.25 then
                hrp.CFrame = CFrame.lookAt(FlyPos, lookTarget)
            else
                local _, yaw, _ = hrp.CFrame:ToEulerAnglesYXZ()
                hrp.CFrame = CFrame.new(FlyPos) * CFrame.Angles(0, yaw, 0)
            end

            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero

            if hum:GetState() == Enum.HumanoidStateType.Freefall then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end

        -- ======================================
        -- WALK MODE (EXACT ROOM-LOCK + EXACT ROOM WORLD-LOADER)
        -- ======================================
        else
            if FlyActiveNow or FlyPos ~= nil then
                ReleaseFlyToGround()
            end

            EnsureWalkSpeedLock(hum)

            if not mobPos then
                if SlowNetGuardEnabled and IsInDungeon() then
                    local now = os.clock()
                    if NoMobStartTime == 0 then
                        NoMobStartTime = now
                        AdvancedDist = 0
                        WalkSafeY = hrp.Position.Y
                    end

                    if not HasGroundBelow(char, hrp) then
                        WalkVoidFloorActive = true
                        ShowPlatformUnder(Vector3.new(hrp.Position.X, WalkSafeY, hrp.Position.Z), char, hum, hrp, true)
                        if hrp.Position.Y < (WalkSafeY - 2) then
                            hrp.AssemblyLinearVelocity = Vector3.zero
                            hrp.CFrame = CFrame.new(hrp.Position.X, WalkSafeY, hrp.Position.Z) * hrp.CFrame.Rotation
                        end
                    elseif WalkVoidFloorActive then
                        WalkVoidFloorActive = false
                        HidePlatform()
                        WalkSafeY = hrp.Position.Y
                    end

                    local curRoom = GetCurrentRoomNumber()
                    local remMobs = tonumber(workspace:GetAttribute("NumMobsInRoomRemaining"))
                    local roomPos = curRoom and GetRoomCenterPos(curRoom) or nil

                    if roomPos and (remMobs == nil or remMobs > 0) then
                        RequestWorldStreamAt(roomPos, nil)
                        if (now - NoMobStartTime) >= SLOWNET_WAIT_SEC and (now - LastWalkAdvTime) >= 0.3 then
                            LastWalkAdvTime = now
                            if (roomPos - hrp.Position).Magnitude > 14 then
                                hum:MoveTo(roomPos)
                            end
                        end
                    elseif remMobs ~= 0 then
                        local travelDir = GetForwardTravelDir(hrp, hum)
                        RequestWorldStreamAt(hrp.Position + travelDir * 65, hrp.Position + travelDir * 130)
                        if (now - NoMobStartTime) >= SLOWNET_WAIT_SEC and AdvancedDist < SLOWNET_MAX_ADVANCE then
                            if (now - LastWalkAdvTime) >= 0.3 then
                                LastWalkAdvTime = now
                                local step = math.min(18, SLOWNET_MAX_ADVANCE - AdvancedDist)
                                AdvancedDist = AdvancedDist + step
                                local nextPt = hrp.Position + (travelDir * step)
                                hum:MoveTo(Vector3.new(nextPt.X, WalkSafeY or hrp.Position.Y, nextPt.Z))
                            end
                        end
                    elseif WalkMovingNow or #CurrentWaypoints > 0 then
                        ClearWalkPath()
                        StopWalkingCleanly(hum, hrp)
                    end
                    return
                end

                if WalkMovingNow or #CurrentWaypoints > 0 then
                    ClearWalkPath()
                    StopWalkingCleanly(hum, hrp)
                end
                return
            end

            local curPos = hrp.Position
            local flatToMob = Vector3.new(mobPos.X - curPos.X, 0, mobPos.Z - curPos.Z)
            local flatDistToMob = flatToMob.Magnitude

            if flatDistToMob <= WALK_STOP_DIST and math.abs(mobPos.Y - curPos.Y) < 10 then
                if WalkMovingNow then
                    StopWalkingCleanly(hum, hrp)
                end
                return
            end

            if not DefaultWalkSpeed then
                DefaultWalkSpeed = (hum.WalkSpeed >= 12 and hum.WalkSpeed <= 45) and hum.WalkSpeed or 16
            end

            hum.PlatformStand = false
            hum.AutoRotate = true

            local maxSpeed = math.clamp(WalkSpeedValue, 16, MAX_WALK_SPEED)
            local moveTargetPos = mobPos
            local needJump = false

            if HasClearLineOfSight(char, curPos, mobPos) then
                if #CurrentWaypoints > 0 then
                    table.clear(CurrentWaypoints)
                    CurrentWpIndex = 1
                end
                moveTargetPos = mobPos
            else
                local needPath = (PathTargetMob ~= targetMob)
                    or (not LastPathTargetPos)
                    or ((mobPos - LastPathTargetPos).Magnitude > 14)
                    or (#CurrentWaypoints == 0)
                    or (CurrentWpIndex > #CurrentWaypoints)

                if needPath then
                    RequestPathAsync(curPos, targetMob, mobPos)
                end

                if #CurrentWaypoints > 0 and CurrentWpIndex <= #CurrentWaypoints then
                    local reachRadius = math.clamp(maxSpeed * dt * 1.6 + 5, 6, 24)

                    while CurrentWpIndex < #CurrentWaypoints do
                        local wp = CurrentWaypoints[CurrentWpIndex]
                        local nextWp = CurrentWaypoints[CurrentWpIndex + 1]
                        local toWp = Vector3.new(wp.Position.X - curPos.X, 0, wp.Position.Z - curPos.Z)
                        local seg = Vector3.new(nextWp.Position.X - wp.Position.X, 0, nextWp.Position.Z - wp.Position.Z)

                        if toWp.Magnitude <= reachRadius or (seg.Magnitude > 0.01 and toWp:Dot(seg) <= 0) then
                            if wp.Action == Enum.PathWaypointAction.Jump then
                                needJump = true
                            end
                            CurrentWpIndex += 1
                        else
                            break
                        end
                    end

                    local activeWp = CurrentWaypoints[CurrentWpIndex]
                    if activeWp then
                        moveTargetPos = activeWp.Position
                        if activeWp.Action == Enum.PathWaypointAction.Jump then
                            needJump = true
                        end
                    end
                end
            end

            local remToMob = math.max(0, flatDistToMob - WALK_STOP_DIST)
            local noOvershootCap = math.max(24, remToMob / 0.07)
            local effectiveSpeed = math.min(maxSpeed, noOvershootCap)

            local flatToTarget = Vector3.new(moveTargetPos.X - curPos.X, 0, moveTargetPos.Z - curPos.Z)
            if flatToTarget.Magnitude > 0.1 then
                ActiveMoveDir = flatToTarget.Unit
            else
                ActiveMoveDir = Vector3.zero
            end

            WalkMovingNow = true
            ApplyWalkSpeed(hum, effectiveSpeed)
            SyncRunAnimSpeed(hum, effectiveSpeed)

            hum:MoveTo(moveTargetPos)
            if ActiveMoveDir.Magnitude > 0.05 then
                local vel = hrp.AssemblyLinearVelocity
                hrp.AssemblyLinearVelocity = Vector3.new(
                    ActiveMoveDir.X * effectiveSpeed,
                    vel.Y,
                    ActiveMoveDir.Z * effectiveSpeed
                )
            end

            local now = os.clock()
            if not LastStuckCheckPos then
                LastStuckCheckPos = curPos
                LastStuckCheckTime = now
            elseif (now - LastStuckCheckTime) >= 0.55 then
                if (curPos - LastStuckCheckPos).Magnitude < 2 then
                    needJump = true
                    RequestPathAsync(curPos, targetMob, mobPos)
                end
                LastStuckCheckPos = curPos
                LastStuckCheckTime = now
            end

            if needJump then
                hum.Jump = true
            end
        end
    end)

    LP.CharacterAdded:Connect(function()
        ResetSlowNetState()
        CachedRoomNum = nil
        CachedRoomPos = nil
        LastProgressDir = nil
        FlyPos = nil
        FlyActiveNow = false
        WalkMovingNow = false
        ActiveMoveDir = Vector3.zero
        DefaultWalkSpeed = nil
        LockedHum = nil
        if WSConn then
            WSConn:Disconnect()
            WSConn = nil
        end
        ClearWalkPath()
        HidePlatform()
        table.clear(SavedCollide)
    end)

    -- ==========================================
    -- UI CONTROLS
    -- ==========================================
    TargetTab:CreateToggle({
        Name = "Auto Mobs",
        CurrentValue = false,
        Flag = "SidAutoMobs",
        Callback = function(Value)
            AutoMobsEnabled = (Value == true)
            if not AutoMobsEnabled then
                StopAllAutoMovement()
            end
        end
    })

    TargetTab:CreateToggle({
        Name = "Exact Room Lock (Area-Wise Clear)",
        CurrentValue = true,
        Flag = "SidAreaLockGuard",
        Callback = function(Value)
            AreaGuardEnabled = (Value == true)
            ClearWalkPath()
        end
    })

    TargetTab:CreateToggle({
        Name = "Slow-Net Anti-Fall & Exact Room Loader",
        CurrentValue = true,
        Flag = "SidSlowNetGuard",
        Callback = function(Value)
            SlowNetGuardEnabled = (Value == true)
            if not SlowNetGuardEnabled then
                ResetSlowNetState()
                if AutoMobsEnabled and AutoMobsMode == "Fly" and FlyActiveNow then
                    local char = LP.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp and not select(2, GetNearestMob(hrp.Position)) then
                        ReleaseFlyToGround()
                    end
                end
            end
        end
    })

    TargetTab:CreateDropdown({
        Name = "Auto Mobs Mode",
        Options = {"Walk", "Fly"},
        CurrentOption = {"Walk"},
        MultipleOptions = false,
        Flag = "SidAutoMobsMode",
        Callback = function(Option)
            local picked = "Walk"
            if type(Option) == "table" then
                picked = Option[1] or "Walk"
            elseif type(Option) == "string" then
                picked = Option
            end

            if picked ~= AutoMobsMode then
                ResetSlowNetState()
                if AutoMobsMode == "Fly" then
                    ReleaseFlyToGround()
                else
                    ClearWalkPath()
                    local char = LP.Character
                    StopWalkingCleanly(
                        char and char:FindFirstChildOfClass("Humanoid"),
                        char and char:FindFirstChild("HumanoidRootPart")
                    )
                end
                AutoMobsMode = picked
            end
        end
    })

    TargetTab:CreateSlider({
        Name = "Auto Mobs Walk Speed (Fly Fixed 150)",
        Range = {16, MAX_WALK_SPEED},
        Increment = 1,
        Suffix = " Speed",
        CurrentValue = 80,
        Flag = "SidAutoMobsWalkSpeed",
        Callback = function(Value)
            local num = tonumber(Value)
            if not num and type(Value) == "table" then
                num = tonumber(Value.Value or Value[1])
            end
            WalkSpeedValue = math.clamp(num or 80, 16, MAX_WALK_SPEED)
        end
    })

    TargetTab:CreateSlider({
        Name = "Fly Height (Above Mob)",
        Range = {0, 50},
        Increment = 1,
        Suffix = " Studs",
        CurrentValue = 12,
        Flag = "SidFlyHeight",
        Callback = function(Value)
            local num = tonumber(Value)
            if not num and type(Value) == "table" then
                num = tonumber(Value.Value or Value[1])
            end
            FlyHeightValue = math.clamp(num or 12, 0, 50)
        end
    })

    -- Separate Noclip Toggle: Default OFF, NO Flag
    TargetTab:CreateToggle({
        Name = "Noclip",
        CurrentValue = false,
        Callback = function(Value)
            ManualNoclip = (Value == true)
            if not IsNoclipActive() then
                RestoreCollision()
            end
        end
    })
end

                

--====================================================
-- DUNGEON HEROES | AUTO SKILL AURA + SELECTIVE SPAM (FIXED)
-- Detects Equipped Skills BEFORE Creating Dropdown
-- Supports Slots 1-4 + Slot 5 (Ultimate) | Multi-Select
--====================================================
do
    local SkillAuraEnabled = false
    local SkillAuraRunning = false
    local SelectedOnlyMode = false

    local SelectedSkillsMap = {} -- [SkillId] = true
    local LabelToSkillId = {}    -- ["[S1] Skill Name"] = "SkillId"
    local LastEquipSignature = ""
    local SkillDropdown = nil

    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local function KeepCap()
        local fn = setthreadidentity or setidentity or setthreadcontext
        if type(fn) == "function" then
            pcall(fn, 8)
        end
    end

    local function RunGame(fn)
        local done = false
        local ok, r1, r2 = false, nil, nil
        task.spawn(function()
            ok, r1, r2 = pcall(fn)
            done = true
        end)
        if not done then
            local t0 = os.clock()
            while not done and (os.clock() - t0 < 5) do
                RunService.Heartbeat:Wait()
            end
        end
        KeepCap()
        return ok, r1, r2
    end

    local Remotes = ReplicatedStorage:WaitForChild("Remotes")
    local UseSkillRemote = Remotes:WaitForChild("UseSkill")
    local PlayerSkillAttackRemote = Remotes:WaitForChild("PlayerSkillAttack")
    local InterruptSkillRemote = Remotes:WaitForChild("InterruptSkill")
    local UseUltimateRemote = Remotes:FindFirstChild("Masteries/UseUltimate")

    local ProfileSystem, Items, SkillsSystem, MasteriesSystem
    RunGame(function()
        pcall(function() ProfileSystem = require(ReplicatedStorage.Systems.Profile) end)
        pcall(function() Items = require(ReplicatedStorage.Systems.Items) end)
        pcall(function() SkillsSystem = require(ReplicatedStorage.Systems.Skills) end)
        pcall(function() MasteriesSystem = require(ReplicatedStorage.Systems.Masteries) end)
    end)

    local SKILL_AURA_CONFIG = {
        KillRange = 200,
        AttackSpeed = 0.001
    }

    -- ==========================================
    -- HELPER: CLEAN DISPLAY NAME
    -- ==========================================
    local function GetSkillDisplayName(SkillId)
        local Ok, Nice = RunGame(function()
            if SkillsSystem then
                local Data = SkillsSystem:GetSkillData(SkillId)
                if type(Data) == "table" then
                    local N = Data.DisplayName or Data.Name
                    if type(N) == "string" and #N > 0 then
                        return N
                    end
                end
            end
            return SkillId
        end)
        return (Ok and type(Nice) == "string" and #Nice > 0) and Nice or SkillId
    end

    -- ==========================================
    -- LIVE AUTO-DETECTION FOR SLOTS 1-4 & SLOT 5 (ULTIMATE)
    -- ==========================================
    local function GetAllActiveSkills()
        local Ok, Result = RunGame(function()
            local ActiveSkills = {}
            local Seen = {}

            local function AddSkill(SkillId, IsUlt, SlotTag, CustomDisplay)
                if type(SkillId) == "string" and #SkillId > 0 and not Seen[SkillId] then
                    Seen[SkillId] = true
                    local Display = CustomDisplay
                    if not (type(Display) == "string" and #Display > 0) then
                        if SkillsSystem then
                            local okD, d = pcall(function() return SkillsSystem:GetSkillData(SkillId) end)
                            if okD and type(d) == "table" and type(d.DisplayName or d.Name) == "string" then
                                Display = d.DisplayName or d.Name
                            end
                        end
                    end
                    Display = (type(Display) == "string" and #Display > 0) and Display or SkillId
                    table.insert(ActiveSkills, {
                        Name = SkillId,
                        DisplayName = Display,
                        SlotTag = SlotTag,
                        Label = string.format("[%s] %s", SlotTag, Display),
                        IsUltimate = IsUlt == true
                    })
                end
            end

            -- 1. SLOTS 1-4 via Official Skills:GetSkillInActiveSlot
            if SkillsSystem then
                for Slot = 1, 4 do
                    local okS, SkillName = pcall(function()
                        return SkillsSystem:GetSkillInActiveSlot(LocalPlayer, Slot)
                    end)
                    if okS and type(SkillName) == "string" and #SkillName > 0 then
                        AddSkill(SkillName, false, "S" .. tostring(Slot))
                    end
                end
            end

            -- 2. SLOTS 1-4 FALLBACK: ProfileSystem OR Direct PlayerGui.Profile.Equipped
            local Profile = nil
            if ProfileSystem then
                pcall(function() Profile = ProfileSystem:GetProfile(LocalPlayer) end)
            end
            if not Profile then
                local pg = LocalPlayer:FindFirstChild("PlayerGui")
                Profile = pg and pg:FindFirstChild("Profile")
            end

            if Profile and Profile:FindFirstChild("Equipped") then
                for Slot = 1, 4 do
                    local SlotFolder = Profile.Equipped:FindFirstChild("Skill" .. tostring(Slot))
                    if SlotFolder then
                        for _, Child in ipairs(SlotFolder:GetChildren()) do
                            local SkillId = nil
                            local NiceName = nil
                            if Items then
                                local okData, ItemData = pcall(function()
                                    return Items:GetItemData(Child.Name)
                                end)
                                if okData and type(ItemData) == "table" then
                                    if type(ItemData.Skill) == "string" and #ItemData.Skill > 0 then
                                        SkillId = ItemData.Skill
                                    end
                                    if type(ItemData.DisplayName) == "string" and #ItemData.DisplayName > 0 then
                                        NiceName = ItemData.DisplayName
                                    end
                                end
                            end
                            -- Pure Instance fallback (e.g. "ViridianSporestormSkill" -> "ViridianSporestorm")
                            if not SkillId then
                                SkillId = string.gsub(Child.Name, "Skill$", "")
                            end
                            AddSkill(SkillId, false, "S" .. tostring(Slot), NiceName)
                        end
                    end
                end
            end

            -- 3. SLOT 5 (MASTERY ULTIMATE)
            local UltAdded = false
            if MasteriesSystem then
                local okUlt, UltTable = pcall(function()
                    return MasteriesSystem:GetEquippedUltimate(LocalPlayer)
                end)
                if okUlt and type(UltTable) == "table" and type(UltTable.abilityId) == "string" and #UltTable.abilityId > 0 then
                    AddSkill(UltTable.abilityId, true, "ULT", UltTable.displayName or UltTable.name)
                    UltAdded = true
                end
            end

            if not UltAdded and Profile and Profile:FindFirstChild("Masteries") then
                local ActiveMastery = Profile.Masteries:FindFirstChild("ActiveMastery")
                if ActiveMastery and ActiveMastery:IsA("StringValue") and #ActiveMastery.Value > 0 then
                    AddSkill(ActiveMastery.Value .. "Ultimate", true, "ULT", ActiveMastery.Value .. " Ultimate")
                end
            end

            return ActiveSkills
        end)

        return (Ok and type(Result) == "table") and Result or {}
    end

    -- ==========================================
    -- BUILD OPTIONS & SAFE DROPDOWN REFRESH
    -- ==========================================
    local function BuildDropdownData(ActiveSkills)
        local SigParts = {}
        local NewOptions = {}
        local NewMap = {}
        local PreservedLabels = {}

        for _, Entry in ipairs(ActiveSkills) do
            table.insert(SigParts, Entry.SlotTag .. ":" .. Entry.Name)
            table.insert(NewOptions, Entry.Label)
            NewMap[Entry.Label] = Entry.Name
            if SelectedSkillsMap[Entry.Name] then
                table.insert(PreservedLabels, Entry.Label)
            end
        end

        if #NewOptions == 0 then
            NewOptions = {"No Skills Equipped"}
        end

        return NewOptions, NewMap, PreservedLabels, table.concat(SigParts, "|")
    end

    local function RefreshSkillDropdown(Force)
        local ActiveSkills = GetAllActiveSkills()
        local NewOptions, NewMap, PreservedLabels, Signature = BuildDropdownData(ActiveSkills)

        if not Force and Signature == LastEquipSignature then
            return
        end
        LastEquipSignature = Signature
        LabelToSkillId = NewMap

        if type(SkillDropdown) ~= "table" then return end
        KeepCap()

        if type(SkillDropdown.Refresh) == "function" then
            local ok1 = pcall(function() SkillDropdown:Refresh(NewOptions, PreservedLabels) end)
            if not ok1 then
                pcall(function() SkillDropdown:Refresh(NewOptions) end)
            end
        elseif type(SkillDropdown.SetOptions) == "function" then
            pcall(function() SkillDropdown:SetOptions(NewOptions) end)
        elseif type(SkillDropdown.Update) == "function" then
            pcall(function() SkillDropdown:Update(NewOptions) end)
        end
    end

    local function HookEquippedWatchers()
        local DebouncePending = false
        local function QueueRefresh()
            if DebouncePending then return end
            DebouncePending = true
            task.delay(0.3, function()
                DebouncePending = false
                RefreshSkillDropdown(false)
            end)
        end

        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        local Profile = pg and pg:FindFirstChild("Profile")
        if not Profile then return end

        local Equipped = Profile:FindFirstChild("Equipped")
        if Equipped then
            for Slot = 1, 4 do
                local Folder = Equipped:FindFirstChild("Skill" .. tostring(Slot))
                if Folder then
                    Folder.ChildAdded:Connect(QueueRefresh)
                    Folder.ChildRemoved:Connect(QueueRefresh)
                end
            end
        end

        local Masteries = Profile:FindFirstChild("Masteries")
        local ActiveMastery = Masteries and Masteries:FindFirstChild("ActiveMastery")
        if ActiveMastery and ActiveMastery:IsA("StringValue") then
            ActiveMastery.Changed:Connect(QueueRefresh)
        end
    end

    -- ==========================================
    -- GET EXACT HIT COUNT FOR ANY SKILL
    -- ==========================================
    local function GetSkillHitsCount(SkillName)
        local Ok, Count = RunGame(function()
            if SkillsSystem then
                local okH, HitTable = pcall(function()
                    return SkillsSystem:GetSkillHitTable(LocalPlayer, SkillName)
                end)
                if okH and type(HitTable) == "table" and #HitTable > 0 then
                    return #HitTable
                end

                local okD, SkillData = pcall(function()
                    return SkillsSystem:GetSkillData(SkillName)
                end)
                if okD and type(SkillData) == "table" and type(SkillData.Hits) == "table" and #SkillData.Hits > 0 then
                    return #SkillData.Hits
                end
            end
            return 1
        end)
        return (Ok and type(Count) == "number" and Count > 0) and Count or 1
    end

    -- ==========================================
    -- COLLECT TARGET MOBS IN RANGE
    -- ==========================================
    local function GetTargetsInRange()
        local Character = LocalPlayer.Character
        local HRP = Character and Character:FindFirstChild("HumanoidRootPart")
        local MobsFolder = workspace:FindFirstChild("Mobs")

        if not HRP or not MobsFolder then
            return {}
        end

        local Range = (CONFIG and CONFIG.KillRange) or SKILL_AURA_CONFIG.KillRange or 200
        local RealMobs = {}
        local DummyMobs = {}

        for _, Mob in ipairs(MobsFolder:GetChildren()) do
            local MobHRP = Mob:FindFirstChild("HumanoidRootPart")
            local HP = Mob:GetAttribute("HP")

            if MobHRP
                and HP ~= "0"
                and HP ~= 0
                and not Mob:GetAttribute("Owner")
                and (MobHRP.Position - HRP.Position).Magnitude <= Range then

                if Mob.Name == "TargetDummy" then
                    table.insert(DummyMobs, Mob)
                else
                    table.insert(RealMobs, Mob)
                end
            end
        end

        local BaseMobs = (#RealMobs > 0) and RealMobs or DummyMobs
        if #BaseMobs == 0 then
            return {}
        end

        local TargetTable = {}
        for _, Mob in ipairs(BaseMobs) do
            for _ = 1, 4 do
                table.insert(TargetTable, Mob)
            end
        end

        return TargetTable
    end

    -- ==========================================
    -- MAIN SKILL AURA LOOP
    -- ==========================================
    local function StartSkillAura()
        if SkillAuraRunning then return end
        SkillAuraRunning = true

        task.spawn(function()
            while SkillAuraEnabled do
                task.wait()

                local EquippedSkills = GetAllActiveSkills()
                local SkillsToCast = {}

                if SelectedOnlyMode then
                    for _, Entry in ipairs(EquippedSkills) do
                        if SelectedSkillsMap[Entry.Name] then
                            table.insert(SkillsToCast, Entry)
                        end
                    end
                else
                    SkillsToCast = EquippedSkills
                end

                local InitialTargets = GetTargetsInRange()

                if #SkillsToCast > 0 and #InitialTargets > 0 then
                    for _, SkillEntry in ipairs(SkillsToCast) do
                        if not SkillAuraEnabled then break end

                        local Targets = GetTargetsInRange()
                        if #Targets == 0 then break end

                        local SkillName = SkillEntry.Name
                        local HitCount = GetSkillHitsCount(SkillName)

                        if SkillEntry.IsUltimate and UseUltimateRemote then
                            pcall(function()
                                UseUltimateRemote:FireServer()
                            end)
                        end

                        UseSkillRemote:FireServer(SkillName, 1)
                        task.wait(0.04)

                        for HitIndex = 1, HitCount do
                            if not SkillAuraEnabled then break end
                            PlayerSkillAttackRemote:FireServer(Targets, SkillName, HitIndex)
                            if HitCount > 1 then
                                task.wait(0.02)
                            end
                        end

                        task.wait(0.03)
                        InterruptSkillRemote:FireServer()

                        task.wait(SKILL_AURA_CONFIG.AttackSpeed)
                    end
                else
                    task.wait(0.1)
                end
            end
            SkillAuraRunning = false
        end)
    end

    -- ==========================================
    -- PRE-DETECT SKILLS BEFORE CREATING DROPDOWN
    -- ==========================================
    local InitialSkills = GetAllActiveSkills()
    local WaitStart = os.clock()
    while #InitialSkills == 0 and (os.clock() - WaitStart < 2.5) do
        task.wait(0.2)
        InitialSkills = GetAllActiveSkills()
    end

    local InitialOptions, InitialMap, _, InitialSig = BuildDropdownData(InitialSkills)
    LabelToSkillId = InitialMap
    LastEquipSignature = InitialSig

    -- ==========================================
    -- UI CONTROLS ON MAINTAB
    -- ==========================================
    KeepCap()
    MainTab:CreateToggle({
        Name = "Skill Aura",
        CurrentValue = false,
        Flag = "SkillAura",
        Callback = function(Value)
            SkillAuraEnabled = Value
            if Value then
                RefreshSkillDropdown(false)
                StartSkillAura()
            end
        end
    })

    MainTab:CreateToggle({
        Name = "Spam Selected Skills Only",
        CurrentValue = false,
        Flag = "SkillAuraSelectedOnly",
        Callback = function(Value)
            SelectedOnlyMode = Value
        end
    })

    SkillDropdown = MainTab:CreateDropdown({
        Name = "Select Skills to Spam",
        Options = InitialOptions,
        CurrentOption = {},
        MultipleOptions = true,
        Flag = "SkillAuraSelectedSkills",
        Callback = function(Selected)
            table.clear(SelectedSkillsMap)

            local function AddLabel(Label)
                if type(Label) ~= "string" then return end
                local SkillId = LabelToSkillId[Label] or Label
                if SkillId ~= "No Skills Equipped" then
                    SelectedSkillsMap[SkillId] = true
                end
            end

            if type(Selected) == "table" then
                for k, v in pairs(Selected) do
                    if type(k) == "number" and type(v) == "string" then
                        AddLabel(v)
                    elseif type(k) == "string" and v == true then
                        AddLabel(k)
                    end
                end
            elseif type(Selected) == "string" then
                AddLabel(Selected)
            end
        end
    })

    MainTab:CreateButton({
        Name = "Refresh Equipped Skills",
        Callback = function()
            RefreshSkillDropdown(true)
        end
    })

    task.defer(HookEquippedWatchers)
end

                                        
UtilityTab:CreateSection("Auto Booster")

-- ==========================================
-- AUTO ACTIVATE BOOSTERS (FIXED + FAVORITE SAFE)
-- ==========================================
do
    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")

    local Player = Players.LocalPlayer
    local Items = require(RS.Systems.Items)
    local ProfileSys = require(RS.Systems.Profile)
    local ActivateBooster = RS:WaitForChild("Remotes"):WaitForChild("ActivateBooster")

    local AutoEnabled = false
    local WorkerId = 0
    local CooldownMap = {} -- Temporary 10s cooldown if server rejects (never permanently locks!)

    local function GetInventoryFolder()
        local ok, folder = pcall(function()
            return Items:GetPlayerItemFolder(Player, "Inventory")
        end)
        if ok and folder then return folder end

        local okP, prof = pcall(function()
            return ProfileSys:GetProfile(Player)
        end)
        if okP and prof then
            return prof:FindFirstChild("Inventory")
        end
        return nil
    end

    local function GetItemIdSafe(item)
        local ok, id = pcall(function()
            return Items:GetItemId(item)
        end)
        if ok and type(id) == "string" and id ~= "" then
            return id
        end
        return item.Name
    end

    local function IsBoosterItem(item, itemId, itemData)
        if type(itemData) == "table" then
            local cat = string.lower(tostring(itemData.Category or ""))
            local typ = string.lower(tostring(itemData.Type or ""))
            if cat == "booster" or typ == "booster" or string.find(cat, "boost", 1, true) then
                return true
            end
        end
        local lowId = string.lower(tostring(itemId or ""))
        return string.find(lowId, "booster", 1, true) ~= nil and not string.find(lowId, "chest", 1, true)
    end

    local function IsProtectedFavorite(item)
        local ok, fav = pcall(function()
            return Items:ItemIsFavorited(item)
        end)
        if ok and fav == true then return true end
        for _, key in ipairs({"Favorite", "Favorited", "Starred", "Locked"}) do
            local c = item:FindFirstChild(key)
            if c and (not c:IsA("ValueBase") or c.Value == true) then return true end
            if item:GetAttribute(key) == true then return true end
        end
        return false
    end

    local function GetCountNow(item)
        if not item or not item.Parent then return 0 end
        local c = item:FindFirstChild("Count")
        return c and tonumber(c.Value) or 1
    end

    local function ScanBoosters()
        local Inventory = GetInventoryFolder()
        if not Inventory then return end

        local Now = os.clock()
        for _, item in ipairs(Inventory:GetChildren()) do
            if not AutoEnabled then break end

            local ok, err = pcall(function()
                if not item or not item.Parent then return end

                local itemId = GetItemIdSafe(item)
                local itemData = Items:GetItemData(itemId)
                if not IsBoosterItem(item, itemId, itemData) then return end
                if IsProtectedFavorite(item) then return end

                local ref = Items:ItemRefForRemote(item)
                if ref == nil or ref == "" then return end

                local cdKey = tostring(ref)
                if (CooldownMap[cdKey] or 0) > Now then return end

                local fails = 0
                while AutoEnabled and item and item.Parent do
                    if IsProtectedFavorite(item) then break end

                    local beforeCount = GetCountNow(item)
                    if beforeCount <= 0 then break end

                    ActivateBooster:FireServer(ref)

                    -- Wait up to 0.75s to confirm Count actually decreased or item was consumed
                    local consumed = false
                    local t0 = os.clock()
                    while os.clock() - t0 < 0.75 do
                        if not item or not item.Parent or GetCountNow(item) < beforeCount then
                            consumed = true
                            break
                        end
                        task.wait(0.08)
                    end

                    if consumed then
                        fails = 0
                        task.wait(0.25)
                    else
                        fails += 1
                        if fails >= 2 then
                            -- Booster cap / cooldown active on server -> retry after 10s
                            CooldownMap[cdKey] = os.clock() + 10
                            break
                        end
                        task.wait(0.35)
                    end
                end
            end)

            if not ok then
                warn("[Auto Booster]", err)
            end
        end
    end

    UtilityTab:CreateToggle({
        Name = "Auto Activate Boosters",
        CurrentValue = false,
        Flag = "AutoBooster",
        Callback = function(Value)
            AutoEnabled = (Value == true)
            WorkerId += 1
            table.clear(CooldownMap)

            if AutoEnabled then
                local thisWorker = WorkerId
                task.spawn(function()
                    while AutoEnabled and WorkerId == thisWorker do
                        ScanBoosters()
                        task.wait(1)
                    end
                end)
            end
        end
    })
end


--====================================================
-- DUNGEON HEROES | PET LOCK ONLY
-- Separate Rayfield UI | One Toggle Only
-- Default Pet Position | Smooth Follow
--====================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local PetLockEnabled = false
local Connection = nil

-- DEFAULT FOLLOW POSITION
local PetOffset = Vector3.new(3, 2, 0)

-- GET EQUIPPED PET
local function GetMyPet()
    local Folder = workspace:FindFirstChild("Mobs")
    if not Folder then return nil end

    for _, Mob in ipairs(Folder:GetChildren()) do
        if Mob:GetAttribute("Owner") == Player.Name then
            return Mob
        end
    end

    return nil
end

-- GET PET ROOT
local function GetPetRoot(Pet)
    if not Pet then return nil end

    if Pet:IsA("BasePart") then
        return Pet
    end

    if Pet:IsA("Model") then
        return Pet:FindFirstChild("HumanoidRootPart")
            or Pet.PrimaryPart
            or Pet:FindFirstChildWhichIsA("BasePart", true)
    end

    return nil
end

-- SMOOTH PET FOLLOW
local function FollowPet(DeltaTime)
    local Character = Player.Character
    local PlayerRoot = Character
        and Character:FindFirstChild("HumanoidRootPart")

    if not PlayerRoot then return end

    local Pet = GetMyPet()
    if not Pet or not Pet.Parent then return end

    local PetRoot = GetPetRoot(Pet)
    if not PetRoot then return end

    local TargetPosition =
        PlayerRoot.CFrame:PointToWorldSpace(PetOffset)

    local CurrentPivot

    if Pet:IsA("Model") then
        CurrentPivot = Pet:GetPivot()
    else
        CurrentPivot = Pet.CFrame
    end

    local TargetPivot =
        CFrame.new(TargetPosition) * CurrentPivot.Rotation

    local Alpha = 1 - math.exp(-20 * DeltaTime)
    local NewPivot = CurrentPivot:Lerp(TargetPivot, Alpha)

    if Pet:IsA("Model") then
        Pet:PivotTo(NewPivot)
    else
        Pet.CFrame = NewPivot
    end
end

-- ONLY TOGGLE
MiscellaneousTab:CreateToggle({
    Name = "Pet Lock",
    CurrentValue = false,
    Flag = "PetLockOnly",

    Callback = function(Value)
        PetLockEnabled = Value

        if Connection then
            Connection:Disconnect()
            Connection = nil
        end

        if Value then
            Connection = RunService.Heartbeat:Connect(function(DeltaTime)
                if not PetLockEnabled then return end

                pcall(function()
                    FollowPet(DeltaTime)
                end)
            end)
        end
    end
})

-- RESPAWN CLEANUP
Player.CharacterAdded:Connect(function()
    if Connection then
        Connection:Disconnect()
        Connection = nil
    end

    PetLockEnabled = false
end)


 UtilityTab:CreateSection("Ultimate Item Bank Manager")
do
    --====================================================
    -- DUNGEON HEROES | ULTIMATE ITEM BANK MANAGER (PRO V4)
    -- * Verified Transfer Check (Zero Fake Notifications!)
    -- * Auto-Blacklists Server-Rejected / Unbankable UIDs
    -- * Deep Starred/Favorite + ItemCanUseItemBank Protection
    -- * Multi-Category Dropdown + Compact Glassmorphism Tap-to-Close UI
    --====================================================

    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")

    local Player = Players.LocalPlayer

    local Items = require(RS.Systems.Items)
    local ProfileSystem = require(RS.Systems.Profile)
    local ItemBankRemote = RS:WaitForChild("Remotes"):WaitForChild("ItemBankTransfer")

    -- ==========================================
    -- COMPACT GLASSMORPHISM UI (TAP TO DISMISS)
    -- ==========================================
    local function ShowTopNotification(TitleText, SubText, AccentColor, Duration)
        task.spawn(function()
            pcall(function()
                local ShowTime = Duration or 3.0
                local ThemeColor = AccentColor or Color3.fromRGB(0, 230, 155)

                local ParentGui = (gethui and gethui())
                    or CoreGui
                    or Player:WaitForChild("PlayerGui")

                local OldGui = ParentGui:FindFirstChild("DH_BankGlassNotify")
                if OldGui then OldGui:Destroy() end

                local ScreenGui = Instance.new("ScreenGui")
                ScreenGui.Name = "DH_BankGlassNotify"
                ScreenGui.IgnoreGuiInset = true
                ScreenGui.DisplayOrder = 999999
                ScreenGui.Parent = ParentGui

                local Card = Instance.new("Frame")
                Card.Size = UDim2.new(0, 300, 0, 48)
                Card.Position = UDim2.new(0.5, -150, 0, -65)
                Card.BackgroundColor3 = Color3.fromRGB(16, 20, 30)
                Card.BackgroundTransparency = 0.18
                Card.BorderSizePixel = 0
                Card.ClipsDescendants = true
                Card.Parent = ScreenGui

                local CardCorner = Instance.new("UICorner")
                CardCorner.CornerRadius = UDim.new(0, 14)
                CardCorner.Parent = Card

                local GlassGradient = Instance.new("UIGradient")
                GlassGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 52, 72)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(22, 26, 38)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 17, 26))
                })
                GlassGradient.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.12),
                    NumberSequenceKeypoint.new(1, 0.25)
                })
                GlassGradient.Rotation = 125
                GlassGradient.Parent = Card

                local GlassStroke = Instance.new("UIStroke")
                GlassStroke.Color = ThemeColor
                GlassStroke.Thickness = 1.2
                GlassStroke.Transparency = 0.32
                GlassStroke.Parent = Card

                local StrokeGradient = Instance.new("UIGradient")
                StrokeGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ThemeColor),
                    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(180, 195, 225)),
                    ColorSequenceKeypoint.new(1, ThemeColor)
                })
                StrokeGradient.Rotation = 45
                StrokeGradient.Parent = GlassStroke

                local AccentPill = Instance.new("Frame")
                AccentPill.Size = UDim2.new(0, 4, 0, 26)
                AccentPill.Position = UDim2.new(0, 9, 0.5, -13)
                AccentPill.BackgroundColor3 = ThemeColor
                AccentPill.BorderSizePixel = 0
                AccentPill.Parent = Card

                local PillCorner = Instance.new("UICorner")
                PillCorner.CornerRadius = UDim.new(1, 0)
                PillCorner.Parent = AccentPill

                local Title = Instance.new("TextLabel")
                Title.Size = UDim2.new(1, -28, 0, 17)
                Title.Position = UDim2.new(0, 20, 0, 6)
                Title.BackgroundTransparency = 1
                Title.Font = Enum.Font.GothamBold
                Title.TextSize = 12
                Title.TextColor3 = ThemeColor
                Title.TextXAlignment = Enum.TextXAlignment.Left
                Title.TextTruncate = Enum.TextTruncate.AtEnd
                Title.Text = tostring(TitleText)
                Title.Parent = Card

                local Sub = Instance.new("TextLabel")
                Sub.Size = UDim2.new(1, -28, 0, 15)
                Sub.Position = UDim2.new(0, 20, 0, 24)
                Sub.BackgroundTransparency = 1
                Sub.Font = Enum.Font.GothamMedium
                Sub.TextSize = 11
                Sub.TextColor3 = Color3.fromRGB(220, 228, 242)
                Sub.TextXAlignment = Enum.TextXAlignment.Left
                Sub.TextTruncate = Enum.TextTruncate.AtEnd
                Sub.Text = tostring(SubText)
                Sub.Parent = Card

                local BarBg = Instance.new("Frame")
                BarBg.Size = UDim2.new(1, 0, 0, 2)
                BarBg.Position = UDim2.new(0, 0, 1, -2)
                BarBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                BarBg.BackgroundTransparency = 0.85
                BarBg.BorderSizePixel = 0
                BarBg.Parent = Card

                local BarFill = Instance.new("Frame")
                BarFill.Size = UDim2.new(1, 0, 1, 0)
                BarFill.BackgroundColor3 = ThemeColor
                BarFill.BorderSizePixel = 0
                BarFill.Parent = BarBg

                local DismissBtn = Instance.new("TextButton")
                DismissBtn.Size = UDim2.new(1, 0, 1, 0)
                DismissBtn.BackgroundTransparency = 1
                DismissBtn.Text = ""
                DismissBtn.ZIndex = 10
                DismissBtn.Parent = Card

                local Dismissed = false
                local function DismissNow()
                    if Dismissed then return end
                    Dismissed = true

                    if Card and Card.Parent then
                        local Out = TweenService:Create(
                            Card,
                            TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                            {
                                Position = UDim2.new(0.5, -150, 0, -65),
                                BackgroundTransparency = 1
                            }
                        )
                        Out:Play()
                        Out.Completed:Wait()
                    end
                    if ScreenGui and ScreenGui.Parent then
                        ScreenGui:Destroy()
                    end
                end

                DismissBtn.Activated:Connect(DismissNow)
                DismissBtn.MouseButton1Click:Connect(DismissNow)

                TweenService:Create(
                    Card,
                    TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {Position = UDim2.new(0.5, -150, 0, 14)}
                ):Play()

                TweenService:Create(
                    BarFill,
                    TweenInfo.new(ShowTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                    {Size = UDim2.new(0, 0, 1, 0)}
                ):Play()

                task.wait(ShowTime)
                DismissNow()
            end)
        end)
    end

    -- ==========================================
    -- SETTINGS & STATE VARIABLES
    -- ==========================================
    local AutoTransferEnabled = false
    local TransferDirection = "Inventory -> Bank"
    local TransferMode = "All Matching"
    local SortPriority = "Highest Level First"

    local ProtectFavorites = true
    local ProtectGearPresets = true
    local AutoStopOnLimit = true

    -- Batch & Space Limits
    local MaxTransferCount = 10 -- 0 = Unlimited
    local TransferCounter = 0
    local EnableSpaceGuard = true
    local MaxInventoryCap = 180

    -- Level Filter (Gear & Skills)
    local LevelFilterEnabled = false
    local MinLevelFilter = 1
    local MaxLevelFilter = 500

    -- Anti-Bounce & Rejected UID Blacklist (Prevents Infinite Retry / Spam)
    local ScanDelay = 0.35
    local SingleTransferDelay = 0.09
    local VerifyWaitDelay = 0.35
    local MaxVerifyChunkSize = 15
    local UIDLockDuration = 3.5

    local RecentlyTransferred = {}
    local RejectedUIDBlacklist = {} -- Key: Direction .. "|" .. UID

    -- Multi-Category State
    local SelectedCategoriesList = {"Gear (Weapon + Armor + Necklace)"}

    -- All 9 Rarities
    local AllRaritiesEnabled = false
    local RarityConfig = {
        [1] = false, -- Common
        [2] = false, -- Uncommon
        [3] = false, -- Rare
        [4] = false, -- Epic
        [5] = false, -- Legendary
        [6] = false, -- Mythic
        [7] = false, -- Primordial
        [8] = false, -- Unique
        [9] = false, -- Nightmare
    }

    -- ==========================================
    -- DYNAMIC CATEGORY LIST BUILDER
    -- ==========================================
    local function IsExcludedCategory(Data)
        if type(Data) ~= "table" then return true end
        local Cat = tostring(Data.Category or "")
        -- Cosmetics, Currencies, Titles, Emotes, and Pet Tokens cannot be stored in Item Bank
        if Cat == "Cosmetic"
            or Cat == "Currency"
            or Cat == "Title"
            or Cat == "Emote"
            or Cat == "Pet Token"
            or Cat == "" then
            return true
        end
        return false
    end

    local CategoryOptions = {
        "All Bankable Items",
        "Gear (Weapon + Armor + Necklace)",
        "Weapon Only",
        "Armor Only",
        "Necklace Only",
        "Skill Only",
        "Gear + Skills",
        "Pet Only",
        "Refined Gem Only",
    }

    local FilterMap = {
        ["All Bankable Items"] = {kind = "all_bankable"},
        ["Gear (Weapon + Armor + Necklace)"] = {kind = "gear_all"},
        ["Weapon Only"] = {kind = "category", category = "Weapon"},
        ["Armor Only"] = {kind = "category", category = "Armor"},
        ["Necklace Only"] = {kind = "category", category = "Necklace"},
        ["Skill Only"] = {kind = "category", category = "Skill"},
        ["Gear + Skills"] = {kind = "gear_and_skill"},
        ["Pet Only"] = {kind = "category", category = "Pet"},
        ["Refined Gem Only"] = {kind = "category", category = "Refined Gem"},
    }

    local KnownCategories = {
        ["Weapon"] = true,
        ["Armor"] = true,
        ["Necklace"] = true,
        ["Skill"] = true,
        ["Pet"] = true,
        ["Refined Gem"] = true,
    }

    local DynamicCategories = {}
    local ItemList = Items:GetItemList()

    for _, Data in pairs(ItemList) do
        if type(Data) == "table" and not IsExcludedCategory(Data) then
            local Cat = Data.Category
            if type(Cat) == "string" and not KnownCategories[Cat] then
                DynamicCategories[Cat] = true
            end
        end
    end

    local SortedDynamic = {}
    for Cat in pairs(DynamicCategories) do
        table.insert(SortedDynamic, Cat)
    end
    table.sort(SortedDynamic)

    for _, Cat in ipairs(SortedDynamic) do
        local Label = Cat .. " Only"
        FilterMap[Label] = {kind = "category", category = Cat}
        table.insert(CategoryOptions, Label)
    end

    local function GetCategorySummaryText()
        local Count = #SelectedCategoriesList
        if Count == 0 then
            return "No Category"
        elseif Count == 1 then
            return SelectedCategoriesList[1]
        elseif Count == 2 then
            return SelectedCategoriesList[1] .. " + " .. SelectedCategoriesList[2]
        else
            return string.format("%s +%d more", SelectedCategoriesList[1], Count - 1)
        end
    end

    local function ShouldScanPetsFolder()
        for _, OptionName in ipairs(SelectedCategoriesList) do
            local Rule = FilterMap[OptionName]
            if Rule and (Rule.kind == "all_bankable" or (Rule.kind == "category" and Rule.category == "Pet")) then
                return true
            end
        end
        return false
    end

    -- ==========================================
    -- EXACT UID, BANKABLE, LEVEL & DEEP PROTECTION HELPERS
    -- ==========================================
    local function GetItemUID(Item, FallbackKey)
        if typeof(Item) == "Instance" then
            local AttrUid = Item:GetAttribute("ItemUid")
                or Item:GetAttribute("Uid")
                or Item:GetAttribute("UID")
            if type(AttrUid) == "string" and #AttrUid > 0 then
                return AttrUid
            end
        end

        local s1, uid1 = pcall(function()
            return Items:GetItemUid(Item)
        end)
        if s1 and type(uid1) == "string" and #uid1 > 0 then
            return uid1
        end

        if type(Item) == "table" then
            local TblUid = Item.ItemUid or Item.uid or Item.UID or Item.Uid
            if type(TblUid) == "string" and #TblUid > 0 then
                return TblUid
            end
        end

        local s2, ref = pcall(function()
            return Items:ItemRefForRemote(Item)
        end)
        if s2 and type(ref) == "string" and #ref > 0 then
            return ref
        end

        if type(FallbackKey) == "string" and #FallbackKey > 0 then
            return FallbackKey
        end

        return nil
    end

    local function CanItemUseBank(Item, Data)
        if type(Items.ItemCanUseItemBank) == "function" then
            local s1, r1 = pcall(function() return Items:ItemCanUseItemBank(Item) end)
            if s1 and r1 == false then
                return false
            end

            local s2, r2 = pcall(function() return Items:ItemCanUseItemBank(Data) end)
            if s2 and r2 == false then
                return false
            end
        end

        -- Mastery reward items generally cannot be banked
        if type(Items.ItemIsMasteryReward) == "function" then
            local sM, rM = pcall(function() return Items:ItemIsMasteryReward(Item) end)
            if sM and rM == true then
                return false
            end
        end

        return true
    end

    local function GetItemDetails(Item, FallbackKey)
        local UID = GetItemUID(Item, FallbackKey)
        if not UID then return nil end

        local ID = nil
        pcall(function() ID = Items:GetItemId(Item) end)
        if not ID then
            if typeof(Item) == "Instance" then
                ID = Item.Name
            elseif type(Item) == "table" then
                ID = Item.id or Item.Id or Item.ItemId or Item.itemId or Item.Name
            end
        end
        if not ID then return nil end

        local Data = nil
        pcall(function() Data = Items:GetItemData(ID) end)
        if type(Data) ~= "table" then return nil end

        if not CanItemUseBank(Item, Data) then
            return nil
        end

        local Rarity = nil
        local sR, rVal = pcall(function() return Items:GetRarity(Item) end)
        if sR and tonumber(rVal) then
            Rarity = tonumber(rVal)
        elseif typeof(Item) == "Instance" and Item:FindFirstChild("Rarity") then
            Rarity = tonumber(Item.Rarity.Value)
        elseif type(Item) == "table" and tonumber(Item.rarity or Item.Rarity) then
            Rarity = tonumber(Item.rarity or Item.Rarity)
        else
            Rarity = tonumber(Data.Rarity) or 1
        end

        local Level = 1
        local sL, lVal = pcall(function() return Items:GetLevel(Item) end)
        if sL and tonumber(lVal) then
            Level = tonumber(lVal)
        elseif typeof(Item) == "Instance" and Item:FindFirstChild("Level") then
            Level = tonumber(Item.Level.Value) or 1
        elseif type(Item) == "table" and tonumber(Item.level or Item.Level) then
            Level = tonumber(Item.level or Item.Level)
        end

        local SeasonalLevel = 1
        if Data.Category == "Skill" then
            local sS, sVal = pcall(function() return Items:GetSeasonalLevel(Item) end)
            if sS and tonumber(sVal) then
                SeasonalLevel = tonumber(sVal)
            end
        end

        return {
            Item = Item,
            UID = UID,
            ID = ID,
            Data = Data,
            Rarity = Rarity,
            Level = Level,
            SeasonalLevel = SeasonalLevel,
        }
    end

    local FavoriteTableKeys = {
        "favorite", "Favorite", "favorited", "Favorited",
        "isFavorite", "IsFavorite", "isFavorited", "IsFavorited",
        "starred", "Starred", "locked", "Locked", "sealed", "Sealed"
    }

    local function HasTruthyTableFlag(Tbl, Keys)
        if type(Tbl) ~= "table" then return false end
        for _, K in ipairs(Keys) do
            if Tbl[K] == true then
                return true
            end
        end
        return false
    end

    local function IsItemProtected(Item)
        if ProtectFavorites then
            -- Official API checks
            local sFav1, isFav1 = pcall(function() return Items:ItemIsFavorited(Item) end)
            if sFav1 and isFav1 == true then
                return true, "Favorite"
            end

            local sFav2, isFav2 = pcall(function() return Items:ItemIsFavorited(Player, Item) end)
            if sFav2 and isFav2 == true then
                return true, "Favorite"
            end

            if typeof(Item) == "Instance" then
                for _, KeyName in ipairs({"Favorite", "Favorited", "Starred", "Locked", "Sealed"}) do
                    local Child = Item:FindFirstChild(KeyName)
                    if Child then
                        if not Child:IsA("ValueBase") or Child.Value == true then
                            return true, KeyName
                        end
                    end
                    if Item:GetAttribute(KeyName) == true then
                        return true, KeyName
                    end
                end
            elseif type(Item) == "table" then
                if HasTruthyTableFlag(Item, FavoriteTableKeys)
                    or HasTruthyTableFlag(Item.data, FavoriteTableKeys)
                    or HasTruthyTableFlag(Item.Data, FavoriteTableKeys)
                    or HasTruthyTableFlag(Item.meta, FavoriteTableKeys)
                    or HasTruthyTableFlag(Item.Meta, FavoriteTableKeys)
                    or HasTruthyTableFlag(Item.attributes, FavoriteTableKeys)
                    or HasTruthyTableFlag(Item.Attributes, FavoriteTableKeys) then
                    return true, "Favorite"
                end
            end
        end

        if ProtectGearPresets then
            if typeof(Item) == "Instance" then
                for _, Child in ipairs(Item:GetChildren()) do
                    if string.find(Child.Name, "^GearPreset") then
                        return true, "Preset"
                    end
                end
                local okAttr, attrs = pcall(function() return Item:GetAttributes() end)
                if okAttr and type(attrs) == "table" then
                    for k, v in pairs(attrs) do
                        if string.find(tostring(k), "^GearPreset") and v then
                            return true, "Preset"
                        end
                    end
                end
            elseif type(Item) == "table" then
                for k, v in pairs(Item) do
                    if (string.find(tostring(k), "^GearPreset") or k == "presets" or k == "Presets") and v then
                        if type(v) ~= "table" or next(v) ~= nil then
                            return true, "Preset"
                        end
                    end
                end
            end
        end

        return false, nil
    end

    -- ==========================================
    -- MULTI-CATEGORY FILTER MATCHING LOGIC
    -- ==========================================
    local function IsGearOrSkillCategory(Category)
        return Category == "Weapon"
            or Category == "Armor"
            or Category == "Necklace"
            or Category == "Skill"
    end

    local function MatchesSingleFilterRule(Data, FilterRule)
        if not FilterRule then return false end

        local Cat = Data.Category
        local Kind = FilterRule.kind

        if Kind == "all_bankable" then
            return true
        elseif Kind == "gear_all" then
            return Cat == "Weapon" or Cat == "Armor" or Cat == "Necklace"
        elseif Kind == "gear_and_skill" then
            return IsGearOrSkillCategory(Cat)
        elseif Kind == "category" then
            return Cat == FilterRule.category
                or Data.SortCategory == FilterRule.category
        end

        return false
    end

    local function MatchesCategoryFilter(Data)
        if IsExcludedCategory(Data) then
            return false
        end

        for _, OptionName in ipairs(SelectedCategoriesList) do
            local Rule = FilterMap[OptionName]
            if MatchesSingleFilterRule(Data, Rule) then
                return true
            end
        end

        return false
    end

    local function PassesRarityAndLevel(Details)
        if not AllRaritiesEnabled then
            if RarityConfig[Details.Rarity] ~= true then
                return false
            end
        end

        if LevelFilterEnabled and IsGearOrSkillCategory(Details.Data.Category) then
            if Details.Level < MinLevelFilter or Details.Level > MaxLevelFilter then
                return false
            end
        end

        return true
    end

    -- ==========================================
    -- STORAGE CONTAINERS (INVENTORY & ITEM BANK)
    -- ==========================================
    local function GetRawContainerItems(Direction, IncludePets)
        local RawList = {}
        local SeenUIDs = {}
        local Profile = ProfileSystem:GetProfile(Player)

        local function AddRawItem(Item, Key)
            if not Item then return end
            if typeof(Item) == "Instance" and Item:IsA("Folder") then
                return
            end
            local UID = GetItemUID(Item, Key)
            if UID and not SeenUIDs[UID] then
                SeenUIDs[UID] = true
                table.insert(RawList, {Item = Item, Key = Key, UID = UID})
            end
        end

        if Direction == "Inventory -> Bank" then
            local InvFolder = (Profile and Profile:FindFirstChild("Inventory"))
                or Items:GetPlayerItemFolder(Player, "Inventory")
            if InvFolder then
                for _, Child in ipairs(InvFolder:GetChildren()) do
                    AddRawItem(Child, nil)
                end
            end

            -- Only scan Profile.Pets when Pet or All Bankable Items is selected
            if IncludePets then
                local PetsFolder = (Profile and Profile:FindFirstChild("Pets"))
                    or Items:GetPlayerItemFolder(Player, "Pets")
                if PetsFolder then
                    for _, Child in ipairs(PetsFolder:GetChildren()) do
                        AddRawItem(Child, nil)
                    end
                end
            end
        else
            local s1, BankTable = pcall(function()
                return Items:GetTableItems(Player, "ItemBank")
            end)
            if s1 and type(BankTable) == "table" then
                for k, v in pairs(BankTable) do
                    AddRawItem(v, k)
                end
            end

            local s2, RecContainer = pcall(function()
                return Items:GetRecordContainer(Player, "ItemBank")
            end)
            if s2 and type(RecContainer) == "table" then
                local SubTbl = RecContainer.Items or RecContainer.Records or RecContainer
                if type(SubTbl) == "table" then
                    for k, v in pairs(SubTbl) do
                        if type(v) == "table" or typeof(v) == "Instance" then
                            AddRawItem(v, k)
                        end
                    end
                end
            end

            local BankFolder = nil
            pcall(function()
                BankFolder = Items:GetPlayerItemFolder(Player, "ItemBank")
            end)
            if not BankFolder and Profile then
                BankFolder = Profile:FindFirstChild("ItemBank")
            end
            if BankFolder and typeof(BankFolder) == "Instance" then
                for _, Child in ipairs(BankFolder:GetChildren()) do
                    AddRawItem(Child, nil)
                end
            end
        end

        return RawList
    end

    local function GetCurrentSourceUIDLookup(Direction, IncludePets)
        local Lookup = {}
        local RawList = GetRawContainerItems(Direction, IncludePets)
        for _, Raw in ipairs(RawList) do
            Lookup[Raw.UID] = true
        end
        return Lookup
    end

    local function GetInventoryUsedCount()
        local Profile = ProfileSystem:GetProfile(Player)
        local Inv = Profile and Profile:FindFirstChild("Inventory")
        return Inv and #Inv:GetChildren() or 0
    end

    local function GetTotalBankCount()
        local s, cnt = pcall(function()
            return Items:GetItemBankStorageCount(Player)
        end)
        if s and tonumber(cnt) and tonumber(cnt) >= 0 then
            return tonumber(cnt)
        end
        return #GetRawContainerItems("Bank -> Inventory", false)
    end

    -- ==========================================
    -- COLLECT & BUILD FINAL TRANSFER LIST
    -- ==========================================
    local function ScanCandidates(IgnoreLocks)
        local Now = os.clock()
        for UID, TimeStamp in pairs(RecentlyTransferred) do
            if Now - TimeStamp >= UIDLockDuration then
                RecentlyTransferred[UID] = nil
            end
        end

        local IncludePets = ShouldScanPetsFolder()
        local RawItems = GetRawContainerItems(TransferDirection, IncludePets)
        local MatchedEntries = {}
        local ProtectedSkippedCount = 0

        for _, Raw in ipairs(RawItems) do
            local RejectKey = TransferDirection .. "|" .. Raw.UID
            local IsBlacklisted = (not IgnoreLocks) and (RejectedUIDBlacklist[RejectKey] == true)
            local IsTempLocked = (not IgnoreLocks) and (RecentlyTransferred[Raw.UID] ~= nil)

            if not IsBlacklisted and not IsTempLocked then
                local Details = GetItemDetails(Raw.Item, Raw.Key)
                if Details and MatchesCategoryFilter(Details.Data) and PassesRarityAndLevel(Details) then
                    local Protected, Reason = IsItemProtected(Raw.Item)
                    Details.Protected = Protected
                    Details.ProtectReason = Reason

                    if Protected then
                        ProtectedSkippedCount = ProtectedSkippedCount + 1
                    end
                    table.insert(MatchedEntries, Details)
                end
            end
        end

        return MatchedEntries, ProtectedSkippedCount
    end

    local function SortEntries(Entries)
        table.sort(Entries, function(a, b)
            if SortPriority == "Highest Level First" then
                if a.Level ~= b.Level then return a.Level > b.Level end
                return a.Rarity > b.Rarity
            elseif SortPriority == "Lowest Level First" then
                if a.Level ~= b.Level then return a.Level < b.Level end
                return a.Rarity < b.Rarity
            elseif SortPriority == "Highest Rarity First" then
                if a.Rarity ~= b.Rarity then return a.Rarity > b.Rarity end
                return a.Level > b.Level
            elseif SortPriority == "Lowest Rarity First" then
                if a.Rarity ~= b.Rarity then return a.Rarity < b.Rarity end
                return a.Level < b.Level
            end
            return tostring(a.UID) < tostring(b.UID)
        end)
    end

    local function BuildTransferList(MatchedEntries)
        local FinalList = {}

        if TransferMode == "All Matching" then
            for _, Entry in ipairs(MatchedEntries) do
                if not Entry.Protected then
                    table.insert(FinalList, Entry)
                end
            end
            SortEntries(FinalList)
            return FinalList
        end

        local Groups = {}
        for _, Entry in ipairs(MatchedEntries) do
            local Key = tostring(Entry.ID) .. "|" .. tostring(Entry.Rarity)
            if Entry.Data.Category == "Skill" then
                Key = Key .. "|" .. tostring(Entry.SeasonalLevel)
            end
            Groups[Key] = Groups[Key] or {}
            table.insert(Groups[Key], Entry)
        end

        for _, Group in pairs(Groups) do
            local ProtectedList = {}
            local UnprotectedList = {}

            for _, Entry in ipairs(Group) do
                if Entry.Protected then
                    table.insert(ProtectedList, Entry)
                else
                    table.insert(UnprotectedList, Entry)
                end
            end

            local BestProtectedLevel = -math.huge
            for _, Entry in ipairs(ProtectedList) do
                BestProtectedLevel = math.max(BestProtectedLevel, Entry.Level)
            end

            table.sort(UnprotectedList, function(a, b)
                return a.Level > b.Level
            end)

            local KeptOne = false
            for _, Entry in ipairs(UnprotectedList) do
                if not KeptOne and (#ProtectedList == 0 or Entry.Level > BestProtectedLevel) then
                    KeptOne = true
                else
                    table.insert(FinalList, Entry)
                end
            end
        end

        SortEntries(FinalList)
        return FinalList
    end

    -- ==========================================
    -- VERIFIED TRANSFER EXECUTION ENGINE (ZERO SPAM)
    -- ==========================================
    local IsTransferringBatch = false
    local MasterToggleRef = nil

    local function StopAutoTransferWithNotify(Title, SubText, Color)
        AutoTransferEnabled = false
        if MasterToggleRef and MasterToggleRef.Set then
            pcall(function() MasterToggleRef:Set(false) end)
        end
        ShowTopNotification(Title, SubText, Color or Color3.fromRGB(255, 175, 50), 3.0)
    end

    local function ExecuteBankTransfer(IsManualRun)
        if IsTransferringBatch then return end
        IsTransferringBatch = true

        local Success, Err = pcall(function()
            -- 1. Check Bank Storage Full when moving Inventory -> Bank
            if TransferDirection == "Inventory -> Bank" then
                local BankCap = tonumber(Items.ITEM_BANK_STORAGE_LIMIT)
                if BankCap and BankCap > 0 and GetTotalBankCount() >= BankCap then
                    StopAutoTransferWithNotify(
                        "Item Bank Full!",
                        string.format("Bank storage reached %d/%d", GetTotalBankCount(), BankCap),
                        Color3.fromRGB(255, 95, 95)
                    )
                    return
                end
            end

            -- 2. Check Inventory Space Guard when moving Bank -> Inventory
            if TransferDirection == "Bank -> Inventory" and EnableSpaceGuard then
                local UsedInv = GetInventoryUsedCount()
                if UsedInv >= MaxInventoryCap then
                    StopAutoTransferWithNotify(
                        "Space Guard Active",
                        string.format("Inventory full (%d/%d items)", UsedInv, MaxInventoryCap),
                        Color3.fromRGB(255, 95, 95)
                    )
                    return
                end
            end

            local MatchedEntries, ProtectedSkipped = ScanCandidates(false)
            local FinalList = BuildTransferList(MatchedEntries)

            if #FinalList == 0 then
                if IsManualRun then
                    if ProtectedSkipped > 0 then
                        ShowTopNotification(
                            string.format("0 Ready (%d Protected)", ProtectedSkipped),
                            "Matched items Starred/Preset hain",
                            Color3.fromRGB(255, 180, 50),
                            3.0
                        )
                    else
                        ShowTopNotification(
                            "No Matching Items",
                            "Category, Rarity ya Level filter check karo",
                            Color3.fromRGB(255, 100, 100),
                            3.0
                        )
                    end
                end
                return
            end

            -- Determine how many items to fire in this verification pass
            local RemainingBatchLimit = (MaxTransferCount > 0) and math.max(0, MaxTransferCount - TransferCounter) or #FinalList
            if MaxTransferCount > 0 and RemainingBatchLimit <= 0 then
                if AutoStopOnLimit then
                    StopAutoTransferWithNotify(
                        string.format("Batch Done (%d/%d)", TransferCounter, MaxTransferCount),
                        string.format("%s | %s", TransferDirection, GetCategorySummaryText()),
                        Color3.fromRGB(0, 235, 155)
                    )
                end
                return
            end

            local PassLimit = math.min(#FinalList, RemainingBatchLimit, MaxVerifyChunkSize)
            local ActiveDirection = TransferDirection
            local IncludePets = ShouldScanPetsFolder()

            local AttemptedUIDs = {}
            local HitSpaceGuard = false

            for i = 1, PassLimit do
                if not AutoTransferEnabled and not IsManualRun then
                    break
                end

                if ActiveDirection == "Bank -> Inventory" and EnableSpaceGuard then
                    if GetInventoryUsedCount() >= MaxInventoryCap then
                        HitSpaceGuard = true
                        break
                    end
                end

                local Entry = FinalList[i]
                if Entry and Entry.UID then
                    RecentlyTransferred[Entry.UID] = os.clock()
                    table.insert(AttemptedUIDs, Entry.UID)
                    ItemBankRemote:FireServer(Entry.UID)
                    task.wait(SingleTransferDelay)
                end
            end

            if #AttemptedUIDs == 0 then
                if HitSpaceGuard then
                    StopAutoTransferWithNotify(
                        "Space Guard Stopped",
                        string.format("Reached %d/%d bag limit", GetInventoryUsedCount(), MaxInventoryCap),
                        Color3.fromRGB(255, 125, 65)
                    )
                end
                return
            end

            -- WAIT FOR SERVER REPLICATION & VERIFY WHICH ITEMS ACTUALLY MOVED!
            task.wait(VerifyWaitDelay)
            local PostSourceUIDs = GetCurrentSourceUIDLookup(ActiveDirection, IncludePets)

            local ActualMovedCount = 0
            local RejectedCount = 0

            for _, UID in ipairs(AttemptedUIDs) do
                if not PostSourceUIDs[UID] then
                    -- Item genuinely left source storage!
                    ActualMovedCount = ActualMovedCount + 1
                else
                    -- Item is STILL in source storage -> Server rejected it (starred/unbankable/locked)!
                    -- Blacklist it for this direction so it NEVER spams remotes or notifications again!
                    RejectedUIDBlacklist[ActiveDirection .. "|" .. UID] = true
                    RejectedCount = RejectedCount + 1
                end
            end

            TransferCounter = TransferCounter + ActualMovedCount

            -- ONLY notify when items ACTUALLY moved! (Silent in auto mode if 0 moved!)
            if ActualMovedCount > 0 then
                local SummaryText = GetCategorySummaryText()

                if MaxTransferCount > 0 and TransferCounter >= MaxTransferCount and AutoStopOnLimit then
                    StopAutoTransferWithNotify(
                        string.format("Batch Done (%d/%d)", TransferCounter, MaxTransferCount),
                        string.format("%s | %s", ActiveDirection, SummaryText),
                        Color3.fromRGB(0, 235, 155)
                    )
                elseif HitSpaceGuard then
                    StopAutoTransferWithNotify(
                        string.format("Moved %d | Space Guard", ActualMovedCount),
                        string.format("Stopped at %d/%d bag limit", GetInventoryUsedCount(), MaxInventoryCap),
                        Color3.fromRGB(255, 145, 65)
                    )
                else
                    ShowTopNotification(
                        string.format("Moved %d Item(s)", ActualMovedCount),
                        string.format("%s | %s", ActiveDirection, SummaryText),
                        Color3.fromRGB(0, 235, 155),
                        3.0
                    )
                end
            elseif IsManualRun then
                if RejectedCount > 0 then
                    ShowTopNotification(
                        "0 Moved (Server Skipped)",
                        string.format("%d item(s) Starred ya Unbankable hain", RejectedCount),
                        Color3.fromRGB(255, 180, 50),
                        3.0
                    )
                end
            end
        end)

        if not Success then
            warn("[Item Bank Error]:", Err)
            ShowTopNotification("Transfer Error", tostring(Err), Color3.fromRGB(255, 80, 80), 3.0)
        end

        IsTransferringBatch = false
    end

    -- ==========================================
    -- RAYFIELD UI CONTROLS (ALL WITH FLAGS)
    -- ==========================================
    MasterToggleRef = UtilityTab:CreateToggle({
        Name = "Auto Bank Transfer (Master Switch)",
        CurrentValue = false,
        Flag = "DH_BankMasterToggle",
        Callback = function(Value)
            AutoTransferEnabled = Value
            if Value then
                TransferCounter = 0
                table.clear(RejectedUIDBlacklist)
            end
        end
    })

    UtilityTab:CreateDropdown({
        Name = "Transfer Direction",
        Options = {
            "Inventory -> Bank",
            "Bank -> Inventory"
        },
        CurrentOption = "Inventory -> Bank",
        MultipleOptions = false,
        Flag = "DH_BankDirection",
        Callback = function(Option)
            if type(Option) == "table" then Option = Option[1] end
            if Option then
                TransferDirection = Option
                TransferCounter = 0
                table.clear(RecentlyTransferred)
                table.clear(RejectedUIDBlacklist)
            end
        end
    })

    UtilityTab:CreateDropdown({
        Name = "Select Categories (Multi-Select)",
        Options = CategoryOptions,
        CurrentOption = {"Gear (Weapon + Armor + Necklace)"},
        MultipleOptions = true,
        Flag = "DH_BankCategoriesMulti",
        Callback = function(Options)
            local NewSelected = {}
            if type(Options) == "table" then
                for _, Opt in pairs(Options) do
                    if type(Opt) == "string" and FilterMap[Opt] then
                        table.insert(NewSelected, Opt)
                    end
                end
            elseif type(Options) == "string" and FilterMap[Options] then
                table.insert(NewSelected, Options)
            end

            SelectedCategoriesList = NewSelected
            TransferCounter = 0
        end
    })

    UtilityTab:CreateDropdown({
        Name = "Transfer Mode",
        Options = {
            "All Matching",
            "Duplicates Only (Keep 1 Best)"
        },
        CurrentOption = "All Matching",
        MultipleOptions = false,
        Flag = "DH_BankMode",
        Callback = function(Option)
            if type(Option) == "table" then Option = Option[1] end
            if Option then
                TransferMode = Option
            end
        end
    })

    UtilityTab:CreateDropdown({
        Name = "Transfer Priority Order",
        Options = {
            "Highest Level First",
            "Lowest Level First",
            "Highest Rarity First",
            "Lowest Rarity First"
        },
        CurrentOption = "Highest Level First",
        MultipleOptions = false,
        Flag = "DH_BankPriority",
        Callback = function(Option)
            if type(Option) == "table" then Option = Option[1] end
            if Option then
                SortPriority = Option
            end
        end
    })

    UtilityTab:CreateToggle({
        Name = "Protect Favorited & Sealed Items",
        CurrentValue = true,
        Flag = "DH_BankProtectFav",
        Callback = function(Value)
            ProtectFavorites = Value
            table.clear(RejectedUIDBlacklist)
        end
    })

    UtilityTab:CreateToggle({
        Name = "Protect Gear Preset Items (Preset 1/2/3)",
        CurrentValue = true,
        Flag = "DH_BankProtectPresets",
        Callback = function(Value)
            ProtectGearPresets = Value
            table.clear(RejectedUIDBlacklist)
        end
    })

    -- ==========================================
    -- QUANTITY & INVENTORY SPACE SAFETY
    -- ==========================================
    UtilityTab:CreateSection("Batch Limit & Space Protection")

    UtilityTab:CreateSlider({
        Name = "Max Items To Transfer (0 = Unlimited)",
        Range = {0, 200},
        Increment = 1,
        Suffix = " Items",
        CurrentValue = 10,
        Flag = "DH_BankMaxSlider",
        Callback = function(Value)
            MaxTransferCount = tonumber(Value) or 0
            TransferCounter = 0
        end
    })

    UtilityTab:CreateInput({
        Name = "Type Exact Quantity (0 = Unlimited)",
        PlaceholderText = "e.g. 15",
        RemoveTextAfterFocusLost = false,
        Flag = "DH_BankExactQtyInput",
        Callback = function(Text)
            local Num = tonumber(Text)
            if Num and Num >= 0 then
                MaxTransferCount = math.floor(Num)
                TransferCounter = 0
            end
        end
    })

    UtilityTab:CreateToggle({
        Name = "Auto-Stop When Batch Quantity Reached",
        CurrentValue = true,
        Flag = "DH_BankAutoStopBatch",
        Callback = function(Value)
            AutoStopOnLimit = Value
        end
    })

    UtilityTab:CreateToggle({
        Name = "Enable Inventory Space Guard (Bank -> Inv)",
        CurrentValue = true,
        Flag = "DH_BankSpaceGuard",
        Callback = function(Value)
            EnableSpaceGuard = Value
        end
    })

    UtilityTab:CreateSlider({
        Name = "Stop When Inventory Reaches X Items",
        Range = {30, 300},
        Increment = 5,
        Suffix = " Items",
        CurrentValue = 180,
        Flag = "DH_BankInvCap",
        Callback = function(Value)
            MaxInventoryCap = tonumber(Value) or 180
        end
    })

    -- ==========================================
    -- GEAR & SKILL LEVEL FILTER (1 TO 500)
    -- ==========================================
    UtilityTab:CreateSection("Gear & Skill Level Filter (Lv 1 - 500)")

    UtilityTab:CreateToggle({
        Name = "Enable Level Range Filter (Gear & Skills)",
        CurrentValue = false,
        Flag = "DH_BankLevelToggle",
        Callback = function(Value)
            LevelFilterEnabled = Value
        end
    })

    UtilityTab:CreateInput({
        Name = "Quick Level Range (Format: Min-Max)",
        PlaceholderText = "e.g. 200-240",
        RemoveTextAfterFocusLost = false,
        Flag = "DH_BankQuickLevelInput",
        Callback = function(Text)
            local MinStr, MaxStr = string.match(tostring(Text), "(%d+)%s*-%s*(%d+)")
            local MinVal, MaxVal = tonumber(MinStr), tonumber(MaxStr)
            if MinVal and MaxVal then
                MinLevelFilter = math.min(MinVal, MaxVal)
                MaxLevelFilter = math.max(MinVal, MaxVal)
            end
        end
    })

    UtilityTab:CreateSlider({
        Name = "Minimum Level",
        Range = {1, 500},
        Increment = 1,
        Suffix = " Lv",
        CurrentValue = 1,
        Flag = "DH_BankMinLevel",
        Callback = function(Value)
            MinLevelFilter = tonumber(Value) or 1
            if MinLevelFilter > MaxLevelFilter then
                MaxLevelFilter = MinLevelFilter
            end
        end
    })

    UtilityTab:CreateSlider({
        Name = "Maximum Level",
        Range = {1, 500},
        Increment = 1,
        Suffix = " Lv",
        CurrentValue = 500,
        Flag = "DH_BankMaxLevel",
        Callback = function(Value)
            MaxLevelFilter = tonumber(Value) or 500
            if MaxLevelFilter < MinLevelFilter then
                MinLevelFilter = MaxLevelFilter
            end
        end
    })

    -- ==========================================
    -- RARITY FILTERS (1 TO 9)
    -- ==========================================
    UtilityTab:CreateSection("Rarity Filters (1 to 9)")

    UtilityTab:CreateToggle({
        Name = "Allow All Rarities (Ignore Toggles Below)",
        CurrentValue = false,
        Flag = "DH_BankRarityAll",
        Callback = function(Value)
            AllRaritiesEnabled = Value
        end
    })

    local Rarities = {
        {Name = "Common (ID 1)", ID = 1, Key = "Common"},
        {Name = "Uncommon (ID 2)", ID = 2, Key = "Uncommon"},
        {Name = "Rare (ID 3)", ID = 3, Key = "Rare"},
        {Name = "Epic (ID 4)", ID = 4, Key = "Epic"},
        {Name = "Legendary (ID 5)", ID = 5, Key = "Legendary"},
        {Name = "Mythic (ID 6)", ID = 6, Key = "Mythic"},
        {Name = "Primordial (ID 7)", ID = 7, Key = "Primordial"},
        {Name = "Unique (ID 8)", ID = 8, Key = "Unique"},
        {Name = "Nightmare (ID 9)", ID = 9, Key = "Nightmare"},
    }

    for _, Rarity in ipairs(Rarities) do
        UtilityTab:CreateToggle({
            Name = "Transfer " .. Rarity.Name,
            CurrentValue = false,
            Flag = "DH_BankRarity_" .. Rarity.Key,
            Callback = function(Value)
                RarityConfig[Rarity.ID] = Value
            end
        })
    end

    -- ==========================================
    -- SCANNER & MANUAL ONE-SHOT BUTTONS
    -- ==========================================
    UtilityTab:CreateSection("Scanner & Instant Transfer")

    UtilityTab:CreateButton({
        Name = "Scan Matching Items",
        Callback = function()
            local InvCount = GetInventoryUsedCount()
            local BankCount = GetTotalBankCount()
            local MatchedEntries, ProtectedSkipped = ScanCandidates(true)
            local ReadyList = BuildTransferList(MatchedEntries)

            ShowTopNotification(
                string.format("Ready: %d | Safe: %d (Bag:%d Bank:%d)", #ReadyList, ProtectedSkipped, InvCount, BankCount),
                string.format("%s | %s", TransferDirection, GetCategorySummaryText()),
                (#ReadyList > 0) and Color3.fromRGB(0, 235, 155) or Color3.fromRGB(255, 180, 50),
                3.0
            )
        end
    })

    UtilityTab:CreateButton({
        Name = "Transfer Batch Once Now",
        Callback = function()
            task.spawn(function()
                TransferCounter = 0
                table.clear(RejectedUIDBlacklist)
                ExecuteBankTransfer(true)
            end)
        end
    })

    -- ==========================================
    -- BACKGROUND LOOP
    -- ==========================================
    task.spawn(function()
        while true do
            task.wait(ScanDelay)
            if AutoTransferEnabled and not IsTransferringBatch then
                ExecuteBankTransfer(false)
            end
        end
    end)
end          

UtilityTab:CreateSection("Ultimate Safe Auto Sell V5 (Inv + Bank)")
do
    --====================================================
    -- DUNGEON HEROES | ULTRA-PREMIUM ZERO-RISK AUTO SELL V5
    -- 1. Compact Glassmorphism Top UI + Instant Tap-To-Dismiss
    -- 2. Zero Spam: Notifies ONLY on Verified Actual Sales & Manual Scan
    -- 3. Post-Sell Verification + Auto-Blacklist for Server-Rejected UIDs
    -- 4. Multi-Select Categories + Per-Item Cosmetic Forced Dupe & Dye Rule
    -- 5. UNIQUE RARITY (ID 8) Permanently Hard-Blocked & Removed from UI
    -- 6. Deep Star/Favorite, Preset 1-10+, Socketed Gem & God-Roll Shields
    -- 7. Unique Flags Attached to Every Control
    --====================================================

    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")

    local Player = Players.LocalPlayer

    local Items = require(RS.Systems.Items)
    local ItemSelling = require(RS.Systems.ItemSelling)
    local ProfileSystem = require(RS.Systems.Profile)
    local ItemBankRemote = RS:WaitForChild("Remotes"):WaitForChild("ItemBankTransfer")

    -- ==========================================
    -- COMPACT GLASSMORPHISM UI (TAP TO DISMISS)
    -- ==========================================
    local function ShowGlassNotification(TitleText, SubText, AccentColor, Duration)
        task.spawn(function()
            pcall(function()
                local ShowTime = Duration or 3.0
                local ThemeColor = AccentColor or Color3.fromRGB(0, 235, 160)

                local ParentGui = (gethui and gethui())
                    or CoreGui
                    or Player:WaitForChild("PlayerGui")

                local OldGui = ParentGui:FindFirstChild("DH_AutoSellGlassNotify")
                if OldGui then OldGui:Destroy() end

                local ScreenGui = Instance.new("ScreenGui")
                ScreenGui.Name = "DH_AutoSellGlassNotify"
                ScreenGui.IgnoreGuiInset = true
                ScreenGui.DisplayOrder = 999999
                ScreenGui.Parent = ParentGui

                local Card = Instance.new("Frame")
                Card.Size = UDim2.new(0, 300, 0, 48)
                Card.Position = UDim2.new(0.5, -150, 0, -65)
                Card.BackgroundColor3 = Color3.fromRGB(16, 20, 30)
                Card.BackgroundTransparency = 0.18
                Card.BorderSizePixel = 0
                Card.ClipsDescendants = true
                Card.Parent = ScreenGui

                local CardCorner = Instance.new("UICorner")
                CardCorner.CornerRadius = UDim.new(0, 14)
                CardCorner.Parent = Card

                local GlassGradient = Instance.new("UIGradient")
                GlassGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 56, 78)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(22, 26, 38)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 17, 26))
                })
                GlassGradient.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.12),
                    NumberSequenceKeypoint.new(1, 0.26)
                })
                GlassGradient.Rotation = 125
                GlassGradient.Parent = Card

                local GlassStroke = Instance.new("UIStroke")
                GlassStroke.Color = ThemeColor
                GlassStroke.Thickness = 1.2
                GlassStroke.Transparency = 0.30
                GlassStroke.Parent = Card

                local StrokeGradient = Instance.new("UIGradient")
                StrokeGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ThemeColor),
                    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(190, 205, 235)),
                    ColorSequenceKeypoint.new(1, ThemeColor)
                })
                StrokeGradient.Rotation = 45
                StrokeGradient.Parent = GlassStroke

                local AccentPill = Instance.new("Frame")
                AccentPill.Size = UDim2.new(0, 4, 0, 26)
                AccentPill.Position = UDim2.new(0, 9, 0.5, -13)
                AccentPill.BackgroundColor3 = ThemeColor
                AccentPill.BorderSizePixel = 0
                AccentPill.Parent = Card

                local PillCorner = Instance.new("UICorner")
                PillCorner.CornerRadius = UDim.new(1, 0)
                PillCorner.Parent = AccentPill

                local Title = Instance.new("TextLabel")
                Title.Size = UDim2.new(1, -28, 0, 17)
                Title.Position = UDim2.new(0, 20, 0, 6)
                Title.BackgroundTransparency = 1
                Title.Font = Enum.Font.GothamBold
                Title.TextSize = 12
                Title.TextColor3 = ThemeColor
                Title.TextXAlignment = Enum.TextXAlignment.Left
                Title.TextTruncate = Enum.TextTruncate.AtEnd
                Title.Text = tostring(TitleText)
                Title.Parent = Card

                local Sub = Instance.new("TextLabel")
                Sub.Size = UDim2.new(1, -28, 0, 15)
                Sub.Position = UDim2.new(0, 20, 0, 24)
                Sub.BackgroundTransparency = 1
                Sub.Font = Enum.Font.GothamMedium
                Sub.TextSize = 11
                Sub.TextColor3 = Color3.fromRGB(222, 230, 245)
                Sub.TextXAlignment = Enum.TextXAlignment.Left
                Sub.TextTruncate = Enum.TextTruncate.AtEnd
                Sub.Text = tostring(SubText)
                Sub.Parent = Card

                local BarBg = Instance.new("Frame")
                BarBg.Size = UDim2.new(1, 0, 0, 2)
                BarBg.Position = UDim2.new(0, 0, 1, -2)
                BarBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                BarBg.BackgroundTransparency = 0.85
                BarBg.BorderSizePixel = 0
                BarBg.Parent = Card

                local BarFill = Instance.new("Frame")
                BarFill.Size = UDim2.new(1, 0, 1, 0)
                BarFill.BackgroundColor3 = ThemeColor
                BarFill.BorderSizePixel = 0
                BarFill.Parent = BarBg

                local DismissBtn = Instance.new("TextButton")
                DismissBtn.Size = UDim2.new(1, 0, 1, 0)
                DismissBtn.BackgroundTransparency = 1
                DismissBtn.Text = ""
                DismissBtn.ZIndex = 10
                DismissBtn.Parent = Card

                local Dismissed = false
                local function DismissNow()
                    if Dismissed then return end
                    Dismissed = true

                    if Card and Card.Parent then
                        local Out = TweenService:Create(
                            Card,
                            TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                            {
                                Position = UDim2.new(0.5, -150, 0, -65),
                                BackgroundTransparency = 1
                            }
                        )
                        Out:Play()
                        Out.Completed:Wait()
                    end
                    if ScreenGui and ScreenGui.Parent then
                        ScreenGui:Destroy()
                    end
                end

                DismissBtn.Activated:Connect(DismissNow)
                DismissBtn.MouseButton1Click:Connect(DismissNow)

                TweenService:Create(
                    Card,
                    TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {Position = UDim2.new(0.5, -150, 0, 14)}
                ):Play()

                TweenService:Create(
                    BarFill,
                    TweenInfo.new(ShowTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                    {Size = UDim2.new(0, 0, 1, 0)}
                ):Play()

                task.wait(ShowTime)
                DismissNow()
            end)
        end)
    end

    -- ==========================================
    -- SETTINGS & SAFETY STATE
    -- ==========================================
    local AutoSellEnabled = false
    local SellSource = "From Inventory Only"
    local DuplicateSellEnabled = false

    -- Bank Bridge & Anti-Spam Blacklists
    local BankPullBatchSize = 5
    local AutoReturnIfProtected = true
    local SafeBagLimitForBridge = 190
    local BankProtectedUIDBlacklist = {}
    local RejectedSellUIDBlacklist = {}
    local RecentlyPulledUIDs = {}

    -- Smart Protection Shields (All ON by default)
    local ProtectSocketedGems = true
    local ProtectGearPresets = true
    local ProtectGodRolls = true
    local MinMatchingStatsToProtect = 4

    -- Optional Max Sell Level Cap
    local UseMaxSellLevelCap = false
    local MaxSellLevel = 215

    -- Timings
    local ScanDelay = 0.30
    local SellCooldown = 1.0
    local VerifySellDelay = 0.35
    local LastSellTime = 0
    local IsRunningCycle = false

    -- Multi-Category State
    local SelectedCategoriesList = {"Gear (Weapons + Armor Only)"}

    -- Rarity Configuration (UNIQUE ID 8 PERMANENTLY BLOCKED!)
    local RarityConfig = {
        [1] = false, -- Common
        [2] = false, -- Uncommon
        [3] = false, -- Rare
        [4] = false, -- Epic
        [5] = false, -- Legendary
        [6] = false, -- Mythic
        [7] = false, -- Primordial
        -- [8] Unique is PERMANENTLY BLOCKED
        [9] = false, -- Nightmare
    }

    -- ==========================================
    -- DESCRIPTIVE MULTI-CATEGORY SETUP
    -- ==========================================
    local function IsTitleData(Data)
        return type(Data) == "table"
            and Data.Category == "Cosmetic"
            and Data.Type == "Title"
    end

    local CategoryOptions = {
        "Gear (Weapons + Armor Only)",
        "Weapon Only",
        "Armor Only",
        "Necklace Only",
        "Skill Only",
        "Pet Only",
        "Pet Token Only",
        "Refined Gem Only",
        "Cosmetic: Title (Dupes Only)",
        "Cosmetic: Weapon Aura (Dupes Only)",
        "Cosmetic: Body Aura (Dupes Only)",
        "Cosmetic: Weapon Skin (Dupes Only)",
        "Cosmetic: Shirt (Dupes Only)",
        "Cosmetic: Pants (Dupes Only)",
        "Cosmetic: All Types (Dupes Only)",
    }

    local FilterMap = {
        ["Gear (Weapons + Armor Only)"] = {kind = "gear_weapon_armor", isCosmetic = false},
        ["Weapon Only"] = {kind = "category", category = "Weapon", isCosmetic = false},
        ["Armor Only"] = {kind = "category", category = "Armor", isCosmetic = false},
        ["Necklace Only"] = {kind = "category", category = "Necklace", isCosmetic = false},
        ["Skill Only"] = {kind = "category", category = "Skill", isCosmetic = false},
        ["Pet Only"] = {kind = "category", category = "Pet", isCosmetic = false},
        ["Pet Token Only"] = {kind = "category", category = "Pet Token", isCosmetic = false},
        ["Refined Gem Only"] = {kind = "category", category = "Refined Gem", isCosmetic = false},
        ["Cosmetic: Title (Dupes Only)"] = {kind = "title", isCosmetic = true},
        ["Cosmetic: Weapon Aura (Dupes Only)"] = {kind = "cosmetic", cosmeticType = "WeaponAura", isCosmetic = true},
        ["Cosmetic: Body Aura (Dupes Only)"] = {kind = "cosmetic", cosmeticType = "Aura", isCosmetic = true},
        ["Cosmetic: Weapon Skin (Dupes Only)"] = {kind = "cosmetic", cosmeticType = "WeaponCosmetic", isCosmetic = true},
        ["Cosmetic: Shirt (Dupes Only)"] = {kind = "cosmetic", cosmeticType = "ShirtCosmetic", isCosmetic = true},
        ["Cosmetic: Pants (Dupes Only)"] = {kind = "cosmetic", cosmeticType = "PantsCosmetic", isCosmetic = true},
        ["Cosmetic: All Types (Dupes Only)"] = {kind = "all_cosmetics", isCosmetic = true},
    }

    local KnownHandledCategories = {
        ["Weapon"] = true, ["Armor"] = true, ["Necklace"] = true,
        ["Skill"] = true, ["Pet"] = true, ["Pet Token"] = true,
        ["Refined Gem"] = true, ["Cosmetic"] = true, ["Currency"] = true, ["Title"] = true,
    }

    local KnownCosmeticSubTypes = {
        ["Title"] = true, ["WeaponAura"] = true, ["Aura"] = true,
        ["WeaponCosmetic"] = true, ["ShirtCosmetic"] = true, ["PantsCosmetic"] = true,
    }

    local ItemList = Items:GetItemList()
    for _, Data in pairs(ItemList) do
        if type(Data) == "table" then
            local Cat = Data.Category
            if Cat == "Cosmetic" then
                local SubType = tostring(Data.Type or "Other")
                if not KnownCosmeticSubTypes[SubType] then
                    KnownCosmeticSubTypes[SubType] = true
                    local Label = "Cosmetic: " .. SubType .. " (Dupes Only)"
                    FilterMap[Label] = {kind = "cosmetic", cosmeticType = SubType, isCosmetic = true}
                    table.insert(CategoryOptions, Label)
                end
            elseif type(Cat) == "string" and Cat ~= "" and not KnownHandledCategories[Cat] then
                KnownHandledCategories[Cat] = true
                local Label = Cat .. " Only"
                FilterMap[Label] = {kind = "category", category = Cat, isCosmetic = false}
                table.insert(CategoryOptions, Label)
            end
        end
    end

    local function GetCategorySummaryText()
        local Count = #SelectedCategoriesList
        if Count == 0 then
            return "No Category"
        elseif Count == 1 then
            return SelectedCategoriesList[1]
        elseif Count == 2 then
            return SelectedCategoriesList[1] .. " + " .. SelectedCategoriesList[2]
        else
            return string.format("%s +%d more", SelectedCategoriesList[1], Count - 1)
        end
    end

    local function HasAnyCosmeticSelected()
        for _, Opt in ipairs(SelectedCategoriesList) do
            local Rule = FilterMap[Opt]
            if Rule and Rule.isCosmetic then
                return true
            end
        end
        return false
    end

    local function HasAnyNonCosmeticSelected()
        for _, Opt in ipairs(SelectedCategoriesList) do
            local Rule = FilterMap[Opt]
            if Rule and not Rule.isCosmetic then
                return true
            end
        end
        return false
    end

    local function HasAnyPetSelected()
        for _, Opt in ipairs(SelectedCategoriesList) do
            local Rule = FilterMap[Opt]
            if Rule and Rule.kind == "category" and (Rule.category == "Pet" or Rule.category == "Pet Token") then
                return true
            end
        end
        return false
    end

    -- ==========================================
    -- UID, ITEM INFO, DYE, LEVEL & RARITY READERS
    -- ==========================================
    local function GetItemUID(Item, FallbackKey)
        if typeof(Item) == "Instance" then
            local AttrUid = Item:GetAttribute("ItemUid")
                or Item:GetAttribute("Uid")
                or Item:GetAttribute("UID")
            if type(AttrUid) == "string" and #AttrUid > 0 then
                return AttrUid
            end
        end

        local s1, uid1 = pcall(function() return Items:GetItemUid(Item) end)
        if s1 and type(uid1) == "string" and #uid1 > 0 then
            return uid1
        end

        if type(Item) == "table" then
            local TblUid = Item.ItemUid or Item.uid or Item.UID or Item.Uid
            if type(TblUid) == "string" and #TblUid > 0 then
                return TblUid
            end
        end

        local s2, ref = pcall(function() return Items:ItemRefForRemote(Item) end)
        if s2 and type(ref) == "string" and #ref > 0 then
            return ref
        end

        if type(FallbackKey) == "string" and #FallbackKey > 0 then
            return FallbackKey
        end

        return nil
    end

    local function GetSafeInfo(Item, FallbackKey)
        local Success, Result = pcall(function()
            local ID = Items:GetItemId(Item)
            if not ID and typeof(Item) == "Instance" then
                ID = Item.Name
            elseif not ID and type(Item) == "table" then
                ID = Item.id or Item.Id or Item.ItemId or Item.itemId or Item.Name
            end
            if not ID then return nil end

            local Data = Items:GetItemData(ID)
            if type(Data) ~= "table" then return nil end

            local Rarity = nil
            local sR, rVal = pcall(function() return Items:GetRarity(Item) end)
            if sR and tonumber(rVal) then
                Rarity = tonumber(rVal)
            elseif typeof(Item) == "Instance" and Item:FindFirstChild("Rarity") then
                Rarity = tonumber(Item.Rarity.Value)
            elseif type(Item) == "table" and tonumber(Item.rarity or Item.Rarity) then
                Rarity = tonumber(Item.rarity or Item.Rarity)
            elseif tonumber(Data.Rarity) then
                Rarity = tonumber(Data.Rarity)
            end

            -- Never default unknown rarity to 1!
            if not Rarity then return nil end

            -- PERMANENT HARD BLOCK FOR UNIQUE RARITY (ID 8)
            if Rarity == 8 or tonumber(Data.Rarity) == 8 then
                return nil
            end

            return {
                ID = ID,
                UID = GetItemUID(Item, FallbackKey),
                Data = Data,
                Rarity = Rarity
            }
        end)

        if not Success then return nil end
        return Result
    end

    local function GetDye(Item)
        if typeof(Item) == "Instance" then
            local DyeObj = Item:FindFirstChild("Dye")
            if DyeObj and DyeObj:IsA("ValueBase") and DyeObj.Value ~= nil and tostring(DyeObj.Value) ~= "" then
                return tostring(DyeObj.Value)
            end
            local AttrDye = Item:GetAttribute("Dye") or Item:GetAttribute("dye")
            if AttrDye ~= nil and tostring(AttrDye) ~= "" then
                return tostring(AttrDye)
            end
            return "NONE"
        elseif type(Item) == "table" then
            local TblDye = Item.dye or Item.Dye or Item.color or Item.Color
            if TblDye ~= nil and tostring(TblDye) ~= "" then
                return tostring(TblDye)
            end
            return "NONE"
        end
        return "NONE"
    end

    local function GetItemLevel(Item)
        local s, lvl = pcall(function() return Items:GetLevel(Item) end)
        if s and tonumber(lvl) then
            return tonumber(lvl)
        end
        if typeof(Item) == "Instance" and Item:FindFirstChild("Level") then
            return tonumber(Item.Level.Value) or 1
        elseif type(Item) == "table" and tonumber(Item.level or Item.Level) then
            return tonumber(Item.level or Item.Level)
        end
        return 1
    end

    local function GetSeasonLevel(Item)
        local s, lvl = pcall(function() return Items:GetSeasonalLevel(Item) end)
        if s and tonumber(lvl) then
            return tonumber(lvl)
        end
        return 1
    end

    local function GetCount(Item)
        if typeof(Item) == "Instance" then
            local Count = Item:FindFirstChild("Count")
            if Count then
                return math.max(1, tonumber(Count.Value) or 1)
            end
        elseif type(Item) == "table" then
            return math.max(1, tonumber(Item.count or Item.Count) or 1)
        end
        return 1
    end

    -- ==========================================
    -- 6-LAYER SMART PROTECTION CHECKS (INSTANCE + TABLE)
    -- ==========================================
    local FavoriteTableKeys = {
        "favorite", "Favorite", "favorited", "Favorited",
        "isFavorite", "IsFavorite", "isFavorited", "IsFavorited",
        "starred", "Starred", "locked", "Locked", "sealed", "Sealed"
    }

    local function HasTruthyTableFlag(Tbl, Keys)
        if type(Tbl) ~= "table" then return false end
        for _, K in ipairs(Keys) do
            if Tbl[K] == true then
                return true
            end
        end
        return false
    end

    local function HasGodRollStats(Item)
        if not ProtectGodRolls then return false end

        if typeof(Item) == "Instance" then
            local Stats = Item:FindFirstChild("Stats")
            if not Stats or not Stats:IsA("Folder") then
                return false
            end

            local StatCounts = {}
            local MaxSameStat = 0
            for _, StatChild in ipairs(Stats:GetChildren()) do
                local StatName = StatChild.Name
                StatCounts[StatName] = (StatCounts[StatName] or 0) + 1
                if StatCounts[StatName] > MaxSameStat then
                    MaxSameStat = StatCounts[StatName]
                end
            end
            return MaxSameStat >= MinMatchingStatsToProtect

        elseif type(Item) == "table" then
            local StatsTbl = Item.stats or Item.Stats
            if type(StatsTbl) == "table" then
                local StatCounts = {}
                local MaxSameStat = 0
                for k, v in pairs(StatsTbl) do
                    local StatName = (type(v) == "table" and (v.Name or v.stat or v[1])) or (type(v) == "string" and v) or tostring(k)
                    StatCounts[StatName] = (StatCounts[StatName] or 0) + 1
                    if StatCounts[StatName] > MaxSameStat then
                        MaxSameStat = StatCounts[StatName]
                    end
                end
                if MaxSameStat >= MinMatchingStatsToProtect then
                    return true
                end
            end
        end

        return false
    end

    local function IsItemProtected(Item, Rarity, UID, IgnoreRejectedBlacklist)
        -- 0. Permanent Unique (ID 8) & Blacklist Shields
        if Rarity == 8 then
            return true, "UniqueRarityLock"
        end
        if UID and BankProtectedUIDBlacklist[UID] then
            return true, "BlacklistedSafeUID"
        end
        if not IgnoreRejectedBlacklist and UID and RejectedSellUIDBlacklist[UID] then
            return true, "ServerRejectedUID"
        end

        -- 1. Mastery Reward Check (Usually unsellable)
        if type(Items.ItemIsMasteryReward) == "function" then
            local sM, isMastery = pcall(function() return Items:ItemIsMasteryReward(Item) end)
            if sM and isMastery == true then
                return true, "MasteryReward"
            end
        end

        -- 2. Official Favorite Checks
        local sFav1, isFav1 = pcall(function() return Items:ItemIsFavorited(Item) end)
        if not sFav1 or isFav1 == true then
            return true, "Favorite"
        end

        local sFav2, isFav2 = pcall(function() return Items:ItemIsFavorited(Player, Item) end)
        if sFav2 and isFav2 == true then
            return true, "Favorite"
        end

        if typeof(Item) == "Instance" then
            -- 3. Instance Favorite, Starred, Locked, Sealed Check
            for _, KeyName in ipairs({"Favorite", "Favorited", "Starred", "Locked", "Sealed"}) do
                local Child = Item:FindFirstChild(KeyName)
                if Child and (not Child:IsA("ValueBase") or Child.Value == true) then
                    return true, KeyName
                end
                if Item:GetAttribute(KeyName) == true then
                    return true, KeyName
                end
            end

            -- 4. Socketed Gem Protection
            if ProtectSocketedGems then
                local GemObj = Item:FindFirstChild("Gem")
                if GemObj and (not GemObj:IsA("StringValue") or #GemObj.Value > 0) then
                    return true, "SocketedGem"
                end
            end

            -- 5. Saved Gear Preset Protection (Covers Preset 1, 2, 3, 4+ via children & attributes)
            if ProtectGearPresets then
                for _, Child in ipairs(Item:GetChildren()) do
                    if string.find(Child.Name, "^GearPreset") then
                        return true, "GearPreset"
                    end
                end
                local okAttr, attrs = pcall(function() return Item:GetAttributes() end)
                if okAttr and type(attrs) == "table" then
                    for k, v in pairs(attrs) do
                        if string.find(tostring(k), "^GearPreset") and v then
                            return true, "GearPreset"
                        end
                    end
                end
            end

            -- 6. God-Roll Stat Protection (4x / 5x Same Stat)
            if HasGodRollStats(Item) then
                return true, "GodRollStats"
            end

        elseif type(Item) == "table" then
            if HasTruthyTableFlag(Item, FavoriteTableKeys)
                or HasTruthyTableFlag(Item.data, FavoriteTableKeys)
                or HasTruthyTableFlag(Item.Data, FavoriteTableKeys)
                or HasTruthyTableFlag(Item.meta, FavoriteTableKeys)
                or HasTruthyTableFlag(Item.Meta, FavoriteTableKeys)
                or HasTruthyTableFlag(Item.attributes, FavoriteTableKeys)
                or HasTruthyTableFlag(Item.Attributes, FavoriteTableKeys) then
                return true, "Favorite"
            end

            if ProtectSocketedGems and (Item.gem or Item.Gem) and tostring(Item.gem or Item.Gem) ~= "" then
                return true, "SocketedGem"
            end

            if ProtectGearPresets then
                for k, v in pairs(Item) do
                    if (string.find(tostring(k), "^GearPreset") or k == "presets" or k == "Presets") and v then
                        if type(v) ~= "table" or next(v) ~= nil then
                            return true, "GearPreset"
                        end
                    end
                end
            end

            if HasGodRollStats(Item) then
                return true, "GodRollStats"
            end
        end

        return false, nil
    end

    -- ==========================================
    -- MULTI-CATEGORY & LEVEL/RARITY FILTERING
    -- ==========================================
    local function IsLeveledEquipment(Data)
        local Cat = Data.Category
        return Cat == "Weapon"
            or Cat == "Armor"
            or Cat == "Necklace"
            or Cat == "Skill"
    end

    local function MatchesSingleRule(Data, Rule)
        if not Rule then return false end
        local Kind = Rule.kind

        if Kind == "gear_weapon_armor" then
            return Data.Category == "Weapon" or Data.Category == "Armor"
        elseif Kind == "title" then
            return IsTitleData(Data)
        elseif Kind == "cosmetic" then
            return Data.Category == "Cosmetic"
                and Data.Type == Rule.cosmeticType
                and not IsTitleData(Data)
        elseif Kind == "all_cosmetics" then
            return Data.Category == "Cosmetic"
        elseif Kind == "category" then
            return Data.Category == Rule.category
                or Data.SortCategory == Rule.category
        end

        return false
    end

    local function MatchesCategory(Data)
        for _, OptionName in ipairs(SelectedCategoriesList) do
            if MatchesSingleRule(Data, FilterMap[OptionName]) then
                return true
            end
        end
        return false
    end

    local function IsRarityAndLevelAllowed(Rarity, Level, Data)
        if Rarity == 8 then
            return false
        end
        if RarityConfig[Rarity] ~= true then
            return false
        end
        if UseMaxSellLevelCap and IsLeveledEquipment(Data) then
            if Level > MaxSellLevel then
                return false
            end
        end
        return true
    end

    -- ==========================================
    -- COLLECT CANDIDATES (DEDUPLICATED BY UID)
    -- ==========================================
    local function BuildCandidateEntry(Item, FallbackKey, IgnoreRejectedBlacklist)
        local Info = GetSafeInfo(Item, FallbackKey)
        if not Info then return nil end

        local Data = Info.Data
        local Rarity = Info.Rarity
        local Level = GetItemLevel(Item)

        local AllowUntradeable = (
            Data.Category == "Weapon"
            or Data.Category == "Armor"
            or Data.Category == "Necklace"
            or IsTitleData(Data)
        )
        if not AllowUntradeable then
            local sU, isUntradeable = pcall(function()
                return Items:ItemIsUntradeable(Data)
            end)
            if sU and isUntradeable then
                return nil
            end
        end

        if not MatchesCategory(Data) then
            return nil
        end

        if not IsRarityAndLevelAllowed(Rarity, Level, Data) then
            return nil
        end

        local Protected, ProtectReason = IsItemProtected(Item, Rarity, Info.UID, IgnoreRejectedBlacklist)

        return {
            Item = Item,
            UID = Info.UID,
            ID = Info.ID,
            Data = Data,
            Rarity = Rarity,
            Level = Level,
            SeasonalLevel = (Data.Category == "Skill") and GetSeasonLevel(Item) or 1,
            Count = GetCount(Item),
            Protected = Protected,
            ProtectReason = ProtectReason,
            IsCosmeticItem = (Data.Category == "Cosmetic"),
            IsTitle = IsTitleData(Data),
            Dye = (Data.Category == "Cosmetic") and GetDye(Item) or "NONE",
            Type = Data.Type or "Other"
        }
    end

    local function CollectInventoryCandidates(IgnoreRejectedBlacklist)
        local Collected = {}
        local SeenKeys = {}
        local ProtectedSkipped = 0

        local function Add(Item, Key)
            if not Item then return end
            local UID = GetItemUID(Item, Key)
            local DedupKey = UID or Item
            if SeenKeys[DedupKey] then return end
            SeenKeys[DedupKey] = true

            local Entry = BuildCandidateEntry(Item, Key, IgnoreRejectedBlacklist)
            if Entry then
                if Entry.Protected then
                    ProtectedSkipped = ProtectedSkipped + 1
                end
                table.insert(Collected, Entry)
            end
        end

        local Profile = ProfileSystem:GetProfile(Player)

        -- 1. Inventory Folder (Needed for non-cosmetics and any instance-based cosmetics)
        if HasAnyNonCosmeticSelected() or HasAnyCosmeticSelected() then
            local Inventory = (Profile and Profile:FindFirstChild("Inventory"))
                or Items:GetPlayerItemFolder(Player, "Inventory")
            if Inventory then
                for _, Item in ipairs(Inventory:GetChildren()) do
                    Add(Item, nil)
                end
            end
        end

        -- 2. Pets Folder (Only when Pet Only or Pet Token Only is selected)
        if HasAnyPetSelected() then
            local Pets = (Profile and Profile:FindFirstChild("Pets"))
                or Items:GetPlayerItemFolder(Player, "Pets")
            if Pets then
                for _, Item in ipairs(Pets:GetChildren()) do
                    Add(Item, nil)
                end
            end
        end

        -- 3. Cosmetics Table (Only when any Cosmetic/Title category is selected)
        if HasAnyCosmeticSelected() then
            local Success, Cosmetics = pcall(function()
                return Items:GetTableItems(Player, "Cosmetics")
            end)
            if Success and type(Cosmetics) == "table" then
                for k, Item in pairs(Cosmetics) do
                    Add(Item, k)
                end
            end
        end

        return Collected, ProtectedSkipped
    end

    local function CollectBankCandidates(IgnoreRejectedBlacklist)
        if not HasAnyNonCosmeticSelected() then
            return {}, 0
        end

        local Collected = {}
        local SeenUIDs = {}
        local ProtectedSkipped = 0
        local Now = os.clock()

        for uid, t in pairs(RecentlyPulledUIDs) do
            if Now - t > 4.0 then
                RecentlyPulledUIDs[uid] = nil
            end
        end

        local function AddBankItem(Item, Key)
            if not Item then return end
            if typeof(Item) == "Instance" and Item:IsA("Folder") then return end

            local UID = GetItemUID(Item, Key)
            if not UID or SeenUIDs[UID] or RecentlyPulledUIDs[UID] then
                return
            end
            SeenUIDs[UID] = true

            local Entry = BuildCandidateEntry(Item, UID, IgnoreRejectedBlacklist)
            if Entry and not Entry.IsCosmeticItem then
                if Entry.Protected then
                    ProtectedSkipped = ProtectedSkipped + 1
                end
                table.insert(Collected, Entry)
            end
        end

        local s1, BankTable = pcall(function()
            return Items:GetTableItems(Player, "ItemBank")
        end)
        if s1 and type(BankTable) == "table" then
            for k, v in pairs(BankTable) do
                AddBankItem(v, k)
            end
        end

        local s2, RecContainer = pcall(function()
            return Items:GetRecordContainer(Player, "ItemBank")
        end)
        if s2 and type(RecContainer) == "table" then
            local SubTbl = RecContainer.Items or RecContainer.Records or RecContainer
            if type(SubTbl) == "table" then
                for k, v in pairs(SubTbl) do
                    if type(v) == "table" or typeof(v) == "Instance" then
                        AddBankItem(v, k)
                    end
                end
            end
        end

        local Profile = ProfileSystem:GetProfile(Player)
        local BankFolder = nil
        pcall(function() BankFolder = Items:GetPlayerItemFolder(Player, "ItemBank") end)
        if not BankFolder and Profile then
            BankFolder = Profile:FindFirstChild("ItemBank")
        end
        if BankFolder and typeof(BankFolder) == "Instance" then
            for _, Child in ipairs(BankFolder:GetChildren()) do
                AddBankItem(Child, nil)
            end
        end

        return Collected, ProtectedSkipped
    end

    -- ==========================================
    -- GROUPING & HYBRID SELL LIST BUILDER
    -- (Cosmetics ALWAYS Force Duplicate-Only + Exact Dye Rule!)
    -- ==========================================
    local function GetGroupKey(Entry)
        local BaseKey = tostring(Entry.ID) .. "|R:" .. tostring(Entry.Rarity)
        if Entry.IsTitle then
            return BaseKey .. "|TITLE"
        elseif Entry.Data.Category == "Skill" then
            return BaseKey .. "|SKILL|S:" .. tostring(Entry.SeasonalLevel)
        elseif Entry.Data.Category == "Cosmetic" then
            return BaseKey .. "|COS:" .. tostring(Entry.Type) .. "|DYE:" .. tostring(Entry.Dye)
        end
        return BaseKey
    end

    local function ProcessDuplicateSubset(SubsetEntries, TargetEntries, MetaTable)
        local Groups = {}
        for _, Entry in ipairs(SubsetEntries) do
            local Key = GetGroupKey(Entry)
            Groups[Key] = Groups[Key] or {}
            table.insert(Groups[Key], Entry)
        end

        for _, Group in pairs(Groups) do
            local ProtectedEntries = {}
            local UnprotectedEntries = {}

            for _, Entry in ipairs(Group) do
                if Entry.Protected then
                    table.insert(ProtectedEntries, Entry)
                else
                    table.insert(UnprotectedEntries, Entry)
                end
            end

            if IsLeveledEquipment(Group[1].Data) then
                -- Keep 1 Highest-Level copy, sell lower-level copies
                local HighestProtectedLevel = -math.huge
                for _, Entry in ipairs(ProtectedEntries) do
                    HighestProtectedLevel = math.max(HighestProtectedLevel, Entry.Level)
                end

                table.sort(UnprotectedEntries, function(a, b)
                    return a.Level > b.Level
                end)

                local KeptOne = false
                for _, Entry in ipairs(UnprotectedEntries) do
                    local ShouldKeep = false
                    if not KeptOne and (#ProtectedEntries == 0 or Entry.Level > HighestProtectedLevel) then
                        ShouldKeep = true
                        KeptOne = true
                    end

                    if not ShouldKeep then
                        table.insert(TargetEntries, Entry)
                    end
                end
            else
                -- Cosmetics, Titles, Pets, Tokens: Keep 1 per Exact Dye/Rarity group
                local ProtectedCopies = 0
                for _, Entry in ipairs(ProtectedEntries) do
                    ProtectedCopies = ProtectedCopies + Entry.Count
                end

                local RemainingKeep = (ProtectedCopies > 0) and 0 or 1

                for _, Entry in ipairs(UnprotectedEntries) do
                    local KeepAmount = math.min(Entry.Count, RemainingKeep)
                    RemainingKeep = RemainingKeep - KeepAmount
                    local SellAmount = Entry.Count - KeepAmount

                    if SellAmount > 0 then
                        Entry.SellAmount = SellAmount
                        table.insert(TargetEntries, Entry)
                        if SellAmount < Entry.Count then
                            table.insert(MetaTable, {Entry.Item, SellAmount})
                        end
                    end
                end
            end
        end
    end

    local function BuildSellEntries(Collected)
        local TargetEntries = {}
        local MetaTable = {}

        local CosmeticSubset = {}
        local NonCosmeticSubset = {}

        for _, Entry in ipairs(Collected) do
            if Entry.IsCosmeticItem then
                table.insert(CosmeticSubset, Entry)
            else
                table.insert(NonCosmeticSubset, Entry)
            end
        end

        -- 1. Cosmetics & Titles ALWAYS go through Duplicate-Only + Dye Protection!
        if #CosmeticSubset > 0 then
            ProcessDuplicateSubset(CosmeticSubset, TargetEntries, MetaTable)
        end

        -- 2. Non-Cosmetics follow the user's DuplicateSellEnabled setting
        if #NonCosmeticSubset > 0 then
            if DuplicateSellEnabled then
                ProcessDuplicateSubset(NonCosmeticSubset, TargetEntries, MetaTable)
            else
                for _, Entry in ipairs(NonCosmeticSubset) do
                    if not Entry.Protected then
                        table.insert(TargetEntries, Entry)
                    end
                end
            end
        end

        return TargetEntries, MetaTable
    end

    -- ==========================================
    -- POST-SELL VERIFICATION (ELIMINATES FAKE SPAM!)
    -- ==========================================
    local function SnapshotInventoryCounts()
        local Snapshot = {}
        local Profile = ProfileSystem:GetProfile(Player)

        local function Record(Item, Key)
            if not Item then return end
            local UID = GetItemUID(Item, Key) or Item
            Snapshot[UID] = GetCount(Item)
        end

        local Inv = Profile and Profile:FindFirstChild("Inventory")
        if Inv then
            for _, Child in ipairs(Inv:GetChildren()) do
                Record(Child, nil)
            end
        end

        local Pets = Profile and Profile:FindFirstChild("Pets")
        if Pets then
            for _, Child in ipairs(Pets:GetChildren()) do
                Record(Child, nil)
            end
        end

        if HasAnyCosmeticSelected() then
            local ok, Cos = pcall(function() return Items:GetTableItems(Player, "Cosmetics") end)
            if ok and type(Cos) == "table" then
                for k, v in pairs(Cos) do
                    Record(v, k)
                end
            end
        end

        return Snapshot
    end

    local function SellAndVerify(EntriesList, MetaTable)
        if #EntriesList == 0 then return 0 end

        local SellItems = {}
        local ExpectedKeys = {}

        for _, Entry in ipairs(EntriesList) do
            table.insert(SellItems, Entry.Item)
            local Key = Entry.UID or Entry.Item
            table.insert(ExpectedKeys, {
                Key = Key,
                UID = Entry.UID,
                OldCount = Entry.Count or 1,
                ExpectedSell = Entry.SellAmount or Entry.Count or 1
            })
        end

        LastSellTime = os.clock()
        ItemSelling:SellItem(Player, SellItems, MetaTable)

        -- Wait for server replication, then verify what ACTUALLY sold
        task.wait(VerifySellDelay)
        local PostSnapshot = SnapshotInventoryCounts()

        local ActualSoldTotal = 0

        for _, Check in ipairs(ExpectedKeys) do
            local NewCount = PostSnapshot[Check.Key]
            if NewCount == nil then
                ActualSoldTotal = ActualSoldTotal + Check.OldCount
            elseif NewCount < Check.OldCount then
                ActualSoldTotal = ActualSoldTotal + (Check.OldCount - NewCount)
            else
                -- Server rejected selling this item! Blacklist its UID to prevent infinite retries & spam
                if Check.UID then
                    RejectedSellUIDBlacklist[Check.UID] = true
                end
            end
        end

        return ActualSoldTotal
    end

    -- ==========================================
    -- SMART BANK-TO-SELL AUTO-BRIDGE ENGINE
    -- ==========================================
    local function GetInventoryUsedCount()
        local Profile = ProfileSystem:GetProfile(Player)
        local Inv = Profile and Profile:FindFirstChild("Inventory")
        return Inv and #Inv:GetChildren() or 0
    end

    local function FindLiveInventoryInstanceByUID(TargetUID)
        local Profile = ProfileSystem:GetProfile(Player)
        if not Profile then return nil end

        local Inv = Profile:FindFirstChild("Inventory")
        if Inv then
            for _, Child in ipairs(Inv:GetChildren()) do
                if GetItemUID(Child, nil) == TargetUID then
                    return Child
                end
            end
        end

        local Pets = Profile:FindFirstChild("Pets")
        if Pets then
            for _, Child in ipairs(Pets:GetChildren()) do
                if GetItemUID(Child, nil) == TargetUID then
                    return Child
                end
            end
        end

        return nil
    end

    local function ExecuteBankBridgeSell(BankTargetEntries)
        if #BankTargetEntries == 0 then return false end

        local CurrentBag = GetInventoryUsedCount()
        if CurrentBag >= SafeBagLimitForBridge then
            return false
        end

        -- Step 1: Pull micro-batch from Bank
        local BatchUIDs = {}
        local BatchEntriesByUID = {}
        local PullLimit = math.min(#BankTargetEntries, BankPullBatchSize)

        for i = 1, PullLimit do
            local Entry = BankTargetEntries[i]
            if Entry and Entry.UID and not BankProtectedUIDBlacklist[Entry.UID] and not RejectedSellUIDBlacklist[Entry.UID] then
                table.insert(BatchUIDs, Entry.UID)
                BatchEntriesByUID[Entry.UID] = Entry
                RecentlyPulledUIDs[Entry.UID] = os.clock()
                ItemBankRemote:FireServer(Entry.UID)
                task.wait(0.08)
            end
        end

        if #BatchUIDs == 0 then return false end

        -- Step 2: Wait up to 1.5s for pulled items to appear in Inventory/Pets
        local FoundInstances = {}
        local StartWait = os.clock()

        while os.clock() - StartWait < 1.5 do
            local AllFound = true
            for _, UID in ipairs(BatchUIDs) do
                if not FoundInstances[UID] then
                    local LiveInst = FindLiveInventoryInstanceByUID(UID)
                    if LiveInst then
                        FoundInstances[UID] = LiveInst
                    else
                        AllFound = false
                    end
                end
            end
            if AllFound then break end
            task.wait(0.1)
        end

        -- Step 3: Post-Pull Live Safety Verification (Also blacklists pull-failed Bank UIDs!)
        local VerifiedEntries = {}
        local VerifiedMetaTable = {}

        for _, UID in ipairs(BatchUIDs) do
            local LiveInst = FoundInstances[UID]
            if not LiveInst or not LiveInst.Parent then
                -- Item failed to pull from Bank (Starred / Locked on server) -> Blacklist permanently!
                BankProtectedUIDBlacklist[UID] = true
            else
                local LiveInfo = GetSafeInfo(LiveInst, UID)
                local LiveLevel = GetItemLevel(LiveInst)

                local StillValid = LiveInfo ~= nil
                    and LiveInfo.Rarity ~= 8
                    and MatchesCategory(LiveInfo.Data)
                    and IsRarityAndLevelAllowed(LiveInfo.Rarity, LiveLevel, LiveInfo.Data)

                local LiveProtected = true
                if StillValid then
                    LiveProtected = IsItemProtected(LiveInst, LiveInfo.Rarity, UID, false)
                end

                if not StillValid or LiveProtected then
                    -- Rescue God-Roll / Gem / Favorite item and return it straight to Bank!
                    BankProtectedUIDBlacklist[UID] = true
                    if AutoReturnIfProtected then
                        task.spawn(function()
                            task.wait(0.15)
                            ItemBankRemote:FireServer(UID)
                        end)
                    end
                else
                    local OrigEntry = BatchEntriesByUID[UID]
                    local LiveCount = GetCount(LiveInst)
                    local EntryObj = {
                        Item = LiveInst,
                        UID = UID,
                        Count = LiveCount,
                        SellAmount = (OrigEntry and OrigEntry.SellAmount and OrigEntry.SellAmount < LiveCount) and OrigEntry.SellAmount or LiveCount
                    }
                    table.insert(VerifiedEntries, EntryObj)
                    if EntryObj.SellAmount < LiveCount then
                        table.insert(VerifiedMetaTable, {LiveInst, EntryObj.SellAmount})
                    end
                end
            end
        end

        -- Step 4: Sell & Verify actual sale count before notifying!
        if #VerifiedEntries > 0 then
            local ActualSold = SellAndVerify(VerifiedEntries, VerifiedMetaTable)
            if ActualSold > 0 then
                ShowGlassNotification(
                    string.format("Bank Sold %d Item(s)", ActualSold),
                    string.format("%s | Queue Left: %d", GetCategorySummaryText(), math.max(0, #BankTargetEntries - #BatchUIDs)),
                    Color3.fromRGB(255, 145, 65),
                    3.0
                )
                return true
            end
        end

        return false
    end

    -- ==========================================
    -- MASTER EXECUTION CYCLE
    -- ==========================================
    local function RunAutoSell(IsManualPreview)
        if IsRunningCycle and not IsManualPreview then return end
        IsRunningCycle = true

        local Success, Err = pcall(function()
            -- 1. Manual Preview Scan
            if IsManualPreview then
                local InvCollected, InvProtected = CollectInventoryCandidates(true)
                local InvTargets = BuildSellEntries(InvCollected)

                local BankCollected, BankProtected = CollectBankCandidates(true)
                local BankTargets = BuildSellEntries(BankCollected)

                ShowGlassNotification(
                    string.format("Inv:%d (Safe:%d) | Bank:%d (Safe:%d)", #InvTargets, InvProtected, #BankTargets, BankProtected),
                    string.format("%s | %s", SellSource, GetCategorySummaryText()),
                    (#InvTargets + #BankTargets > 0) and Color3.fromRGB(255, 180, 50) or Color3.fromRGB(0, 235, 160),
                    3.0
                )
                return
            end

            if not AutoSellEnabled then return end
            if os.clock() - LastSellTime < SellCooldown then return end

            -- 2. Sell From Inventory
            local ShouldCheckInventory = (SellSource == "From Inventory Only")
                or (SellSource == "From Both (Inventory + Bank)")
                or HasAnyCosmeticSelected()

            if ShouldCheckInventory then
                local InvCollected, InvProtected = CollectInventoryCandidates(false)
                local InvTargets, InvMeta = BuildSellEntries(InvCollected)

                if #InvTargets > 0 then
                    local ActualSold = SellAndVerify(InvTargets, InvMeta)
                    if ActualSold > 0 then
                        ShowGlassNotification(
                            string.format("Sold %d Item(s)", ActualSold),
                            string.format("%s | Safe: %d", GetCategorySummaryText(), InvProtected),
                            Color3.fromRGB(0, 235, 160),
                            3.0
                        )
                    end
                    return
                end
            end

            -- 3. Sell From Bank via Auto-Bridge
            local ShouldCheckBank = (SellSource == "From Bank Only (Auto-Bridge)")
                or (SellSource == "From Both (Inventory + Bank)")

            if ShouldCheckBank and HasAnyNonCosmeticSelected() then
                local BankCollected = CollectBankCandidates(false)
                local BankTargets = BuildSellEntries(BankCollected)

                if #BankTargets > 0 then
                    ExecuteBankBridgeSell(BankTargets)
                end
            end
        end)

        if not Success then
            warn("[Auto Sell V5 Error]:", Err)
        end

        IsRunningCycle = false
    end

    -- ==========================================
    -- RAYFIELD UI: MASTER, SOURCE & MULTI-CATEGORY (ALL WITH FLAGS)
    -- ==========================================
    UtilityTab:CreateToggle({
        Name = "Auto Sell (Master Switch)",
        CurrentValue = false,
        Flag = "V5_AutoSellMaster",
        Callback = function(Value)
            AutoSellEnabled = Value
            if Value then
                table.clear(RejectedSellUIDBlacklist)
                table.clear(BankProtectedUIDBlacklist)
            end
        end
    })

    UtilityTab:CreateDropdown({
        Name = "Select Sell Source (Where To Sell From)",
        Options = {
            "From Inventory Only",
            "From Bank Only (Auto-Bridge)",
            "From Both (Inventory + Bank)"
        },
        CurrentOption = "From Inventory Only",
        MultipleOptions = false,
        Flag = "V5_AutoSellSource",
        Callback = function(Option)
            if type(Option) == "table" then Option = Option[1] end
            if Option then
                SellSource = Option
                table.clear(RejectedSellUIDBlacklist)
                table.clear(BankProtectedUIDBlacklist)
            end
        end
    })

    UtilityTab:CreateToggle({
        Name = "Duplicate Sell Mode (Cosmetics Always Forced Dupe)",
        CurrentValue = false,
        Flag = "V5_DuplicateSell",
        Callback = function(Value)
            DuplicateSellEnabled = Value
            table.clear(RejectedSellUIDBlacklist)
        end
    })

    UtilityTab:CreateDropdown({
        Name = "Select Categories To Sell (Multi-Select)",
        Options = CategoryOptions,
        CurrentOption = {"Gear (Weapons + Armor Only)"},
        MultipleOptions = true,
        Flag = "V5_AutoSellCategoriesMulti",
        Callback = function(Options)
            local NewList = {}
            if type(Options) == "table" then
                for _, Opt in pairs(Options) do
                    if type(Opt) == "string" and FilterMap[Opt] then
                        table.insert(NewList, Opt)
                    end
                end
            elseif type(Options) == "string" and FilterMap[Options] then
                table.insert(NewList, Options)
            end
            SelectedCategoriesList = NewList
            table.clear(RejectedSellUIDBlacklist)
        end
    })

    -- ==========================================
    -- RAYFIELD UI: BANK AUTO-BRIDGE SETTINGS
    -- ==========================================
    UtilityTab:CreateSection("Bank Auto-Bridge Safety Settings")

    UtilityTab:CreateSlider({
        Name = "Bank Pull Micro-Batch Size (Safe Pull)",
        Range = {1, 15},
        Increment = 1,
        Suffix = " Items",
        CurrentValue = 5,
        Flag = "V5_BankPullBatchSize",
        Callback = function(Value)
            BankPullBatchSize = tonumber(Value) or 5
        end
    })

    UtilityTab:CreateToggle({
        Name = "Auto-Return To Bank If Post-Check Protected",
        CurrentValue = true,
        Flag = "V5_AutoReturnBank",
        Callback = function(Value)
            AutoReturnIfProtected = Value
        end
    })

    -- ==========================================
    -- RAYFIELD UI: SMART PROTECTION SHIELDS
    -- ==========================================
    UtilityTab:CreateSection("Smart Anti-Loss Protection Shields")

    UtilityTab:CreateToggle({
        Name = "Protect Gear With Socketed Gems",
        CurrentValue = true,
        Flag = "V5_ProtectGems",
        Callback = function(Value)
            ProtectSocketedGems = Value
        end
    })

    UtilityTab:CreateToggle({
        Name = "Protect Saved Gear Presets (All Presets)",
        CurrentValue = true,
        Flag = "V5_ProtectPresets",
        Callback = function(Value)
            ProtectGearPresets = Value
        end
    })

    UtilityTab:CreateToggle({
        Name = "Protect God-Roll Gear (4x / 5x Same Stat)",
        CurrentValue = true,
        Flag = "V5_ProtectGodRolls",
        Callback = function(Value)
            ProtectGodRolls = Value
        end
    })

    UtilityTab:CreateSlider({
        Name = "Same-Stat Count for God-Roll Shield",
        Range = {3, 5},
        Increment = 1,
        Suffix = "x Same Stat",
        CurrentValue = 4,
        Flag = "V5_GodRollCount",
        Callback = function(Value)
            MinMatchingStatsToProtect = tonumber(Value) or 4
        end
    })

    UtilityTab:CreateToggle({
        Name = "Enable Max Level Cap For Selling",
        CurrentValue = false,
        Flag = "V5_UseMaxLevelCap",
        Callback = function(Value)
            UseMaxSellLevelCap = Value
        end
    })

    UtilityTab:CreateSlider({
        Name = "Only Sell Gear/Skills At or Below Level",
        Range = {1, 500},
        Increment = 1,
        Suffix = " Lv",
        CurrentValue = 215,
        Flag = "V5_MaxSellLevel",
        Callback = function(Value)
            MaxSellLevel = tonumber(Value) or 215
        end
    })

    UtilityTab:CreateButton({
        Name = "Preview Matching Sell Count (Inv + Bank Scan)",
        Callback = function()
            RunAutoSell(true)
        end
    })

    -- ==========================================
    -- RAYFIELD UI: RARITIES (UNIQUE ID 8 PERMANENTLY BLOCKED)
    -- ==========================================
    UtilityTab:CreateSection("Sell Rarity Settings (Unique ID 8 Blocked)")

    local Rarities = {
        {Name = "Common (ID 1)", ID = 1},
        {Name = "Uncommon (ID 2)", ID = 2},
        {Name = "Rare (ID 3)", ID = 3},
        {Name = "Epic (ID 4)", ID = 4},
        {Name = "Legendary (ID 5)", ID = 5},
        {Name = "Mythic (ID 6)", ID = 6},
        {Name = "Primordial (ID 7)", ID = 7},
        -- Unique (ID 8) is PERMANENTLY OMITTED & HARD-BLOCKED!
        {Name = "Nightmare (ID 9)", ID = 9},
    }

    for _, Rarity in ipairs(Rarities) do
        UtilityTab:CreateToggle({
            Name = "Sell " .. Rarity.Name,
            CurrentValue = false,
            Flag = "V5_SellRarity_" .. tostring(Rarity.ID),
            Callback = function(Value)
                RarityConfig[Rarity.ID] = Value
                table.clear(RejectedSellUIDBlacklist)
            end
        })
    end

    -- ==========================================
    -- BACKGROUND LOOP
    -- ==========================================
    task.spawn(function()
        while true do
            task.wait(ScanDelay)
            if AutoSellEnabled and not IsRunningCycle then
                RunAutoSell(false)
            end
        end
    end)
end

ChestTab:CreateSection("Auto chest open")

do
-- Dungeon Heroes | Universal Parallel Auto Chest Opener (Exact Decompiled Logic)
-- Supports: Pet Chest, Skill Chests, Banana/Event Chests, Basic Chest, Aura Chest, Title Chest, Mega Chest
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local Inventory = nil

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local OpenPetChest = Remotes:WaitForChild("OpenPetChest")
local OpenAuraChest = Remotes:WaitForChild("OpenAuraChest")
local OpenMegaChest = Remotes:WaitForChild("OpenMegaChest")
local OpenChest = Remotes:WaitForChild("OpenChest")

local ChestShop = require(ReplicatedStorage:WaitForChild("Systems"):WaitForChild("ChestShop"))
local ItemList = require(ReplicatedStorage:WaitForChild("WorldModules"):WaitForChild("Items"):WaitForChild("ItemList"))

local BATCH_SIZE = 5
local enabled = false
local session = 0
local Workers = {}
local StackListeners = {}

-- Exact Decompiled Category Detection (Current + Future Chests)
local function GetChestType(item)
	local countObj = item:FindFirstChild("Count")
	if not countObj or not countObj:IsA("ValueBase") then
		return nil
	end

	local uid = item:GetAttribute("ItemUid")
	local data = ItemList[item.Name]

	if type(data) == "table" then
		local cat = data.Category

		if cat == "Pet Chest" then
			return "Pet", uid
		elseif cat == "Chest" then
			-- SkillChest, FrozenSkillChest, GoldenSkillChest, BananaFoodChest & all Event Chests
			return "Standard", uid
		elseif cat == "Basic Chest" or cat == "AuraChest" or cat == "TitleChest" then
			return "Aura", uid
		elseif cat == "MegaChest" then
			return "Mega", uid
		end

		-- Future-proof check: agar future update mein naya chest category aaye jisme loot table ho
		if cat ~= "Armor" and cat ~= "Weapon" and cat ~= "Cosmetic" and cat ~= "Food" and cat ~= "Potion" and cat ~= "Booster" then
			if data.PossibleItems or data.PossibleItemsWithWeights or data.PossibleItemsIsGenerated then
				return "Standard", uid
			end
		end

		return nil
	end

	-- Fallback agar koi naya item ItemList mein na ho
	local lowerName = item.Name:lower()
	if not lowerName:find("chestplate") then
		if lowerName:find("petchest") then
			return "Pet", uid
		elseif lowerName:find("megachest") then
			return "Mega", uid
		elseif lowerName:find("aurachest") or lowerName:find("titlechest") or lowerName:find("basic") then
			return "Aura", uid
		elseif lowerName:find("chest") then
			return "Standard", uid
		end
	end

	return nil
end

-- Start independent worker for each chest stack
local function StartWorker(item, token)
	if Workers[item] == token then
		return
	end

	local chestType, uid = GetChestType(item)
	if not chestType then
		return
	end

	local countObj = item:FindFirstChild("Count")
	if not countObj or not countObj:IsA("ValueBase") or countObj.Value <= 0 then
		return
	end

	Workers[item] = token

	task.spawn(function()
		local failCount = 0

		while enabled and session == token and item.Parent == Inventory and countObj.Parent do
			local before = countObj.Value
			if before <= 0 then
				break
			end

			local amount = math.min(BATCH_SIZE, before)
			local changed = false

			-- Connect before sending request
			local connection = countObj:GetPropertyChangedSignal("Value"):Connect(function()
				if countObj.Value < before then
					changed = true
				end
			end)

			-- Send exact decompiled remote format
			local success, err = pcall(function()
				if chestType == "Pet" then
					OpenPetChest:FireServer(item, amount)
				elseif chestType == "Standard" then
					-- Decompiled format: 3rd argument MUST be a table { uid }
					if uid then
						OpenChest:InvokeServer(item.Name, amount, { uid })
					else
						ChestShop:OpenChest(Player, item.Name, amount, { item })
					end
				elseif chestType == "Mega" then
					OpenMegaChest:FireServer(uid or item, amount)
				elseif chestType == "Aura" then
					OpenAuraChest:FireServer(uid or item, amount)
				end
			end)

			if not success then
				connection:Disconnect()
				warn("Chest error:", item.Name, err)
				break
			end

			-- Wait for inventory count update
			local startTime = os.clock()
			while enabled and session == token and not changed and (os.clock() - startTime) < 3 do
				if countObj.Value < before or not item.Parent then
					changed = true
					break
				end
				task.wait()
			end

			connection:Disconnect()

			if not changed then
				failCount += 1
				if failCount >= 2 then
					warn("No inventory update (Level locked or unsupported):", item.Name)
					break
				end
				task.wait(0.2)
			else
				failCount = 0
			end
		end

		if Workers[item] == token then
			Workers[item] = nil
		end
	end)
end

-- Watch existing stack if more chests get added to the same stack later
local function WatchStack(item)
	if StackListeners[item] then
		return
	end

	task.spawn(function()
		local countObj = item:FindFirstChild("Count") or item:WaitForChild("Count", 2)
		if not countObj or not countObj:IsA("ValueBase") then
			return
		end

		if not GetChestType(item) then
			return
		end

		StackListeners[item] = countObj:GetPropertyChangedSignal("Value"):Connect(function()
			if enabled and countObj.Value > 0 and Workers[item] ~= session then
				StartWorker(item, session)
			end
		end)

		item.AncestryChanged:Connect(function(_, parent)
			if not parent and StackListeners[item] then
				StackListeners[item]:Disconnect()
				StackListeners[item] = nil
			end
		end)
	end)
end

-- Scan every chest stack in Inventory
local function ScanInventory(token)
	if not Inventory then
		return
	end

	for _, item in ipairs(Inventory:GetChildren()) do
		if not enabled or session ~= token then
			break
		end
		WatchStack(item)
		StartWorker(item, token)
	end
end

-- Detect Inventory & newly added chests in background
task.spawn(function()
	local PlayerGui = Player:WaitForChild("PlayerGui")
	local Profile = PlayerGui:WaitForChild("Profile")
	Inventory = Profile:WaitForChild("Inventory")

	Inventory.ChildAdded:Connect(function(item)
		WatchStack(item)
		if enabled then
			local token = session
			task.defer(function()
				if not item:FindFirstChild("Count") then
					item:WaitForChild("Count", 2)
				end
				if enabled and session == token then
					StartWorker(item, token)
				end
			end)
		end
	end)

	for _, item in ipairs(Inventory:GetChildren()) do
		WatchStack(item)
	end

	if enabled then
		ScanInventory(session)
	end
end)

-- Main toggle
ChestTab:CreateToggle({
	Name = "Auto Open All Chests",
	CurrentValue = false,
    Flag = "AutoOpenAllChests",
	Callback = function(value)
		enabled = value
		session += 1

		if enabled then
			local token = session
			ScanInventory(token)
		end
	end
})
end

ChestTab:CreateSection("Auto Buy Skill Chest")

do

-- ============================================================================
-- DUNGEON HEROES | SMART REMOTE SKILL CHEST BUYER (15 DUNGEONS + ELITE CHESTS)
-- ============================================================================
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Systems = ReplicatedStorage:WaitForChild("Systems")
local ChestShop = require(Systems:WaitForChild("ChestShop"))
local DungeonsSys = require(Systems:WaitForChild("Dungeons"))
local ItemList = require(ReplicatedStorage:WaitForChild("WorldModules"):WaitForChild("Items"):WaitForChild("ItemList"))
local OpenChestRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("OpenChest")

-- ============================================================================
-- 1. CUSTOM 3-SECOND TOP UI NOTIFICATION SYSTEM (NON-RAYFIELD)
-- ============================================================================
local ActiveNotifGui = nil
local ActiveNotifToken = 0

local function ShowTopNotification(titleText, bodyText, isError)
	ActiveNotifToken += 1
	local currentToken = ActiveNotifToken

	if ActiveNotifGui and ActiveNotifGui.Parent then
		ActiveNotifGui:Destroy()
	end

	local parentGui = (gethui and gethui()) or LocalPlayer:FindFirstChildOfClass("PlayerGui") or CoreGui
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "DH_SkillShopNotifier"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999999
	screenGui.IgnoreGuiInset = true
	pcall(function()
		screenGui.Parent = CoreGui
	end)
	if not screenGui.Parent then
		screenGui.Parent = parentGui
	end
	ActiveNotifGui = screenGui

	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "Banner"
	mainFrame.AnchorPoint = Vector2.new(0.5, 0)
	mainFrame.Position = UDim2.new(0.5, 0, 0, -90)
	mainFrame.Size = UDim2.new(0, 440, 0, 68)
	mainFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
	mainFrame.BorderSizePixel = 0
	mainFrame.Parent = screenGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = mainFrame

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Color = isError and Color3.fromRGB(255, 75, 75) or Color3.fromRGB(60, 220, 130)
	stroke.Parent = mainFrame

	local titleLabel = Instance.new("TextLabel")
	titleLabel.BackgroundTransparency = 1
	titleLabel.Position = UDim2.new(0, 14, 0, 8)
	titleLabel.Size = UDim2.new(1, -28, 0, 22)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 15
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextColor3 = isError and Color3.fromRGB(255, 95, 95) or Color3.fromRGB(80, 240, 150)
	titleLabel.Text = titleText
	titleLabel.Parent = mainFrame

	local bodyLabel = Instance.new("TextLabel")
	bodyLabel.BackgroundTransparency = 1
	bodyLabel.Position = UDim2.new(0, 14, 0, 30)
	bodyLabel.Size = UDim2.new(1, -28, 0, 32)
	bodyLabel.Font = Enum.Font.GothamMedium
	bodyLabel.TextSize = 13
	bodyLabel.TextWrapped = true
	bodyLabel.TextXAlignment = Enum.TextXAlignment.Left
	bodyLabel.TextYAlignment = Enum.TextYAlignment.Top
	bodyLabel.TextColor3 = Color3.fromRGB(235, 235, 240)
	bodyLabel.Text = bodyText
	bodyLabel.Parent = mainFrame

	-- Slide Down Animation
	TweenService:Create(
		mainFrame,
		TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Position = UDim2.new(0.5, 0, 0, 18) }
	):Play()

	-- Auto Disappear in 3 Seconds
	task.delay(3, function()
		if ActiveNotifToken ~= currentToken or not screenGui.Parent then
			return
		end
		local outTween = TweenService:Create(
			mainFrame,
			TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
			{ Position = UDim2.new(0.5, 0, 0, -90) }
		)
		outTween:Play()
		outTween.Completed:Wait()
		if screenGui.Parent then
			screenGui:Destroy()
		end
	end)
end

local function FormatNumber(n)
	local formatted = tostring(math.floor(tonumber(n) or 0))
	while true do
		local k
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return formatted
end

-- ============================================================================
-- 2. HELPER FUNCTIONS FOR CURRENCIES, INVENTORY & CHEST PRICES
-- ============================================================================
local function GetProfile()
	local pGui = LocalPlayer:FindFirstChild("PlayerGui")
	return pGui and pGui:FindFirstChild("Profile")
end

local function GetPlayerLevel()
	local profile = GetProfile()
	local lvlObj = profile and profile:FindFirstChild("Level")
	return (lvlObj and tonumber(lvlObj.Value)) or 1
end

local function GetPlayerKeys()
	local profile = GetProfile()
	local currencies = profile and profile:FindFirstChild("Currencies")
	local keysObj = currencies and currencies:FindFirstChild("Keys")
	return (keysObj and tonumber(keysObj.Value)) or 0
end

local function GetInventoryItemCount(itemName)
	if not itemName then return 0 end
	local profile = GetProfile()
	local inv = profile and profile:FindFirstChild("Inventory")
	if not inv then return 0 end

	local total = 0
	for _, item in ipairs(inv:GetChildren()) do
		if item.Name == itemName then
			local countObj = item:FindFirstChild("Count")
			total += (countObj and tonumber(countObj.Value)) or 1
		end
	end
	return total
end

local function GetDynamicChestCosts(chestId, rawData)
	local playerLvl = GetPlayerLevel()
	local resolvedData = rawData

	-- Check level-scaled chest data from ChestShop
	if type(ChestShop.GetChestDataForLevel) == "function" then
		local ok, res = pcall(function()
			return ChestShop:GetChestDataForLevel(chestId, playerLvl)
		end)
		if (not ok or type(res) ~= "table") then
			ok, res = pcall(function()
				return ChestShop:GetChestDataForLevel(rawData, playerLvl)
			end)
		end
		if ok and type(res) == "table" then
			resolvedData = res
		end
	end

	local keyPrice = tonumber(resolvedData.Price) or tonumber(rawData.Price)

	if not keyPrice and type(ChestShop.GetChestPriceForLevel) == "function" then
		local ok, p = pcall(function()
			return ChestShop:GetChestPriceForLevel(chestId, playerLvl)
		end)
		if ok and type(p) == "number" then
			keyPrice = p
		end
	end

	local eliteKeyItem = resolvedData.EliteKeyItem or rawData.EliteKeyItem
	local eliteKeyPrice = tonumber(resolvedData.EliteKeyPrice) or tonumber(rawData.EliteKeyPrice) or (eliteKeyItem and 1 or 0)

	if eliteKeyItem and not keyPrice then
		if type(ChestShop.GetEliteChestKeysPrice) == "function" then
			local ok, ep = pcall(function()
				return ChestShop:GetEliteChestKeysPrice(resolvedData)
			end)
			if ok and type(ep) == "number" then
				keyPrice = ep
			end
		end
		keyPrice = keyPrice or 20000 -- Default Elite Skill Chest Key cost
	end

	return keyPrice or 0, eliteKeyItem, eliteKeyPrice
end

-- ============================================================================
-- 3. SCAN & SORT ALL 15 DUNGEON SKILL CHESTS (1ST TO 15TH LINE-WISE)
-- ============================================================================
local DUNGEON_PROGRESSION = {
	["ForestDungeon"]          = { Order = 1,  Name = "Forest Dungeon" },
	["MountainDungeon"]        = { Order = 2,  Name = "Mountain Dungeon" },
	["CoveDungeon"]            = { Order = 3,  Name = "Deadman's Cove" },
	["PirateDungeon"]          = { Order = 3,  Name = "Deadman's Cove" },
	["CastleDungeon"]          = { Order = 4,  Name = "Castle Dungeon" },
	["JungleDungeon"]          = { Order = 5,  Name = "Jungle Dungeon" },
	["AstralDungeon"]          = { Order = 6,  Name = "Astral Abyss" },
	["DesertDungeon"]          = { Order = 7,  Name = "Desert Dungeon" },
	["CaveDungeon"]            = { Order = 8,  Name = "Cave Dungeon" },
	["MushroomDungeon"]        = { Order = 9,  Name = "Mushroom Forest" },
	["GoldDungeon"]            = { Order = 10, Name = "Golden Realm" },
	["TwilightForestDungeon"]  = { Order = 11, Name = "Twilight Grove" },
	["CathedralDungeon"]       = { Order = 12, Name = "Cathedral Dungeon" },
	["OceanDungeon"]           = { Order = 13, Name = "Sunken (Ocean)" },
	["EnchantedForestDungeon"] = { Order = 14, Name = "Sylvan Glade" },
	["FrostDungeon"]           = { Order = 15, Name = "Frostheim Reach" }
}

local SkillChestList = {}
local DropdownOptionToChest = {}
local DropdownOptions = {}

local function BuildOrderedSkillChestList()
	table.clear(SkillChestList)
	table.clear(DropdownOptionToChest)
	table.clear(DropdownOptions)

	for itemId, data in pairs(ItemList) do
		if type(data) == "table"
			and data.Category == "Chest"
			and data.Type == "Skills"
			and not data.Disabled
			and not data.InDevelopment
			and not data.HideFromChestShop
			and not string.find(string.lower(itemId), "gauntlet")
		then
			local dungeonId = data.Dungeon
			local dInfo = dungeonId and DUNGEON_PROGRESSION[dungeonId]

			local dData = nil
			if dungeonId and type(DungeonsSys.GetDungeonData) == "function" then
				local ok, res = pcall(function()
					return DungeonsSys:GetDungeonData(dungeonId)
				end)
				if ok and type(res) == "table" then
					dData = res
				end
			end

			local reqLevel = (dData and tonumber(dData.RequiredLevel))
				or (data.LevelRange and tonumber(data.LevelRange.Min))
				or 1

			local minRange = (data.LevelRange and tonumber(data.LevelRange.Min)) or reqLevel
			local isElite = (data.EliteKeyItem ~= nil)

			-- Exact progression priority (1 to 15)
			local sortOrder = dInfo and dInfo.Order or nil
			if not sortOrder then
				if isElite then
					local lowerName = string.lower(itemId .. " " .. tostring(data.DisplayName or "") .. " " .. tostring(dungeonId or ""))
					if string.find(lowerName, "sunken") or string.find(lowerName, "ocean") or string.find(lowerName, "abyss") then
						sortOrder = 13
					elseif string.find(lowerName, "elderwood") or string.find(lowerName, "sylvan") or string.find(lowerName, "forest") then
						sortOrder = 14
					elseif string.find(lowerName, "frost") or string.find(lowerName, "rime") or string.find(lowerName, "frozen") then
						sortOrder = 15
					else
						sortOrder = 16
					end
				else
					sortOrder = 0 -- Sorted by minRange / Price below
				end
			end

			local dungeonDisplayName = (dInfo and dInfo.Name)
				or (dData and (dData.DisplayName or dData.Name))
				or (dungeonId and string.gsub(dungeonId, "Dungeon", ""))
				or ("Lvl " .. tostring(minRange) .. "+")

			local chestDisplayName = data.DisplayName or itemId
			local basePrice = tonumber(data.Price) or 0

			table.insert(SkillChestList, {
				Id = itemId,
				Data = data,
				ChestName = chestDisplayName,
				DungeonName = dungeonDisplayName,
				IsElite = isElite,
				EliteKeyItem = data.EliteKeyItem,
				ReqLevel = reqLevel,
				MinRange = minRange,
				BasePrice = basePrice,
				SortOrder = sortOrder
			})
		end
	end

	-- Sort strictly from 1st Dungeon to 15th Dungeon
	table.sort(SkillChestList, function(a, b)
		if a.IsElite ~= b.IsElite then
			return not a.IsElite -- Normal Dungeons (1-12) first, Elite Dungeons (13-15) last
		end
		if a.SortOrder ~= b.SortOrder and a.SortOrder > 0 and b.SortOrder > 0 then
			return a.SortOrder < b.SortOrder
		end
		if a.MinRange ~= b.MinRange then
			return a.MinRange < b.MinRange
		end
		if a.ReqLevel ~= b.ReqLevel then
			return a.ReqLevel < b.ReqLevel
		end
		if a.BasePrice ~= b.BasePrice then
			return a.BasePrice < b.BasePrice
		end
		return a.Id < b.Id
	end)

	for idx, entry in ipairs(SkillChestList) do
		local label
		if entry.IsElite then
			local eliteKeyData = ItemList[entry.EliteKeyItem]
			local eliteKeyName = (eliteKeyData and eliteKeyData.DisplayName) or entry.EliteKeyItem
			label = string.format("#%d | %s - %s [ELITE: %s]", idx, entry.DungeonName, entry.ChestName, eliteKeyName)
		else
			label = string.format("#%d | %s (Lvl %d+) - %s", idx, entry.DungeonName, entry.MinRange, entry.ChestName)
		end

		entry.Label = label
		DropdownOptionToChest[label] = entry
		table.insert(DropdownOptions, label)
	end
end

BuildOrderedSkillChestList()

-- ============================================================================
-- 4. BUY & OPEN EXECUTION ENGINE (BATCH SIZE x REPEAT COUNT)
-- ============================================================================
local SelectedChestEntry = SkillChestList[1]
local BatchSize = 5       -- 1 baari mein kitne kholne hain (1 to 5)
local RepeatTimes = 1     -- Kitni baar wo batch kholna hai
local IsBuying = false
local BuySession = 0

local function VerifyCanBuyBatch(entry, amountToOpen)
	if not entry then
		ShowTopNotification("Skill Chest Error", "Pehle Dropdown se koi Dungeon Skill Chest select karo!", true)
		return false
	end

	-- 1. Check Dungeon Level Requirement if applicable
	local playerLvl = GetPlayerLevel()
	if entry.Data.Dungeon then
		local ok, dData = pcall(function()
			return DungeonsSys:GetDungeonData(entry.Data.Dungeon)
		end)
		local reqLvl = (ok and dData and tonumber(dData.RequiredLevel)) or 0
		if reqLvl > 0 and playerLvl < reqLvl then
			ShowTopNotification(
				"Level Locked: " .. entry.ChestName,
				string.format("Tumhara Level %d hai, is chest ke liye Level %d chahiye!", playerLvl, reqLvl),
				true
			)
			return false
		end
	end

	-- 2. Check Normal Keys & Elite Key
	local keyPricePerChest, eliteKeyItem, eliteKeyPerChest = GetDynamicChestCosts(entry.Id, entry.Data)
	local neededKeys = keyPricePerChest * amountToOpen
	local currentKeys = GetPlayerKeys()

	local missingParts = {}

	if neededKeys > 0 and currentKeys < neededKeys then
		local shortKeys = neededKeys - currentKeys
		table.insert(missingParts, string.format(
			"%s Keys kam hain (Need: %s | Have: %s)",
			FormatNumber(shortKeys), FormatNumber(neededKeys), FormatNumber(currentKeys)
		))
	end

	if eliteKeyItem and eliteKeyPerChest > 0 then
		local neededElite = eliteKeyPerChest * amountToOpen
		local currentElite = GetInventoryItemCount(eliteKeyItem)
		if currentElite < neededElite then
			local shortElite = neededElite - currentElite
			local eliteData = ItemList[eliteKeyItem]
			local eliteDisplayName = (eliteData and eliteData.DisplayName) or eliteKeyItem
			table.insert(missingParts, string.format(
				"%dx %s kam hai (Need: %d | Have: %d)",
				shortElite, eliteDisplayName, neededElite, currentElite
			))
		end
	end

	if #missingParts > 0 then
		ShowTopNotification(
			"Missing Items for " .. entry.ChestName,
			table.concat(missingParts, "  |  "),
			true
		)
		return false
	end

	return true
end

local function RunSkillChestBuyer(token)
	local entry = SelectedChestEntry
	if not entry then
		IsBuying = false
		ShowTopNotification("Skill Chest Error", "Koi Dungeon Skill Chest select nahi hai!", true)
		return
	end

	local totalBatches = math.max(1, math.floor(RepeatTimes))
	local perBatch = math.clamp(math.floor(BatchSize), 1, 5)
	local totalOpened = 0

	for batchIndex = 1, totalBatches do
		if not IsBuying or BuySession ~= token then
			break
		end

		-- Pre-check currencies & keys before every batch
		if not VerifyCanBuyBatch(entry, perBatch) then
			IsBuying = false
			break
		end

		local keysBefore = GetPlayerKeys()
		local eliteBefore = entry.EliteKeyItem and GetInventoryItemCount(entry.EliteKeyItem) or 0

		local ok, result = pcall(function()
			-- ChestShop:OpenChest with 4th arg nil buys directly from shop & materializes skills
			if type(ChestShop.OpenChest) == "function" then
				return ChestShop:OpenChest(LocalPlayer, entry.Id, perBatch)
			else
				return OpenChestRemote:InvokeServer(entry.Id, perBatch)
			end
		end)

		local keysAfter = GetPlayerKeys()
		local eliteAfter = entry.EliteKeyItem and GetInventoryItemCount(entry.EliteKeyItem) or 0
		local currencySpent = (keysAfter < keysBefore) or (eliteAfter < eliteBefore)
		local gotItems = (type(result) == "table" and #result > 0)

		if not ok or (not gotItems and not currencySpent) then
			-- Re-verify if currency ran out or server rejected
			if VerifyCanBuyBatch(entry, perBatch) then
				ShowTopNotification(
					"Purchase Blocked: " .. entry.ChestName,
					"Server ne chest open nahi ki (Level requirement ya Inventory full check karo).",
					true
				)
			end
			IsBuying = false
			break
		end

		totalOpened += perBatch

		if batchIndex < totalBatches then
			task.wait(0.15)
		end
	end

	if totalOpened > 0 and BuySession == token then
		ShowTopNotification(
			"Skill Chests Opened!",
			string.format("Successfully opened %dx %s (%s)!", totalOpened, entry.ChestName, entry.DungeonName),
			false
		)
	end

	if BuySession == token then
		IsBuying = false
	end
end

-- ============================================================================
-- 5. RAYFIELD UI CONTROLS (DROPDOWN, SLIDERS, BUTTON / TOGGLE)
-- ============================================================================

	ChestTab:CreateDropdown({
		Name = "Select Dungeon Skill Chest (1 to 15)",
		Options = DropdownOptions,
		CurrentOption = DropdownOptions[1] and { DropdownOptions[1] } or {},
		MultipleOptions = false,
		Flag = "DungeonSkillChestDropdown",
		Callback = function(Option)
			local chosen = type(Option) == "table" and Option[1] or Option
			if chosen and DropdownOptionToChest[chosen] then
				SelectedChestEntry = DropdownOptionToChest[chosen]
			end
		end
	})

	ChestTab:CreateSlider({
		Name = "Chests Per Batch (1 Baari Me Kitna Kholna Hai)",
		Range = {1, 5},
		Increment = 1,
		Suffix = "Chests",
		CurrentValue = 5,
		Flag = "SkillChestBatchSize",
		Callback = function(Value)
			BatchSize = Value
		end
	})

	ChestTab:CreateSlider({
		Name = "Repeat Times (Kitni Baar Kholna Hai)",
		Range = {1, 100},
		Increment = 1,
		Suffix = "Times",
		CurrentValue = 1,
		Flag = "SkillChestRepeatTimes",
		Callback = function(Value)
			RepeatTimes = Value
		end
	})

	ChestTab:CreateButton({
		Name = "Buy & Open Selected Skill Chest",
		Callback = function()
			if IsBuying then
				-- Agar pehle se chal raha hai toh dobara click karne pe stop kar dega
				IsBuying = false
				BuySession += 1
				ShowTopNotification("Stopped", "Skill Chest opening रोक di gayi hai.", true)
				return
			end

			IsBuying = true
			BuySession += 1
			local token = BuySession
			task.spawn(function()
				RunSkillChestBuyer(token)
			end)
		end
	})
end

UtilityTab:CreateSection("Auto Skill Cast")

local VirtualInputManager =
game:GetService("VirtualInputManager")

local AutoSkillEnabled = false
local SkillRunId = 0

-- Configuration
local KEYS = {
Enum.KeyCode.E,
Enum.KeyCode.R,
Enum.KeyCode.F,
Enum.KeyCode.X,
Enum.KeyCode.C
}

local HoldTime = 0.05
local Delay = 0.1

-- Auto Skill Function
local function StartSkillSpam()
SkillRunId += 1
local CurrentRun = SkillRunId

AutoSkillEnabled = true  

task.spawn(function()  
    while AutoSkillEnabled and SkillRunId == CurrentRun do  

        for _, Key in ipairs(KEYS) do  

            if not AutoSkillEnabled  
            or SkillRunId ~= CurrentRun then  
                break  
            end  

            -- Key Press  
            pcall(function()  
                VirtualInputManager:SendKeyEvent(  
                    true,  
                    Key,  
                    false,  
                    game  
                )  
            end)  

            task.wait(HoldTime)  

            -- Key Release  
            pcall(function()  
                VirtualInputManager:SendKeyEvent(  
                    false,  
                    Key,  
                    false,  
                    game  
                )  
            end)  

            task.wait(Delay)  
        end  
    end  
end)

end

-- Toggle
UtilityTab:CreateToggle({
Name = "Auto Skill Spam",
CurrentValue = false,
Flag = "AutoSkillSpam",

Callback = function(Value)  

    if Value then  
        StartSkillSpam()  
        print("Auto Skills: ON")  
    else  
        AutoSkillEnabled = false  
        SkillRunId += 1  

        -- Release all keys when disabled  
        for _, Key in ipairs(KEYS) do  
            pcall(function()  
                VirtualInputManager:SendKeyEvent(  
                    false,  
                    Key,  
                    false,  
                    game  
                )  
            end)  
        end  

        print("Auto Skills: OFF")  
    end  
end

})


-- ================ Auto Dungeon Start ========================
-- ================ Auto Dungeon Start ========================
-- ================ Auto Dungeon Start ========================
-- ================ Auto Dungeon Start ========================

do
    --====================================================
    -- DUNGEON HEROES | AUTO ENTRY V7 (ULTIMATE EDITION)
    -- 1. Preserves In-Game Saved Modifiers (Profile.DungeonModifierConfigs)
    -- 2. Player Limit Slider (1 to 8 Players, Default = 1)
    -- 3. Filters Out Expired Events (Shows Only Currently Active Events)
    -- 4. Smart Auto-Start (Verifies workspace DungeonStarted attribute)
    -- 5. Pro Top UI Notifications (No Rayfield:Notify)
    --====================================================

    local RS = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")

    local Player = Players.LocalPlayer
    local Remotes = RS:WaitForChild("Remotes")

    local SetSettings = Remotes:WaitForChild("Parties/SetSettings")
    local SaveModifiers = Remotes:WaitForChild("SaveDungeonModifierConfig")
    local TriggerStartDungeon = Remotes:WaitForChild("TriggerStartDungeon")

    local Dungeons = require(RS.Systems.Dungeons)
    local Locations = require(RS.Systems.Locations)
    local ProfileSystem = require(RS.Systems.Profile)

    local EventsSystem = nil
    pcall(function()
        if RS.Systems:FindFirstChild("Events") then
            EventsSystem = require(RS.Systems.Events)
        end
    end)

    local Floors = Locations:GetFloorData()
    local Difficulties = Dungeons:GetAllDifficulties()

    -- ==========================================
    -- PRO TOP UI NOTIFICATION (NO RAYFIELD NOTIFY)
    -- ==========================================
    local function ShowTopNotification(TitleText, SubText, AccentColor, Duration)
        task.spawn(function()
            pcall(function()
                local ShowTime = Duration or 3.2
                local ThemeColor = AccentColor or Color3.fromRGB(0, 225, 140)

                local ParentGui = (gethui and gethui())
                    or CoreGui
                    or Player:WaitForChild("PlayerGui")

                local OldGui = ParentGui:FindFirstChild("DH_AutoEntryTopNotify")
                if OldGui then OldGui:Destroy() end

                local ScreenGui = Instance.new("ScreenGui")
                ScreenGui.Name = "DH_AutoEntryTopNotify"
                ScreenGui.IgnoreGuiInset = true
                ScreenGui.DisplayOrder = 999999
                ScreenGui.Parent = ParentGui

                local MainFrame = Instance.new("Frame")
                MainFrame.Size = UDim2.new(0, 400, 0, 66)
                MainFrame.Position = UDim2.new(0.5, -200, 0, -85)
                MainFrame.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
                MainFrame.BorderSizePixel = 0
                MainFrame.ClipsDescendants = true
                MainFrame.Parent = ScreenGui

                local MainCorner = Instance.new("UICorner")
                MainCorner.CornerRadius = UDim.new(0, 12)
                MainCorner.Parent = MainFrame

                local MainStroke = Instance.new("UIStroke")
                MainStroke.Color = ThemeColor
                MainStroke.Thickness = 1.6
                MainStroke.Transparency = 0.15
                MainStroke.Parent = MainFrame

                local SideBar = Instance.new("Frame")
                SideBar.Size = UDim2.new(0, 5, 1, -16)
                SideBar.Position = UDim2.new(0, 8, 0, 8)
                SideBar.BackgroundColor3 = ThemeColor
                SideBar.BorderSizePixel = 0
                SideBar.Parent = MainFrame

                local SideCorner = Instance.new("UICorner")
                SideCorner.CornerRadius = UDim.new(1, 0)
                SideCorner.Parent = SideBar

                local Title = Instance.new("TextLabel")
                Title.Size = UDim2.new(1, -34, 0, 22)
                Title.Position = UDim2.new(0, 22, 0, 8)
                Title.BackgroundTransparency = 1
                Title.Font = Enum.Font.GothamBold
                Title.TextSize = 14
                Title.TextColor3 = ThemeColor
                Title.TextXAlignment = Enum.TextXAlignment.Left
                Title.TextTruncate = Enum.TextTruncate.AtEnd
                Title.Text = tostring(TitleText)
                Title.Parent = MainFrame

                local Sub = Instance.new("TextLabel")
                Sub.Size = UDim2.new(1, -34, 0, 20)
                Sub.Position = UDim2.new(0, 22, 0, 31)
                Sub.BackgroundTransparency = 1
                Sub.Font = Enum.Font.GothamMedium
                Sub.TextSize = 12
                Sub.TextColor3 = Color3.fromRGB(220, 225, 235)
                Sub.TextXAlignment = Enum.TextXAlignment.Left
                Sub.TextTruncate = Enum.TextTruncate.AtEnd
                Sub.Text = tostring(SubText)
                Sub.Parent = MainFrame

                local BarBg = Instance.new("Frame")
                BarBg.Size = UDim2.new(1, 0, 0, 3)
                BarBg.Position = UDim2.new(0, 0, 1, -3)
                BarBg.BackgroundColor3 = Color3.fromRGB(35, 40, 52)
                BarBg.BorderSizePixel = 0
                BarBg.Parent = MainFrame

                local BarFill = Instance.new("Frame")
                BarFill.Size = UDim2.new(1, 0, 1, 0)
                BarFill.BackgroundColor3 = ThemeColor
                BarFill.BorderSizePixel = 0
                BarFill.Parent = BarBg

                TweenService:Create(
                    MainFrame,
                    TweenInfo.new(0.30, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                    {Position = UDim2.new(0.5, -200, 0, 16)}
                ):Play()

                TweenService:Create(
                    BarFill,
                    TweenInfo.new(ShowTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                    {Size = UDim2.new(0, 0, 1, 0)}
                ):Play()

                task.wait(ShowTime)

                if MainFrame and MainFrame.Parent then
                    local OutTween = TweenService:Create(
                        MainFrame,
                        TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                        {Position = UDim2.new(0.5, -200, 0, -85)}
                    )
                    OutTween:Play()
                    OutTween.Completed:Wait()
                    if ScreenGui then ScreenGui:Destroy() end
                end
            end)
        end)
    end

    -- ==========================================
    -- STATE & SETTINGS
    -- ==========================================
    local Category = "All"
    local SelectedDungeon = nil
    local SelectedDifficulty = nil

    local MaxPartyPlayers = 1       -- Slider controlled (Default = 1)
    local IsPrivateParty = true     -- Private / Solo Queue
    local AutoEnterFromLobby = false
    local AutoStartDungeon = true
    local Entering = false

    local DungeonOptions = {}
    local DifficultyOptions = {}
    local DungeonNameToKey = {}

    local DungeonDropdown
    local DifficultyDropdown

    local function GetValue(value)
        return type(value) == "table" and value[1] or value
    end

    -- ==========================================
    -- READ PLAYER'S IN-GAME SAVED MODIFIERS
    -- (From Profile.DungeonModifierConfigs)
    -- ==========================================
    local function GetSavedInGameModifiers(dungeonKey)
        if not dungeonKey then return nil end

        local Profile = nil
        pcall(function()
            Profile = ProfileSystem:GetProfile(Player)
        end)
        if not Profile then return nil end

        local ModConfigs = Profile:FindFirstChild("DungeonModifierConfigs")
        local DungeonConfig = ModConfigs and ModConfigs:FindFirstChild(dungeonKey)
        if not DungeonConfig then
            return nil -- No custom config folder -> server keeps default in-game state
        end

        local IsEnabled = DungeonConfig:GetAttribute("ModifiersEnabled") == true
        local IsRoulette = DungeonConfig:GetAttribute("RouletteEnabled") == true
        local EnabledMap = {}

        local EnabledFolder = DungeonConfig:FindFirstChild("EnabledModifiers")
        if EnabledFolder then
            for _, ModVal in ipairs(EnabledFolder:GetChildren()) do
                if ModVal:IsA("BoolValue") and ModVal.Value == true then
                    EnabledMap[ModVal.Name] = true
                end
            end
        end

        return {
            enabled = IsEnabled,
            enabledModifiers = EnabledMap,
            roulette = IsRoulette
        }
    end

    -- ==========================================
    -- CHECK IF DUNGEON / EVENT IS CURRENTLY ACTIVE
    -- ==========================================
    local function HasAnyAvailableDifficulty(dungeonKey, data)
        -- Gauntlet or special modes without standard DifficultyLevels table
        if data.IsGauntlet and type(data.DifficultyLevels) ~= "table" then
            return true
        end

        local levels = data and data.DifficultyLevels
        if type(levels) ~= "table" then
            return false
        end

        for index in pairs(levels) do
            if type(index) == "number" and Difficulties[index] then
                local ok, available = pcall(function()
                    return Dungeons:IsDungeonDifficultyAvailable(dungeonKey, index)
                end)
                if ok and available == true then
                    return true
                end
            end
        end

        return false
    end

    local function IsEventCurrentlyActive(dungeonKey, data)
        -- 1. Reject disabled / hidden / unreleased floors
        if data.Disabled == true
            or data.IsDisabled == true
            or data.Hidden == true
            or data.InDevelopment == true
            or data.Unreleased == true
            or data.IsActive == false then
            return false
        end

        -- 2. Check Locations:IsFloorAvailable if supported
        if type(Locations.IsFloorAvailable) == "function" then
            local ok1, avail1 = pcall(function()
                return Locations:IsFloorAvailable(dungeonKey)
            end)
            if ok1 and type(avail1) == "boolean" and avail1 == false then
                return false
            end

            local ok2, avail2 = pcall(function()
                return Locations:IsFloorAvailable(Player, dungeonKey)
            end)
            if ok2 and type(avail2) == "boolean" and avail2 == false then
                return false
            end
        end

        -- 3. Check EventsSystem if floor specifies an Event ID / Name
        local EventTag = data.Event or data.EventId or data.EventName or data.ActiveEvent
        if EventTag and EventsSystem then
            local Checked = false
            local IsLive = false

            for _, FnName in ipairs({"IsEventActive", "IsActive", "GetEventData"}) do
                if type(EventsSystem[FnName]) == "function" then
                    local okE, resE = pcall(function()
                        return EventsSystem[FnName](EventsSystem, EventTag)
                    end)
                    if okE and resE ~= nil then
                        Checked = true
                        IsLive = (resE ~= false and resE ~= nil)
                        break
                    end
                end
            end

            if Checked and not IsLive then
                return false
            end
        end

        -- 4. If it's an Event Dungeon, also verify against Profile.EventData if EventTag is present
        if data.IsEventDungeon == true and type(EventTag) == "string" and #EventTag > 0 then
            local Profile = nil
            pcall(function() Profile = ProfileSystem:GetProfile(Player) end)
            local EventDataFolder = Profile and Profile:FindFirstChild("EventData")
            if EventDataFolder and #EventDataFolder:GetChildren() > 0 then
                if not EventDataFolder:FindFirstChild(EventTag) then
                    return false
                end
            end
        end

        -- 5. Must have at least 1 currently playable difficulty on the server!
        if not HasAnyAvailableDifficulty(dungeonKey, data) then
            return false
        end

        return true
    end

    local function MatchesCategory(dungeonKey, data)
        -- Always filter out expired/unavailable events & locked dungeons
        if data.IsEventDungeon == true or Category == "Events" then
            if not IsEventCurrentlyActive(dungeonKey, data) then
                return false
            end
        else
            if data.Disabled == true or data.Hidden == true or data.InDevelopment == true then
                return false
            end
        end

        if Category == "All" then
            return true
        elseif Category == "Raids" then
            return data.IsRaid == true
        elseif Category == "Events" then
            return data.IsEventDungeon == true
        elseif Category == "Special" then
            return data.SpecialDungeon == true or data.IsGauntlet == true
        elseif Category == "Normal" then
            return data.IsDungeon == true
                and data.IsRaid ~= true
                and data.IsEventDungeon ~= true
                and data.SpecialDungeon ~= true
                and data.IsGauntlet ~= true
        end

        return false
    end

    -- ==========================================
    -- REFRESH DUNGEONS & DIFFICULTIES
    -- ==========================================
    local function RefreshDifficulties()
        table.clear(DifficultyOptions)
        SelectedDifficulty = nil

        local data = SelectedDungeon and Floors[SelectedDungeon]
        local levels = data and data.DifficultyLevels

        if type(levels) == "table" then
            local indexes = {}
            for index in pairs(levels) do
                if type(index) == "number" then
                    table.insert(indexes, index)
                end
            end
            table.sort(indexes)

            for _, index in ipairs(indexes) do
                local name = Difficulties[index]
                local ok, available = pcall(function()
                    return Dungeons:IsDungeonDifficultyAvailable(SelectedDungeon, index)
                end)

                if name and ok and available then
                    table.insert(DifficultyOptions, name)
                end
            end
        end

        -- Auto-select highest available difficulty by default for convenience
        if #DifficultyOptions > 0 then
            SelectedDifficulty = DifficultyOptions[#DifficultyOptions]
            DifficultyDropdown:Refresh(DifficultyOptions, SelectedDifficulty)
        else
            DifficultyDropdown:Refresh({})
        end
    end

    local function RefreshDungeons()
        table.clear(DungeonOptions)
        table.clear(DungeonNameToKey)

        local entries = {}
        local titleCounts = {}

        for name, data in pairs(Floors) do
            if type(data) == "table"
                and (data.IsDungeon or data.IsRaid or data.IsEventDungeon or data.SpecialDungeon or data.IsGauntlet)
                and MatchesCategory(name, data) then

                local displayName = data.Title or name
                titleCounts[displayName] = (titleCounts[displayName] or 0) + 1

                table.insert(entries, {
                    Name = name,
                    Title = displayName,
                    Data = data
                })
            end
        end

        table.sort(entries, function(a, b)
            local da = a.Data
            local db = b.Data

            if da.IsRaid and db.IsRaid then
                local orderA = da.DungeonSelectZIndex or da.LayoutOrder or da.RequiredLevel or 999999
                local orderB = db.DungeonSelectZIndex or db.LayoutOrder or db.RequiredLevel or 999999
                if orderA ~= orderB then
                    return orderA < orderB
                end
            else
                local levelA = da.RequiredLevel or 999999
                local levelB = db.RequiredLevel or 999999
                if levelA ~= levelB then
                    return levelA < levelB
                end
            end

            return a.Title < b.Title
        end)

        for _, entry in ipairs(entries) do
            local displayName = entry.Title
            if titleCounts[displayName] > 1 then
                displayName = displayName .. " (" .. entry.Name .. ")"
            end

            table.insert(DungeonOptions, displayName)
            DungeonNameToKey[displayName] = entry.Name
        end

        SelectedDungeon = nil
        SelectedDifficulty = nil

        DungeonDropdown:Refresh(DungeonOptions)
        DifficultyDropdown:Refresh({})
    end

    -- ==========================================
    -- QUEUE & ENTER EXECUTION (PRESERVES MODIFIERS)
    -- ==========================================
    local function EnterSelectedDungeon()
        if Entering then return end

        if not SelectedDungeon or not SelectedDifficulty then
            ShowTopNotification(
                "Selection Missing!",
                "Pehle Dungeon aur Difficulty select karo.",
                Color3.fromRGB(255, 175, 40),
                3.0
            )
            return
        end

        local difficultyIndex = table.find(Difficulties, SelectedDifficulty)
        if not difficultyIndex then
            ShowTopNotification(
                "Invalid Difficulty!",
                "Difficulty index match nahi hua.",
                Color3.fromRGB(255, 90, 90),
                3.0
            )
            return
        end

        Entering = true

        local SavedModifiers = GetSavedInGameModifiers(SelectedDungeon)

        local success, err = pcall(function()
            -- 1. Submit Party Settings with Slider Player Count (MaxPartyPlayers)
            SetSettings:FireServer(
                SelectedDungeon,
                difficultyIndex,
                MaxPartyPlayers,
                IsPrivateParty,
                false,
                {}
            )

            -- 2. Only send SaveModifiers if we read the player's actual in-game config for THIS dungeon!
            -- Never overwrite with foreign raid modifiers!
            if SavedModifiers then
                SaveModifiers:FireServer(
                    SelectedDungeon,
                    SavedModifiers
                )
            end
        end)

        if not success then
            Entering = false
            warn("Entry Error:", err)
            ShowTopNotification("Entry Error!", tostring(err), Color3.fromRGB(255, 80, 80), 3.5)
            return
        end

        local ModStatus = (SavedModifiers and SavedModifiers.enabled) and "In-Game Modifiers: ON" or "In-Game Default"
        ShowTopNotification(
            string.format("Entering: %s (%s)", tostring(SelectedDungeon), tostring(SelectedDifficulty)),
            string.format("Players: %d | %s", MaxPartyPlayers, ModStatus),
            Color3.fromRGB(0, 230, 145),
            3.5
        )

        task.delay(12, function()
            Entering = false
        end)
    end

    -- ==========================================
    -- RAYFIELD UI CONTROLS
    -- ==========================================
    AutoGrindTab:CreateDropdown({
        Name = "Category",
        Options = {"All", "Normal", "Raids", "Events", "Special"},
        CurrentOption = {"All"},
        Callback = function(value)
            Category = GetValue(value)
            RefreshDungeons()
        end
    })

    DungeonDropdown = AutoGrindTab:CreateDropdown({
        Name = "Select Dungeon / Raid",
        Options = {},
        CurrentOption = {},
        Callback = function(value)
            local selected = GetValue(value)
            if type(selected) ~= "string" then return end

            SelectedDungeon = DungeonNameToKey[selected]
            if not SelectedDungeon then
                warn("Dungeon key not found:", selected)
                return
            end

            task.defer(function()
                RefreshDifficulties()
            end)
        end
    })

    DifficultyDropdown = AutoGrindTab:CreateDropdown({
        Name = "Select Difficulty",
        Options = {},
        CurrentOption = {},
        Callback = function(value)
            SelectedDifficulty = GetValue(value)
        end
    })

    AutoGrindTab:CreateSlider({
        Name = "Party Player Limit (Max Players)",
        Range = {1, 8},
        Increment = 1,
        Suffix = " Player(s)",
        CurrentValue = 1,
        Flag = "AutoEntryMaxPlayers",
        Callback = function(Value)
            MaxPartyPlayers = tonumber(Value) or 1
        end
    })

    AutoGrindTab:CreateToggle({
        Name = "Private / Friends Only Queue",
        CurrentValue = true,
        Flag = "AutoEntryPrivateToggle",
        Callback = function(Value)
            IsPrivateParty = Value
        end
    })

    AutoGrindTab:CreateButton({
        Name = "ENTER SELECTED DUNGEON",
        Callback = function()
            EnterSelectedDungeon()
        end
    })

    AutoGrindTab:CreateToggle({
        Name = "Auto Enter Dungeon When In Lobby",
        CurrentValue = false,
        Flag = "AutoEnterFromLobbyToggle",
        Callback = function(Value)
            AutoEnterFromLobby = Value
        end
    })

    AutoGrindTab:CreateToggle({
        Name = "Auto Start Dungeon",
        CurrentValue = true,
        Flag = "AutoStartDungeonToggle",
        Callback = function(value)
            AutoStartDungeon = value
        end
    })

    -- ==========================================
    -- SMART AUTO START & AUTO LOBBY QUEUE LOOP
    -- ==========================================
    local LastStartFireTime = 0
    local LastLobbyEnterTime = 0

    task.spawn(function()
        while task.wait(0.25) do
            local ok, locationName, locationData = pcall(function()
                return Locations:GetCurrentLocation()
            end)

            if not ok or type(locationData) ~= "table" then
                continue
            end

            local inDungeon = (
                locationData.IsDungeon == true
                or locationData.IsRaid == true
                or locationData.IsEventDungeon == true
                or locationData.IsGauntlet == true
                or locationData.SpecialDungeon == true
            )

            -- 1. Inside Dungeon: Fire TriggerStartDungeon until workspace attribute DungeonStarted is true
            if inDungeon and AutoStartDungeon then
                local AlreadyStarted = workspace:GetAttribute("DungeonStarted") == true
                local AlreadyCleared = workspace:GetAttribute("DungeonCleared") == true
                local AlreadyFailed = workspace:GetAttribute("DungeonFailed") == true

                if not AlreadyStarted and not AlreadyCleared and not AlreadyFailed then
                    if os.clock() - LastStartFireTime >= 1.2 then
                        LastStartFireTime = os.clock()
                        pcall(function()
                            TriggerStartDungeon:FireServer()
                        end)
                    end
                end

            -- 2. Inside Lobby: Auto-Enter Selected Dungeon if AutoEnterFromLobby is enabled
            elseif not inDungeon and AutoEnterFromLobby and not Entering then
                if SelectedDungeon and SelectedDifficulty and (os.clock() - LastLobbyEnterTime >= 8.0) then
                    LastLobbyEnterTime = os.clock()
                    task.spawn(EnterSelectedDungeon)
                end
            end
        end
    end)

    RefreshDungeons()
end

-- ==========================================
-- NATIVE AUTO CLAIM ALL + INSTANT CUTSCENE SKIP
-- Directly fires ChestOpen's real ActionButtons & InputBegan (requestSkipAll)
-- ==========================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LP = Players.LocalPlayer

local VIM = nil
pcall(function() VIM = game:GetService("VirtualInputManager") end)

local AutoClaimEnabled = false
local AutoClaimRunning = false

-- Fires the exact native Roblox Lua connection without moving/clicking cursor
local function FireNativeSignal(btn)
    if not (btn and btn:IsA("GuiButton")) then return false end

    local function triggerSignal(sig)
        if type(firesignal) == "function" then
            local ok = pcall(firesignal, sig)
            if ok then return true end
        end
        if type(getconnections) == "function" then
            local ok, conns = pcall(getconnections, sig)
            if ok and type(conns) == "table" and #conns > 0 then
                for _, conn in ipairs(conns) do
                    if conn.Enabled ~= false then
                        pcall(function()
                            if type(conn.Fire) == "function" then
                                conn:Fire()
                            elseif type(conn.Function) == "function" then
                                conn.Function()
                            end
                        end)
                    end
                end
                return true
            end
        end
        return false
    end

    if type(getconnections) == "function" then
        local ok1, c1 = pcall(getconnections, btn.MouseButton1Click)
        if ok1 and type(c1) == "table" and #c1 > 0 then
            return triggerSignal(btn.MouseButton1Click)
        end
        local ok2, c2 = pcall(getconnections, btn.Activated)
        if ok2 and type(c2) == "table" and #c2 > 0 then
            return triggerSignal(btn.Activated)
        end
    end

    return triggerSignal(btn.MouseButton1Click)
end

-- Fires ONLY ChestOpen's native UserInputService.InputBegan skip handler (requestSkipAll)
local function FireChestOpenSkipInput()
    if type(getconnections) ~= "function" then return false end
    local ok, conns = pcall(getconnections, UserInputService.InputBegan)
    if not (ok and type(conns) == "table") then return false end

    local fakeInput = {
        UserInputType = Enum.UserInputType.MouseButton1,
        UserInputState = Enum.UserInputState.Begin,
        KeyCode = Enum.KeyCode.Unknown,
    }

    local fired = false
    for _, conn in ipairs(conns) do
        if conn.Enabled ~= false and type(conn.Function) == "function" then
            local isChestOpen = false

            -- Check 1: debug.info source path
            pcall(function()
                if debug and type(debug.info) == "function" then
                    local src = debug.info(conn.Function, "s")
                    if type(src) == "string" and string.find(src, "ChestOpen", 1, true) then
                        isChestOpen = true
                    end
                end
            end)

            -- Check 2: fallback getfenv().script
            if not isChestOpen and type(getfenv) == "function" then
                pcall(function()
                    local env = getfenv(conn.Function)
                    local scr = env and env.script
                    if scr and scr.Name == "ChestOpen" then
                        isChestOpen = true
                    end
                end)
            end

            if isChestOpen then
                local callOk = pcall(conn.Function, fakeInput, false)
                if callOk then
                    fired = true
                end
            end
        end
    end

    return fired
end

-- Backup tap ONLY on ClickToSkip label if executor hides script name in getconnections
local function TapGuiObjectSafe(obj)
    if not (VIM and obj and obj:IsA("GuiObject") and obj.Parent) then return end
    pcall(function()
        local pos = obj.AbsolutePosition
        local sz = obj.AbsoluteSize
        local x = pos.X + (sz.X * 0.5)
        local y = pos.Y + (sz.Y * 0.5)
        local sg = obj:FindFirstAncestorOfClass("ScreenGui")
        if sg and not sg.IgnoreGuiInset then
            local inset = GuiService:GetGuiInset()
            y = y + inset.Y
        end
        VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
        task.wait(0.04)
        VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
    end)
end

local function GetButtonText(btn)
    local top = btn:FindFirstChild("TopFrame")
    if top then
        if top:IsA("TextLabel") then return string.lower(top.Text) end
        local lbl = top:FindFirstChildWhichIsA("TextLabel", true)
        if lbl then return string.lower(lbl.Text) end
    end
    if btn:IsA("TextButton") and #btn.Text > 0 then
        return string.lower(btn.Text)
    end
    local anyLbl = btn:FindFirstChildWhichIsA("TextLabel", true)
    return anyLbl and string.lower(anyLbl.Text) or ""
end

local function IsActuallyVisible(obj)
    if not obj then return false end
    local cur = obj
    while cur and not cur:IsA("ScreenGui") do
        if cur:IsA("GuiObject") and not cur.Visible then
            return false
        end
        cur = cur.Parent
    end
    return (cur and cur:IsA("ScreenGui") and cur.Enabled == true) or false
end

local function FindVisibleSkipButton(chestGui)
    for _, d in ipairs(chestGui:GetDescendants()) do
        if d:IsA("GuiButton") and IsActuallyVisible(d) then
            local nLow = string.lower(d.Name)
            local tLow = GetButtonText(d)
            if (string.find(nLow, "skip", 1, true) or string.find(tLow, "skip", 1, true))
                and not string.find(nLow, "reroll", 1, true)
                and not string.find(nLow, "roll", 1, true) then
                return d
            end
        end
    end
    return nil
end

local function StartNativeAutoClaim()
    if AutoClaimRunning then return end
    AutoClaimRunning = true

    task.spawn(function()
        local skipVisibleSince = 0

        while AutoClaimEnabled do
            local pg = LP:FindFirstChild("PlayerGui")
            local chestGui = pg and pg:FindFirstChild("ChestOpen")

            if chestGui and chestGui.Enabled then
                local overlay = chestGui:FindFirstChild("Overlay")
                local actionBtns = overlay and overlay:FindFirstChild("ActionButtons")
                local mainBtn = actionBtns and actionBtns:FindFirstChild("Button")

                -- 1. Next / Claim / Claim All button visible -> fire native callback
                if mainBtn and IsActuallyVisible(mainBtn) then
                    skipVisibleSince = 0
                    local txt = GetButtonText(mainBtn)
                    if txt == "" or string.find(txt, "next", 1, true) or string.find(txt, "claim", 1, true) then
                        FireNativeSignal(mainBtn)
                        task.wait(0.14)
                    else
                        task.wait(0.12)
                    end
                else
                    -- 2. Cutscene / Opening Animation active -> trigger ChestOpen's real Skip All
                    local rerollVisible = overlay and (
                        IsActuallyVisible(overlay:FindFirstChild("RerollButtons"))
                        or IsActuallyVisible(overlay:FindFirstChild("PetButtons"))
                        or IsActuallyVisible(overlay:FindFirstChild("UpsellFrame"))
                    )

                    if not rerollVisible then
                        local skipBtn = FindVisibleSkipButton(chestGui)
                        if skipBtn then
                            skipVisibleSince = 0
                            FireNativeSignal(skipBtn)
                            task.wait(0.14)
                        else
                            local clickToSkip = overlay and overlay:FindFirstChild("ClickToSkip")
                            local skipTextShown = IsActuallyVisible(clickToSkip)

                            if skipTextShown then
                                local now = os.clock()
                                if skipVisibleSince == 0 then
                                    skipVisibleSince = now
                                end

                                -- Primary: fire ChestOpen's native InputBegan (requestSkipAll)
                                local firedNative = FireChestOpenSkipInput()

                                -- Backup: agar 0.55s baad bhi ClickToSkip na hate toh usi par safe tap
                                if (not firedNative) or (now - skipVisibleSince) >= 0.55 then
                                    TapGuiObjectSafe(clickToSkip)
                                end

                                -- ChestOpen L214 me 0.2s ka debounce hai, isliye 0.22s perfect hai
                                task.wait(0.22)
                            else
                                skipVisibleSince = 0
                                task.wait(0.10)
                            end
                        end
                    else
                        skipVisibleSince = 0
                        task.wait(0.15)
                    end
                end
            else
                skipVisibleSince = 0
                task.wait(0.35)
            end
        end

        AutoClaimRunning = false
    end)
end

-- Apne Tab me ye Toggle laga do:
AutoGrindTab:CreateToggle({
    Name = "Auto Claim All (Native)",
    CurrentValue = false,
    Flag = "AutoClaimAllNative",
    Callback = function(Value)
        AutoClaimEnabled = (Value == true)
        if AutoClaimEnabled then
            StartNativeAutoClaim()
        end
    end,
})


-- ==========================================
-- DUNGEON HEROES | AUTO PLAY AGAIN
-- ==========================================
do
    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local TeleportService = game:GetService("TeleportService")
    local GuiService = game:GetService("GuiService")

    local Player = Players.LocalPlayer
    local Remote = RS:WaitForChild("Remotes"):WaitForChild("SetExitChoice")

    local Enabled = false
    local Busy = false

    local function IsDungeonCleared()
        if workspace:GetAttribute("DungeonCleared") == true then
            local gui = Player.PlayerGui:FindFirstChild("DungeonCleared")
            if gui and gui.Enabled then
                return true
            end
        end

        local gui = Player.PlayerGui:FindFirstChild("DungeonCleared")
        if not gui or not gui.Enabled then
            return false
        end

        local frame = gui:FindFirstChild("Frame")
        local cleared = frame and frame:FindFirstChild("Cleared")

        return frame and frame.Visible and cleared and cleared.Visible
    end

    TeleportService.TeleportInitFailed:Connect(function(player, teleportResult, errorMessage)
        if player == Player and Enabled then
            warn("Teleport Failed (" .. tostring(teleportResult) .. "): " .. tostring(errorMessage) .. " - Retrying GoAgain...")
            pcall(function()
                GuiService:ClearError()
            end)

            task.wait(4)
            pcall(function()
                Remote:FireServer("GoAgain")
            end)

            Busy = false
        end
    end)

    AutoGrindTab:CreateToggle({
        Name = "Auto Play Again",
        CurrentValue = false,
        Flag = "AutoPlayAgainToggle",
        Callback = function(value)
            Enabled = value

            if value then
                task.spawn(function()
                    while Enabled do
                        if not Busy and IsDungeonCleared() then
                            Busy = true

                            pcall(function()
                                GuiService:ClearError()
                            end)

                            local success, err = pcall(function()
                                Remote:FireServer("GoAgain")
                            end)

                            if not success then
                                warn("Play Again Error:", err)
                            end

                            task.wait(6)
                            Busy = false
                        end

                        task.wait(0.2)
                    end
                end)
            end
        end
    })
end

do -- << 'do' BLOCK (Safety Wrapper) >>

local Players = game:GetService("Players")  
local LocalPlayer = Players.LocalPlayer  
local Debris = game:GetService("Debris")  

-- ===== CONFIGURATION =====  
local INVIS_POS = Vector3.new(-25.95, 84, 3537.55)   
local SOUND_ID = "rbxassetid://942127495"  

-- ===== STATE =====  
local invisEnabled = false  -- 🔥 invis state remember karega  

-- ===== HELPER FUNCTIONS =====  

-- 1. Sound Function  
local function PlayToggleSound()  
    local sound = Instance.new("Sound")  
    sound.Name = "InvisSound"  
    sound.SoundId = SOUND_ID  
    sound.Volume = 1  
    sound.Parent = game:GetService("SoundService")  
    sound:Play()  
    Debris:AddItem(sound, 2)  
end  

-- 2. Transparency Handler  
local function SetVisualTransparency(val)  
    if LocalPlayer.Character then  
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do  
            if part:IsA("BasePart") or part:IsA("Decal") then  
                if part.Name ~= "HumanoidRootPart" then  
                    part.Transparency = val  
                end  
            end  
        end  
    end  
end  

-- ===== MAIN LOGIC =====  

local function ApplyInvisToCharacter(char)  
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end  

    local hrp = char.HumanoidRootPart  
    local savedPos = hrp.CFrame  

    hrp.CFrame = CFrame.new(INVIS_POS)  
    task.wait(0.15)  

    local seat = Instance.new("Seat")  
    seat.Name = "InvisSeat"  
    seat.Anchored = false  
    seat.CanCollide = false  
    seat.Transparency = 1  
    seat.Position = INVIS_POS  
    seat.Parent = workspace  

    local weld = Instance.new("Weld")  
    weld.Part0 = seat  
    weld.Part1 = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")  
    weld.Parent = seat  

    task.wait(0.1)  
    seat.CFrame = savedPos  

    SetVisualTransparency(0.5)  
end  

local function RemoveInvis()  
    local seat = workspace:FindFirstChild("InvisSeat")  
    if seat then seat:Destroy() end  
    SetVisualTransparency(0)  
end  

local function ToggleInvisibility(State)  
    invisEnabled = State  

    local char = LocalPlayer.Character  
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end  

    PlayToggleSound()  

    if State then  
        ApplyInvisToCharacter(char)  
    else  
        RemoveInvis()  
    end  
end  

-- ===== UI =====  

MiscellaneousTab:CreateToggle({  
    Name = "👻 Invisible Mode",  
    CurrentValue = false,  
    Callback = function(Value)  
        ToggleInvisibility(Value)  
    end,  
})  

-- ===== AUTO RE-APPLY ON RESPAWN / LOBBY TP =====  

LocalPlayer.CharacterAdded:Connect(function(char)  
    task.wait(0.5) -- thoda wait taaki HRP load ho jaaye  
    if invisEnabled then  
        ApplyInvisToCharacter(char) -- 🔥 new round pe auto invis  
    else  
        RemoveInvis()  
    end  
end)  

Players.PlayerRemoving:Connect(function(plr)  
    if plr == LocalPlayer then  
        RemoveInvis()  
    end  
end)

end -- << END OF BLOCK >>

-- Dungeon Heroes | Disable VFX
-- Rayfield UI + Loader

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SetSetting = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("SetSetting")

MiscellaneousTab:CreateToggle({
Name = "Disable VFX",
CurrentValue = true,
Flag = "DisableVFX",

Callback = function(Value)  
    SetSetting:FireServer("DisableVFX", true)  
end

})

-- Automatically enforce TRUE
SetSetting:FireServer("DisableVFX", true)

-- Auto Duel | Fast Individual Requests

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

local DuelRemote = RS:WaitForChild("Remotes")
:WaitForChild("Duels/RequestDuel")

local AutoDuel = false
local Delay = 0.1

MiscellaneousTab:CreateToggle({
Name = "Auto Duel All Players",
CurrentValue = false,
Callback = function(Value)
AutoDuel = Value

if Value then  
        task.spawn(function()  
            while AutoDuel do  
                for _, player in ipairs(Players:GetPlayers()) do  
                    if not AutoDuel then  
                        break  
                    end  

                    if player ~= LocalPlayer then  
                        pcall(function()  
                            DuelRemote:FireServer(player.UserId)  
                        end)  

                        task.wait(Delay)  
                    end  
                end  

                task.wait(Delay)  
            end  
        end)  
    end  
end

})

-- Selected Player Auto Duel | Rayfield

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

local DuelRemote = RS:WaitForChild("Remotes")
:WaitForChild("Duels/RequestDuel")

local SearchText = ""
local SelectedDuel = false
local Delay = 0.1

-- Find matching player
local function FindPlayer(query)
query = string.lower(query)

if #query < 2 then  
    return nil  
end  

local matches = {}  

for _, player in ipairs(Players:GetPlayers()) do  
    if player ~= LocalPlayer then  

        local username = string.lower(player.Name)  
        local display = string.lower(player.DisplayName)  

        if string.find(username, query, 1, true)  
        or string.find(display, query, 1, true) then  
            table.insert(matches, player)  
        end  
    end  
end  

-- Avoid accidentally selecting the wrong player  
if #matches == 1 then  
    return matches[1]  
end  

return nil

end

-- Search box
MiscellaneousTab:CreateInput({
Name = "Player Username / DisplayName",
PlaceholderText = "Enter 2-3 letters...",
RemoveTextAfterFocusLost = false,
Callback = function(Value)
SearchText = Value

local target = FindPlayer(SearchText)  

    if target then  
        Rayfield:Notify({  
            Title = "Player Found",  
            Content = target.DisplayName ..  
                " (@" .. target.Name .. ")",  
            Duration = 3  
        })  
    end  
end

})

-- Selected Duel Toggle
MiscellaneousTab:CreateToggle({
Name = "Selected Player Duel",
CurrentValue = false,
Callback = function(Value)
SelectedDuel = Value

if Value then  
        task.spawn(function()  
            while SelectedDuel do  

                local target = FindPlayer(SearchText)  

                if target and target.Parent == Players then  
                    pcall(function()  
                        DuelRemote:FireServer(target.UserId)  
                    end)  
                end  

                task.wait(Delay)  
            end  
        end)  
    end  
end

})

--====================================================================
-- DUNGEON HEROES | OVERNIGHT AFK V3 (TP FAIL + RECONNECT + 1/1 SOLO)
-- * TP Fail in Dungeon -> Game's Own Server Remotes Return to Lobby
-- * Disconnect Popup -> Auto-Taps "Reconnect / Retry" Button
-- * Kick (Leave-Only) -> Untouched (ZERO Screen Freeze Bug!)
-- * Lobby -> Instant 1/1 Solo Launch + Stranger Failsafe
--====================================================================

do
    local Players = game:GetService("Players")
    local RS = game:GetService("ReplicatedStorage")
    local TeleportService = game:GetService("TeleportService")
    local GuiService = game:GetService("GuiService")
    local HttpService = game:GetService("HttpService")
    local CoreGui = game:GetService("CoreGui")
    local VirtualUser = game:GetService("VirtualUser")
    local VIM = nil
    pcall(function() VIM = game:GetService("VirtualInputManager") end)

    local LP = Players.LocalPlayer
    while not LP do
        Players.PlayerAdded:Wait()
        LP = Players.LocalPlayer
    end

    local LOBBY_PLACE_ID = 94845773826960
    local SAVE_FILE = "DH_OvernightAFK.json"
    -- Delta ke Autoexecute folder me Main Hub link hai toh isko "" hi chhodo
    local BACKUP_HUB_LOADSTRING = ""

    -- ==========================================
    -- 1. PERSISTENT CONFIG
    -- ==========================================
    local State = {
        Enabled = false,
        LastDungeon = nil,
    }

    local function CleanForJSON(val, depth)
        depth = (depth or 0) + 1
        if depth > 6 then return nil end
        local t = typeof(val)
        if t == "string" or t == "number" or t == "boolean" then
            return val
        elseif t == "table" then
            local out = {}
            for k, v in pairs(val) do
                if typeof(k) == "string" or typeof(k) == "number" then
                    local cv = CleanForJSON(v, depth)
                    if cv ~= nil then out[k] = cv end
                end
            end
            return out
        end
        return nil
    end

    local function SaveState()
        if type(writefile) ~= "function" then return end
        pcall(function()
            writefile(SAVE_FILE, HttpService:JSONEncode(State))
        end)
    end

    local function LoadState()
        if type(isfile) ~= "function" or type(readfile) ~= "function" then return end
        pcall(function()
            if isfile(SAVE_FILE) then
                local dec = HttpService:JSONDecode(readfile(SAVE_FILE))
                if type(dec) == "table" then
                    State.Enabled = (dec.Enabled == true)
                    if type(dec.LastDungeon) == "table" and type(dec.LastDungeon.dungeon) == "string" then
                        State.LastDungeon = dec.LastDungeon
                        State.LastDungeon.maxPlayers = 1
                        State.LastDungeon.a8 = false
                    end
                end
            end
        end)
    end
    LoadState()

    -- Anti-AFK (20-min idle kick block)
    LP.Idled:Connect(function()
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end)

    -- ==========================================
    -- 2. HELPER: TAP ROBLOX POPUP BUTTONS SAFELY
    -- ==========================================
    local function QueueBackupHub()
        local qot = queue_on_teleport or (syn and syn.queue_on_teleport)
        if type(qot) == "function" and BACKUP_HUB_LOADSTRING:find("http", 1, true) then
            pcall(qot, BACKUP_HUB_LOADSTRING)
        end
    end

    local function GetButtonLabelText(btn)
        local txt = ""
        if btn:IsA("TextButton") and type(btn.Text) == "string" then
            txt = btn.Text
        end
        if txt == "" then
            for _, d in ipairs(btn:GetDescendants()) do
                if d:IsA("TextLabel") and type(d.Text) == "string" and d.Text ~= "" then
                    txt = d.Text
                    break
                end
            end
        end
        return string.lower(txt)
    end

    local function TapGuiButton(btn)
        if not btn or not btn.Parent then return end
        -- Method 1: Executor signal fire
        pcall(function()
            if type(firesignal) == "function" then
                firesignal(btn.Activated)
                firesignal(btn.MouseButton1Click)
            elseif type(getconnections) == "function" then
                for _, conn in ipairs(getconnections(btn.Activated)) do conn:Fire() end
                for _, conn in ipairs(getconnections(btn.MouseButton1Click)) do conn:Fire() end
            end
        end)
        -- Method 2: Real screen tap via VirtualInputManager
        pcall(function()
            if VIM and btn:IsA("GuiObject") then
                local pos = btn.AbsolutePosition
                local sz = btn.AbsoluteSize
                local x = pos.X + (sz.X * 0.5)
                local y = pos.Y + (sz.Y * 0.5)
                local sg = btn:FindFirstAncestorOfClass("ScreenGui")
                if sg and not sg.IgnoreGuiInset then
                    local inset = GuiService:GetGuiInset()
                    y = y + inset.Y
                end
                VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
                task.wait(0.05)
                VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
            end
        end)
    end

    -- ==========================================
    -- 3. TP FAIL RECOVERY (SERVER-SIDE LOBBY RETURN)
    -- ==========================================
    local IsRecoveringTP = false

    local function ReturnToLobbyFromDungeon(reason, forceNow)
        if (not State.Enabled and not forceNow) or IsRecoveringTP then return end
        if game.PlaceId == LOBBY_PLACE_ID then return end
        IsRecoveringTP = true
        warn("[Overnight V3] TP Fail Recovery -> Returning to Lobby:", reason)
        QueueBackupHub()

        task.spawn(function()
            while (State.Enabled or forceNow) and game.PlaceId ~= LOBBY_PLACE_ID do
                local remFolder = RS:FindFirstChild("Remotes")
                if remFolder then
                    -- Step A: Game's own Return-to-Lobby remote
                    local tpLobby = remFolder:FindFirstChild("TeleportToDungeonLobby")
                    if tpLobby and tpLobby:IsA("RemoteEvent") then
                        pcall(function() tpLobby:FireServer() end)
                    end
                    task.wait(2.5)
                    if game.PlaceId == LOBBY_PLACE_ID then break end

                    -- Step B: Backup ExitDungeon remote
                    local exitDung = remFolder:FindFirstChild("ExitDungeon")
                    if exitDung and exitDung:IsA("RemoteEvent") then
                        pcall(function() exitDung:FireServer() end)
                    end
                    task.wait(2.5)
                    if game.PlaceId == LOBBY_PLACE_ID then break end

                    -- Step C: Backup SetExitChoice remote
                    local exitChoice = remFolder:FindFirstChild("SetExitChoice")
                    if exitChoice and exitChoice:IsA("RemoteEvent") then
                        pcall(function() exitChoice:FireServer("Lobby") end)
                    end
                end
                task.wait(6)
                if forceNow then break end
            end
            IsRecoveringTP = false
        end)
    end

    -- Trigger 1: Official Teleport Failed Event (GoAgain / Queue / Error 769/773)
    TeleportService.TeleportInitFailed:Connect(function(plr, result, errMsg)
        if plr ~= LP or not State.Enabled then return end
        warn("[Overnight V3] TeleportInitFailed:", result, errMsg)
        task.wait(2)

        -- Connection is still alive on TP Fail, so clearing TP dialog is safe here
        pcall(function() GuiService:ClearError() end)

        if game.PlaceId ~= LOBBY_PLACE_ID then
            ReturnToLobbyFromDungeon("TeleportInitFailed: " .. tostring(result))
        else
            -- Already in Lobby: party launcher loop will retry automatically
            QueueBackupHub()
        end
    end)

    -- ==========================================
    -- 4. POPUP WATCHER (TRY DIRECT LOBBY TP ON DISCONNECT + TP FAIL)
    -- ==========================================
    local LastDisconnectTP = 0

    task.spawn(function()
        while true do
            task.wait(2.5)
            if State.Enabled then
                pcall(function()
                    local pg = CoreGui:FindFirstChild("RobloxPromptGui")
                    local ov = pg and pg:FindFirstChild("promptOverlay")
                    local ep = ov and ov:FindFirstChild("ErrorPrompt")
                    if not (ep and ep:IsA("GuiObject") and ep.Visible) then return end

                    local retryBtn = nil
                    local okBtn = nil
                    local msgText = ""

                    for _, d in ipairs(ep:GetDescendants()) do
                        if d:IsA("TextLabel") and type(d.Text) == "string" and #d.Text > #msgText then
                            msgText = string.lower(d.Text)
                        elseif d:IsA("TextButton") or d:IsA("ImageButton") then
                            local nm = string.lower(d.Name)
                            local tx = GetButtonLabelText(d)
                            if nm:find("reconnect") or nm:find("retry") or tx:find("reconnect") or tx:find("retry") then
                                retryBtn = d
                            elseif nm:find("confirm") or nm == "okbutton" or tx == "ok" then
                                okBtn = d
                            end
                        end
                    end

                    -- Case A: Disconnect popup (Error 277/278/279) -> Seedha Lobby TP try karo
                    if retryBtn then
                        local now = os.clock()
                        if (now - LastDisconnectTP) >= 5 then
                            LastDisconnectTP = now
                            QueueBackupHub()
                            local ok = pcall(function()
                                TeleportService:Teleport(LOBBY_PLACE_ID, LP)
                            end)
                            if not ok then
                                pcall(function() TeleportService:Teleport(LOBBY_PLACE_ID) end)
                            end
                            -- Reconnect sirf Lobby me dabao (Dungeon me Reconnect fail hota hai)
                            if game.PlaceId == LOBBY_PLACE_ID then
                                TapGuiButton(retryBtn)
                            end
                        end

                    -- Case B: Teleport Failed popup (connection zinda hai -> server se Lobby return)
                    elseif okBtn and msgText:find("teleport") then
                        TapGuiButton(okBtn)
                        pcall(function() GuiService:ClearError() end)
                        if game.PlaceId ~= LOBBY_PLACE_ID then
                            ReturnToLobbyFromDungeon("Teleport Fail Popup")
                        end
                    end
                end)
            end
        end
    end)

    -- ==========================================
    -- 5. ARMED STATUS BADGE IN DUNGEON
    -- ==========================================
    local function GetGuiParent()
        local okH, hui = pcall(function() return gethui and gethui() end)
        if okH and hui then return hui end
        local okC = pcall(function() return CoreGui.Name end)
        return okC and CoreGui or LP:WaitForChild("PlayerGui")
    end

    if State.Enabled and game.PlaceId ~= LOBBY_PLACE_ID then
        task.spawn(function()
            local sg = Instance.new("ScreenGui")
            sg.Name = "DH_RejoinArmedToast"
            sg.IgnoreGuiInset = true
            sg.ResetOnSpawn = false
            sg.DisplayOrder = 999990
            sg.Parent = GetGuiParent()

            local pill = Instance.new("TextLabel")
            pill.Size = UDim2.fromOffset(245, 28)
            pill.Position = UDim2.new(0.5, -122, 0, 14)
            pill.BackgroundColor3 = Color3.fromRGB(16, 26, 22)
            pill.Font = Enum.Font.GothamBold
            pill.TextSize = 11
            pill.TextColor3 = Color3.fromRGB(38, 220, 145)
            pill.Text = "TP-Fail + Reconnect Guard: ON"
            pill.Parent = sg
            Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 8)
            local st = Instance.new("UIStroke", pill)
            st.Color = Color3.fromRGB(38, 220, 145)
            st.Thickness = 1.2

            task.wait(3.5)
            if sg and sg.Parent then sg:Destroy() end
        end)
    end

    -- ==========================================
    -- 6. LOBBY-ONLY PARTIES HOOK & INSTANT 1/1 SOLO LAUNCH
    -- ==========================================
    local Parties = nil
    local MasterToggleRef = nil
    local CancelLobbyStart = false

    local function LeaveCurrentPartySafe()
        pcall(function()
            if Parties and type(Parties.LeaveParty) == "function" then
                Parties:LeaveParty(LP)
            else
                local rem = RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("LeaveParty")
                if rem then rem:FireServer() end
            end
        end)
    end

    if game.PlaceId == LOBBY_PLACE_ID then
        pcall(function()
            local sys = RS:WaitForChild("Systems", 10)
            local pMod = sys and sys:WaitForChild("Parties", 10)
            if pMod then Parties = require(pMod) end
        end)

        if type(Parties) == "table" and type(Parties.CreateParty) == "function" and not Parties._DHOvernightHooked then
            Parties._DHOvernightHooked = true
            local origCreate = Parties.CreateParty

            Parties.CreateParty = function(self, pPlr, dungeonName, diff, maxPlayers, a5, a6, a7, a8)
                if pPlr == LP and type(dungeonName) == "string" and #dungeonName > 0 then
                    State.LastDungeon = {
                        dungeon = dungeonName,
                        diff = tonumber(diff) or 1,
                        maxPlayers = 1,
                        a5 = CleanForJSON(a5),
                        a6 = CleanForJSON(a6),
                        a7 = CleanForJSON(a7),
                        a8 = false,
                    }
                    SaveState()
                end
                return origCreate(self, pPlr, dungeonName, diff, maxPlayers, a5, a6, a7, a8)
            end
        end
    end

    local function ShowLobbyCountdownBanner(dungeonText, seconds)
        local parent = GetGuiParent()
        local old = parent:FindFirstChild("DH_OvernightBanner")
        if old then old:Destroy() end

        local sg = Instance.new("ScreenGui")
        sg.Name = "DH_OvernightBanner"
        sg.IgnoreGuiInset = true
        sg.ResetOnSpawn = false
        sg.DisplayOrder = 999990
        sg.Parent = parent

        local card = Instance.new("Frame")
        card.Size = UDim2.fromOffset(310, 54)
        card.Position = UDim2.new(0.5, -155, 0, 56)
        card.BackgroundColor3 = Color3.fromRGB(18, 22, 34)
        card.BorderSizePixel = 0
        card.Parent = sg
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
        local stk = Instance.new("UIStroke", card)
        stk.Color = Color3.fromRGB(38, 210, 138)
        stk.Thickness = 1.5

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -86, 1, -8)
        lbl.Position = UDim2.fromOffset(12, 4)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 11
        lbl.TextColor3 = Color3.fromRGB(245, 248, 255)
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextWrapped = true
        lbl.Parent = card

        local stopBtn = Instance.new("TextButton")
        stopBtn.Size = UDim2.fromOffset(66, 32)
        stopBtn.Position = UDim2.new(1, -74, 0.5, -16)
        stopBtn.BackgroundColor3 = Color3.fromRGB(235, 68, 84)
        stopBtn.Font = Enum.Font.GothamBlack
        stopBtn.TextSize = 11
        stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        stopBtn.Text = "STOP"
        stopBtn.AutoButtonColor = false
        stopBtn.Parent = card
        Instance.new("UICorner", stopBtn).CornerRadius = UDim.new(0, 8)

        CancelLobbyStart = false
        stopBtn.Activated:Connect(function()
            CancelLobbyStart = true
            State.Enabled = false
            SaveState()
            if MasterToggleRef and MasterToggleRef.Set then
                pcall(function() MasterToggleRef:Set(false) end)
            end
            if sg and sg.Parent then sg:Destroy() end
        end)

        for i = seconds, 1, -1 do
            if CancelLobbyStart or not State.Enabled then
                if sg and sg.Parent then sg:Destroy() end
                return false
            end
            lbl.Text = string.format("Solo AFK (1/1): Instant launch\n%s in %ds...", dungeonText, i)
            task.wait(1)
        end

        lbl.Text = "Instant Launching (1/1 Solo)\n" .. dungeonText .. "..."
        return sg
    end

    local function AutoLaunchSoloInLobby()
        if game.PlaceId ~= LOBBY_PLACE_ID then return end
        if not State.Enabled or not State.LastDungeon or not Parties then return end

        if not LP.Character then LP.CharacterAdded:Wait() end
        task.wait(2.5)

        local d = State.LastDungeon
        local label = string.format("%s (Diff %d)", tostring(d.dungeon), tonumber(d.diff) or 1)
        local banner = ShowLobbyCountdownBanner(label, 3)
        if not banner then return end

        while State.Enabled and not CancelLobbyStart and game.PlaceId == LOBBY_PLACE_ID do
            local strangerFound = false
            pcall(function()
                local token = Parties:GetPartyTokenByPlayer(LP)
                if token then
                    local mems = Parties:GetPartyMembers(token)
                    if type(mems) == "table" and #mems > 1 then
                        strangerFound = true
                        LeaveCurrentPartySafe()
                        return
                    end
                end

                if not token then
                    Parties:CreateParty(LP, d.dungeon, d.diff, 1, d.a5, d.a6, d.a7, false)
                    local t0 = os.clock()
                    while os.clock() - t0 < 5 do
                        token = Parties:GetPartyTokenByPlayer(LP)
                        if token then break end
                        task.wait(0.1)
                    end
                end

                if token then
                    local mems = Parties:GetPartyMembers(token)
                    if type(mems) == "table" and #mems > 1 then
                        strangerFound = true
                        LeaveCurrentPartySafe()
                        return
                    end
                    Parties:LaunchParty(LP, token)
                end
            end)

            if strangerFound then
                task.wait(1.2)
            else
                for _ = 1, 15 do
                    if CancelLobbyStart or not State.Enabled or game.PlaceId ~= LOBBY_PLACE_ID then
                        if banner and banner.Parent then banner:Destroy() end
                        return
                    end
                    task.wait(1)
                end
            end
        end

        if banner and banner.Parent then banner:Destroy() end
    end

    -- ==========================================
    -- 7. UTILITY TAB CONTROLS
    -- ==========================================
    if UtilityTab and type(UtilityTab.CreateToggle) == "function" then
        UtilityTab:CreateSection("Overnight AFK V3 (TP Fail + Reconnect)")

        local savedTxt = State.LastDungeon
            and string.format("Saved (1/1 Solo): %s (Diff %d)", tostring(State.LastDungeon.dungeon), tonumber(State.LastDungeon.diff) or 1)
            or "Saved: None (Ek baar Lobby se dungeon start karo)"

        local InfoLbl = UtilityTab:CreateLabel(savedTxt)

        MasterToggleRef = UtilityTab:CreateToggle({
            Name = "Overnight TP-Fail Recovery + 1/1 Solo Start",
            CurrentValue = State.Enabled,
            Callback = function(Value)
                State.Enabled = (Value == true)
                SaveState()
                if State.Enabled and game.PlaceId == LOBBY_PLACE_ID and State.LastDungeon then
                    task.spawn(AutoLaunchSoloInLobby)
                end
            end
        })

        UtilityTab:CreateButton({
            Name = "Test Return Lobby (Dungeon Se Test Karo)",
            Callback = function()
                if game.PlaceId ~= LOBBY_PLACE_ID then
                    IsRecoveringTP = false
                    ReturnToLobbyFromDungeon("Manual Dungeon Return Test", true)
                else
                    QueueBackupHub()
                    pcall(function() TeleportService:Teleport(LOBBY_PLACE_ID, LP) end)
                end
            end
        })

        UtilityTab:CreateButton({
            Name = "Refresh Saved Dungeon Info",
            Callback = function()
                LoadState()
                local txt = State.LastDungeon
                    and string.format("Saved (1/1 Solo): %s (Diff %d)", tostring(State.LastDungeon.dungeon), tonumber(State.LastDungeon.diff) or 1)
                    or "Saved: None (Ek baar Lobby se dungeon start karo)"
                if InfoLbl and InfoLbl.Set then InfoLbl:Set(txt) end
            end
        })
    end

    if State.Enabled and game.PlaceId == LOBBY_PLACE_ID then
        task.spawn(AutoLaunchSoloInLobby)
    end
end


-- ==========================================
-- AUTO EXECUTE ON TELEPORT & CONFIG LOADER
-- ==========================================
MiscellaneousTab:CreateSection("Auto Execute Settings")

local AutoExecEnabled = true
local TeleportQueued = false

-- Yahan apni is પૂरी script ka Raw Link (Pastefy/GitHub) dalein:
local SCRIPT_URL = "https://raw.githubusercontent.com/golu321-xd/Dungeon-Heros/refs/heads/main/Dungeon%20heroes.lua"

local queueTeleport = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)

local function SetupTeleportQueue()
if queueTeleport and AutoExecEnabled and not TeleportQueued then
TeleportQueued = true
pcall(function()
queueTeleport('loadstring(game:HttpGet("' .. SCRIPT_URL .. '"))()')
end)
end
end

-- Toggle in Miscellaneous Tab (Default: ON)
MiscellaneousTab:CreateToggle({
Name = "Auto Execute (Same Game TP)",
CurrentValue = true,
Flag = "AutoExecToggle",
Callback = function(Value)
AutoExecEnabled = Value
end,
})

-- Jab player ek hi experience mein teleport hoga (Lobby -> Dungeon -> Lobby)
player.OnTeleport:Connect(function(State)
if AutoExecEnabled then
SetupTeleportQueue()
end
end)

-- Sabse last mein pichli saved settings (Speed, Toggles, Sliders) wapas load karega
Rayfield:LoadConfiguration()
