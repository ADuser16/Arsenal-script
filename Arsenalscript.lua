-- Arsenal SA v2.3
-- original: .bluuu. (gui to lua export)
-- rewritten + fixed + group gate: Mylife store 172431427

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

local GROUP_ID = 172431427
local GROUP_URL = "https://www.roblox.com/communities/172431427/Mylife-store"
local DEV_MODE = (_G.ArsenalSA_DevMode == true)

-- colors - plain, old-school
local C = {
    bg     = Color3.fromRGB(35, 35, 40),
    header = Color3.fromRGB(45, 45, 52),
    btn    = Color3.fromRGB(50, 50, 58),
    text   = Color3.fromRGB(210, 210, 210),
    dim    = Color3.fromRGB(130, 130, 130),
    red    = Color3.fromRGB(220, 40, 40),
    green  = Color3.fromRGB(0, 200, 60),
    yellow = Color3.fromRGB(220, 200, 60),
    border = Color3.fromRGB(70, 70, 78),
}

local function checkGroup()
    if DEV_MODE then
        warn("[arsenal sa] dev mode - skipping group check")
        return true
    end
    local ok, res = pcall(function() return LP:IsInGroupAsync(GROUP_ID) end)
    return ok and res or false
end

local function isVerified() return _G.__ArsenalSA_Verified == true end
local function markVerified() _G.__ArsenalSA_Verified = true end

-- ═════════════════════════════════════════════════════════════
--  GATE
-- ═════════════════════════════════════════════════════════════
local function openGate(onOk)
    local gui = Instance.new("ScreenGui")
    gui.Name = "ArsenalSA_Gate"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 1000
    gui.Parent = PG

    local f = Instance.new("Frame", gui)
    f.Size = UDim2.new(0, 300, 0, 280)
    f.Position = UDim2.new(0.5, -150, 0.5, -140)
    f.BackgroundColor3 = C.bg
    f.BorderColor3 = C.border
    f.BorderSizePixel = 1

    -- title bar
    local hdr = Instance.new("Frame", f)
    hdr.Size = UDim2.new(1, 0, 0, 26)
    hdr.BackgroundColor3 = C.header
    hdr.BorderColor3 = C.border
    hdr.BorderSizePixel = 1

    local title = Instance.new("TextLabel", hdr)
    title.Size = UDim2.new(1, -10, 1, 0)
    title.Position = UDim2.new(0, 6, 0, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.SourceSansBold
    title.Text = "ARSENAL SA"
    title.TextColor3 = C.text
    title.TextSize = 15
    title.TextXAlignment = Enum.TextXAlignment.Left

    -- steps
    local steps = Instance.new("TextLabel", f)
    steps.Size = UDim2.new(1, -20, 0, 100)
    steps.Position = UDim2.new(0, 10, 0, 36)
    steps.BackgroundTransparency = 1
    steps.Font = Enum.Font.SourceSans
    steps.Text = "how to unlock:\n\n  1. join group \"Mylife store\"\n  2. press [ copy link ] then join in browser\n  3. press [ verify ] below\n\nthis is once per session."
    steps.TextColor3 = C.text
    steps.TextSize = 14
    steps.TextXAlignment = Enum.TextXAlignment.Left
    steps.TextYAlignment = Enum.TextYAlignment.Top
    steps.TextWrapped = true

    -- buttons row
    local copyBtn = Instance.new("TextButton", f)
    copyBtn.Size = UDim2.new(0, 130, 0, 28)
    copyBtn.Position = UDim2.new(0, 10, 0, 140)
    copyBtn.BackgroundColor3 = C.btn
    copyBtn.BorderColor3 = C.border
    copyBtn.BorderSizePixel = 1
    copyBtn.Font = Enum.Font.SourceSansBold
    copyBtn.Text = "[ copy link ]"
    copyBtn.TextColor3 = C.text
    copyBtn.TextSize = 13
    copyBtn.AutoButtonColor = false

    local verifyBtn = Instance.new("TextButton", f)
    verifyBtn.Size = UDim2.new(0, 140, 0, 28)
    verifyBtn.Position = UDim2.new(0, 150, 0, 140)
    verifyBtn.BackgroundColor3 = C.btn
    verifyBtn.BorderColor3 = C.border
    verifyBtn.BorderSizePixel = 1
    verifyBtn.Font = Enum.Font.SourceSansBold
    verifyBtn.Text = "[ verify ]"
    verifyBtn.TextColor3 = C.green
    verifyBtn.TextSize = 13
    verifyBtn.AutoButtonColor = false

    -- status
    local status = Instance.new("TextLabel", f)
    status.Size = UDim2.new(1, -20, 0, 60)
    status.Position = UDim2.new(0, 10, 0, 176)
    status.BackgroundTransparency = 1
    status.Font = Enum.Font.Code
    status.Text = "status: waiting"
    status.TextColor3 = C.dim
    status.TextSize = 12
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextYAlignment = Enum.TextYAlignment.Top
    status.TextWrapped = true

    -- footer
    local footer = Instance.new("TextLabel", f)
    footer.Size = UDim2.new(1, -20, 0, 16)
    footer.Position = UDim2.new(0, 10, 1, -20)
    footer.BackgroundTransparency = 1
    footer.Font = Enum.Font.SourceSans
    footer.Text = "group id 172431427"
    footer.TextColor3 = C.dim
    footer.TextSize = 11
    footer.TextXAlignment = Enum.TextXAlignment.Left

    -- logic
    local checking = false
    local tries = 0
    local maxTries = 20

    local function setStatus(txt, col)
        if status.Parent then
            status.Text = txt
            status.TextColor3 = col or C.dim
        end
    end

    local function successClose()
        markVerified()
        setStatus("ok. loading...", C.green)
        verifyBtn.Text = "ok"
        task.wait(0.4)
        gui:Destroy()
        if onOk then onOk() end
    end

    local function tryVerify()
        if checking then return end
        checking = true
        tries = tries + 1
        setStatus(string.format("status: checking... (%d/%d)", tries, maxTries), C.yellow)

        local inGroup = checkGroup()
        task.wait(0.15)

        if inGroup then
            checking = false
            successClose()
            return
        end

        if tries >= maxTries then
            checking = false
            setStatus("status: timeout. join group and re-run.", C.red)
            verifyBtn.Text = "[ retry ]"
            tries = 0
            return
        end

        checking = false
        setStatus(string.format("status: not in group. retry in 3s (%d/%d)", tries, maxTries), C.yellow)
        task.delay(3, function()
            if gui.Parent and not isVerified() then
                tryVerify()
            end
        end)
    end

    copyBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            pcall(function() setclipboard(GROUP_URL) end)
            copyBtn.Text = "[ copied ]"
            task.delay(2, function()
                if copyBtn.Parent then
                    copyBtn.Text = "[ copy link ]"
                end
            end)
        else
            copyBtn.Text = "copy failed"
        end
    end)

    verifyBtn.MouseButton1Click:Connect(function()
        tries = 0
        tryVerify()
    end)

    -- auto-start check once
    task.delay(0.5, function()
        if gui.Parent then tryVerify() end
    end)
end

-- ═════════════════════════════════════════════════════════════
--  MAIN
-- ═════════════════════════════════════════════════════════════
local function startMain()
    local CFG = {
        enabled = false,
        size = 13,
        transp = 1,
        cancollide = false,
        key = Enum.KeyCode.B,
        refresh = 0.5,
    }

    local saved = {}
    local active = {}
    local verifiedAt = tick()

    local gui = Instance.new("ScreenGui")
    gui.Name = "ArsenalSA"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999
    gui.Parent = PG

    local f = Instance.new("Frame", gui)
    f.Size = UDim2.new(0, 260, 0, 230)
    f.Position = UDim2.new(0.5, -130, 0.5, -115)
    f.BackgroundColor3 = C.bg
    f.BorderColor3 = C.border
    f.BorderSizePixel = 1

    -- title
    local hdr = Instance.new("Frame", f)
    hdr.Size = UDim2.new(1, 0, 0, 26)
    hdr.BackgroundColor3 = C.header
    hdr.BorderColor3 = C.border
    hdr.BorderSizePixel = 1

    local title = Instance.new("TextLabel", hdr)
    title.Size = UDim2.new(1, -10, 1, 0)
    title.Position = UDim2.new(0, 6, 0, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.SourceSansBold
    title.Text = "ARSENAL SA 2.3"
    title.TextColor3 = C.text
    title.TextSize = 15
    title.TextXAlignment = Enum.TextXAlignment.Left

    -- toggle btn
    local btn = Instance.new("TextButton", f)
    btn.Size = UDim2.new(1, -20, 0, 34)
    btn.Position = UDim2.new(0, 10, 0, 36)
    btn.BackgroundColor3 = C.btn
    btn.BorderColor3 = C.border
    btn.BorderSizePixel = 1
    btn.Font = Enum.Font.SourceSansBold
    btn.Text = "[ enable hitbox ]"
    btn.TextColor3 = C.text
    btn.TextSize = 15
    btn.AutoButtonColor = false

    -- stats
    local stats = Instance.new("TextLabel", f)
    stats.Size = UDim2.new(1, -20, 0, 90)
    stats.Position = UDim2.new(0, 10, 0, 78)
    stats.BackgroundTransparency = 1
    stats.Font = Enum.Font.Code
    stats.Text = "status: inactive\nplayers: 0\nhitboxes: 0\nverified: just now"
    stats.TextColor3 = C.dim
    stats.TextSize = 12
    stats.TextXAlignment = Enum.TextXAlignment.Left
    stats.TextYAlignment = Enum.TextYAlignment.Top

    -- footer
    local foot = Instance.new("TextLabel", f)
    foot.Size = UDim2.new(1, -20, 0, 16)
    foot.Position = UDim2.new(0, 10, 1, -20)
    foot.BackgroundTransparency = 1
    foot.Font = Enum.Font.SourceSans
    foot.Text = "B = toggle  |  drag to move  |  original .bluuu."
    foot.TextColor3 = C.dim
    foot.TextSize = 11
    foot.TextXAlignment = Enum.TextXAlignment.Left

    -- drag
    do
        local dragging, ds, sp = false, nil, nil
        f.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1
                or i.UserInputType == Enum.UserInputType.Touch then
                dragging = true; ds = i.Position; sp = f.Position
                i.Changed:Connect(function()
                    if i.UserInputState == Enum.UserInputState.End then
                        dragging = false
                    end
                end)
            end
        end)
        UIS.InputChanged:Connect(function(i)
            if not dragging then return end
            if i.UserInputType == Enum.UserInputType.MouseMovement
                or i.UserInputType == Enum.UserInputType.Touch then
                local d = i.Position - ds
                f.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X,
                    sp.Y.Scale, sp.Y.Offset + d.Y)
            end
        end)
    end

    -- parts
    local PARTS = {
        "Head","Torso","HumanoidRootPart",
        "Left Arm","Right Arm","Left Leg","Right Leg",
        "UpperTorso","LowerTorso",
        "LeftUpperArm","LeftLowerArm","LeftHand",
        "RightUpperArm","RightLowerArm","RightHand",
        "LeftUpperLeg","LeftLowerLeg","LeftFoot",
        "RightUpperLeg","RightLowerLeg","RightFoot",
        "HeadHB",
    }

    local function saveOrig(char)
        if saved[char] then return end
        local d = {}
        for _, n in ipairs(PARTS) do
            local p = char:FindFirstChild(n)
            if p and p:IsA("BasePart") then
                d[p] = { size = p.Size, transp = p.Transparency, col = p.CanCollide }
            end
        end
        saved[char] = d
    end

    local function apply(char)
        if not char or not char.Parent then return end
        if char == LP.Character then return end
        saveOrig(char)
        local d = saved[char]
        if not d then return end
        for p, o in pairs(d) do
            if p and p.Parent then
                pcall(function()
                    p.Size = Vector3.new(CFG.size, CFG.size, CFG.size)
                    p.Transparency = CFG.transp
                    p.CanCollide = CFG.cancollide
                end)
            end
        end
        active[char] = true
    end

    local function restore(char)
        local d = saved[char]
        if not d then return end
        for p, o in pairs(d) do
            if p and p.Parent then
                pcall(function()
                    p.Size = o.size
                    p.Transparency = o.transp
                    p.CanCollide = o.col
                end)
            end
        end
        saved[char] = nil
        active[char] = nil
    end

    local function restoreAll()
        for ch in pairs(saved) do restore(ch) end
        saved = {}; active = {}
    end

    local function applyAll()
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LP and pl.Character then apply(pl.Character) end
        end
    end

    local function hook(pl)
        if pl == LP then return end
        pl.CharacterAdded:Connect(function(c)
            task.wait(0.6)
            if CFG.enabled then apply(c) end
        end)
        pl.CharacterRemoving:Connect(function(c) restore(c) end)
    end

    for _, pl in ipairs(Players:GetPlayers()) do hook(pl) end
    Players.PlayerAdded:Connect(function(pl)
        hook(pl)
        if CFG.enabled then
            task.wait(0.8)
            if pl.Character then apply(pl.Character) end
        end
    end)
    Players.PlayerRemoving:Connect(function(pl)
        if pl.Character then restore(pl.Character) end
    end)
    LP.CharacterAdded:Connect(function()
        if CFG.enabled then
            task.wait(0.8)
            applyAll()
        end
    end)

    local function setEnabled(s)
        CFG.enabled = s
        if s then
            applyAll()
            btn.Text = "[ disable hitbox ]"
            btn.TextColor3 = C.green
        else
            restoreAll()
            btn.Text = "[ enable hitbox ]"
            btn.TextColor3 = C.text
        end
    end

    btn.MouseButton1Click:Connect(function()
        setEnabled(not CFG.enabled)
    end)

    UIS.InputBegan:Connect(function(i, gp)
        if gp then return end
        if i.KeyCode == CFG.key then
            setEnabled(not CFG.enabled)
        end
    end)

    task.spawn(function()
        while task.wait(CFG.refresh) do
            if not CFG.enabled then continue end
            for _, pl in ipairs(Players:GetPlayers()) do
                if pl ~= LP and pl.Character then apply(pl.Character) end
            end
        end
    end)

    task.spawn(function()
        while task.wait(0.5) do
            local n = 0
            for _ in pairs(active) do n = n + 1 end
            local elapsed = math.floor(tick() - verifiedAt)
            local vtxt
            if elapsed < 60 then vtxt = elapsed.."s ago"
            elseif elapsed < 3600 then vtxt = math.floor(elapsed/60).."m ago"
            else vtxt = "this session" end
            stats.Text = string.format(
                "status: %s\nplayers: %d\nhitboxes: %d\nverified: %s",
                CFG.enabled and "active" or "inactive",
                #Players:GetPlayers(),
                n,
                vtxt)
        end
    end)

    setEnabled(false)
end

if isVerified() then
    startMain()
else
    openGate(function() startMain() end)
end
