local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local AimbotEnabled = true
local EspEnabled = false
local Smoothness = 0.15

if CoreGui:FindFirstChild("TrollzHubV2") then
    CoreGui.TrollzHubV2:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TrollzHubV2"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Круглая иконка "Z"
local ToggleIcon = Instance.new("TextButton")
ToggleIcon.Name = "ToggleIcon"
ToggleIcon.Parent = ScreenGui
ToggleIcon.BackgroundColor3 = Color3.fromRGB(33, 150, 243)
ToggleIcon.Position = UDim2.new(0.05, 0, 0.15, 0)
ToggleIcon.Size = UDim2.new(0, 50, 0, 50)
ToggleIcon.Font = Enum.Font.GothamBold
ToggleIcon.Text = "Z"
ToggleIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleIcon.TextSize = 24
ToggleIcon.Active = true
ToggleIcon.Draggable = true

local IconCorner = Instance.new("UICorner")
IconCorner.CornerRadius = UDim.new(1, 0)
IconCorner.Parent = ToggleIcon

-- Главное меню zelix40k
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(23, 26, 33)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.25, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 420, 0, 230)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 15)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "zelix40k"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 24

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(43, 47, 56)
CloseBtn.Position = UDim2.new(0.05, 0, 0.32, 0)
CloseBtn.Size = UDim2.new(0, 380, 0, 35)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "HIDE MENU"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

local ToggleAimBtn = Instance.new("TextButton")
ToggleAimBtn.Parent = MainFrame
ToggleAimBtn.BackgroundColor3 = Color3.fromRGB(33, 150, 243)
ToggleAimBtn.Position = UDim2.new(0.05, 0, 0.52, 0)
ToggleAimBtn.Size = UDim2.new(0, 380, 0, 40)
ToggleAimBtn.Font = Enum.Font.GothamBold
ToggleAimBtn.Text = "Aimbot: ON (Smooth)"
ToggleAimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleAimBtn.TextSize = 15

local AimCorner = Instance.new("UICorner")
AimCorner.CornerRadius = UDim.new(0, 6)
AimCorner.Parent = ToggleAimBtn

local ToggleEspBtn = Instance.new("TextButton")
ToggleEspBtn.Parent = MainFrame
ToggleEspBtn.BackgroundColor3 = Color3.fromRGB(53, 57, 66)
ToggleEspBtn.Position = UDim2.new(0.05, 0, 0.74, 0)
ToggleEspBtn.Size = UDim2.new(0, 380, 0, 40)
ToggleEspBtn.Font = Enum.Font.GothamBold
ToggleEspBtn.Text = "WH / ESP: OFF"
ToggleEspBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleEspBtn.TextSize = 15

local EspCorner = Instance.new("UICorner")
EspCorner.CornerRadius = UDim.new(0, 6)
EspCorner.Parent = ToggleEspBtn

-- Скрытие и показ меню
ToggleIcon.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- Поиск ближайшего игрока
local function GetClosestPlayerToCrosshair()
    local ClosestTarget = nil
    local MaxDistance = math.huge
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local ScreenPos, OnScreen = Camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
            if OnScreen then
                local MousePos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                local Distance = (Vector2.new(ScreenPos.X, ScreenPos.Y) - MousePos).Magnitude
                if Distance < MaxDistance then
                    MaxDistance = Distance
                    ClosestTarget = player
                end
            end
        end
    end
    return ClosestTarget
end

-- Создание рамок ВХ
local EspObjects = {}

local function CreateDrawingEsp(player)
    if player == LocalPlayer then return end
    
    local box = Drawing.new("Square")
    box.Visible = false
    box.Color = Color3.fromRGB(255, 0, 0)
    box.Thickness = 2
    box.Filled = false
    
    EspObjects[player] = box
    
    player.AncestryChanged:Connect(function()
        if not player:IsDescendantOf(game) then
            box:Remove()
            EspObjects[player] = nil
        end
    end)
end

for _, p in pairs(Players:GetPlayers()) do CreateDrawingEsp(p) end
Players.PlayerAdded:Connect(CreateDrawingEsp)
Players.PlayerRemoving:Connect(function(p)
    if EspObjects[p] then
        EspObjects[p]:Remove()
        EspObjects[p] = nil
    end
end)

-- Цикл обновлений
RunService.RenderStepped:Connect(function()
    if AimbotEnabled then
        local Target = GetClosestPlayerToCrosshair()
        if Target and Target.Character and Target.Character:FindFirstChild("Head") then
            local TargetCFrame = CFrame.new(Camera.CFrame.Position, Target.Character.Head.Position)
            Camera.CFrame = Camera.CFrame:Lerp(TargetCFrame, Smoothness)
        end
    end
    
    for player, box in pairs(EspObjects) do
        if EspEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local root = player.Character.HumanoidRootPart
            local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
            
            if onScreen then
                local head = player.Character:FindFirstChild("Head")
                local headPos = Camera:WorldToViewportPoint(head and head.Position or root.Position + Vector3.new(0, 2, 0))
                local legPos = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
                
                local height = math.abs(headPos.Y - legPos.Y)
                local width = height / 1.5
                
                box.Size = Vector2.new(width, height)
                box.Position = Vector2.new(screenPos.X - width / 2, screenPos.Y - height / 2)
                box.Visible = true
            else
                box.Visible = false
            end
        else
            box.Visible = false
        end
    end
end)

ToggleAimBtn.MouseButton1Click:Connect(function()
    AimbotEnabled = not AimbotEnabled
    if AimbotEnabled then
        ToggleAimBtn.Text = "Aimbot: ON (Smooth)"
        ToggleAimBtn.BackgroundColor3 = Color3.fromRGB(33, 150, 243)
    else
        ToggleAimBtn.Text = "Aimbot: OFF"
        ToggleAimBtn.BackgroundColor3 = Color3.fromRGB(53, 57, 66)
    end
end)

ToggleEspBtn.MouseButton1Click:Connect(function()
    EspEnabled = not EspEnabled
    if EspEnabled then
        ToggleEspBtn.Text = "WH / ESP: ON"
        ToggleEspBtn.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
    else
        ToggleEspBtn.Text = "WH / ESP: OFF"
        ToggleEspBtn.BackgroundColor3 = Color3.fromRGB(53, 57, 66)
    end
end)
