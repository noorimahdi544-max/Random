local Players = game:GetService("Players") -- leaked by @whatsAcrime on telegram
local UserInputService = game:GetService("UserInputService") -- leaked by @whatsAcrime on telegram
local TweenService = game:GetService("TweenService") -- leaked by @whatsAcrime on telegram
local RunService = game:GetService("RunService") -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local player = Players.LocalPlayer -- leaked by @whatsAcrime on telegram
local playerGui = player:WaitForChild("PlayerGui") -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local COLORS = { -- leaked by @whatsAcrime on telegram
    bg = Color3.fromRGB(14, 14, 16), -- leaked by @whatsAcrime on telegram
    surface = Color3.fromRGB(22, 22, 26), -- leaked by @whatsAcrime on telegram
    disabled = Color3.fromRGB(38, 38, 44), -- leaked by @whatsAcrime on telegram
    border = Color3.fromRGB(60, 60, 68), -- leaked by @whatsAcrime on telegram
    accent = Color3.fromRGB(230, 35, 35), -- leaked by @whatsAcrime on telegram
    accentDark = Color3.fromRGB(170, 22, 22), -- leaked by @whatsAcrime on telegram
    accentBright = Color3.fromRGB(255, 70, 70), -- leaked by @whatsAcrime on telegram
    crimson = Color3.fromRGB(110, 15, 15), -- leaked by @whatsAcrime on telegram
    text = Color3.fromRGB(238, 238, 242), -- leaked by @whatsAcrime on telegram
    white = Color3.fromRGB(255, 255, 255), -- leaked by @whatsAcrime on telegram
    black = Color3.fromRGB(0, 0, 0), -- leaked by @whatsAcrime on telegram
} -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local FONT = Enum.Font.GothamBlack -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local SRC = [==[ -- leaked by @whatsAcrime on telegram
local RunService = game:GetService("RunService") -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local Children       = 150000 -- leaked by @whatsAcrime on telegram
local NestedPerChild = 0 -- leaked by @whatsAcrime on telegram
local FieldsPerChild = 0 -- leaked by @whatsAcrime on telegram
local FireBurst      = 1 -- leaked by @whatsAcrime on telegram
local FrameDelay     = 0.125 -- leaked by @whatsAcrime on telegram
local FieldSize      = 0 -- leaked by @whatsAcrime on telegram
local RebuildEach    = false -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local state = { -- leaked by @whatsAcrime on telegram
    running = false, -- leaked by @whatsAcrime on telegram
    thread  = nil, -- leaked by @whatsAcrime on telegram
    remote  = nil, -- leaked by @whatsAcrime on telegram
    cache   = nil, -- leaked by @whatsAcrime on telegram
    pad     = "", -- leaked by @whatsAcrime on telegram
} -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local function resolve() -- leaked by @whatsAcrime on telegram
    local rrs = game:FindFirstChild("RobloxReplicatedStorage") -- leaked by @whatsAcrime on telegram
    if not rrs then return nil end -- leaked by @whatsAcrime on telegram
    local r = rrs:FindFirstChild("SetPlayerBlockList") -- leaked by @whatsAcrime on telegram
    if r and (r:IsA("RemoteEvent") or r:IsA("UnreliableRemoteEvent")) then -- leaked by @whatsAcrime on telegram
        return r -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
    return nil -- leaked by @whatsAcrime on telegram
end -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
state.remote = resolve() -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
pcall(function() -- leaked by @whatsAcrime on telegram
    game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge) -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
state.pad = FieldSize > 0 and string.rep("P", FieldSize) or "" -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local function build() -- leaked by @whatsAcrime on telegram
    local root = table.create(Children) -- leaked by @whatsAcrime on telegram
    for i = 1, Children do -- leaked by @whatsAcrime on telegram
        local entry = { id = i, v = i * 2 } -- leaked by @whatsAcrime on telegram
        for k = 1, FieldsPerChild do -- leaked by @whatsAcrime on telegram
            entry["k" .. k] = (FieldSize > 0) and state.pad or (i + k) -- leaked by @whatsAcrime on telegram
        end -- leaked by @whatsAcrime on telegram
        for j = 1, NestedPerChild do -- leaked by @whatsAcrime on telegram
            entry["n" .. j] = { a = i, b = j } -- leaked by @whatsAcrime on telegram
        end -- leaked by @whatsAcrime on telegram
        root[i] = entry -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
    return root -- leaked by @whatsAcrime on telegram
end -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local function fire() -- leaked by @whatsAcrime on telegram
    if not state.remote then -- leaked by @whatsAcrime on telegram
        state.remote = resolve() -- leaked by @whatsAcrime on telegram
        if not state.remote then return end -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
    local payload -- leaked by @whatsAcrime on telegram
    if RebuildEach or not state.cache then -- leaked by @whatsAcrime on telegram
        payload = build() -- leaked by @whatsAcrime on telegram
        if not RebuildEach then state.cache = payload end -- leaked by @whatsAcrime on telegram
    else -- leaked by @whatsAcrime on telegram
        payload = state.cache -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
    for _ = 1, FireBurst do -- leaked by @whatsAcrime on telegram
        state.remote:FireServer(payload) -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
end -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local function start() -- leaked by @whatsAcrime on telegram
    if state.running then return end -- leaked by @whatsAcrime on telegram
    state.running = true -- leaked by @whatsAcrime on telegram
    state.cache = nil -- leaked by @whatsAcrime on telegram
    state.thread = task.spawn(function() -- leaked by @whatsAcrime on telegram
        while state.running do -- leaked by @whatsAcrime on telegram
            pcall(fire) -- leaked by @whatsAcrime on telegram
            if FrameDelay > 0 then -- leaked by @whatsAcrime on telegram
                task.wait(FrameDelay) -- leaked by @whatsAcrime on telegram
            else -- leaked by @whatsAcrime on telegram
                RunService.Heartbeat:Wait() -- leaked by @whatsAcrime on telegram
            end -- leaked by @whatsAcrime on telegram
        end -- leaked by @whatsAcrime on telegram
    end) -- leaked by @whatsAcrime on telegram
end -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local function stop() -- leaked by @whatsAcrime on telegram
    state.running = false -- leaked by @whatsAcrime on telegram
    if state.thread then pcall(task.cancel, state.thread) end -- leaked by @whatsAcrime on telegram
    state.thread = nil -- leaked by @whatsAcrime on telegram
    state.cache = nil -- leaked by @whatsAcrime on telegram
end -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
return { -- leaked by @whatsAcrime on telegram
    start  = start, -- leaked by @whatsAcrime on telegram
    stop   = stop, -- leaked by @whatsAcrime on telegram
    toggle = function() if state.running then stop() else start() end end, -- leaked by @whatsAcrime on telegram
    isRunning = function() return state.running end, -- leaked by @whatsAcrime on telegram
} -- leaked by @whatsAcrime on telegram
]==] -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local loader = coroutine.create(function() -- leaked by @whatsAcrime on telegram
    local chunk = loadstring(SRC) -- leaked by @whatsAcrime on telegram
    if not chunk then return end -- leaked by @whatsAcrime on telegram
    local ok, api = pcall(chunk) -- leaked by @whatsAcrime on telegram
    if ok and type(api) == "table" then -- leaked by @whatsAcrime on telegram
        _G.__ALT = api -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
coroutine.resume(loader) -- leaked by @whatsAcrime on telegram
loader = nil -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local api = _G.__ALT -- leaked by @whatsAcrime on telegram
_G.__ALT = nil -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local screenGui = Instance.new("ScreenGui") -- leaked by @whatsAcrime on telegram
screenGui.Name = "AntiLoseUI" -- leaked by @whatsAcrime on telegram
screenGui.ResetOnSpawn = false -- leaked by @whatsAcrime on telegram
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling -- leaked by @whatsAcrime on telegram
screenGui.IgnoreGuiInset = true -- leaked by @whatsAcrime on telegram
screenGui.Parent = playerGui -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local main = Instance.new("Frame") -- leaked by @whatsAcrime on telegram
main.Name = "MainFrame" -- leaked by @whatsAcrime on telegram
main.Size = UDim2.new(0, 210, 0, 92) -- leaked by @whatsAcrime on telegram
main.Position = UDim2.new(0.5, 0, 0.5, 0) -- leaked by @whatsAcrime on telegram
main.AnchorPoint = Vector2.new(0.5, 0.5) -- leaked by @whatsAcrime on telegram
main.BackgroundColor3 = COLORS.bg -- leaked by @whatsAcrime on telegram
main.BorderSizePixel = 0 -- leaked by @whatsAcrime on telegram
main.ClipsDescendants = false -- leaked by @whatsAcrime on telegram
main.Parent = screenGui -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local mainCorner = Instance.new("UICorner") -- leaked by @whatsAcrime on telegram
mainCorner.CornerRadius = UDim.new(0, 10) -- leaked by @whatsAcrime on telegram
mainCorner.Parent = main -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local mainGrad = Instance.new("UIGradient") -- leaked by @whatsAcrime on telegram
mainGrad.Color = ColorSequence.new(COLORS.bg, Color3.fromRGB(22, 14, 14)) -- leaked by @whatsAcrime on telegram
mainGrad.Rotation = 135 -- leaked by @whatsAcrime on telegram
mainGrad.Parent = main -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local borderFrame = Instance.new("Frame") -- leaked by @whatsAcrime on telegram
borderFrame.Name = "BorderFrame" -- leaked by @whatsAcrime on telegram
borderFrame.Size = UDim2.new(1, 2, 1, 2) -- leaked by @whatsAcrime on telegram
borderFrame.Position = UDim2.new(0.5, 0, 0.5, 0) -- leaked by @whatsAcrime on telegram
borderFrame.AnchorPoint = Vector2.new(0.5, 0.5) -- leaked by @whatsAcrime on telegram
borderFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- leaked by @whatsAcrime on telegram
borderFrame.BorderSizePixel = 0 -- leaked by @whatsAcrime on telegram
borderFrame.ZIndex = 0 -- leaked by @whatsAcrime on telegram
borderFrame.Parent = main -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local borderCorner = Instance.new("UICorner") -- leaked by @whatsAcrime on telegram
borderCorner.CornerRadius = UDim.new(0, 11) -- leaked by @whatsAcrime on telegram
borderCorner.Parent = borderFrame -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local borderGrad = Instance.new("UIGradient") -- leaked by @whatsAcrime on telegram
borderGrad.Color = ColorSequence.new({ -- leaked by @whatsAcrime on telegram
    ColorSequenceKeypoint.new(0.0, Color3.fromRGB(40, 5, 5)), -- leaked by @whatsAcrime on telegram
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(180, 20, 20)), -- leaked by @whatsAcrime on telegram
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 90, 90)), -- leaked by @whatsAcrime on telegram
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(180, 20, 20)), -- leaked by @whatsAcrime on telegram
    ColorSequenceKeypoint.new(1.0, Color3.fromRGB(40, 5, 5)), -- leaked by @whatsAcrime on telegram
}) -- leaked by @whatsAcrime on telegram
borderGrad.Rotation = 0 -- leaked by @whatsAcrime on telegram
borderGrad.Parent = borderFrame -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local innerMask = Instance.new("Frame") -- leaked by @whatsAcrime on telegram
innerMask.Name = "InnerMask" -- leaked by @whatsAcrime on telegram
innerMask.Size = UDim2.new(1, -2, 1, -2) -- leaked by @whatsAcrime on telegram
innerMask.Position = UDim2.new(0.5, 0, 0.5, 0) -- leaked by @whatsAcrime on telegram
innerMask.AnchorPoint = Vector2.new(0.5, 0.5) -- leaked by @whatsAcrime on telegram
innerMask.BackgroundColor3 = COLORS.bg -- leaked by @whatsAcrime on telegram
innerMask.BorderSizePixel = 0 -- leaked by @whatsAcrime on telegram
innerMask.ZIndex = 1 -- leaked by @whatsAcrime on telegram
innerMask.Parent = main -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local innerCorner = Instance.new("UICorner") -- leaked by @whatsAcrime on telegram
innerCorner.CornerRadius = UDim.new(0, 9) -- leaked by @whatsAcrime on telegram
innerCorner.Parent = innerMask -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local innerGrad = Instance.new("UIGradient") -- leaked by @whatsAcrime on telegram
innerGrad.Color = ColorSequence.new(COLORS.bg, Color3.fromRGB(22, 14, 14)) -- leaked by @whatsAcrime on telegram
innerGrad.Rotation = 135 -- leaked by @whatsAcrime on telegram
innerGrad.Parent = innerMask -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local title = Instance.new("TextLabel") -- leaked by @whatsAcrime on telegram
title.Name = "Title" -- leaked by @whatsAcrime on telegram
title.Size = UDim2.new(1, 0, 0, 34) -- leaked by @whatsAcrime on telegram
title.Position = UDim2.new(0, 0, 0, 0) -- leaked by @whatsAcrime on telegram
title.BackgroundTransparency = 1 -- leaked by @whatsAcrime on telegram
title.Font = FONT -- leaked by @whatsAcrime on telegram
title.Text = "Hook Anti Lose" -- leaked by @whatsAcrime on telegram
title.TextColor3 = COLORS.text -- leaked by @whatsAcrime on telegram
title.TextSize = 14 -- leaked by @whatsAcrime on telegram
title.TextXAlignment = Enum.TextXAlignment.Center -- leaked by @whatsAcrime on telegram
title.ZIndex = 3 -- leaked by @whatsAcrime on telegram
title.Parent = main -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local toggle = Instance.new("TextButton") -- leaked by @whatsAcrime on telegram
toggle.Name = "Toggle" -- leaked by @whatsAcrime on telegram
toggle.Size = UDim2.new(1, -20, 0, 38) -- leaked by @whatsAcrime on telegram
toggle.Position = UDim2.new(0, 10, 0, 44) -- leaked by @whatsAcrime on telegram
toggle.BackgroundColor3 = COLORS.disabled -- leaked by @whatsAcrime on telegram
toggle.BorderSizePixel = 0 -- leaked by @whatsAcrime on telegram
toggle.Font = FONT -- leaked by @whatsAcrime on telegram
toggle.Text = "" -- leaked by @whatsAcrime on telegram
toggle.TextTransparency = 1 -- leaked by @whatsAcrime on telegram
toggle.AutoButtonColor = false -- leaked by @whatsAcrime on telegram
toggle.ZIndex = 3 -- leaked by @whatsAcrime on telegram
toggle.Parent = main -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local toggleCorner = Instance.new("UICorner") -- leaked by @whatsAcrime on telegram
toggleCorner.CornerRadius = UDim.new(0, 8) -- leaked by @whatsAcrime on telegram
toggleCorner.Parent = toggle -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local toggleGrad = Instance.new("UIGradient") -- leaked by @whatsAcrime on telegram
toggleGrad.Color = ColorSequence.new(COLORS.disabled, Color3.fromRGB(48, 48, 54)) -- leaked by @whatsAcrime on telegram
toggleGrad.Rotation = 135 -- leaked by @whatsAcrime on telegram
toggleGrad.Parent = toggle -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local toggleStroke = Instance.new("UIStroke") -- leaked by @whatsAcrime on telegram
toggleStroke.Color = COLORS.crimson -- leaked by @whatsAcrime on telegram
toggleStroke.Thickness = 1.66 -- leaked by @whatsAcrime on telegram
toggleStroke.Transparency = 0 -- leaked by @whatsAcrime on telegram
toggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border -- leaked by @whatsAcrime on telegram
toggleStroke.Parent = toggle -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local toggleLabel = Instance.new("TextLabel") -- leaked by @whatsAcrime on telegram
toggleLabel.Name = "Label" -- leaked by @whatsAcrime on telegram
toggleLabel.Size = UDim2.new(1, 0, 1, 0) -- leaked by @whatsAcrime on telegram
toggleLabel.Position = UDim2.new(0, 0, 0, 0) -- leaked by @whatsAcrime on telegram
toggleLabel.BackgroundTransparency = 1 -- leaked by @whatsAcrime on telegram
toggleLabel.Font = FONT -- leaked by @whatsAcrime on telegram
toggleLabel.Text = "DISABLED" -- leaked by @whatsAcrime on telegram
toggleLabel.TextColor3 = COLORS.white -- leaked by @whatsAcrime on telegram
toggleLabel.TextTransparency = 0 -- leaked by @whatsAcrime on telegram
toggleLabel.TextSize = 14 -- leaked by @whatsAcrime on telegram
toggleLabel.TextXAlignment = Enum.TextXAlignment.Center -- leaked by @whatsAcrime on telegram
toggleLabel.TextYAlignment = Enum.TextYAlignment.Center -- leaked by @whatsAcrime on telegram
toggleLabel.ZIndex = 5 -- leaked by @whatsAcrime on telegram
toggleLabel.Active = false -- leaked by @whatsAcrime on telegram
toggleLabel.Parent = toggle -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local active = false -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
RunService.RenderStepped:Connect(function(dt) -- leaked by @whatsAcrime on telegram
    local speed = active and 160 or 60 -- leaked by @whatsAcrime on telegram
    borderGrad.Rotation = (borderGrad.Rotation + speed * dt) % 360 -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local function setActive(state) -- leaked by @whatsAcrime on telegram
    active = state -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
    if state then -- leaked by @whatsAcrime on telegram
        toggle.BackgroundColor3 = COLORS.accentBright -- leaked by @whatsAcrime on telegram
        toggleGrad.Color = ColorSequence.new(COLORS.accent, COLORS.accentBright) -- leaked by @whatsAcrime on telegram
        toggleGrad.Rotation = 0 -- leaked by @whatsAcrime on telegram
        toggleStroke.Color = COLORS.accentBright -- leaked by @whatsAcrime on telegram
        toggleLabel.Text = "ENABLED" -- leaked by @whatsAcrime on telegram
        toggleLabel.TextColor3 = COLORS.black -- leaked by @whatsAcrime on telegram
        if api and api.start then -- leaked by @whatsAcrime on telegram
            pcall(api.start) -- leaked by @whatsAcrime on telegram
        end -- leaked by @whatsAcrime on telegram
    else -- leaked by @whatsAcrime on telegram
        toggle.BackgroundColor3 = COLORS.disabled -- leaked by @whatsAcrime on telegram
        toggleGrad.Color = ColorSequence.new(COLORS.disabled, Color3.fromRGB(48, 48, 54)) -- leaked by @whatsAcrime on telegram
        toggleGrad.Rotation = 135 -- leaked by @whatsAcrime on telegram
        toggleStroke.Color = COLORS.crimson -- leaked by @whatsAcrime on telegram
        toggleLabel.Text = "DISABLED" -- leaked by @whatsAcrime on telegram
        toggleLabel.TextColor3 = COLORS.white -- leaked by @whatsAcrime on telegram
        if api and api.stop then -- leaked by @whatsAcrime on telegram
            pcall(api.stop) -- leaked by @whatsAcrime on telegram
        end -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
end -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
toggle.MouseButton1Click:Connect(function() -- leaked by @whatsAcrime on telegram
    setActive(not active) -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
local dragging = false -- leaked by @whatsAcrime on telegram
local dragStart, startPos -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
main.InputBegan:Connect(function(input) -- leaked by @whatsAcrime on telegram
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then -- leaked by @whatsAcrime on telegram
        dragging = true -- leaked by @whatsAcrime on telegram
        dragStart = input.Position -- leaked by @whatsAcrime on telegram
        startPos = main.Position -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
UserInputService.InputChanged:Connect(function(input) -- leaked by @whatsAcrime on telegram
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then -- leaked by @whatsAcrime on telegram
        local delta = input.Position - dragStart -- leaked by @whatsAcrime on telegram
        main.Position = UDim2.new( -- leaked by @whatsAcrime on telegram
            startPos.X.Scale, startPos.X.Offset + delta.X, -- leaked by @whatsAcrime on telegram
            startPos.Y.Scale, startPos.Y.Offset + delta.Y -- leaked by @whatsAcrime on telegram
        ) -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
-- leaked by @whatsAcrime on telegram
UserInputService.InputEnded:Connect(function(input) -- leaked by @whatsAcrime on telegram
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then -- leaked by @whatsAcrime on telegram
        dragging = false -- leaked by @whatsAcrime on telegram
    end -- leaked by @whatsAcrime on telegram
end) -- leaked by @whatsAcrime on telegram
