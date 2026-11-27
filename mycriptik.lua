--[[
    ═══════════════════════════════════════════════════════════
    🛡 cxcxc06 | Ultimate Hub
    ═══════════════════════════════════════════════════════════
    ✨ سازنده: XXXXXREDF7
    ✨ Theme: Blue #000080
    ✨ God-Tier Animations
    ═══════════════════════════════════════════════════════════
]]

-- ═══════════ Services ═══════════
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer

-- حذف نسخه قبلی
local oldGui = (gethui and gethui():FindFirstChild("cxcxc06_Hub")) or CoreGui:FindFirstChild("cxcxc06_Hub")
if oldGui then oldGui:Destroy() end

-- ═══════════ تم آبی ═══════════
local THEME = {
    Primary   = Color3.fromRGB(0, 0, 128),     -- #000080
    Dark      = Color3.fromRGB(5, 5, 45),
    Darker    = Color3.fromRGB(2, 2, 25),
    Light     = Color3.fromRGB(0, 80, 220),
    Glow      = Color3.fromRGB(0, 150, 255),
    Cyan      = Color3.fromRGB(0, 220, 255),
    Text      = Color3.fromRGB(220, 235, 255),
    TextDim   = Color3.fromRGB(130, 150, 190),
    Success   = Color3.fromRGB(0, 200, 255),
    Danger    = Color3.fromRGB(200, 40, 80),
    Gold      = Color3.fromRGB(255, 200, 50),
}

-- ═══════════ ScreenGui ═══════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "cxcxc06_Hub"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = (gethui and gethui()) or CoreGui

-- ═══════════════════════════════════════════════════════════
-- 🌟 دکمه شناور (Floating Orb)
-- ═══════════════════════════════════════════════════════════
local FloatBtn = Instance.new("TextButton")
FloatBtn.Name = "FloatBtn"
FloatBtn.Size = UDim2.new(0, 60, 0, 60)
FloatBtn.Position = UDim2.new(0, 25, 0.42, 0)
FloatBtn.BackgroundColor3 = THEME.Primary
FloatBtn.Text = "🛡"
FloatBtn.TextColor3 = THEME.Text
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 28
FloatBtn.AutoButtonColor = false
FloatBtn.BorderSizePixel = 0
FloatBtn.Parent = ScreenGui

local FloatCorner = Instance.new("UICorner")
FloatCorner.CornerRadius = UDim.new(1, 0)
FloatCorner.Parent = FloatBtn

local FloatStroke = Instance.new("UIStroke")
FloatStroke.Color = THEME.Glow
FloatStroke.Thickness = 2.5
FloatStroke.Transparency = 0.2
FloatStroke.Parent = FloatBtn

local FloatGrad = Instance.new("UIGradient")
FloatGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, THEME.Cyan),
    ColorSequenceKeypoint.new(0.5, THEME.Primary),
    ColorSequenceKeypoint.new(1, THEME.Light),
}
FloatGrad.Rotation = 0
FloatGrad.Parent = FloatBtn

-- 🌀 چرخش گرادیانت دکمه شناور
task.spawn(function()
    local spin = 0
    while FloatBtn and FloatBtn.Parent do
        spin = (spin + 2) % 360
        FloatGrad.Rotation = spin
        task.wait(0.03)
    end
end)

-- 💗 پالس دکمه شناور
task.spawn(function()
    while FloatBtn and FloatBtn.Parent do
        TweenService:Create(FloatStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Transparency = 0.8, Thickness = 3.5 }):Play()
        TweenService:Create(FloatBtn, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Size = UDim2.new(0, 66, 0, 66) }):Play()
        task.wait(1.2)
        TweenService:Create(FloatStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Transparency = 0.2, Thickness = 2.5 }):Play()
        TweenService:Create(FloatBtn, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Size = UDim2.new(0, 60, 0, 60) }):Play()
        task.wait(1.2)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- 🎨 پنل اصلی
-- ═══════════════════════════════════════════════════════════
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 470)
MainFrame.Position = UDim2.new(0.5, -160, 0.25, 0)
MainFrame.BackgroundColor3 = THEME.Darker
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Visible = false
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainScale = Instance.new("UIScale")
MainScale.Scale = 0
MainScale.Parent = MainFrame

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = THEME.Glow
MainStroke.Thickness = 2
MainStroke.Transparency = 0.1
MainStroke.Parent = MainFrame

local MainGrad = Instance.new("UIGradient")
MainGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, THEME.Primary),
    ColorSequenceKeypoint.new(0.5, THEME.Darker),
    ColorSequenceKeypoint.new(1, THEME.Primary),
}
MainGrad.Rotation = 135
MainGrad.Parent = MainFrame

-- 🌟 هاله درخشش پشت پنل
local GlowBg = Instance.new("Frame")
GlowBg.Size = UDim2.new(1, 40, 1, 40)
GlowBg.Position = UDim2.new(0, -20, 0, -20)
GlowBg.BackgroundColor3 = THEME.Glow
GlowBg.BackgroundTransparency = 0.9
GlowBg.BorderSizePixel = 0
GlowBg.ZIndex = 0
GlowBg.Parent = MainFrame
local GlowBgCorner = Instance.new("UICorner")
GlowBgCorner.CornerRadius = UDim.new(0, 22)
GlowBgCorner.Parent = GlowBg

-- 🌊 پالس هاله
task.spawn(function()
    while MainFrame and MainFrame.Parent do
        if MainFrame.Visible then
            TweenService:Create(GlowBg, TweenInfo.new(1.8, Enum.EasingStyle.Sine), { BackgroundTransparency = 0.75, Size = UDim2.new(1, 60, 1, 60) }):Play()
            task.wait(1.8)
            TweenService:Create(GlowBg, TweenInfo.new(1.8, Enum.EasingStyle.Sine), { BackgroundTransparency = 0.9, Size = UDim2.new(1, 40, 1, 40) }):Play()
        end
        task.wait(1.8)
    end
end)

-- ═══════════ هدر پنل ═══════════
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 52)
TitleBar.BackgroundColor3 = THEME.Primary
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 16)
TitleCorner.Parent = TitleBar

local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 14)
TitleFix.Position = UDim2.new(0, 0, 1, -14)
TitleFix.BackgroundColor3 = THEME.Primary
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

local TitleGrad = Instance.new("UIGradient")
TitleGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, THEME.Light),
    ColorSequenceKeypoint.new(0.5, THEME.Primary),
    ColorSequenceKeypoint.new(1, THEME.Light),
}
TitleGrad.Rotation = 0
TitleGrad.Parent = TitleBar

-- 🌠 انیمیشن موج هدر
task.spawn(function()
    while TitleBar and TitleBar.Parent do
        for i = 0, 360, 3 do
            if not TitleBar.Parent then break end
            TitleGrad.Rotation = i
            task.wait(0.04)
        end
    end
end)

-- اسم پنل
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -70, 0, 24)
TitleLabel.Position = UDim2.new(0, 18, 0, 2)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "🛡 cxcxc06"
TitleLabel.TextColor3 = THEME.Text
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = 17
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- اسم سازنده (زیر اسم پنل)
local CreatorLabel = Instance.new("TextLabel")
CreatorLabel.Size = UDim2.new(1, -70, 0, 16)
CreatorLabel.Position = UDim2.new(0, 18, 0, 26)
CreatorLabel.BackgroundTransparency = 1
CreatorLabel.Text = "سازنده: XXXXXREDF7"
CreatorLabel.TextColor3 = THEME.Cyan
CreatorLabel.Font = Enum.Font.GothamBold
CreatorLabel.TextSize = 11
CreatorLabel.TextXAlignment = Enum.TextXAlignment.Left
CreatorLabel.Parent = TitleBar

-- ✨ درخشش پس‌زمینه اسم سازنده (افکت گاد)
local CreatorGlow = Instance.new("TextLabel")
CreatorGlow.Size = UDim2.new(1, -70, 0, 16)
CreatorGlow.Position = UDim2.new(0, 18, 0, 26)
CreatorGlow.BackgroundTransparency = 1
CreatorGlow.Text = "سازنده: XXXXXREDF7"
CreatorGlow.TextColor3 = THEME.Glow
CreatorGlow.Font = Enum.Font.GothamBold
CreatorGlow.TextSize = 11
CreatorGlow.TextXAlignment = Enum.TextXAlignment.Left
CreatorGlow.TextTransparency = 0.7
CreatorGlow.ZIndex = TitleBar.ZIndex - 1
CreatorGlow.Parent = TitleBar

-- انیمیشن درخشش اسم سازنده
task.spawn(function()
    while CreatorLabel and CreatorLabel.Parent do
        TweenService:Create(CreatorLabel, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { TextColor3 = THEME.Glow }):Play()
        task.wait(1.2)
        TweenService:Create(CreatorLabel, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { TextColor3 = THEME.Cyan }):Play()
        task.wait(1.2)
    end
end)

task.spawn(function()
    while CreatorGlow and CreatorGlow.Parent do
        TweenService:Create(CreatorGlow, TweenInfo.new(1.5, Enum.EasingStyle.Sine), { TextTransparency = 0.3, TextSize = 13 }):Play()
        task.wait(1.5)
        TweenService:Create(CreatorGlow, TweenInfo.new(1.5, Enum.EasingStyle.Sine), { TextTransparency = 0.7, TextSize = 11 }):Play()
        task.wait(1.5)
    end
end)

-- ✕ دکمه بستن
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -38, 0.5, -15)
CloseBtn.BackgroundColor3 = THEME.Danger
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextSize = 16
CloseBtn.AutoButtonColor = false
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 10)
CloseCorner.Parent = CloseBtn

-- ═══════════ فوتر (امضای سازنده) ═══════════
local FooterFrame = Instance.new("Frame")
FooterFrame.Size = UDim2.new(1, 0, 0, 30)
FooterFrame.Position = UDim2.new(0, 0, 1, -30)
FooterFrame.BackgroundColor3 = THEME.Primary
FooterFrame.BackgroundTransparency = 0.3
FooterFrame.BorderSizePixel = 0
FooterFrame.ZIndex = 5
FooterFrame.Parent = MainFrame

local FooterCorner = Instance.new("UICorner")
FooterCorner.CornerRadius = UDim.new(0, 12)
FooterCorner.Parent = FooterFrame

local FooterFix = Instance.new("Frame")
FooterFix.Size = UDim2.new(1, 0, 0, 12)
FooterFix.Position = UDim2.new(0, 0, 0, 0)
FooterFix.BackgroundColor3 = THEME.Primary
FooterFix.BackgroundTransparency = 0.3
FooterFix.BorderSizePixel = 0
FooterFix.ZIndex = 5
FooterFix.Parent = FooterFrame

local FooterLabel = Instance.new("TextLabel")
FooterLabel.Size = UDim2.new(1, -20, 1, 0)
FooterLabel.Position = UDim2.new(0, 10, 0, 0)
FooterLabel.BackgroundTransparency = 1
FooterLabel.Text = "✨ Made by XXXXXREDF7 ✨"
FooterLabel.TextColor3 = THEME.Text
FooterLabel.Font = Enum.Font.GothamBlack
FooterLabel.TextSize = 12
FooterLabel.ZIndex = 6
FooterLabel.Parent = FooterFrame

-- انیمیشن درخشش فوتر
task.spawn(function()
    while FooterLabel and FooterLabel.Parent do
        TweenService:Create(FooterLabel, TweenInfo.new(1.5, Enum.EasingStyle.Sine), { TextColor3 = THEME.Glow }):Play()
        TweenService:Create(FooterFrame, TweenInfo.new(1.5, Enum.EasingStyle.Sine), { BackgroundColor3 = THEME.Light }):Play()
        task.wait(1.5)
        TweenService:Create(FooterLabel, TweenInfo.new(1.5, Enum.EasingStyle.Sine), { TextColor3 = THEME.Cyan }):Play()
        TweenService:Create(FooterFrame, TweenInfo.new(1.5, Enum.EasingStyle.Sine), { BackgroundColor3 = THEME.Primary }):Play()
        task.wait(1.5)
    end
end)

-- ═══════════ محتوای اسکرول‌شونده ═══════════
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -20, 1, -142)
ContentFrame.Position = UDim2.new(0, 10, 0, 58)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = THEME.Glow
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentFrame.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 8)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = ContentFrame

local UIPadding = Instance.new("UIPadding")
UIPadding.PaddingTop = UDim.new(0, 5)
UIPadding.PaddingBottom = UDim.new(0, 10)
UIPadding.Parent = ContentFrame

-- ═══════════ تابع ساخت دکمه ═══════════
local function createButton(text, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 42)
    btn.BackgroundColor3 = THEME.Dark
    btn.Text = text
    btn.TextColor3 = THEME.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.BorderSizePixel = 0
    btn.Parent = ContentFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = color or THEME.Glow
    stroke.Thickness = 1
    stroke.Transparency = 0.4
    stroke.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), { BackgroundColor3 = THEME.Primary }):Play()
        TweenService:Create(stroke, TweenInfo.new(0.2), { Transparency = 0 }):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), { BackgroundColor3 = THEME.Dark }):Play()
        TweenService:Create(stroke, TweenInfo.new(0.2), { Transparency = 0.4 }):Play()
    end)

    btn.MouseButton1Click:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = THEME.Light }):Play()
        task.delay(0.15, function()
            TweenService:Create(btn, TweenInfo.new(0.3), { BackgroundColor3 = THEME.Dark }):Play()
        end)
        if callback then callback() end
    end)

    return btn
end

-- ═══════════════════════════════════════════════════════════
-- 📸 بخش ۱: F3X و عکس
-- ═══════════════════════════════════════════════════════════
createButton("📸 نمایش عکس (F3X)", THEME.Gold, function()
    local decal = Instance.new("Decal")
    decal.Texture = "rbxassetid://108505051369335"
    local part = Instance.new("Part")
    part.Size = Vector3.new(10, 10, 0.2)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        part.Position = char.HumanoidRootPart.Position + Vector3.new(0, 5, -8)
    else
        part.Position = Vector3.new(0, 10, 0)
    end
    part.Anchored = true
    part.CanCollide = false
    part.Material = Enum.Material.Neon
    part.Color = THEME.Glow
    part.Transparency = 0.3
    part.Parent = workspace
    decal.Parent = part
    task.delay(15, function()
        if part and part.Parent then part:Destroy() end
    end)
end)

createButton("🌌 اسکای‌باکس (آبی)", THEME.Cyan, function()
    local sky = Instance.new("Sky")
    sky.SkyboxBk = "rbxassetid://159454299"
    sky.SkyboxDn = "rbxassetid://159454296"
    sky.SkyboxFt = "rbxassetid://159454293"
    sky.SkyboxLf = "rbxassetid://159454286"
    sky.SkyboxRt = "rbxassetid://159454300"
    sky.SkyboxUp = "rbxassetid://159454288"
    sky.Parent = Lighting
    task.delay(30, function()
        if sky and sky.Parent then sky:Destroy() end
    end)
end)

-- ═══════════════════════════════════════════════════════════
-- 🎵 بخش ۲: آهنگ‌ها
-- ═══════════════════════════════════════════════════════════
createButton("🎵 آهنگ ۱ (88982673611296)", THEME.Success, function()
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://88982673611296"
    sound.Volume = 0.5
    sound.Parent = SoundService
    sound:Play()
    task.delay(60, function()
        if sound and sound.Parent then sound:Destroy() end
    end)
end)

createButton("🎵 آهنگ ۲ (73056619288510)", THEME.Success, function()
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://73056619288510"
    sound.Volume = 0.5
    sound.Parent = SoundService
    sound:Play()
    task.delay(60, function()
        if sound and sound.Parent then sound:Destroy() end
    end)
end)

-- ═══════════════════════════════════════════════════════════
-- 🛡 بخش ۳: Anti-Slap (بهبودیافته)
-- ═══════════════════════════════════════════════════════════
local antiSlapEnabled = false
local antiSlapBtn = createButton("🛡 Anti-Slap: OFF", THEME.Glow, function() end)

local function antiSlapLoop()
    while antiSlapEnabled do
        local char = LocalPlayer.Character
        if char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BodyAngularVelocity") then
                    v:Destroy()
                elseif v:IsA("BodyGyro") and v.MaxTorque ~= Vector3.new(8999999488, 8999999488, 8999999488) and v.D ~= 500 and v.D ~= 50 and v.P ~= 90000 then
                    v:Destroy()
                elseif v:IsA("BodyVelocity") and v.MaxForce ~= Vector3.new(8999999488, 8999999488, 8999999488) and v.Velocity ~= Vector3.zero then
                    v:Destroy()
                end
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.Sit = false
                hum.PlatformStand = false
            end
        end
        task.wait(0.3)
    end
end

antiSlapBtn.MouseButton1Click:Connect(function()
    antiSlapEnabled = not antiSlapEnabled
    if antiSlapEnabled then
        antiSlapBtn.Text = "🛡 Anti-Slap: ON"
        antiSlapBtn.TextColor3 = THEME.Success
        task.spawn(antiSlapLoop)
    else
        antiSlapBtn.Text = "🛡 Anti-Slap: OFF"
        antiSlapBtn.TextColor3 = THEME.Text
    end
end)

-- ═══════════════════════════════════════════════════════════
-- ✈️ بخش ۴: پرواز (Fly)
-- ═══════════════════════════════════════════════════════════
local flying = false
local bodyVel, bodyGyro
local flyBtn = createButton("✈️ پرواز: OFF", THEME.Light, function() end)

flyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        flyBtn.Text = "✈️ پرواز: ON"
        flyBtn.TextColor3 = THEME.Success
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local root = char.HumanoidRootPart
            bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bodyVel.Velocity = Vector3.zero
            bodyVel.Parent = root
            bodyGyro = Instance.new("BodyGyro")
            bodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
            bodyGyro.Parent = root
        end
    else
        flyBtn.Text = "✈️ پرواز: OFF"
        flyBtn.TextColor3 = THEME.Text
        if bodyVel then bodyVel:Destroy() bodyVel = nil end
        if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
    end
end)

RunService.Heartbeat:Connect(function()
    if flying and bodyVel and bodyGyro and LocalPlayer.Character then
        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local cam = workspace.CurrentCamera
            bodyGyro.CFrame = cam.CFrame
            local move = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move + Vector3.new(0, -1, 0) end
            bodyVel.Velocity = move.Magnitude > 0 and move.Unit * 60 or Vector3.zero
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
-- 🔮 بخش ۵: هاب‌های دیگه
-- ═══════════════════════════════════════════════════════════
createButton("🔮 Cryptic Hub", THEME.Glow, function()
    -- لینک loadstring خودت رو اینجا بذ
