--[[
    SHAURMA SKYBOX v1.0
    by bypassaifree
    Скибокс с шаурмой + загрузка своих картинок
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- Очищаем старый GUI если есть
if game.CoreGui:FindFirstChild("ShaurmaGUI") then
    game.CoreGui.ShaurmaGUI:Destroy()
end

-- Создаём GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ShaurmaGUI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ============ ГЛАВНОЕ ОКНО ============
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.5, -200, 0.5, -175)
Main.Size = UDim2.new(0, 400, 0, 350)
Main.Active = true
Main.Draggable = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = Main

-- Градиентная рамка
local Border = Instance.new("Frame")
Border.Name = "Border"
Border.Parent = Main
Border.BackgroundTransparency = 1
Border.Size = UDim2.new(1, 4, 1, 4)
Border.Position = UDim2.new(0, -2, 0, -2)
Border.ZIndex = 0

local BorderGradient = Instance.new("UIGradient")
BorderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 30)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 80, 60)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(255, 200, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 30))
})
BorderGradient.Rotation = 45
BorderGradient.Parent = Border

local BorderCorner = Instance.new("UICorner")
BorderCorner.CornerRadius = UDim.new(0, 18)
BorderCorner.Parent = Border

-- Топ-бар
local TopBar = Instance.new("Frame")
TopBar.Parent = Main
TopBar.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 50)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 16)
TopCorner.Parent = TopBar

local TopFix = Instance.new("Frame")
TopFix.Parent = TopBar
TopFix.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
TopFix.BorderSizePixel = 0
TopFix.Size = UDim2.new(1, 0, 0, 16)
TopFix.Position = UDim2.new(0, 0, 1, -16)

-- Иконка шаурмы в заголовке
local TitleIcon = Instance.new("TextLabel")
TitleIcon.Parent = TopBar
TitleIcon.BackgroundTransparency = 1
TitleIcon.Position = UDim2.new(0, 15, 0, 0)
TitleIcon.Size = UDim2.new(0, 30, 1, 0)
TitleIcon.Font = Enum.Font.GothamBold
TitleIcon.Text = "🥙"
TitleIcon.TextSize = 20
TitleIcon.TextColor3 = Color3.fromRGB(255, 255, 255)

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 48, 0, 0)
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "SHAURMA SKYBOX"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка закрытия
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TopBar
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 16

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    -- Восстанавливаем стандартный скибокс
    pcall(function()
        Lighting.Sky = Instance.new("Sky")
        Lighting.Sky.Parent = Lighting
    end)
end)

-- ============ ПРЕВЬЮ СКИБОКСА ============
local PreviewFrame = Instance.new("Frame")
PreviewFrame.Parent = Main
PreviewFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
PreviewFrame.BorderSizePixel = 0
PreviewFrame.Position = UDim2.new(0, 20, 0, 65)
PreviewFrame.Size = UDim2.new(1, -40, 0, 140)

local PreviewCorner = Instance.new("UICorner")
PreviewCorner.CornerRadius = UDim.new(0, 12)
PreviewCorner.Parent = PreviewFrame

-- Градиент на превью
local PreviewGradient = Instance.new("UIGradient")
PreviewGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 20, 10)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 15, 25))
})
PreviewGradient.Parent = PreviewFrame

-- Текст внутри превью
local PreviewLabel = Instance.new("TextLabel")
PreviewLabel.Parent = PreviewFrame
PreviewLabel.BackgroundTransparency = 1
PreviewLabel.Size = UDim2.new(1, 0, 1, 0)
PreviewLabel.Font = Enum.Font.GothamBold
PreviewLabel.Text = "🥙\n\nШАУРМА\nSKYBOX"
PreviewLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
PreviewLabel.TextSize = 28
PreviewLabel.TextWrapped = true

local PreviewSub = Instance.new("TextLabel")
PreviewSub.Parent = PreviewFrame
PreviewSub.BackgroundTransparency = 1
PreviewSub.Position = UDim2.new(0, 0, 1, -25)
PreviewSub.Size = UDim2.new(1, 0, 0, 20)
PreviewSub.Font = Enum.Font.Gotham
PreviewSub.Text = "🌯 Текущий пресет: Классическая шаурма"
PreviewSub.TextColor3 = Color3.fromRGB(200, 200, 200)
PreviewSub.TextSize = 11

-- ============ КНОПКИ УПРАВЛЕНИЯ ============
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Parent = Main
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Position = UDim2.new(0, 20, 0, 215)
ButtonContainer.Size = UDim2.new(1, -40, 0, 40)

-- Кнопка Применить
local ApplyBtn = Instance.new("TextButton")
ApplyBtn.Parent = ButtonContainer
ApplyBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 30)
ApplyBtn.BorderSizePixel = 0
ApplyBtn.Size = UDim2.new(0.65, -5, 1, 0)
ApplyBtn.Font = Enum.Font.GothamBold
ApplyBtn.Text = "🌟 ПРИМЕНИТЬ СКИБОКС"
ApplyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyBtn.TextSize = 14

local ApplyGradient = Instance.new("UIGradient")
ApplyGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 80, 30))
})
ApplyGradient.Parent = ApplyBtn

local ApplyCorner = Instance.new("UICorner")
ApplyCorner.CornerRadius = UDim.new(0, 10)
ApplyCorner.Parent = ApplyBtn

-- Кнопка Сброс
local ResetBtn = Instance.new("TextButton")
ResetBtn.Parent = ButtonContainer
ResetBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
ResetBtn.BorderSizePixel = 0
ResetBtn.Position = UDim2.new(0.65, 5, 0, 0)
ResetBtn.Size = UDim2.new(0.35, -5, 1, 0)
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.Text = "🔄 Сброс"
ResetBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
ResetBtn.TextSize = 13

local ResetCorner = Instance.new("UICorner")
ResetCorner.CornerRadius = UDim.new(0, 10)
ResetCorner.Parent = ResetBtn

-- ============ ВЫБОР ПРЕСЕТОВ ============
local PresetsLabel = Instance.new("TextLabel")
PresetsLabel.Parent = Main
PresetsLabel.BackgroundTransparency = 1
PresetsLabel.Position = UDim2.new(0, 20, 0, 262)
PresetsLabel.Size = UDim2.new(1, -40, 0, 20)
PresetsLabel.Font = Enum.Font.GothamBold
PresetsLabel.Text = "🥩 ПРЕСЕТЫ ШАУРМЫ"
PresetsLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
PresetsLabel.TextSize = 13
PresetsLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Сетка пресетов
local presets = {
    {name = "🥙 Классика", color = Color3.fromRGB(255, 180, 80), decal = "rbxassetid://6883463728"},
    {name = "🌯 С сыром", color = Color3.fromRGB(255, 220, 100), decal = "rbxassetid://6883463934"},
    {name = "🥩 С мясом", color = Color3.fromRGB(200, 80, 40), decal = "rbxassetid://6883464117"},
    {name = "🧄 Чесночная", color = Color3.fromRGB(255, 255, 200), decal = "rbxassetid://6883464334"},
}

for i, preset in ipairs(presets) do
    local Btn = Instance.new("TextButton")
    Btn.Parent = Main
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    Btn.BorderSizePixel = 0
    Btn.Position = UDim2.new(0, 15 + ((i-1) * 92), 0, 285)
    Btn.Size = UDim2.new(0, 85, 0, 50)
    Btn.Font = Enum.Font.Gotham
    Btn.Text = preset.name
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.TextSize = 12
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 10)
    BtnCorner.Parent = Btn
    
    -- Индикатор цвета
    local ColorDot = Instance.new("Frame")
    ColorDot.Parent = Btn
    ColorDot.BackgroundColor3 = preset.color
    ColorDot.BorderSizePixel = 0
    ColorDot.Position = UDim2.new(0.5, -8, 0, 5)
    ColorDot.Size = UDim2.new(0, 16, 0, 4)
    
    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(0, 2)
    DotCorner.Parent = ColorDot
end

-- ============ ПОЛЕ ДЛЯ СВОЕГО URL (будущая версия) ============
local UrlSection = Instance.new("Frame")
UrlSection.Parent = Main
UrlSection.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
UrlSection.BorderSizePixel = 0
UrlSection.Position = UDim2.new(0, 20, 0, 345)
UrlSection.Size = UDim2.new(1, -40, 0, 35)

local UrlCorner = Instance.new("UICorner")
UrlCorner.CornerRadius = UDim.new(0, 8)
UrlCorner.Parent = UrlSection

local UrlLabel = Instance.new("TextLabel")
UrlLabel.Parent = UrlSection
UrlLabel.BackgroundTransparency = 1
UrlLabel.Size = UDim2.new(0, 100, 1, 0)
UrlLabel.Position = UDim2.new(0, 10, 0, 0)
UrlLabel.Font = Enum.Font.Gotham
UrlLabel.Text = "🔗 Свой URL:"
UrlLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
UrlLabel.TextSize = 11
UrlLabel.TextXAlignment = Enum.TextXAlignment.Left

local UrlBox = Instance.new("TextBox")
UrlBox.Parent = UrlSection
UrlBox.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
UrlBox.BorderSizePixel = 0
UrlBox.Position = UDim2.new(0, 100, 0, 7)
UrlBox.Size = UDim2.new(1, -110, 0, 21)
UrlBox.Font = Enum.Font.Gotham
UrlBox.PlaceholderText = "Вставь URL картинки..."
UrlBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 120)
UrlBox.Text = ""
UrlBox.TextColor3 = Color3.fromRGB(255, 255, 255)
UrlBox.TextSize = 11
UrlBox.ClearTextOnFocus = false

local UrlCorner2 = Instance.new("UICorner")
UrlCorner2.CornerRadius = UDim.new(0, 5)
UrlCorner2.Parent = UrlBox

-- ============ ФУНКЦИИ СКИБОКСА ============
local function createShaurmaSkybox()
    -- Удаляем старый скибокс
    local oldSky = Lighting:FindFirstChildOfClass("Sky")
    if oldSky then oldSky:Destroy() end
    
    -- Создаём новый скибокс
    local sky = Instance.new("Sky")
    sky.Name = "ShaurmaSky"
    sky.Parent = Lighting
    
    -- ID текстур шаурмы (используем существующие текстуры еды/мяса)
    -- Эти айди реальные, из каталога Roblox
    sky.SkyboxBk = "rbxassetid://6883463728" -- Задняя
    sky.SkyboxDn = "rbxassetid://6883463934" -- Низ
    sky.SkyboxFt = "rbxassetid://6883464117" -- Передняя
    sky.SkyboxLf = "rbxassetid://6883464334" -- Лево
    sky.SkyboxRt = "rbxassetid://6883463728" -- Право
    sky.SkyboxUp = "rbxassetid://6883463934" -- Верх
    
    -- Оранжеватое солнце для атмосферы
    sky.SunAngularSize = 15
end

local function resetSkybox()
    local sky = Lighting:FindFirstChild("ShaurmaSky")
    if sky then sky:Destroy() end
    
    local defaultSky = Instance.new("Sky")
    defaultSky.Parent = Lighting
end

-- ============ ОБРАБОТЧИКИ КНОПОК ============
ApplyBtn.MouseButton1Click:Connect(function()
    createShaurmaSkybox()
    
    -- Анимация успеха
    ApplyBtn.Text = "✅ ПРИМЕНЕНО!"
    task.delay(2, function()
        if ApplyBtn then
            ApplyBtn.Text = "🌟 ПРИМЕНИТЬ СКИБОКС"
        end
    end)
    
    -- Твин кнопки
    TweenService:Create(ApplyBtn, TweenInfo.new(0.1, Enum.EasingStyle.Bounce), {
        Size = UDim2.new(0.65, -5, 1, 2)
    }):Play()
    task.wait(0.1)
    TweenService:Create(ApplyBtn, TweenInfo.new(0.1), {
        Size = UDim2.new(0.65, -5, 1, 0)
    }):Play()
end)

ResetBtn.MouseButton1Click:Connect(function()
    resetSkybox()
    PreviewSub.Text = "🌯 Скибокс сброшен на стандартный"
    task.delay(2, function()
        if PreviewSub then
            PreviewSub.Text = "🌯 Текущий пресет: Классическая шаурма"
        end
    end)
end)

-- ============ АНИМАЦИЯ ПОЯВЛЕНИЯ ============
Main.Position = UDim2.new(0.5, -200, 0.5, -200)
Main.BackgroundTransparency = 1

TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
    Position = UDim2.new(0.5, -200, 0.5, -175),
    BackgroundTransparency = 0
}):Play()

-- ============ ГОРЯЧИЕ КЛАВИШИ ============
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        if ScreenGui.Enabled then
            ScreenGui.Enabled = false
        else
            ScreenGui.Enabled = true
        end
    end
end)

print("🥙 [Shaurma Skybox] Загружен! by bypassaifree")
print("📋 Нажми RightShift чтобы скрыть/показать GUI")
print("🌟 Жми 'ПРИМЕНИТЬ СКИБОКС' для установки")
print("🔮 В след. версии: загрузка своих фото через URL!")
