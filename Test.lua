-- ===== НАСТРОЙКИ =====
local PASSWORD = "1234554321"
local WELCOME_TEXT = "Welcome ZiroWill script"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local playerGui = player:WaitForChild("PlayerGui")

-- ===== FPS COUNTER =====
local frames = 0
local fps = 0
local lastTime = tick()
RunService.RenderStepped:Connect(function()
    frames = frames + 1
    if tick() - lastTime >= 1 then
        fps = frames
        frames = 0
        lastTime = tick()
    end
end)

-- ===== GUI =====
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ZiroWillHub"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(0, 120, 0, 30)
fpsLabel.Position = UDim2.new(0.5, -60, 0, 10)
fpsLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
fpsLabel.BackgroundTransparency = 0.5
fpsLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
fpsLabel.Text = "FPS: 60"
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextSize = 14
fpsLabel.Parent = screenGui
Instance.new("UICorner", fpsLabel).CornerRadius = UDim.new(0, 6)

RunService.RenderStepped:Connect(function()
    fpsLabel.Text = "FPS: " .. fps
    if fps >= 60 then fpsLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
    elseif fps >= 30 then fpsLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
    else fpsLabel.TextColor3 = Color3.fromRGB(255, 50, 50) end
end)

-- ===== ОКНО ПАРОЛЯ =====
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
overlay.BackgroundTransparency = 0.4
overlay.BorderSizePixel = 0
overlay.Parent = screenGui

local authFrame = Instance.new("Frame")
authFrame.Size = UDim2.new(0, 320, 0, 200)
authFrame.Position = UDim2.new(0.5, -160, 0.5, -100)
authFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
authFrame.BorderSizePixel = 0
authFrame.Parent = screenGui
Instance.new("UICorner", authFrame).CornerRadius = UDim.new(0, 10)

local authStroke = Instance.new("UIStroke")
authStroke.Color = Color3.fromRGB(0, 170, 255)
authStroke.Thickness = 1
authStroke.Transparency = 0.5
authStroke.Parent = authFrame

local authTitle = Instance.new("TextLabel")
authTitle.Size = UDim2.new(1, -20, 0, 40)
authTitle.Position = UDim2.new(0, 10, 0, 10)
authTitle.BackgroundTransparency = 1
authTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
authTitle.Text = "🔒 ZiroWill Auth"
authTitle.Font = Enum.Font.GothamBold
authTitle.TextSize = 18
authTitle.Parent = authFrame

local authInput = Instance.new("TextBox")
authInput.Size = UDim2.new(1, -40, 0, 40)
authInput.Position = UDim2.new(0, 20, 0, 60)
authInput.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
authInput.TextColor3 = Color3.fromRGB(255, 255, 255)
authInput.PlaceholderText = "Enter key..."
authInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
authInput.Text = ""
authInput.Font = Enum.Font.Gotham
authInput.TextSize = 14
authInput.ClearTextOnFocus = false
authInput.Parent = authFrame
Instance.new("UICorner", authInput).CornerRadius = UDim.new(0, 6)

local authBtn = Instance.new("TextButton")
authBtn.Size = UDim2.new(1, -40, 0, 40)
authBtn.Position = UDim2.new(0, 20, 0, 120)
authBtn.BackgroundColor3 = Color3.fromRGB(0, 130, 200)
authBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
authBtn.Text = "Continue"
authBtn.Font = Enum.Font.GothamBold
authBtn.TextSize = 15
authBtn.Parent = authFrame
Instance.new("UICorner", authBtn).CornerRadius = UDim.new(0, 6)

local authStatus = Instance.new("TextLabel")
authStatus.Size = UDim2.new(1, -40, 0, 20)
authStatus.Position = UDim2.new(0, 20, 0, 170)
authStatus.BackgroundTransparency = 1
authStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
authStatus.Text = ""
authStatus.Font = Enum.Font.Gotham
authStatus.TextSize = 12
authStatus.Parent = authFrame

-- ===== МЕНЮ =====
local menuFrame = Instance.new("Frame")
menuFrame.Size = UDim2.new(0, 520, 0, 380)
menuFrame.Position = UDim2.new(0.5, -260, 0.5, -190)
menuFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
menuFrame.BackgroundTransparency = 0.1
menuFrame.BorderSizePixel = 0
menuFrame.Visible = false
menuFrame.ClipsDescendants = true
menuFrame.Parent = screenGui
Instance.new("UICorner", menuFrame).CornerRadius = UDim.new(0, 8)

local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(60, 60, 70)
menuStroke.Thickness = 1
menuStroke.Parent = menuFrame

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 35)
topBar.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
topBar.BorderSizePixel = 0
topBar.Parent = menuFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 8)

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -60, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.Text = "  ZiroWill Hub  |  MM2 Edition"
titleText.Font = Enum.Font.GothamBold
titleText.TextSize = 13
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = topBar

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 60, 0, 60)
toggleBtn.Position = UDim2.new(0, 20, 0.5, -30)
toggleBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
toggleBtn.BorderSizePixel = 0
toggleBtn.Text = ""
toggleBtn.Visible = false
toggleBtn.Parent = screenGui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)

local hole = Instance.new("Frame")
hole.Size = UDim2.new(0, 35, 0, 35)
hole.Position = UDim2.new(0.5, -17.5, 0.5, -17.5)
hole.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
hole.BorderSizePixel = 0
hole.Parent = toggleBtn
Instance.new("UICorner", hole).CornerRadius = UDim.new(1, 0)

toggleBtn.MouseButton1Click:Connect(function()
    menuFrame.Visible = not menuFrame.Visible
end)

-- Сайдбар
local sideBar = Instance.new("Frame")
sideBar.Size = UDim2.new(0, 140, 1, -35)
sideBar.Position = UDim2.new(0, 0, 0, 35)
sideBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
sideBar.BorderSizePixel = 0
sideBar.Parent = menuFrame

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 2)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sideBar

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1, -140, 1, -35)
contentFrame.Position = UDim2.new(0, 140, 0, 35)
contentFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
contentFrame.BorderSizePixel = 0
contentFrame.Parent = menuFrame

local contentScroll = Instance.new("ScrollingFrame")
contentScroll.Size = UDim2.new(1, 0, 1, 0)
contentScroll.BackgroundTransparency = 1
contentScroll.BorderSizePixel = 0
contentScroll.ScrollBarThickness = 2
contentScroll.ScrollBarImageColor3 = Color3.fromRGB(0, 170, 255)
contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
contentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
contentScroll.Parent = contentFrame

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 4)
contentLayout.Parent = contentScroll

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingLeft = UDim.new(0, 10)
contentPadding.PaddingRight = UDim.new(0, 10)
contentPadding.PaddingTop = UDim.new(0, 10)
contentPadding.Parent = contentScroll

-- Вкладки
local tabs = {}
local currentTab = nil

local function createTab(name, icon)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.Text = "  " .. (icon or "") .. "  " .. name
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = sideBar

    local tab = { button = btn, name = name, content = {} }
    table.insert(tabs, tab)

    btn.MouseButton1Click:Connect(function()
        for _, t in ipairs(tabs) do
            t.button.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
            t.button.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        btn.TextColor3 = Color3.fromRGB(0, 170, 255)
        currentTab = tab
        for _, child in ipairs(contentScroll:GetChildren()) do
            if child:IsA("Frame") or child:IsA("TextLabel") or child:IsA("ScrollingFrame") or child:IsA("TextBox") then child.Visible = false end
        end
        for _, item in ipairs(tab.content) do item.Visible = true end
    end)

    return tab
end

local function addToTab(tab, element)
    element.Visible = false
    element.Parent = contentScroll
    table.insert(tab.content, element)
    return element
end

-- UI Компоненты
local function makeCategoryLabel(tab, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 24)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(0, 170, 255)
    lbl.Text = text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    addToTab(tab, lbl)
end

local function makeToggle(tab, text, default, callback)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 32)
    f.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    f.BorderSizePixel = 0
    addToTab(tab, f)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -50, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Text = text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = f

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0, 30, 0, 16)
    bg.Position = UDim2.new(1, -40, 0.5, -8)
    bg.BackgroundColor3 = default and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(60, 60, 70)
    bg.BorderSizePixel = 0
    bg.Parent = f
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = default and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = bg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local isOn = default
    local click = Instance.new("TextButton")
    click.Size = UDim2.new(1, 0, 1, 0)
    click.BackgroundTransparency = 1
    click.Text = ""
    click.Parent = f

    click.MouseButton1Click:Connect(function()
        isOn = not isOn
        TweenService:Create(bg, TweenInfo.new(0.2), { BackgroundColor3 = isOn and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(60, 60, 70) }):Play()
        TweenService:Create(knob, TweenInfo.new(0.2), { Position = isOn and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6) }):Play()
        if callback then callback(isOn) end
    end)
end

local function makeButton(tab, text, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = color or Color3.fromRGB(35, 35, 40)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    addToTab(tab, btn)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function makeInfo(tab, text, color, height)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, height or 40)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = color or Color3.fromRGB(150, 150, 150)
    lbl.Text = text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextWrapped = true
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextYAlignment = Enum.TextYAlignment.Top
    addToTab(tab, lbl)
    return lbl
end

local function makeSlider(tab, text, min, max, default, callback)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 50)
    f.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    f.BorderSizePixel = 0
    addToTab(tab, f)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -20, 0, 20)
    lbl.Position = UDim2.new(0, 10, 0, 5)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Text = text .. ": " .. default
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = f

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -20, 0, 4)
    barBg.Position = UDim2.new(0, 10, 0, 35)
    barBg.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    barBg.BorderSizePixel = 0
    barBg.Parent = f
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    barFill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg
    Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = UDim2.new((default - min) / (max - min), -6, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Parent = barBg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    barBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local relX = math.clamp((input.Position.X - barBg.AbsolutePosition.X) / barBg.AbsoluteSize.X, 0, 1)
            local val = math.floor(min + (max - min) * relX)
            barFill.Size = UDim2.new(relX, 0, 1, 0)
            knob.Position = UDim2.new(relX, -6, 0.5, -6)
            lbl.Text = text .. ": " .. val
            if callback then callback(val) end
        end
    end)
end

-- ===== ОСНОВНЫЕ ФУНКЦИИ =====
local espEnabled = false
local espHighlights = {}
local function updateESP()
    for plr, hl in pairs(espHighlights) do
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if espEnabled and char and hum and hum.Health > 0 then
            hl.Adornee = char
            hl.Parent = char
            hl.Enabled = true
        else
            hl.Enabled = false
        end
    end
end
RunService.Heartbeat:Connect(updateESP)

for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= player then
        local hl = Instance.new("Highlight")
        hl.FillColor = Color3.fromRGB(255, 60, 60)
        hl.FillTransparency = 0.5
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        espHighlights[plr] = hl
    end
end

Players.PlayerAdded:Connect(function(plr)
    if plr ~= player then
        local hl = Instance.new("Highlight")
        hl.FillColor = Color3.fromRGB(255, 60, 60)
        hl.FillTransparency = 0.5
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        espHighlights[plr] = hl
    end
end)

local fovValue = 70
local stretchEnabled = false
RunService.RenderStepped:Connect(function() 
    if stretchEnabled then 
        camera.FieldOfView = fovValue 
    end 
end)

local speedEnabled = false
local walkSpeedValue = 16
local function applySpeed()
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then 
        hum.WalkSpeed = speedEnabled and walkSpeedValue or 16 
    end
end

local jumpEnabled = false
local jumpPowerValue = 50
local function applyJump()
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then 
        hum.UseJumpPower = true 
        hum.JumpPower = jumpEnabled and jumpPowerValue or 50 
    end
end

local flyEnabled = false
local flySpeed = 50
local flyConn
local alignPos, alignOri, flyAttachment

local function startFly()
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    
    hum.PlatformStand = true
    flyAttachment = Instance.new("Attachment", hrp)
    
    alignPos = Instance.new("AlignPosition", hrp)
    alignPos.Mode = Enum.PositionAlignmentMode.OneAttachment
    alignPos.Attachment0 = flyAttachment
    alignPos.Position = hrp.Position
    alignPos.MaxForce = 50000
    alignPos.MaxVelocity = flySpeed
    alignPos.Responsiveness = 20
    
    alignOri = Instance.new("AlignOrientation", hrp)
    alignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
    alignOri.Attachment0 = flyAttachment
    alignOri.MaxTorque = 50000
    alignOri.Responsiveness = 20
    
    flyConn = RunService.RenderStepped:Connect(function(dt)
        if not flyEnabled then return end
        local c = player.Character
        local root = c and c:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local cam = workspace.CurrentCamera
        local moveDir = Vector3.zero
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir -= Vector3.new(0, 1, 0) end
        
        local targetPos = root.Position
        if moveDir.Magnitude > 0 then
            moveDir = moveDir.Unit
            targetPos = root.Position + moveDir * flySpeed * dt
            alignOri.CFrame = CFrame.new(root.Position, root.Position + moveDir) * CFrame.Angles(math.rad(-75), 0, 0)
        else
            alignOri.CFrame = CFrame.new(root.Position, root.Position + cam.CFrame.LookVector)
        end
        alignPos.Position = targetPos
    end)
end

local function stopFly()
    flyEnabled = false
    if flyConn then flyConn:Disconnect() end
    if alignPos then alignPos:Destroy() end
    if alignOri then alignOri:Destroy() end
    if flyAttachment then flyAttachment:Destroy() end
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
end

local noclipEnabled = false
RunService.Stepped:Connect(function()
    if noclipEnabled and player.Character then
        for _, part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

local infJumpEnabled = false
UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled then
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

local fullbrightEnabled = false
local light = Instance.new("PointLight")
light.Parent = camera
light.Brightness = 0
local function toggleFullbright(v)
    fullbrightEnabled = v
    if v then 
        light.Brightness = 3 
        light.Range = 60 
    else 
        light.Brightness = 0 
    end
end

local clickTPEnabled = false
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if clickTPEnabled and input.UserInputType == Enum.UserInputType.MouseButton1 then
        local mouse = UserInputService:GetMouseLocation()
        local ray = camera:ViewportPointToRay(mouse.X, mouse.Y)
        local params = RaycastParams.new()
        params.FilterDescendantsInstances = {player.Character}
        local result = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
        if result then player.Character.HumanoidRootPart.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0)) end
    end
end)

local flingEnabled = false
local flingConn
local function startFling()
    if flingConn then flingConn:Disconnect() end
    flingConn = RunService.Heartbeat:Connect(function()
        if not flingEnabled then return end
        local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local vel = hrp.Velocity
            hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
            RunService.RenderStepped:Wait()
            hrp.Velocity = vel
            RunService.Stepped:Wait()
            hrp.Velocity = vel + Vector3.new(0, 0.1, 0)
        end
    end)
end
local function stopFling()
    flingEnabled = false
    if flingConn then flingConn:Disconnect() end
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.Velocity = Vector3.new(0, 0, 0) end
end

local auraEnabled = false
local auraObjects = {}
local function startAura()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local fire = Instance.new("Fire", hrp)
    fire.Size = 10
    table.insert(auraObjects, fire)
    local att = Instance.new("Attachment", hrp)
    local emit = Instance.new("ParticleEmitter", att)
    emit.Texture = "rbxassetid://284205403"
    emit.Rate = 100
    emit.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 200, 0))
    table.insert(auraObjects, att)
    table.insert(auraObjects, emit)
end
local function stopAura()
    auraEnabled = false
    for _, obj in ipairs(auraObjects) do if obj then obj:Destroy() end end
    auraObjects = {}
end

local blueSkinEnabled = false
local blueObjects = {}
local savedColors = {}
local function startBlueSkin()
    local char = player.Character
    if not char then return end
    savedColors = {}
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            savedColors[part] = { Color = part.Color, Material = part.Material }
            if part.Name == "Head" or part.Name == "Left Arm" or part.Name == "Right Arm" or part.Name == "Left Hand" or part.Name == "Right Hand" then
                part.Color = Color3.fromRGB(255, 224, 189)
            else
                part.Color = Color3.fromRGB(20, 20, 35)
            end
            part.Material = Enum.Material.SmoothPlastic
        end
    end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        local l = Instance.new("PointLight", hrp)
        l.Color = Color3.fromRGB(0, 150, 255)
        l.Range = 15 
        l.Brightness = 3
        table.insert(blueObjects, l)
        local att = Instance.new("Attachment", hrp)
        local emit = Instance.new("ParticleEmitter", att)
        emit.Texture = "rbxassetid://243098098"
        emit.Rate = 50
        emit.Color = ColorSequence.new(Color3.fromRGB(0, 150, 255), Color3.fromRGB(0, 255, 255))
        table.insert(blueObjects, att)
        table.insert(blueObjects, emit)
        local hl = Instance.new("Highlight", char)
        hl.FillColor = Color3.fromRGB(0, 100, 255)
        hl.FillTransparency = 0.7
        hl.OutlineColor = Color3.fromRGB(0, 200, 255)
        table.insert(blueObjects, hl)
    end
end
local function stopBlueSkin()
    blueSkinEnabled = false
    for _, obj in ipairs(blueObjects) do if obj then obj:Destroy() end end
    blueObjects = {}
    for part, data in pairs(savedColors) do
        if part and part.Parent then
            part.Color = data.Color
            part.Material = data.Material
        end
    end
    savedColors = {}
end

local function flingAll()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local bv = Instance.new("BodyVelocity", hrp)
                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bv.Velocity = Vector3.new(math.random(-50000,50000), 50000, math.random(-50000,50000))
                game:GetService("Debris"):AddItem(bv, 0.5)
            end
        end
    end
end

local function teleportToPlayer(name)
    local target = Players:FindFirstChild(name)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local myHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if myHrp then myHrp.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3) end
    end
end

local function copySkin(name)
    local target = Players:FindFirstChild(name)
    if not target or not target.Character then return end
    local myChar = player.Character
    local targetChar = target.Character
    if not myChar then return end
    for _, part in ipairs(myChar:GetDescendants()) do
        if part:IsA("BasePart") then
            local tPart = targetChar:FindFirstChild(part.Name)
            if tPart and tPart:IsA("BasePart") then
                part.Color = tPart.Color 
                part.Material = tPart.Material
            end
        end
    end
    for _, acc in ipairs(myChar:GetChildren()) do if acc:IsA("Accessory") then acc:Destroy() end end
    for _, acc in ipairs(targetChar:GetChildren()) do if acc:IsA("Accessory") then acc:Clone().Parent = myChar end end
    local myShirt = myChar:FindFirstChild("Shirt") 
    if myShirt then myShirt:Destroy() end
    local tShirt = targetChar:FindFirstChild("Shirt") 
    if tShirt then tShirt:Clone().Parent = myChar end
    local myPants = myChar:FindFirstChild("Pants") 
    if myPants then myPants:Destroy() end
    local tPants = targetChar:FindFirstChild("Pants") 
    if tPants then tPants:Clone().Parent = myChar end
end

-- ============================================
-- ===== MM2 ЛОГИКА =====
-- ============================================
local function getRole(plr)
    if not plr or not plr.Character then return "Innocent" end
    local char = plr.Character
    local bp = plr:FindFirstChild("Backpack")
    if char:FindFirstChild("Knife") or char:FindFirstChild("Dagger") or (bp and (bp:FindFirstChild("Knife") or bp:FindFirstChild("Dagger"))) then
        return "Murderer"
    end
    if char:FindFirstChild("Gun") or char:FindFirstChild("Revolver") or (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver"))) then
        return "Sheriff"
    end
    return "Innocent"
end

local mm2EspEnabled = false
local mm2EspObjects = {}

local function updateMM2ESP()
    for plr, objs in pairs(mm2EspObjects) do
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        
        if mm2EspEnabled and char and hum and hum.Health > 0 then
            local role = getRole(plr)
            local color = Color3.fromRGB(0, 255, 0)
            if role == "Murderer" then color = Color3.fromRGB(255, 0, 0) end
            if role == "Sheriff" then color = Color3.fromRGB(0, 150, 255) end
            
            if not objs.hl then
                objs.hl = Instance.new("Highlight")
                objs.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                objs.hl.Parent = char
            end
            objs.hl.Adornee = char
            objs.hl.FillColor = color
            objs.hl.FillTransparency = 0.5
            objs.hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            objs.hl.Enabled = true
            
            if not objs.bg then
                objs.bg = Instance.new("BillboardGui")
                objs.bg.Size = UDim2.new(0, 100, 0, 30)
                objs.bg.StudsOffset = Vector3.new(0, 3, 0)
                objs.bg.AlwaysOnTop = true
                objs.bg.Parent = char
                
                objs.label = Instance.new("TextLabel")
                objs.label.Size = UDim2.new(1, 0, 1, 0)
                objs.label.BackgroundTransparency = 1
                objs.label.Font = Enum.Font.GothamBold
                objs.label.TextSize = 14
                objs.label.Parent = objs.bg
            end
            objs.bg.Adornee = char
            objs.bg.Enabled = true
            objs.label.Text = role
            objs.label.TextColor3 = color
        else
            if objs.hl then objs.hl.Enabled = false end
            if objs.bg then objs.bg.Enabled = false end
        end
    end
end
RunService.Heartbeat:Connect(updateMM2ESP)

for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= player then mm2EspObjects[plr] = {} end
end
Players.PlayerAdded:Connect(function(plr)
    if plr ~= player then mm2EspObjects[plr] = {} end
end)
Players.PlayerRemoving:Connect(function(plr)
    if mm2EspObjects[plr] then
        if mm2EspObjects[plr].hl then mm2EspObjects[plr].hl:Destroy() end
        if mm2EspObjects[plr].bg then mm2EspObjects[plr].bg:Destroy() end
        mm2EspObjects[plr] = nil
    end
end)

-- ESP на пистолет
local gunEspEnabled = false
local gunEspObjects = {}

local function updateGunESP()
    for _, obj in pairs(gunEspObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    gunEspObjects = {}

    if not gunEspEnabled then return end

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if (obj.Name == "Gun" or obj.Name == "Revolver") and (obj:IsA("BasePart") or obj:IsA("Tool")) then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 215, 0)
            hl.FillTransparency = 0.3
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Parent = obj
            hl.Adornee = obj
            hl.Enabled = true
            table.insert(gunEspObjects, hl)

            local bg = Instance.new("BillboardGui")
            bg.Size = UDim2.new(0, 100, 0, 30)
            bg.StudsOffset = Vector3.new(0, 2, 0)
            bg.AlwaysOnTop = true
            bg.Parent = obj
            
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.TextColor3 = Color3.fromRGB(255, 215, 0)
            lbl.Text = "GUN"
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 14
            lbl.Parent = bg
            table.insert(gunEspObjects, bg)
        end
    end
end

task.spawn(function()
    while true do
        task.wait(2)
        if gunEspEnabled then updateGunESP() end
    end
end)

-- Аимбот
local aimbotEnabled = false
local aimbotFOV = 1000

local function getMurderer()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and getRole(plr) == "Murderer" then
                return plr.Character
            end
        end
    end
    return nil
end

RunService.RenderStepped:Connect(function()
    if not aimbotEnabled then return end
    local murderer = getMurderer()
    if not murderer then return end
    local targetPart = murderer:FindFirstChild("Head") or murderer:FindFirstChild("HumanoidRootPart")
    if not targetPart then return end
    local myHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not myHrp then return end
    local distance = (myHrp.Position - targetPart.Position).Magnitude
    if distance > aimbotFOV then return end

    local ray = Ray.new(camera.CFrame.Position, (targetPart.Position - camera.CFrame.Position).Unit * distance)
    local hit, _ = Workspace:FindPartOnRayWithIgnoreList(ray, {player.Character})
    if hit and hit:IsDescendantOf(murderer) then
        local currentCF = camera.CFrame
        local targetCF = CFrame.new(currentCF.Position, targetPart.Position)
        camera.CFrame = currentCF:Lerp(targetCF, 0.2)
    end
end)

-- Авто-пистолет
local autoGunEnabled = false
local lastGunCheck = 0

RunService.Heartbeat:Connect(function()
    if not autoGunEnabled then return end
    if tick() - lastGunCheck < 1.5 then return end
    lastGunCheck = tick()
    
    local myChar = player.Character
    local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myHrp then return end
    
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if (obj.Name == "Gun" or obj.Name == "Revolver") and (obj:IsA("BasePart") or obj:IsA("Tool")) then
            local pos = obj.Position
            if pos and (myHrp.Position - pos).Magnitude < 1000 then
                myHrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
                pcall(function()
                    firetouchinterest(myHrp, obj, 0)
                    firetouchinterest(myHrp, obj, 1)
                end)
                break
            end
        end
    end
end)

-- Kill Aura (для Убийцы)
local killAuraEnabled = false
local killAuraRange = 15

RunService.Heartbeat:Connect(function()
    if not killAuraEnabled then return end
    local myChar = player.Character
    local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myHrp then return end
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 and (myHrp.Position - hrp.Position).Magnitude < killAuraRange then
                local myKnife = myChar:FindFirstChild("Knife") or myChar:FindFirstChild("Dagger")
                if myKnife then
                    pcall(function()
                        myKnife.Parent = plr.Character
                        task.wait(0.1)
                        myKnife.Parent = myChar
                    end)
                end
            end
        end
    end
end)

-- ============================================
-- ===== СБОРКА ВКЛАДОК =====
-- ============================================
local tabESP = createTab("ESP", "👁️")
local tabMain = createTab("Main", "🏠")
local tabPlayer = createTab("Player", "🏃")
local tabUtils = createTab("Utils", "🛠️")
local tabTroll = createTab("Troll", "😈")
local tabMM2 = createTab("MM2", "🔪")
local tabSettings = createTab("Settings", "⚙️")

-- ESP
makeCategoryLabel(tabESP, "Players")
makeToggle(tabESP, "Player ESP", false, function(v) espEnabled = v end)

-- Main
makeCategoryLabel(tabMain, "Camera & Visuals")
makeToggle(tabMain, "Stretch Screen", false, function(v) stretchEnabled = v if not v then camera.FieldOfView = 70 end end)
makeSlider(tabMain, "FOV", 30, 120, 70, function(v) fovValue = v if stretchEnabled then camera.FieldOfView = v end end)
makeToggle(tabMain, "Fullbright (Ночь)", false, toggleFullbright)

-- Player
makeCategoryLabel(tabPlayer, "Movement")
makeToggle(tabPlayer, "Speed Hack", false, function(v) speedEnabled = v applySpeed() end)
makeSlider(tabPlayer, "WalkSpeed", 16, 200, 16, function(v) walkSpeedValue = v applySpeed() end)
makeToggle(tabPlayer, "Jump Boost", false, function(v) jumpEnabled = v applyJump() end)
makeSlider(tabPlayer, "JumpPower", 50, 300, 50, function(v) jumpPowerValue = v applyJump() end)
makeCategoryLabel(tabPlayer, "Fly & Noclip")
makeToggle(tabPlayer, "Fly (Полёт)", false, function(v) flyEnabled = v if v then startFly() else stopFly() end end)
makeToggle(tabPlayer, "Noclip", false, function(v) noclipEnabled = v end)
makeToggle(tabPlayer, "Infinite Jump", false, function(v) infJumpEnabled = v end)
makeToggle(tabPlayer, "Click TP", false, function(v) clickTPEnabled = v end)

-- Utils
makeCategoryLabel(tabUtils, "Teleport & Skin")
local tpInput = Instance.new("TextBox")
tpInput.Size = UDim2.new(1, 0, 0, 30)
tpInput.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
tpInput.TextColor3 = Color3.fromRGB(255, 255, 255)
tpInput.PlaceholderText = "Введите ник игрока..."
tpInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
tpInput.Text = ""
tpInput.Font = Enum.Font.Gotham
tpInput.TextSize = 13
tpInput.ClearTextOnFocus = false
addToTab(tabUtils, tpInput)
Instance.new("UICorner", tpInput).CornerRadius = UDim.new(0, 6)
makeButton(tabUtils, "🚀 Телепорт к игроку", Color3.fromRGB(0, 130, 200), function() teleportToPlayer(tpInput.Text) end)
makeButton(tabUtils, "👕 Скопировать скин", Color3.fromRGB(100, 50, 150), function() copySkin(tpInput.Text) end)

local playerListFrame = Instance.new("ScrollingFrame")
playerListFrame.Size = UDim2.new(1, 0, 0, 200)
playerListFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
playerListFrame.BorderSizePixel = 0
playerListFrame.ScrollBarThickness = 2
playerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
playerListFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
addToTab(tabUtils, playerListFrame)
Instance.new("UICorner", playerListFrame).CornerRadius = UDim.new(0, 6)
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 2)
listLayout.Parent = playerListFrame

local function updatePlayerList()
    for _, child in ipairs(playerListFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -4, 0, 30)
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            btn.TextColor3 = Color3.fromRGB(220, 220, 220)
            btn.Text = plr.Name
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 12
            btn.Parent = playerListFrame
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
            btn.MouseButton1Click:Connect(function()
                teleportToPlayer(plr.Name)
                tpInput.Text = plr.Name
            end)
        end
    end
end
updatePlayerList()
Players.PlayerAdded:Connect(function() task.wait(1) updatePlayerList() end)
Players.PlayerRemoving:Connect(function() task.wait(1) updatePlayerList() end)

-- Troll
makeCategoryLabel(tabTroll, "Troll Functions")
makeToggle(tabTroll, "Touch Fling", false, function(v) flingEnabled = v if v then startFling() else stopFling() end end)
makeButton(tabTroll, "💥 Fling ALL", Color3.fromRGB(200, 40, 40), flingAll)
makeCategoryLabel(tabTroll, "Auras")
makeToggle(tabTroll, "Fire Aura", false, function(v) auraEnabled = v if v then startAura() else stopAura() end end)
makeToggle(tabTroll, "Blue Aura", false, function(v) blueSkinEnabled = v if v then startBlueSkin() else stopBlueSkin() end end)

-- MM2
makeCategoryLabel(tabMM2, "🎯 ESP (Роли)")
makeToggle(tabMM2, "ESP с ролями", false, function(v) mm2EspEnabled = v end)
makeInfo(tabMM2, "🔴 Убийца | 🔵 Шериф | 🟢 Невиновный", Color3.fromRGB(150, 150, 150), 30)

makeCategoryLabel(tabMM2, "🔫 Авто-пистолет")
makeToggle(tabMM2, "Авто-подбор пистолета", false, function(v) autoGunEnabled = v end)
makeInfo(tabMM2, "Телепортирует к выпавшему пистолету Шерифа.", Color3.fromRGB(150, 150, 150), 30)

makeCategoryLabel(tabMM2, "🔫 ESP на пистолет")
makeToggle(tabMM2, "ESP выпавшего пистолета", false, function(v) gunEspEnabled = v if v then updateGunESP() end end)
makeInfo(tabMM2, "Подсвечивает пистолет на земле.", Color3.fromRGB(150, 150, 150), 30)

makeCategoryLabel(tabMM2, "🎯 Аимбот")
makeToggle(tabMM2, "Аимбот на Убийцу", false, function(v) aimbotEnabled = v end)
makeInfo(tabMM2, "Плавно наводит камеру на Убийцу.", Color3.fromRGB(150, 150, 150), 30)

makeCategoryLabel(tabMM2, "⚔️ Kill Aura")
makeToggle(tabMM2, "Kill Aura (За Убийцу)", false, function(v) killAuraEnabled = v end)
makeInfo(tabMM2, "Автоматически бьет ножом всех рядом (работает только за Убийцу).", Color3.fromRGB(150, 150, 150), 30)

-- Settings
makeCategoryLabel(tabSettings, "Menu")
makeButton(tabSettings, "Rejoin Server", Color3.fromRGB(40, 40, 40), function() game:GetService("TeleportService"):Teleport(game.PlaceId, player) end)
makeButton(tabSettings, "Reset Character", Color3.fromRGB(180, 40, 40), function() player.Character:BreakJoints() end)

if #tabs > 0 then
    currentTab = tabs[1]
    tabs[1].button.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    tabs[1].button.TextColor3 = Color3.fromRGB(0, 170, 255)
    for _, item in ipairs(tabs[1].content) do item.Visible = true end
end

-- ===== ЛОГИН =====
local attempts = 0
local function tryLogin()
    if authInput.Text == PASSWORD then
        authStatus.TextColor3 = Color3.fromRGB(80, 255, 80)
        authStatus.Text = "✅ Access granted"
        task.wait(0.5)
        authFrame:Destroy()
        overlay:Destroy()

        local welcome = Instance.new("Frame")
        welcome.Size = UDim2.new(0, 350, 0, 60)
        welcome.Position = UDim2.new(0.5, -175, 0, -80)
        welcome.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        welcome.BorderSizePixel = 0
        welcome.Parent = screenGui
        Instance.new("UICorner", welcome).CornerRadius = UDim.new(0, 8)
        
        local wStroke = Instance.new("UIStroke")
        wStroke.Color = Color3.fromRGB(0, 170, 255)
        wStroke.Parent = welcome

        local wLabel = Instance.new("TextLabel")
        wLabel.Size = UDim2.new(1, 0, 1, 0)
        wLabel.BackgroundTransparency = 1
        wLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
        wLabel.Text = WELCOME_TEXT
        wLabel.Font = Enum.Font.GothamBold
        wLabel.TextSize = 20
        wLabel.Parent = welcome

        TweenService:Create(welcome, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, -175, 0, 20) }):Play()
        task.wait(3)
        TweenService:Create(welcome, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(0.5, -175, 0, -80) }):Play()
        task.wait(0.5)
        welcome:Destroy()

        menuFrame.Visible = true
        toggleBtn.Visible = true
    else
        attempts = attempts + 1
        authStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
        authStatus.Text = "❌ Invalid key (" .. attempts .. "/3)"
        authInput.Text = ""
        
        local original = authFrame.Position
        for i = 1, 6 do
            authFrame.Position = original + UDim2.new(0, (i % 2 == 0 and 8 or -8), 0, 0)
            task.wait(0.03)
        end
        authFrame.Position = original

        if attempts >= 3 then
            authStatus.Text = "❌ Кик с сервера..."
            task.wait(1.5)
            player:Kick("Неверный пароль! Доступ запрещен.")
        end
    end
end

authBtn.MouseButton1Click:Connect(tryLogin)
authInput.FocusLost:Connect(function(enter) if enter then tryLogin() end end)
