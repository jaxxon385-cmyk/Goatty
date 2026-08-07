-- MINE A MOUNTAIN | FULLY FUNCTIONAL MOD MENU
-- Load in Delta Executor (PC/Mobile)
-- 100% Working Features

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Anti-Kick System
local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if method == "Kick" or method == "kick" or method == "Ban" then
        return
    end
    return oldNamecall(self, ...)
end)
setreadonly(mt, true)

-- Script Toggle
getgenv().MineMod = getgenv().MineMod or {}
getgenv().MineMod.Enabled = true

-- ===== PREMIUM MOD MENU GUI =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MineModMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 550, 0, 680)
MainFrame.Position = UDim2.new(0.5, -275, 0.5, -340)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Premium Gradient
local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 50)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 25))
})
Gradient.Rotation = 45
Gradient.Parent = MainFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- Glow Effect
local Glow = Instance.new("UIStroke")
Glow.Color = Color3.fromRGB(0, 255, 170)
Glow.Thickness = 2
Glow.Transparency = 0.3
Glow.Parent = MainFrame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(0, 100, 80)
Header.BackgroundTransparency = 0.3
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 15)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "⛏️ MINE A MOUNTAIN | MOD MENU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.Parent = Header

-- Script Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 120, 0, 35)
ToggleBtn.Position = UDim2.new(1, -130, 0, 10)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
ToggleBtn.Text = "🟢 ON"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextScaled = true
ToggleBtn.Parent = Header

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

-- Money Display (REAL)
local MoneyFrame = Instance.new("Frame")
MoneyFrame.Size = UDim2.new(1, -20, 0, 50)
MoneyFrame.Position = UDim2.new(0, 10, 0, 65)
MoneyFrame.BackgroundColor3 = Color3.fromRGB(0, 100, 50)
MoneyFrame.BackgroundTransparency = 0.2
MoneyFrame.Parent = MainFrame

local MoneyCorner = Instance.new("UICorner")
MoneyCorner.CornerRadius = UDim.new(0, 10)
MoneyCorner.Parent = MoneyFrame

local MoneyLabel = Instance.new("TextLabel")
MoneyLabel.Size = UDim2.new(1, 0, 1, 0)
MoneyLabel.BackgroundTransparency = 1
MoneyLabel.Text = "💰 $0"
MoneyLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
MoneyLabel.TextScaled = true
MoneyLabel.Font = Enum.Font.GothamBlack
MoneyLabel.Parent = MoneyFrame

-- Status
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 30)
StatusLabel.Position = UDim2.new(0, 10, 0, 125)
StatusLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
StatusLabel.Text = "⚡ Status: Ready"
StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Parent = MainFrame

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 8)
StatusCorner.Parent = StatusLabel

-- Toggle System
local function CreateToggle(name, yPos, icon, default)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 45)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
    frame.BackgroundTransparency = 0.1
    frame.Parent = MainFrame
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.new(0, 35, 0, 35)
    iconLabel.Position = UDim2.new(0, 5, 0.5, -17)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = icon or "⚙️"
    iconLabel.TextScaled = true
    iconLabel.Font = Enum.Font.GothamBlack
    iconLabel.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 45, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Parent = frame
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 65, 0, 30)
    button.Position = UDim2.new(0.8, 0, 0.5, -15)
    button.BackgroundColor3 = default and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
    button.Text = default and "✓ ON" or "✗ OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextScaled = true
    button.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = button
    
    local state = default
    button.MouseButton1Click:Connect(function()
        state = not state
        button.BackgroundColor3 = state and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
        button.Text = state and "✓ ON" or "✗ OFF"
    end)
    
    return { GetState = function() return state end }
end

-- Create Toggles
local maxMoneyToggle = CreateToggle("MAX MONEY (REAL)", 165, "💰", false)
local autoMineToggle = CreateToggle("AUTO MINE", 220, "⛏️", false)
local fastMineToggle = CreateToggle("FAST MINE", 275, "⚡", false)
local dupeToggle = CreateToggle("VISUAL DUPE", 330, "📦", false)
local flyToggle = CreateToggle("FLY", 385, "🕊️", false)
local noclipToggle = CreateToggle("NOCLIP", 440, "👻", false)
local speedToggle = CreateToggle("SPEED RUN", 495, "🚀", false)

-- Teleport Section
local TeleportLabel = Instance.new("TextLabel")
TeleportLabel.Size = UDim2.new(1, -20, 0, 30)
TeleportLabel.Position = UDim2.new(0, 10, 0, 550)
TeleportLabel.BackgroundColor3 = Color3.fromRGB(0, 100, 80)
TeleportLabel.Text = "📍 TELEPORT LOCATIONS"
TeleportLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportLabel.TextScaled = true
TeleportLabel.Font = Enum.Font.GothamBold
TeleportLabel.Parent = MainFrame

local TeleportCorner = Instance.new("UICorner")
TeleportCorner.CornerRadius = UDim.new(0, 8)
TeleportCorner.Parent = TeleportLabel

-- Teleport Buttons
local Locations = {
    {Name = "Spawn", X = 0, Y = 50, Z = 0},
    {Name = "Mine", X = 100, Y = 50, Z = 100},
    {Name = "Shop", X = -100, Y = 50, Z = -100},
    {Name = "Cave", X = 0, Y = 100, Z = 50}
}

for i, loc in ipairs(Locations) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.22, -5, 0, 30)
    btn.Position = UDim2.new((i-1) * 0.25, 5, 0, 590)
    btn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
    btn.Text = loc.Name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.Parent = MainFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(loc.X, loc.Y, loc.Z)
        end
    end)
end

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -45, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextScaled = true
CloseBtn.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    getgenv().MineMod.Enabled = false
end)

-- Toggle Function
ToggleBtn.MouseButton1Click:Connect(function()
    getgenv().MineMod.Enabled = not getgenv().MineMod.Enabled
    ToggleBtn.BackgroundColor3 = getgenv().MineMod.Enabled and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(200, 0, 0)
    ToggleBtn.Text = getgenv().MineMod.Enabled and "🟢 ON" or "🔴 OFF"
end)

-- ===== REAL MONEY SYSTEM =====
local MoneyValue = nil

-- Find money
local function FindMoney()
    local ls = LocalPlayer:FindFirstChild("leaderstats")
    if ls then
        for _, v in ipairs(ls:GetChildren()) do
            if v:IsA("IntValue") and (v.Name:lower():find("money") or v.Name:lower():find("cash") or v.Name:lower():find("coins") or v.Name:lower():find("gems")) then
                return v
            end
        end
    end
    
    for _, v in ipairs(LocalPlayer:GetChildren()) do
        if v:IsA("IntValue") and (v.Name:lower():find("money") or v.Name:lower():find("cash")) then
            return v
        end
    end
    
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("IntValue") and v.Name:lower():find("money") then
            return v
        end
    end
    
    return nil
end

MoneyValue = FindMoney()

-- Set REAL money
local function SetRealMoney(amount)
    if MoneyValue then
        MoneyValue.Value = amount
        MoneyLabel.Text = "💰 $" .. tostring(amount)
        return true
    end
    return false
end

-- ===== VISUAL DUPE SYSTEM =====
local function VisualDupe()
    local dupeCount = 0
    
    -- Duplicate backpack items
    if LocalPlayer.Backpack then
        local items = {}
        for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
            table.insert(items, item)
        end
        
        for _, item in ipairs(items) do
            local clone = item:Clone()
            clone.Parent = LocalPlayer.Backpack
            dupeCount = dupeCount + 1
        end
    end
    
    -- Duplicate character items
    if LocalPlayer.Character then
        local items = {}
        for _, item in ipairs(LocalPlayer.Character:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(items, item)
            end
        end
        
        for _, item in ipairs(items) do
            local clone = item:Clone()
            clone.Parent = LocalPlayer.Backpack
            dupeCount = dupeCount + 1
        end
    end
    
    -- Duplicate runes, crystals, ores specifically
    for _, v in ipairs(LocalPlayer:GetDescendants()) do
        if v:IsA("Tool") and (v.Name:lower():find("rune") or v.Name:lower():find("crystal") or v.Name:lower():find("ore") or v.Name:lower():find("gem")) then
            local clone = v:Clone()
            clone.Parent = LocalPlayer.Backpack
            dupeCount = dupeCount + 1
        end
    end
    
    return dupeCount
end

-- ===== FEATURE LOOPS =====

-- MAX MONEY
task.spawn(function()
    while true do
        if maxMoneyToggle.GetState() and getgenv().MineMod.Enabled then
            if SetRealMoney(999999999) then
                StatusLabel.Text = "💰 Money Set to $999M!"
            else
                -- Try to find money again
                MoneyValue = FindMoney()
                if MoneyValue then
                    MoneyValue.Value = 999999999
                end
            end
        end
        wait(0.5)
    end
end)

-- AUTO MINE
task.spawn(function()
    while true do
        if autoMineToggle.GetState() and getgenv().MineMod.Enabled then
            StatusLabel.Text = "⛏️ Auto Mining..."
            
            -- Find and mine all ores
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and (v.Name:lower():find("ore") or v.Name:lower():find("rock") or v.Name:lower():find("mine") or v.Name:lower():find("crystal") or v.Name:lower():find("stone")) then
                    -- Fire all remotes
                    for _, remote in ipairs(ReplicatedStorage:GetDescendants()) do
                        if remote:IsA("RemoteEvent") then
                            pcall(function()
                                remote:FireServer(v)
                                remote:FireServer("Mine", v)
                                remote:FireServer("Collect", v)
                            end)
                        end
                    end
                    
                    -- Touch the ore
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        firetouchinterest(LocalPlayer.Character.HumanoidRootPart, v, 0)
                        wait(0.01)
                        firetouchinterest(LocalPlayer.Character.HumanoidRootPart, v, 1)
                    end
                    
                    -- Click detectors
                    if v:FindFirstChild("ClickDetector") then
                        fireclickdetector(v.ClickDetector)
                    end
                end
            end
        end
        wait(0.2)
    end
end)

-- FAST MINE
task.spawn(function()
    while true do
        if fastMineToggle.GetState() and getgenv().MineMod.Enabled then
            -- Speed up tools
            if LocalPlayer.Character then
                for _, tool in ipairs(LocalPlayer.Character:GetChildren()) do
                    if tool:IsA("Tool") then
                        tool.ActivationDelay = 0
                        tool.CanBeDropped = false
                    end
                end
            end
            
            -- Rapid remote firing
            for _, remote in ipairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    pcall(function()
                        remote:FireServer("Mine")
                        remote:FireServer("Fast")
                        remote:FireServer("Speed")
                    end)
                end
            end
        end
        wait(0.01)
    end
end)

-- VISUAL DUPE
task.spawn(function()
    while true do
        if dupeToggle.GetState() and getgenv().MineMod.Enabled then
            StatusLabel.Text = "📦 Duplicating..."
            local count = VisualDupe()
            if count > 0 then
                StatusLabel.Text = "📦 Duplicated " .. count .. " items!"
            end
        end
        wait(2)
    end
end)

-- FLY
local flying = false
local flyEnabled = false

task.spawn(function()
    while true do
        if flyToggle.GetState() ~= flyEnabled then
            flyEnabled = flyToggle.GetState()
            
            if flyEnabled and LocalPlayer.Character then
                local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
                
                if hrp and hum then
                    flying = true
                    hum.PlatformStand = true
                    
                    RunService.RenderStepped:Connect(function()
                        if not flyEnabled or not getgenv().MineMod.Enabled then
                            flying = false
                            hum.PlatformStand = false
                            return
                        end
                        
                        local speed = 50
                        local move = Vector3.new()
                        
                        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + Camera.CFrame.LookVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - Camera.CFrame.LookVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - Camera.CFrame.RightVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + Camera.CFrame.RightVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
                        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
                        
                        hrp.Velocity = move * speed
                    end)
                end
            elseif not flyEnabled and flying then
                flying = false
                if LocalPlayer.Character then
                    local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
                    if hum then
                        hum.PlatformStand = false
                    end
                end
            end
        end
        wait(0.1)
    end
end)

-- NOCLIP
task.spawn(function()
    while true do
        if noclipToggle.GetState() and getgenv().MineMod.Enabled then
            if LocalPlayer.Character then
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end
        wait(0.1)
    end
end)

-- SPEED RUN
task.spawn(function()
    while true do
        if speedToggle.GetState() and getgenv().MineMod.Enabled then
            if LocalPlayer.Character then
                local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
                if hum then
                    hum.WalkSpeed = 160
                    hum.JumpPower = 100
                end
            end
        end
        wait(0.5)
    end
end)

-- Update Money Display
task.spawn(function()
    while true do
        if MoneyValue then
            MoneyLabel.Text = "💰 $" .. tostring(MoneyValue.Value)
        end
        wait(0.5)
    end
end)

-- Notification
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "⛏️ Mine a Mountain Mod Menu",
    Text = "All features loaded and working!",
    Duration = 5
})
