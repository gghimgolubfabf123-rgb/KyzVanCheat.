local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- Создание интерфейса
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KyzVanCheat"
ScreenGui.Parent = game.CoreGui

-- Основной фрейм с градиентным фоном
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

-- Градиентный фон
local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 40)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 30, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 40))
})
Gradient.Rotation = 45
Gradient.Parent = MainFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 20)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Parent = MainFrame
UIStroke.Color = Color3.fromRGB(100, 100, 255)
UIStroke.Thickness = 2
UIStroke.Transparency = 0.7
MainFrame.Parent = ScreenGui

-- Заголовок с эффектом стекла
local TitleFrame = Instance.new("Frame")
TitleFrame.Size = UDim2.new(1, 0, 0, 60)
TitleFrame.Position = UDim2.new(0, 0, 0, 0)
TitleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TitleFrame.BackgroundTransparency = 0.9
local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 20)
TitleCorner.Parent = TitleFrame
TitleFrame.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Position = UDim2.new(0.15, 0, 0, 0)
Title.Text = "KyzVan CHEAT v6.0"
Title.TextColor3 = Color3.fromRGB(200, 200, 255)
Title.TextSize = 20
Title.Font = Enum.Font.SourceSansBold
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleFrame

local SharkIcon = Instance.new("TextLabel")
SharkIcon.Size = UDim2.new(0, 40, 0, 40)
SharkIcon.Position = UDim2.new(0.02, 0, 0.15, 0)
SharkIcon.Text = "🦈"
SharkIcon.TextColor3 = Color3.fromRGB(100, 150, 255)
SharkIcon.TextSize = 28
SharkIcon.Font = Enum.Font.GothamBold
SharkIcon.BackgroundTransparency = 1
SharkIcon.Parent = TitleFrame

-- Статус
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0.4, 0, 0, 20)
StatusLabel.Position = UDim2.new(0.55, 0, 0.2, 0)
StatusLabel.Text = "🟢 FREE VERSION"
StatusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.SourceSansBold
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextXAlignment = Enum.TextXAlignment.Right
StatusLabel.Parent = TitleFrame

-- Кнопка закрытия
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(0.92, 0, 0.05, 0)
CloseButton.Text = "×"
CloseButton.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
CloseButton.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseButton.TextSize = 24
CloseButton.Font = Enum.Font.GothamBold
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 15)
CloseCorner.Parent = CloseButton
CloseButton.Parent = MainFrame

-- Контейнер функций
local ButtonsFrame = Instance.new("Frame")
ButtonsFrame.Size = UDim2.new(0.9, 0, 0, 420)
ButtonsFrame.Position = UDim2.new(0.05, 0, 0.13, 0)
ButtonsFrame.BackgroundTransparency = 1
ButtonsFrame.Parent = MainFrame

-- Функция создания кнопок
local function CreateFeatureButton(text, description, yPosition)
    local buttonFrame = Instance.new("Frame")
    buttonFrame.Size = UDim2.new(1, 0, 0, 55)
    buttonFrame.Position = UDim2.new(0, 0, yPosition, 0)
    buttonFrame.BackgroundTransparency = 1
    buttonFrame.Parent = ButtonsFrame
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 40)
    button.Position = UDim2.new(0, 0, 0, 0)
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
    button.TextColor3 = Color3.fromRGB(200, 200, 255)
    button.TextSize = 14
    button.Font = Enum.Font.SourceSans
    button.AutoButtonColor = false
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = button
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(100, 100, 255)
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Parent = button
    
    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(1, 0, 0, 12)
    descLabel.Position = UDim2.new(0, 10, 0.8, 0)
    descLabel.Text = description
    descLabel.TextColor3 = Color3.fromRGB(150, 150, 200)
    descLabel.TextSize = 10
    descLabel.Font = Enum.Font.SourceSans
    descLabel.BackgroundTransparency = 1
    descLabel.TextXAlignment = Enum.TextXAlignment.Left
    descLabel.Parent = buttonFrame
    
    button.Parent = buttonFrame
    return button
end

-- Создание кнопок функций
local AimToggle = CreateFeatureButton("🎯 АИМБОТ: ВЫКЛ", "Автонаведение на врагов в круге", 0)
local WallhackToggle = CreateFeatureButton("👁️ ВХ ВРАГИ: ВЫКЛ", "Подсветка врагов", 0.065)
local AllyWallhackToggle = CreateFeatureButton("👥 ВХ СОЮЗНИКИ: ВЫКЛ", "Подсветка союзников", 0.13)
local NightVisionToggle = CreateFeatureButton("🌞 НОЧНОЕ ВИДЕНИЕ: ВЫКЛ", "Видимость в темноте", 0.195)
local InfiniteAmmoToggle = CreateFeatureButton("∞ БЕСКОНЕЧНЫЕ ПАТРОНЫ: ВЫКЛ", "Не кончаются патроны", 0.26)
local GodModeToggle = CreateFeatureButton("🛡️ БЕССМЕРТИЕ: ВЫКЛ", "Полная неуязвимость", 0.325)
local SpeedToggle = CreateFeatureButton("⚡ СУПЕР СКОРОСТЬ: ВЫКЛ", "Увеличенная скорость", 0.39)
local FlyToggle = CreateFeatureButton("🚀 ПОЛЕТ: ВЫКЛ", "Свободный полет", 0.455)
local NoclipToggle = CreateFeatureButton("👻 НОКЛИП: ВЫКЛ", "Проход сквозь стены", 0.52)
local XRayToggle = CreateFeatureButton("🔍 РЕНТГЕН: ВЫКЛ", "Видимость сквозь стены", 0.585)
local AimPartButton = CreateFeatureButton("🎯 ЦЕЛЬ: ТЕЛО", "Выбор части тела", 0.65)

-- Слайдер радиуса
local RadiusFrame = Instance.new("Frame")
RadiusFrame.Size = UDim2.new(1, 0, 0, 50)
RadiusFrame.Position = UDim2.new(0, 0, 0.75, 0)
RadiusFrame.BackgroundTransparency = 1
RadiusFrame.Parent = ButtonsFrame

local RadiusLabel = Instance.new("TextLabel")
RadiusLabel.Size = UDim2.new(0.7, 0, 1, 0)
RadiusLabel.Position = UDim2.new(0, 0, 0, 0)
RadiusLabel.Text = "🎯 РАДИУС АИМА: 100px"
RadiusLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
RadiusLabel.TextSize = 13
RadiusLabel.Font = Enum.Font.SourceSans
RadiusLabel.BackgroundTransparency = 1
RadiusLabel.TextXAlignment = Enum.TextXAlignment.Left
RadiusLabel.Parent = RadiusFrame

local RadiusValue = Instance.new("TextLabel")
RadiusValue.Size = UDim2.new(0.3, 0, 1, 0)
RadiusValue.Position = UDim2.new(0.7, 0, 0, 0)
RadiusValue.Text = "100"
RadiusValue.TextColor3 = Color3.fromRGB(255, 200, 100)
RadiusValue.TextSize = 13
RadiusValue.Font = Enum.Font.SourceSansBold
RadiusValue.BackgroundTransparency = 1
RadiusValue.TextXAlignment = Enum.TextXAlignment.Right
RadiusValue.Parent = RadiusFrame

-- Статус бар
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(0.9, 0, 0, 25)
Status.Position = UDim2.new(0.05, 0, 0.95, 0)
Status.Text = "🟢 FREE VERSION - ВСЕ ФУНКЦИИ АКТИВНЫ"
Status.TextColor3 = Color3.fromRGB(100, 255, 150)
Status.TextSize = 12
Status.Font = Enum.Font.SourceSans
Status.BackgroundTransparency = 1
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = MainFrame

-- Переменные
local AimEnabled = false
local WallhackEnabled = false
local AllyWallhackEnabled = false
local NightVisionEnabled = false
local InfiniteAmmoEnabled = false
local GodModeEnabled = false
local SpeedEnabled = false
local FlyEnabled = false
local NoclipEnabled = false
local XRayEnabled = false
local ESPObjects = {}
local AllyESPObjects = {}
local AimRadius = 100
local AimCircle = nil
local AimPart = "Body"
local OriginalWalkSpeed = 16
local FlyConnection = nil
local NoclipConnection = nil

-- Улучшенный ESP
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "KyzVanESP"
ESPFolder.Parent = workspace

-- Круг прицела
function CreateAimCircle()
    if AimCircle then AimCircle:Destroy() end
    
    AimCircle = Instance.new("Frame")
    AimCircle.Name = "AimCircle"
    AimCircle.Size = UDim2.new(0, AimRadius * 2, 0, AimRadius * 2)
    AimCircle.Position = UDim2.new(0.5, -AimRadius, 0.5, -AimRadius)
    AimCircle.BackgroundTransparency = 1
    AimCircle.BorderSizePixel = 0
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = AimCircle
    
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Parent = AimCircle
    UIStroke.Color = Color3.fromRGB(100, 150, 255)
    UIStroke.Thickness = 2
    UIStroke.Transparency = 0.2
    
    AimCircle.Parent = ScreenGui
    return AimCircle
end

-- Ночное видение
function ToggleNightVision()
    if NightVisionEnabled then
        Lighting.Brightness = 3
        Lighting.Ambient = Color3.new(0.8, 0.8, 0.8)
        Lighting.FogEnd = 10000
    else
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.new(0.3, 0.3, 0.3)
    end
end

-- Бесконечные патроны
function InfiniteAmmo()
    if not InfiniteAmmoEnabled then return end
    
    local character = LocalPlayer.Character
    if not character then return end
    
    local tool = character:FindFirstChildWhichIsA("Tool")
    if tool then
        for _, v in pairs(tool:GetDescendants()) do
            if (v:IsA("NumberValue") or v:IsA("IntValue")) and 
               (string.find(v.Name:lower(), "ammo") or string.find(v.Name:lower(), "clip")) then
                v.Value = 999
            end
        end
    end
end

-- Бессмертие
function ToggleGodMode()
    local character = LocalPlayer.Character
    if not character then return end
    
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        if GodModeEnabled then
            humanoid.MaxHealth = math.huge
            humanoid.Health = math.huge
        else
            humanoid.MaxHealth = 100
            humanoid.Health = 100
        end
    end
end

-- Супер скорость
function ToggleSpeed()
    local character = LocalPlayer.Character
    if not character then return end
    
    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        if SpeedEnabled then
            humanoid.WalkSpeed = 50
        else
            humanoid.WalkSpeed = OriginalWalkSpeed
        end
    end
end

-- Полёт
function ToggleFly()
    if FlyEnabled then
        local character = LocalPlayer.Character
        if not character then return end
        
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.PlatformStand = true
        end
        
        FlyConnection = RunService.Heartbeat:Connect(function()
            local character = LocalPlayer.Character
            if character then
                local root = character:FindFirstChild("HumanoidRootPart")
                if root then
                    local cam = workspace.CurrentCamera.CFrame
                    local moveVector = Vector3.new()
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        moveVector = moveVector + cam.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        moveVector = moveVector - cam.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        moveVector = moveVector - cam.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        moveVector = moveVector + cam.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        moveVector = moveVector + Vector3.new(0, 1, 0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        moveVector = moveVector - Vector3.new(0, 1, 0)
                    end
                    
                    root.Velocity = moveVector * 100
                end
            end
        end)
    else
        if FlyConnection then
            FlyConnection:Disconnect()
            FlyConnection = nil
        end
        
        local character = LocalPlayer.Character
        if character then
            local humanoid = character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.PlatformStand = false
            end
        end
    end
end

-- Ноклип
function ToggleNoclip()
    if NoclipEnabled then
        NoclipConnection = RunService.Stepped:Connect(function()
            local character = LocalPlayer.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if NoclipConnection then
            NoclipConnection:Disconnect()
            NoclipConnection = nil
        end
    end
end

-- Рентген
function ToggleXRay()
    if XRayEnabled then
        for _, part in pairs(workspace:GetDescendants()) do
            if part:IsA("BasePart") and part.Transparency < 0.5 then
                part.LocalTransparencyModifier = 0.5
            end
        end
    else
        for _, part in pairs(workspace:GetDescendants()) do
            if part:IsA("BasePart") then
                part.LocalTransparencyModifier = 0
            end
        end
    end
end

-- Проверка врага
function IsEnemy(player)
    if LocalPlayer.Team and player.Team then
        return LocalPlayer.Team ~= player.Team
    end
    return true
end

-- Получить часть тела для аима
function GetAimPart(target)
    if not target or not target.Character then return nil end
    
    if AimPart == "Head" then
        return target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart")
    else
        return target.Character:FindFirstChild("HumanoidRootPart") or target.Character:FindFirstChild("Torso")
    end
end

-- ИСПРАВЛЕННЫЙ ПОИСК ЦЕЛИ - ближайший враг В РАДИУСЕ ПРИЦЕЛА
function FindClosestEnemyInRadius()
    local closest = nil
    local closestDistance = math.huge
    local centerX = workspace.CurrentCamera.ViewportSize.X / 2
    local centerY = workspace.CurrentCamera.ViewportSize.Y / 2
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and IsEnemy(player) then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            local hum = player.Character:FindFirstChild("Humanoid")
            
            if hrp and hum and hum.Health > 0 then
                local screenPos, visible = workspace.CurrentCamera:WorldToScreenPoint(hrp.Position)
                
                if visible then
                    local distanceFromCenter = math.sqrt(
                        (screenPos.X - centerX) ^ 2 + 
                        (screenPos.Y - centerY) ^ 2
                    )
                    
                    -- Ищем ближайшего к центру прицела ВНУТРИ РАДИУСА
                    if distanceFromCenter <= AimRadius and distanceFromCenter < closestDistance then
                        closestDistance = distanceFromCenter
                        closest = player
                    end
                end
            end
        end
    end
    return closest, closestDistance
end

-- Аимбот
function AimAtTarget(target)
    if not target or not target.Character then return false end
    
    local aimPart = GetAimPart(target)
    if not aimPart then return false end
    
    local cam = workspace.CurrentCamera
    if cam then
        local targetPos = aimPart.Position
        local camPos = cam.CFrame.Position
        
        cam.CFrame = CFrame.new(camPos, Vector3.new(targetPos.X, targetPos.Y, targetPos.Z))
        return true
    end
    return false
end

-- Улучшенный ВХ
function CreateESP(player, isAlly)
    local espTable = isAlly and AllyESPObjects or ESPObjects
    
    if espTable[player] then return end
    
    local character = player.Character
    if not character then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Parent = ESPFolder
    highlight.Adornee = character
    highlight.Name = player.Name .. "_ESP"
    
    if isAlly then
        highlight.FillColor = Color3.fromRGB(0, 100, 255)
        highlight.OutlineColor = Color3.fromRGB(50, 150, 255)
    else
        highlight.FillColor = Color3.fromRGB(255, 50, 50)
        highlight.OutlineColor = Color3.fromRGB(255, 100, 50)
    end
    
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0.2
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    
    -- Добавляем BillboardGui с именем игрока
    local billboard = Instance.new("BillboardGui")
    billboard.Name = player.Name .. "_NameTag"
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    billboard.Parent = ESPFolder
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 1, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = isAlly and Color3.fromRGB(100, 200, 255) or Color3.fromRGB(255, 100, 100)
    nameLabel.TextSize = 14
    nameLabel.Font = Enum.Font.SourceSansBold
    nameLabel.Parent = billboard
    
    espTable[player] = {highlight = highlight, billboard = billboard}
end

function RemoveESP(player, isAlly)
    local espTable = isAlly and AllyESPObjects or ESPObjects
    
    if espTable[player] then
        if espTable[player].highlight then
            espTable[player].highlight:Destroy()
        end
        if espTable[player].billboard then
            espTable[player].billboard:Destroy()
        end
        espTable[player] = nil
    end
end

-- Анимации кнопок
local function AnimateButton(button, enabled)
    if enabled then
        button.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        button.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
        button.TextColor3 = Color3.fromRGB(200, 200, 255)
    end
end

-- Управление радиусом
RadiusLabel.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        AimRadius = AimRadius + 25
        if AimRadius > 300 then AimRadius = 50 end
        
        RadiusLabel.Text = "🎯 РАДИУС АИМА: " .. AimRadius .. "px"
        RadiusValue.Text = tostring(AimRadius)
        Status.Text = "🎯 РАДИУС: " .. AimRadius .. "px"
        
        if AimEnabled and AimCircle then
            AimCircle.Size = UDim2.new(0, AimRadius * 2, 0, AimRadius * 2)
            AimCircle.Position = UDim2.new(0.5, -AimRadius, 0.5, -AimRadius)
        end
    end
end)

-- Функции переключения
AimToggle.MouseButton1Click:Connect(function()
    AimEnabled = not AimEnabled
    AimToggle.Text = "🎯 АИМБОТ: " .. (AimEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(AimToggle, AimEnabled)
    
    if AimEnabled then
        CreateAimCircle()
        -- Тестовый поиск целей в радиусе
        local targetCount = 0
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and IsEnemy(player) then
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                local hum = player.Character:FindFirstChild("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local screenPos, visible = workspace.CurrentCamera:WorldToScreenPoint(hrp.Position)
                    if visible then
                        local centerX = workspace.CurrentCamera.ViewportSize.X / 2
                        local centerY = workspace.CurrentCamera.ViewportSize.Y / 2
                        local distanceFromCenter = math.sqrt(
                            (screenPos.X - centerX) ^ 2 + 
                            (screenPos.Y - centerY) ^ 2
                        )
                        if distanceFromCenter <= AimRadius then
                            targetCount = targetCount + 1
                        end
                    end
                end
            end
        end
        Status.Text = "🎯 АИМ ВКЛ | ЦЕЛЕЙ В КРУГЕ: " .. targetCount .. " | РАДИУС: " .. AimRadius .. "px"
    else
        if AimCircle then AimCircle:Destroy() end
        Status.Text = "🎯 АИМ ВЫКЛ"
    end
end)

WallhackToggle.MouseButton1Click:Connect(function()
    WallhackEnabled = not WallhackEnabled
    WallhackToggle.Text = "👁️ ВХ ВРАГИ: " .. (WallhackEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(WallhackToggle, WallhackEnabled)
    Status.Text = WallhackEnabled and "👁️ ВХ ВРАГИ ВКЛ" or "👁️ ВХ ВРАГИ ВЫКЛ"
    
    if not WallhackEnabled then
        for player, esp in pairs(ESPObjects) do
            RemoveESP(player, false)
        end
    end
end)

AllyWallhackToggle.MouseButton1Click:Connect(function()
    AllyWallhackEnabled = not AllyWallhackEnabled
    AllyWallhackToggle.Text = "👥 ВХ СОЮЗНИКИ: " .. (AllyWallhackEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(AllyWallhackToggle, AllyWallhackEnabled)
    Status.Text = AllyWallhackEnabled and "👥 ВХ СОЮЗНИКИ ВКЛ" or "👥 ВХ СОЮЗНИКИ ВЫКЛ"
    
    if not AllyWallhackEnabled then
        for player, esp in pairs(AllyESPObjects) do
            RemoveESP(player, true)
        end
    end
end)

NightVisionToggle.MouseButton1Click:Connect(function()
    NightVisionEnabled = not NightVisionEnabled
    NightVisionToggle.Text = "🌞 НОЧНОЕ ВИДЕНИЕ: " .. (NightVisionEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(NightVisionToggle, NightVisionEnabled)
    ToggleNightVision()
    Status.Text = NightVisionEnabled and "🌞 НОЧНОЕ ВИДЕНИЕ ВКЛ" or "🌞 НОЧНОЕ ВИДЕНИЕ ВЫКЛ"
end)

InfiniteAmmoToggle.MouseButton1Click:Connect(function()
    InfiniteAmmoEnabled = not InfiniteAmmoEnabled
    InfiniteAmmoToggle.Text = "∞ БЕСКОНЕЧНЫЕ ПАТРОНЫ: " .. (InfiniteAmmoEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(InfiniteAmmoToggle, InfiniteAmmoEnabled)
    Status.Text = InfiniteAmmoEnabled and "∞ БЕСКОНЕЧНЫЕ ПАТРОНЫ ВКЛ" or "∞ БЕСКОНЕЧНЫЕ ПАТРОНЫ ВЫКЛ"
end)

GodModeToggle.MouseButton1Click:Connect(function()
    GodModeEnabled = not GodModeEnabled
    GodModeToggle.Text = "🛡️ БЕССМЕРТИЕ: " .. (GodModeEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(GodModeToggle, GodModeEnabled)
    ToggleGodMode()
    Status.Text = GodModeEnabled and "🛡️ БЕССМЕРТИЕ ВКЛ" or "🛡️ БЕССМЕРТИЕ ВЫКЛ"
end)

SpeedToggle.MouseButton1Click:Connect(function()
    SpeedEnabled = not SpeedEnabled
    SpeedToggle.Text = "⚡ СУПЕР СКОРОСТЬ: " .. (SpeedEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(SpeedToggle, SpeedEnabled)
    ToggleSpeed()
    Status.Text = SpeedEnabled and "⚡ СУПЕР СКОРОСТЬ ВКЛ" or "⚡ СУПЕР СКОРОСТЬ ВЫКЛ"
end)

FlyToggle.MouseButton1Click:Connect(function()
    FlyEnabled = not FlyEnabled
    FlyToggle.Text = "🚀 ПОЛЕТ: " .. (FlyEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(FlyToggle, FlyEnabled)
    ToggleFly()
    Status.Text = FlyEnabled and "🚀 ПОЛЕТ ВКЛ" or "🚀 ПОЛЕТ ВЫКЛ"
end)

NoclipToggle.MouseButton1Click:Connect(function()
    NoclipEnabled = not NoclipEnabled
    NoclipToggle.Text = "👻 НОКЛИП: " .. (NoclipEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(NoclipToggle, NoclipEnabled)
    ToggleNoclip()
    Status.Text = NoclipEnabled and "👻 НОКЛИП ВКЛ" or "👻 НОКЛИП ВЫКЛ"
end)

XRayToggle.MouseButton1Click:Connect(function()
    XRayEnabled = not XRayEnabled
    XRayToggle.Text = "🔍 РЕНТГЕН: " .. (XRayEnabled and "ВКЛ" or "ВЫКЛ")
    AnimateButton(XRayToggle, XRayEnabled)
    ToggleXRay()
    Status.Text = XRayEnabled and "🔍 РЕНТГЕН ВКЛ" or "🔍 РЕНТГЕН ВЫКЛ"
end)

AimPartButton.MouseButton1Click:Connect(function()
    if AimPart == "Body" then
        AimPart = "Head"
    else
        AimPart = "Body"
    end
    AimPartButton.Text = "🎯 ЦЕЛЬ: " .. (AimPart == "Head" and "ГОЛОВА" or "ТЕЛО")
    Status.Text = "🎯 ЦЕЛЬ: " .. (AimPart == "Head" and "ГОЛОВА" or "ТЕЛО")
end)

-- Закрытие
CloseButton.MouseButton1Click:Connect(function()
    if AimCircle then AimCircle:Destroy() end
    for player, esp in pairs(ESPObjects) do
        RemoveESP(player, false)
    end
    for player, esp in pairs(AllyESPObjects) do
        RemoveESP(player, true)
    end
    if ESPFolder then ESPFolder:Destroy() end
    ToggleNightVision()
    ToggleXRay()
    ScreenGui:Destroy()
end)

-- ОСНОВНОЙ ЦИКЛ С ИСПРАВЛЕННЫМ АИМОМ
RunService.Heartbeat:Connect(function()
    -- Аимбот - наводится на ближайшего врага В РАДИУСЕ ПРИЦЕЛА
    if AimEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target, distanceFromCenter = FindClosestEnemyInRadius()
        
        if target then
            local success = AimAtTarget(target)
            if success then
                -- Показываем дистанцию до цели и расстояние от центра
                local realDistance = (target.Character.HumanoidRootPart.Position - workspace.CurrentCamera.CFrame.Position).Magnitude
                Status.Text = "🎯 ЦЕЛЬ: " .. target.Name .. " | " .. math.floor(realDistance) .. " studs | " .. math.floor(distanceFromCenter) .. "px | " .. AimPart
            end
        else
            Status.Text = "🎯 НЕТ ЦЕЛЕЙ В КРУГЕ | " .. AimPart
        end
    elseif AimEnabled then
        Status.Text = "🎯 ЗАЖМИ ПКМ ДЛЯ АИМА | " .. AimPart
    end
    
    -- Бесконечные патроны
    if InfiniteAmmoEnabled then
        InfiniteAmmo()
    end
    
    -- ВХ врагов
    if WallhackEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and IsEnemy(player) then
                local humanoid = player.Character:FindFirstChild("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    CreateESP(player, false)
                else
                    RemoveESP(player, false)
                end
            else
                RemoveESP(player, false)
            end
        end
    end
    
    -- ВХ союзников
    if AllyWallhackEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and not IsEnemy(player) then
                local humanoid = player.Character:FindFirstChild("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    CreateESP(player, true)
                else
                    RemoveESP(player, true)
                end
            else
                RemoveESP(player, true)
            end
        end
    end
end)

-- Авто-респавн функций
LocalPlayer.CharacterAdded:Connect(function()
    wait(2)
    if GodModeEnabled then ToggleGodMode() end
    if SpeedEnabled then ToggleSpeed() end
    if FlyEnabled then ToggleFly() end
    if NoclipEnabled then ToggleNoclip() end
end)

-- Очистка
Players.PlayerRemoving:Connect(function(player)
    RemoveESP(player, false)
    RemoveESP(player, true)
end)

-- Анимация фона
local gradientAnimation = RunService.Heartbeat:Connect(function()
    local time = tick()
    Gradient.Offset = Vector2.new(math.sin(time * 0.5) * 0.1, math.cos(time * 0.3) * 0.1)
end)

Status.Text = "🟢 KYZVAN CHEAT v6.0 -VERSION АКТИВИРОВАН"
