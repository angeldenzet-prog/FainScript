-- FainScript | Project Remastered
-- Mobile GUI for Delta

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

-- Remove an older copy
pcall(function()
    local old = (gethui and gethui()) or game:GetService("CoreGui")
    local existing = old:FindFirstChild("FainScript")
    if existing then
        existing:Destroy()
    end
end)

local GUI = Instance.new("ScreenGui")
GUI.Name = "FainScript"
GUI.ResetOnSpawn = false

local parented = pcall(function()
    GUI.Parent = gethui()
end)

if not parented or not GUI.Parent then
    pcall(function()
        GUI.Parent = game:GetService("CoreGui")
    end)
end

if not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Parent = GUI
Main.Size = UDim2.new(0, 260, 0, 370)
Main.Position = UDim2.new(0.5, -130, 0.5, -185)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.Active = true
Main.Draggable = true

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(255, 190, 0)
Title.Text = "FAINSCRIPT | PROJECT REMASTERED"
Title.TextColor3 = Color3.new(0, 0, 0)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14

local Open = Instance.new("TextButton")
Open.Parent = GUI
Open.Size = UDim2.new(0, 55, 0, 55)
Open.Position = UDim2.new(0, 15, 0.5, 0)
Open.Text = "PR"
Open.TextSize = 20
Open.Font = Enum.Font.GothamBold
Open.BackgroundColor3 = Color3.fromRGB(255, 190, 0)
Open.TextColor3 = Color3.new(0, 0, 0)
Open.Visible = false

local function Button(name, callback, y)
    local B = Instance.new("TextButton")
    B.Parent = Main
    B.Size = UDim2.new(0.9, 0, 0, 30)
    B.Position = UDim2.new(0.05, 0, 0, y)
    B.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    B.TextColor3 = Color3.new(1, 1, 1)
    B.Text = name
    B.TextSize = 14
    B.Font = Enum.Font.GothamBold
    Instance.new("UICorner", B)
    B.MouseButton1Click:Connect(function()
        callback(B)
    end)
    return B
end

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

Button("HIDE MENU", function()
    Main.Visible = false
    Open.Visible = true
end, 48)

-- Infinite Jump
local Jump = false

Button("INFINITE JUMP: OFF", function(button)
    Jump = not Jump
    button.Text = Jump and "INFINITE JUMP: ON" or "INFINITE JUMP: OFF"
end, 88)

UIS.JumpRequest:Connect(function()
    if Jump then
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Speed
local Speed = false

Button("SPEED: OFF", function(button)
    Speed = not Speed
    button.Text = Speed and "SPEED: ON" or "SPEED: OFF"

    if not Speed then
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = 16
        end
    end
end, 128)

RunService.Heartbeat:Connect(function()
    if Speed then
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = 32
        end
    end
end)

-- Noclip
local Noclip = false

Button("NOCLIP: OFF", function(button)
    Noclip = not Noclip
    button.Text = Noclip and "NOCLIP: ON" or "NOCLIP: OFF"
end, 168)

RunService.Stepped:Connect(function()
    local char = Player.Character
    if char then
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                if Noclip then
                    v.CanCollide = false
                end
            end
        end
    end
end)

-- Auto Attack
local Attack = false

Button("AUTO ATTACK: OFF", function(button)
    Attack = not Attack
    button.Text = Attack and "AUTO ATTACK: ON" or "AUTO ATTACK: OFF"
end, 208)

task.spawn(function()
    while GUI.Parent do
        task.wait(0.3)

        if Attack then
            local char = Player.Character
            local tool = char and char:FindFirstChildOfClass("Tool")

            if tool then
                pcall(function()
                    tool:Activate()
                end)
            end
        end
    end
end)

-- Player ESP
local ESP = false

local function ApplyESP(character)
    if not character then return end

    local old = character:FindFirstChild("PR_Highlight")

    if ESP and not old then
        local h = Instance.new("Highlight")
        h.Name = "PR_Highlight"
        h.FillColor = Color3.fromRGB(255, 190, 0)
        h.OutlineColor = Color3.new(1, 1, 1)
        h.Parent = character

    elseif not ESP and old then
        old:Destroy()
    end
end

Button("PLAYER ESP: OFF", function(button)
    ESP = not ESP
    button.Text = ESP and "PLAYER ESP: ON" or "PLAYER ESP: OFF"

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player then
            ApplyESP(p.Character)
        end
    end
end, 248)

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function(character)
        task.wait(1)
        if ESP then
            ApplyESP(character)
        end
    end)
end)

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= Player then
        p.CharacterAdded:Connect(function(character)
            task.wait(1)
            if ESP then
                ApplyESP(character)
            end
        end)
    end
end

-- Close Script
Button("CLOSE SCRIPT", function()
    GUI:Destroy()
end, 288)

print("FAINSCRIPT | PROJECT REMASTERED LOADED")
