local RS = game:GetService("RunService")
local VS = game:GetService("VirtualUser")
local PLR = game:GetService("Players")
local CAM = workspace.CurrentCamera
local LP = PLR.LocalPlayer

LP.Idled:Connect(function()
    VS:CaptureController()
    VS:ClickButton2(Vector2.new(0,0))
end)

local espOn = false
local aimOn = false
local flyOn = false
local spdOn = false
local jmpOn = false
local godOn = false

local sg = Instance.new("ScreenGui")
sg.Parent = LP:WaitForChild("PlayerGui")
sg.ResetOnSpawn = false

local mf = Instance.new("Frame")
mf.Size = UDim2.new(0, 200, 0, 380)
mf.Position = UDim2.new(0, 10, 0, 100)
mf.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
mf.Active = true
mf.Draggable = true
mf.Parent = sg
Instance.new("UICorner", mf).CornerRadius = UDim.new(0, 8)

local tl = Instance.new("TextLabel")
tl.Size = UDim2.new(1, 0, 0, 30)
tl.BackgroundColor3 = Color3.fromRGB(80, 20, 180)
tl.Text = "DETA HACK"
tl.TextColor3 = Color3.fromRGB(255, 255, 255)
tl.TextSize = 14
tl.Font = Enum.Font.GothamBold
tl.Parent = mf
Instance.new("UICorner", tl).CornerRadius = UDim.new(0, 8)

local ON = Color3.fromRGB(30, 170, 70)

local function mkB(txt, y, col)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.88, 0, 0, 34)
    b.Position = UDim2.new(0.06, 0, 0, y)
    b.BackgroundColor3 = col
    b.Text = txt .. ": OFF"
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.Parent = mf
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    return b
end

local bESP = mkB("ESP", 38, Color3.fromRGB(180, 40, 40))
local bAIM = mkB("AIM", 78, Color3.fromRGB(40, 80, 180))
local bFLY = mkB("FLY", 118, Color3.fromRGB(40, 140, 140))
local bSPD = mkB("SPD", 158, Color3.fromRGB(160, 120, 20))
local bJMP = mkB("JMP", 198, Color3.fromRGB(120, 40, 160))
local bGOD = mkB("GOD", 238, Color3.fromRGB(40, 140, 60))

-- ESP
bESP.MouseButton1Click:Connect(function()
    espOn = not espOn
    bESP.Text = "ESP: " .. (espOn and "ON" or "OFF")
    bESP.BackgroundColor3 = espOn and ON or Color3.fromRGB(180, 40, 40)
    if not espOn then
        for _, p in PLR:GetPlayers() do
            if p ~= LP and p.Character then
                local h = p.Character:FindFirstChild("ESP_HL")
                if h then h:Destroy() end
            end
        end
    end
end)

-- AIM
bAIM.MouseButton1Click:Connect(function()
    aimOn = not aimOn
    bAIM.Text = "AIM: " .. (aimOn and "ON" or "OFF")
    bAIM.BackgroundColor3 = aimOn and ON or Color3.fromRGB(40, 80, 180)
end)

-- FLY
bFLY.MouseButton1Click:Connect(function()
    flyOn = not flyOn
    bFLY.Text = "FLY: " .. (flyOn and "ON" or "OFF")
    bFLY.BackgroundColor3 = flyOn and ON or Color3.fromRGB(40, 140, 140)
    local ch = LP.Character
    if not ch then return end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local root = ch:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    if flyOn then
        hum.PlatformStand = true
        local bv = Instance.new("BodyVelocity")
        bv.Name = "FLY_BV"
        bv.MaxForce = Vector3.new(9e4, 9e4, 9e4)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = root
        local bg = Instance.new("BodyGyro")
        bg.Name = "FLY_BG"
        bg.MaxTorque = Vector3.new(9e4, 9e4, 9e4)
        bg.P = 9e4
        bg.Parent = root
    else
        hum.PlatformStand = false
        local bv = root:FindFirstChild("FLY_BV")
        local bg = root:FindFirstChild("FLY_BG")
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
    end
end)

-- SPEED
bSPD.MouseButton1Click:Connect(function()
    spdOn = not spdOn
    bSPD.Text = "SPD: " .. (spdOn and "ON" or "OFF")
    bSPD.BackgroundColor3 = spdOn and ON or Color3.fromRGB(160, 120, 20)
    local ch = LP.Character
    if ch then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = spdOn and 120 or 16 end
    end
end)

-- JUMP
bJMP.MouseButton1Click:Connect(function()
    jmpOn = not jmpOn
    bJMP.Text = "JMP: " .. (jmpOn and "ON" or "OFF")
    bJMP.BackgroundColor3 = jmpOn and ON or Color3.fromRGB(120, 40, 160)
    local ch = LP.Character
    if ch then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = jmpOn and 300 or 50 end
    end
end)

-- GOD
bGOD.MouseButton1Click:Connect(function()
    godOn = not godOn
    bGOD.Text = "GOD: " .. (godOn and "ON" or "OFF")
    bGOD.BackgroundColor3 = godOn and ON or Color3.fromRGB(40, 140, 60)
    local ch = LP.Character
    if ch then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then
            if godOn then
                hum.MaxHealth = 9e9
                hum.Health = 9e9
            else
                hum.MaxHealth = 100
                hum.Health = 100
            end
        end
    end
end)

-- الحلقة الرئيسية
RS.RenderStepped:Connect(function()
    local ch = LP.Character
    if not ch then return end
    local root = ch:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- ESP
    if espOn then
        for _, p in PLR:GetPlayers() do
            if p ~= LP and p.Character then
                if not p.Character:FindFirstChild("ESP_HL") then
                    local hl = Instance.new("Highlight")
                    hl.Name = "ESP_HL"
                    hl.FillColor = Color3.fromRGB(255, 0, 0)
                    hl.OutlineColor = Color3.fromRGB(255, 255
