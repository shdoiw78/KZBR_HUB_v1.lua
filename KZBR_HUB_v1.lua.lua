--[[
   💩 سكربت Poop Minigame GUI متكامل + حقوق KZBR
   ✨ مميزات السكربت:
   - أيقونة 💩 بحواف نيون متغيرة قابلة للسحب
   - قائمة أنيقة وسط الشاشة قابلة للسحب
   - زر تبرز تلقائي (تشغيل/إيقاف)
   - ميزة اختراق الجدران (NoClip)
   - زر تغيير اللغة العربية / الإنجليزية
   - قائمة رابط Telegram مع زر نسخ أنيق
   - إشعارات نسخ الرابط بالعربي والإنجليزي
   - إشعار صل على محمد وآل محمد كل 25 ثانية
   - تصميم احترافي بالكامل ❤️
   - جميع الحقوق محفوظة لـ KZBR
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- إعدادات أساسية
local language = "ar"
local enabled = false
local noclipEnabled = false
local connection

-- إنشاء واجهة GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KZBR_PoopGUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- أيقونة التحكم 💩
local IconButton = Instance.new("TextButton")
IconButton.Size = UDim2.new(0, 60, 0, 60)
IconButton.Position = UDim2.new(0, 30, 0, 30)
IconButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
IconButton.Text = "💩"
IconButton.Font = Enum.Font.SourceSansBold
IconButton.TextSize = 34
IconButton.TextColor3 = Color3.fromRGB(255, 255, 255)
IconButton.Parent = ScreenGui

local IconUICorner = Instance.new("UICorner")
IconUICorner.CornerRadius = UDim.new(0, 15)
IconUICorner.Parent = IconButton

local IconUIStroke = Instance.new("UIStroke")
IconUIStroke.Thickness = 3
IconUIStroke.Color = Color3.fromRGB(0, 255, 255)
IconUIStroke.Parent = IconButton

-- القائمة الرئيسية
local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 260, 0, 300)
MenuFrame.Position = UDim2.new(0.5, -130, 0.5, -150)
MenuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui
MenuFrame.Active = true
MenuFrame.Draggable = true

local MenuUICorner = Instance.new("UICorner")
MenuUICorner.CornerRadius = UDim.new(0, 15)
MenuUICorner.Parent = MenuFrame

local MenuUIStroke = Instance.new("UIStroke")
MenuUIStroke.Thickness = 3
MenuUIStroke.Color = Color3.fromRGB(0, 255, 255)
MenuUIStroke.Parent = MenuFrame

-- حقوق KZBR
local RightsLabel = Instance.new("TextLabel")
RightsLabel.Size = UDim2.new(1, 0, 0, 30)
RightsLabel.Position = UDim2.new(0, 0, 0, 5)
RightsLabel.BackgroundTransparency = 1
RightsLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
RightsLabel.Text = "KZBR"
RightsLabel.Font = Enum.Font.GothamBold
RightsLabel.TextScaled = true
RightsLabel.Parent = MenuFrame

-- زر إغلاق X
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(0, 5, 0, 5)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextScaled = true
CloseButton.Parent = MenuFrame

CloseButton.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

-- زر الرابط
local LinkButton = Instance.new("TextButton")
LinkButton.Size = UDim2.new(0, 30, 0, 30)
LinkButton.Position = UDim2.new(1, -35, 0, 5)
LinkButton.BackgroundTransparency = 1
LinkButton.Text = "‹"
LinkButton.TextColor3 = Color3.fromRGB(0, 255, 255)
LinkButton.Font = Enum.Font.GothamBold
LinkButton.TextScaled = true
LinkButton.Parent = MenuFrame

-- زر تبرز تلقائي
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 220, 0, 40)
ToggleButton.Position = UDim2.new(0.5, -110, 0, 50)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.Gotham
ToggleButton.TextScaled = true
ToggleButton.Text = "تفعيل التبرز التلقائي"
ToggleButton.Parent = MenuFrame

local ToggleUICorner = Instance.new("UICorner")
ToggleUICorner.CornerRadius = UDim.new(0, 12)
ToggleUICorner.Parent = ToggleButton

local ToggleUIStroke = Instance.new("UIStroke")
ToggleUIStroke.Thickness = 2
ToggleUIStroke.Color = Color3.fromRGB(0, 255, 255)
ToggleUIStroke.Parent = ToggleButton

-- زر اختراق الجدران
local NoClipButton = Instance.new("TextButton")
NoClipButton.Size = UDim2.new(0, 220, 0, 40)
NoClipButton.Position = UDim2.new(0.5, -110, 0, 100)
NoClipButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
NoClipButton.TextColor3 = Color3.fromRGB(255, 255, 255)
NoClipButton.Font = Enum.Font.Gotham
NoClipButton.TextScaled = true
NoClipButton.Text = "تفعيل اختراق الجدران"
NoClipButton.Parent = MenuFrame

local NoClipUICorner = Instance.new("UICorner")
NoClipUICorner.CornerRadius = UDim.new(0, 12)
NoClipUICorner.Parent = NoClipButton

local NoClipUIStroke = Instance.new("UIStroke")
NoClipUIStroke.Thickness = 2
NoClipUIStroke.Color = Color3.fromRGB(0, 255, 255)
NoClipUIStroke.Parent = NoClipButton

-- زر تغيير اللغة
local LangButton = Instance.new("TextButton")
LangButton.Size = UDim2.new(0, 220, 0, 40)
LangButton.Position = UDim2.new(0.5, -110, 0, 150)
LangButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LangButton.TextColor3 = Color3.fromRGB(255, 255, 255)
LangButton.Font = Enum.Font.Gotham
LangButton.TextScaled = true
LangButton.Text = "اللغة: العربية"
LangButton.Parent = MenuFrame

local LangUICorner = Instance.new("UICorner")
LangUICorner.CornerRadius = UDim.new(0, 12)
LangUICorner.Parent = LangButton

local LangUIStroke = Instance.new("UIStroke")
LangUIStroke.Thickness = 2
LangUIStroke.Color = Color3.fromRGB(0, 255, 255)
LangUIStroke.Parent = LangButton

-- القائمة الثانية للرابط
local LinkFrame = Instance.new("Frame")
LinkFrame.Size = UDim2.new(0, 260, 0, 150)
LinkFrame.Position = UDim2.new(0.5, -130, 0.5, -75)
LinkFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
LinkFrame.Visible = false
LinkFrame.Parent = ScreenGui
LinkFrame.Active = true
LinkFrame.Draggable = true

local LinkUICorner = Instance.new("UICorner")
LinkUICorner.CornerRadius = UDim.new(0, 15)
LinkUICorner.Parent = LinkFrame

local LinkUIStroke = Instance.new("UIStroke")
LinkUIStroke.Thickness = 3
LinkUIStroke.Color = Color3.fromRGB(0, 255, 255)
LinkUIStroke.Parent = LinkFrame

local LinkLabel = Instance.new("TextLabel")
LinkLabel.Size = UDim2.new(1, -20, 0, 40)
LinkLabel.Position = UDim2.new(0, 10, 0, 20)
LinkLabel.BackgroundTransparency = 1
LinkLabel.Text = "https://t.me/KZBR7"
LinkLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
LinkLabel.Font = Enum.Font.GothamBold
LinkLabel.TextScaled = true
LinkLabel.Parent = LinkFrame

local CopyButton = Instance.new("TextButton")
CopyButton.Size = UDim2.new(0, 100, 0, 35)
CopyButton.Position = UDim2.new(0.5, -110, 1, -50)
CopyButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.Text = "نسخ / Copy"
CopyButton.Font = Enum.Font.Gotham
CopyButton.TextScaled = true
CopyButton.Parent = LinkFrame

local BackButton = Instance.new("TextButton")
BackButton.Size = UDim2.new(0, 100, 0, 35)
BackButton.Position = UDim2.new(0.5, 10, 1, -50)
BackButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
BackButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BackButton.Text = "رجوع / Back"
BackButton.Font = Enum.Font.Gotham
BackButton.TextScaled = true
BackButton.Parent = LinkFrame

local CopyUICorner = Instance.new("UICorner")
CopyUICorner.CornerRadius = UDim.new(0, 10)
CopyUICorner.Parent = CopyButton

local BackUICorner = Instance.new("UICorner")
BackUICorner.CornerRadius = UDim.new(0, 10)
BackUICorner.Parent = BackButton

-- فتح وإغلاق القائمة
IconButton.MouseButton1Click:Connect(function()
	MenuFrame.Visible = not MenuFrame.Visible
end)

LinkButton.MouseButton1Click:Connect(function()
	MenuFrame.Visible = false
	LinkFrame.Visible = true
end)

BackButton.MouseButton1Click:Connect(function()
	LinkFrame.Visible = false
	MenuFrame.Visible = true
end)

-- نسخ الرابط
CopyButton.MouseButton1Click:Connect(function()
	setclipboard("https://t.me/KZBR7")
	game.StarterGui:SetCore("SendNotification", {
		Title = "Copy Link",
		Text = "تم النسخ ✅ | الصق الرابط في المتصفح\nPaste the link in your browser",
		Duration = 5
	})
end)

-- وظيفة NoClip
RunService.Stepped:Connect(function()
	if noclipEnabled and LocalPlayer.Character then
		for _, part in pairs(LocalPlayer.Character:GetChildren()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

NoClipButton.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled
	NoClipButton.Text = noclipEnabled and (language=="ar" and "إيقاف اختراق الجدران" or "Disable NoClip")
		or (language=="ar" and "تفعيل اختراق الجدران" or "Enable NoClip")
end)

-- تشغيل التبرز التلقائي
local function runPoopScript()
	return RunService.RenderStepped:Connect(function()
		if enabled then
			local StartPoop = ReplicatedStorage:WaitForChild("StartPoopMinigameServer")
			local PoopBrain = ReplicatedStorage:WaitForChild("PoopBrainrotEvent")
			local PoopSuccess = ReplicatedStorage:WaitForChild("PoopSuccessEvent")
			StartPoop:FireServer()
			for i=1,15 do
				PoopBrain:FireServer(2,6)
			end
			PoopSuccess:FireServer()
		end
	end)
end

ToggleButton.MouseButton1Click:Connect(function()
	enabled = not enabled
	if enabled then
		ToggleButton.Text = language=="ar" and "إيقاف التبرز" or "Stop Poop"
		connection = runPoopScript()
	else
		ToggleButton.Text = language=="ar" and "تفعيل التبرز التلقائي" or "Start Poop"
		if connection then connection:Disconnect() end
	end
end)

-- تغيير اللغة
LangButton.MouseButton1Click:Connect(function()
	if language=="ar" then
		language="en"
		LangButton.Text="Language: English"
		ToggleButton.Text = enabled and "Stop Poop" or "Start Poop"
		NoClipButton.Text = noclipEnabled and "Disable NoClip" or "Enable NoClip"
	else
		language="ar"
		LangButton.Text="اللغة: العربية"
		ToggleButton.Text = enabled and "إيقاف التبرز" or "تفعيل التبرز التلقائي"
		NoClipButton.Text = noclipEnabled and "إيقاف اختراق الجدران" or "تفعيل اختراق الجدران"
	end
end)

-- ألوان نيون متغيرة
spawn(function()
	while true do
		for i = 0,1,0.01 do
			local neonColor = Color3.fromHSV(i,1,1)
			IconUIStroke.Color = neonColor
			MenuUIStroke.Color = neonColor
			ToggleUIStroke.Color = neonColor
			NoClipUIStroke.Color = neonColor
			LangUIStroke.Color = neonColor
			LinkUIStroke.Color = neonColor
			wait(0.03)
		end
	end
end)

-- إشعار الصلاة على محمد وآل محمد
spawn(function()
	while true do
		wait(25)
		game.StarterGui:SetCore("SendNotification", {
			Title = "تذكير",
			Text = "اللهم صلِ على محمد وآل محمد ﷺ",
			Duration = 5
		})
	end
end)