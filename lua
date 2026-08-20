-- Services
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")

local pg = Players.LocalPlayer:WaitForChild("PlayerGui")

-- ScreenGui Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PermanentFruitShopBypass"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 290, 0, 170)
MainFrame.Position = UDim2.new(0.5, -145, 0.5, -85)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

-- Soft Glow Border
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(130, 90, 255)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.4
Stroke.Parent = MainFrame

-- Flash Overlay
local FlashOverlay = Instance.new("Frame")
FlashOverlay.Name = "FlashOverlay"
FlashOverlay.Size = UDim2.new(1, 0, 1, 0)
FlashOverlay.BackgroundColor3 = Color3.fromRGB(180, 140, 255)
FlashOverlay.BackgroundTransparency = 1
FlashOverlay.BorderSizePixel = 0
FlashOverlay.ZIndex = 10
FlashOverlay.Parent = MainFrame

local FlashCorner = Instance.new("UICorner")
FlashCorner.CornerRadius = UDim.new(0, 14)
FlashCorner.Parent = FlashOverlay

-- Title Bar (Drag Area for Big UI)
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundTransparency = 1
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "💎 Permanent Fruit Shop Bypass"
Title.TextColor3 = Color3.fromRGB(220, 200, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

-- Hide / Minimize Button
local HideButton = Instance.new("TextButton")
HideButton.Name = "HideButton"
HideButton.Size = UDim2.new(0, 28, 0, 28)
HideButton.Position = UDim2.new(1, -36, 0, 6)
HideButton.BackgroundColor3 = Color3.fromRGB(35, 30, 50)
HideButton.BorderSizePixel = 0
HideButton.Text = "−"
HideButton.TextColor3 = Color3.fromRGB(200, 190, 255)
HideButton.Font = Enum.Font.GothamBold
HideButton.TextSize = 20
HideButton.AutoButtonColor = false
HideButton.Parent = TitleBar

local HideCorner = Instance.new("UICorner")
HideCorner.CornerRadius = UDim.new(0, 8)
HideCorner.Parent = HideButton

-- Bypass Button
local BypassButton = Instance.new("TextButton")
BypassButton.Name = "BypassButton"
BypassButton.Size = UDim2.new(1, -24, 0, 48)
BypassButton.Position = UDim2.new(0, 12, 0, 50)
BypassButton.BackgroundColor3 = Color3.fromRGB(28, 26, 38)
BypassButton.BorderSizePixel = 0
BypassButton.Text = ""
BypassButton.AutoButtonColor = false
BypassButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 10)
ButtonCorner.Parent = BypassButton

local ButtonStroke = Instance.new("UIStroke")
ButtonStroke.Color = Color3.fromRGB(110, 80, 220)
ButtonStroke.Thickness = 1
ButtonStroke.Transparency = 0.55
ButtonStroke.Parent = BypassButton

local ButtonText = Instance.new("TextLabel")
ButtonText.Size = UDim2.new(1, 0, 1, 0)
ButtonText.BackgroundTransparency = 1
ButtonText.Text = "👀 Bypass Shop"
ButtonText.TextColor3 = Color3.fromRGB(235, 230, 255)
ButtonText.Font = Enum.Font.GothamBold
ButtonText.TextSize = 17
ButtonText.Parent = BypassButton

-- Hover animation
BypassButton.MouseEnter:Connect(function()
	TweenService:Create(BypassButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(38, 34, 55)}):Play()
	TweenService:Create(ButtonStroke, TweenInfo.new(0.2), {Transparency = 0.25}):Play()
end)

BypassButton.MouseLeave:Connect(function()
	TweenService:Create(BypassButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(28, 26, 38)}):Play()
	TweenService:Create(ButtonStroke, TweenInfo.new(0.2), {Transparency = 0.55}):Play()
end)

-- Progress Bar Background
local ProgressBG = Instance.new("Frame")
ProgressBG.Name = "ProgressBG"
ProgressBG.Size = UDim2.new(1, -24, 0, 8)
ProgressBG.Position = UDim2.new(0, 12, 0, 110)
ProgressBG.BackgroundColor3 = Color3.fromRGB(35, 32, 48)
ProgressBG.BorderSizePixel = 0
ProgressBG.Visible = false
ProgressBG.Parent = MainFrame

local ProgressBGCorner = Instance.new("UICorner")
ProgressBGCorner.CornerRadius = UDim.new(1, 0)
ProgressBGCorner.Parent = ProgressBG

-- Progress Bar Fill
local ProgressBar = Instance.new("Frame")
ProgressBar.Name = "Progress"
ProgressBar.Size = UDim2.new(0, 0, 1, 0)
ProgressBar.BackgroundColor3 = Color3.fromRGB(50, 220, 100)
ProgressBar.BorderSizePixel = 0
ProgressBar.Parent = ProgressBG

local ProgressCorner = Instance.new("UICorner")
ProgressCorner.CornerRadius = UDim.new(1, 0)
ProgressCorner.Parent = ProgressBar

-- Status Text
local StatusText = Instance.new("TextLabel")
StatusText.Name = "StatusText"
StatusText.Size = UDim2.new(1, -24, 0, 16)
StatusText.Position = UDim2.new(0, 12, 0, 122)
StatusText.BackgroundTransparency = 1
StatusText.Text = ""
StatusText.TextColor3 = Color3.fromRGB(255, 70, 70)
StatusText.Font = Enum.Font.Gotham
StatusText.TextSize = 11
StatusText.TextXAlignment = Enum.TextXAlignment.Center
StatusText.Visible = false
StatusText.Parent = MainFrame

-- Success Label
local SuccessLabel = Instance.new("TextLabel")
SuccessLabel.Size = UDim2.new(1, -24, 0, 20)
SuccessLabel.Position = UDim2.new(0, 12, 0, 112)
SuccessLabel.BackgroundTransparency = 1
SuccessLabel.Text = "✅ Success Bypassing Shop"
SuccessLabel.TextColor3 = Color3.fromRGB(100, 255, 160)
SuccessLabel.Font = Enum.Font.GothamBold
SuccessLabel.TextSize = 13
SuccessLabel.Visible = false
SuccessLabel.Parent = MainFrame

-- Credits
local Credits = Instance.new("TextLabel")
Credits.Name = "Credits"
Credits.Size = UDim2.new(1, 0, 0, 16)
Credits.Position = UDim2.new(0, 0, 1, -20)
Credits.BackgroundTransparency = 1
Credits.Text = "Made by Mochii Scripts"
Credits.TextColor3 = Color3.fromRGB(120, 115, 140)
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 11
Credits.Parent = MainFrame

-- Minimized Icon
local MiniIcon = Instance.new("TextLabel")
MiniIcon.Name = "MiniIcon"
MiniIcon.Size = UDim2.new(1, 0, 1, 0)
MiniIcon.BackgroundTransparency = 1
MiniIcon.Text = "💎"
MiniIcon.TextColor3 = Color3.fromRGB(220, 200, 255)
MiniIcon.Font = Enum.Font.GothamBold
MiniIcon.TextSize = 22
MiniIcon.Visible = false
MiniIcon.Parent = MainFrame

-- Flash Function
local function FlashUI()
	FlashOverlay.BackgroundTransparency = 0.45
	TweenService:Create(
		FlashOverlay,
		TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{BackgroundTransparency = 1}
	):Play()
end

----------------------------------------------------
-- SHOP BYPASS OVERLAY FUNCTIONS
----------------------------------------------------

local function fitTextSize(txt)
    local bounds = txt.AbsoluteSize * 0.75
    if bounds.X <= 0 or bounds.Y <= 0 then return end
    local lo, hi, best = 4, 300, 4
    while lo <= hi do
        local mid = math.floor((lo + hi) / 2)
        local sz = TextService:GetTextSize(txt.Text, mid, txt.Font, Vector2.new(math.huge, math.huge))
        if sz.X <= bounds.X and sz.Y <= bounds.Y then
            best = mid
            lo = mid + 1
        else
            hi = mid - 1
        end
    end
    txt.TextSize = best
end

local function createOwnedLabel()
    local frame = Instance.new("Frame")
    frame.Name = "OwnedLabel"
    frame:SetAttribute("FE4ROverlay", true)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.AutomaticSize = Enum.AutomaticSize.None
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Position = UDim2.new(-7.96e-8, -80, 0.308, 0)
    frame.Size = UDim2.fromScale(0, 0.247)
    frame.ZIndex = 2

    local ll1 = Instance.new("UIListLayout")
    ll1.SortOrder = Enum.SortOrder.LayoutOrder
    ll1.VerticalAlignment = Enum.VerticalAlignment.Center
    ll1.Padding = UDim.new(0, 0)
    ll1.Parent = frame

    local bg = Instance.new("ImageLabel")
    bg.Name = "Background"
    bg.AnchorPoint = Vector2.new(0.5, 0.5)
    bg.BackgroundColor3 = Color3.fromRGB(29, 29, 29)
    bg.BackgroundTransparency = 1
    bg.BorderColor3 = Color3.fromRGB(255, 214, 49)
    bg.BorderSizePixel = 0
    bg.Image = "rbxassetid://82332807858397"
    bg.ImageColor3 = Color3.fromRGB(0, 0, 0)
    bg.Position = UDim2.fromScale(0.5, 0.5)
    bg.AutomaticSize = Enum.AutomaticSize.None
    bg.SizeConstraint = Enum.SizeConstraint.RelativeYY
    bg.Size = UDim2.fromScale(4.5, 1.1)
    bg.Parent = frame

    local txt = Instance.new("TextLabel")
    txt.Name = "TextLabel"
    txt.AutoLocalize = false
    txt.BackgroundTransparency = 1
    txt.RichText = true
    txt.Text = "(Owned)"
    txt.TextScaled = false
    txt.TextStrokeTransparency = 0
    txt.TextWrapped = false
    txt.ZIndex = 2
    txt.AnchorPoint = Vector2.new(0.5, 0.5)
    txt.AutomaticSize = Enum.AutomaticSize.None
    txt.Font = Enum.Font.PermanentMarker
    txt.Position = UDim2.new(0.5, -11, 0.5, 0)
    txt.Size = UDim2.fromScale(1.17, 1.3)
    txt.TextColor3 = Color3.fromRGB(255, 209, 41)
    txt.TextXAlignment = Enum.TextXAlignment.Center
    txt.TextYAlignment = Enum.TextYAlignment.Center
    txt.Parent = bg

    return frame
end

local function processCard(card)
    local cardButton = card:FindFirstChild("CardButton")
    local profile = cardButton and cardButton:FindFirstChild("Profile")
    local topInfo = profile and profile:FindFirstChild("TopInfo")
    if not topInfo then return false, "no TopInfo" end

    local price = topInfo:FindFirstChild("Price")
    local reallyOwned = (price == nil)

    if reallyOwned then
        for _, child in ipairs(topInfo:GetChildren()) do
            if child.Name == "OwnedLabel" and child:GetAttribute("FE4ROverlay") then
                child:Destroy()
            end
        end
        return true
    end

    local owned = nil
    for _, child in ipairs(topInfo:GetChildren()) do
        if child.Name == "OwnedLabel" and child:GetAttribute("FE4ROverlay") then
            local bg = child:FindFirstChild("Background")
            local txt = bg and bg:FindFirstChild("TextLabel")
            if owned == nil and txt and txt.Size == UDim2.fromScale(1.17, 1.3) and txt.TextScaled == false then
                owned = child
            else
                child:Destroy()
            end
        end
    end
    if not owned then
        owned = createOwnedLabel()
        owned.Parent = topInfo
    end
    if not owned.Visible then owned.Visible = true end

    local currentY = price.Size.Y.Scale
    if owned.Size.Y.Scale ~= currentY then
        owned.Size = UDim2.fromScale(0, currentY)
    end

    local bg = owned:FindFirstChild("Background")
    local txt = bg and bg:FindFirstChild("TextLabel")
    if txt then fitTextSize(txt) end

    if price.Visible then price.Visible = false end
    return true
end

local function processExpandedPanel(shopFrame)
    local btn = shopFrame:FindFirstChild("PermPurchaseButton", true)
    if not btn then return end
    local tooltip = btn:FindFirstChild("ToolTip", true)
    if tooltip and tooltip.Visible then tooltip.Visible = false end
    local overLabel = btn:FindFirstChild("OverLabel", true)
    if overLabel and overLabel.Text ~= "Equip" then
        overLabel.Text = "Equip"
        local under = overLabel:FindFirstChild("UnderLabel")
        if under then under.Text = "Equip" end
    end
end

----------------------------------------------------
-- CLICK EVENT WITH BYPASS SCRIPT INJECTION
----------------------------------------------------

local fakeMessages = {
	"Initializing bypass module...",
	"Injecting fruit shop script...",
	"Bypassing purchase check...",
	"Removing Robux requirement...",
	"Applying permanent access...",
	"Patching server response...",
	"Finalizing bypass...",
	"Almost done..."
}

local bypassConnection = nil
local errorLogged = {}

local function OnBypassClick()
	if ProgressBG.Visible then return end

	SuccessLabel.Visible = false
	StatusText.Visible = true
	ProgressBG.Visible = true
	ProgressBar.Size = UDim2.new(0, 0, 1, 0)
	ProgressBar.BackgroundColor3 = Color3.fromRGB(50, 220, 100)

	local tween = TweenService:Create(
		ProgressBar,
		TweenInfo.new(5, Enum.EasingStyle.Linear),
		{Size = UDim2.new(1, 0, 1, 0)}
	)
	tween:Play()

	local msgIndex = 1
	StatusText.Text = fakeMessages[1]

	task.spawn(function()
		while ProgressBG.Visible do
			task.wait(0.7)
			msgIndex = msgIndex + 1
			if msgIndex > #fakeMessages then
				msgIndex = 1
			end
			if ProgressBG.Visible then
				StatusText.Text = fakeMessages[msgIndex]
			end
		end
	end)

	-- Sisimulan ang Loop Bypass Logic dito
	if not bypassConnection then
		bypassConnection = RunService.Heartbeat:Connect(function()
			local shopFrame = pg:FindFirstChild("FruitShopAndDealer", true)
			if not shopFrame then return end
			local scroll = shopFrame:FindFirstChild("ScrollingFrame", true)
			if scroll then
				for _, card in ipairs(scroll:GetChildren()) do
					if card.Name:find("^Fruit%[") then
						local ok, err = pcall(processCard, card)
						if not ok and not errorLogged[tostring(err)] then
							errorLogged[tostring(err)] = true
							warn("ok: '" .. card.Name .. "':", tostring(err))
						end
					end
				end
			end
			pcall(processExpandedPanel, shopFrame)
		end)
	end

	task.delay(5, function()
		ProgressBar.BackgroundColor3 = Color3.fromRGB(80, 255, 140)
		ProgressBG.Visible = false
		StatusText.Visible = false
		SuccessLabel.Visible = true

		task.delay(3.5, function()
			SuccessLabel.Visible = false
			FlashUI()
		end)
	end)
end

BypassButton.MouseButton1Click:Connect(OnBypassClick)

-- Minimize / Expand System
local isMinimized = false
local originalSize = UDim2.new(0, 290, 0, 170)
local miniSize = UDim2.new(0, 48, 0, 48)

local function SetMinimized(state)
	isMinimized = state

	if state then
		TitleBar.Visible = false
		BypassButton.Visible = false
		ProgressBG.Visible = false
		StatusText.Visible = false
		SuccessLabel.Visible = false
		Credits.Visible = false
		MiniIcon.Visible = true

		TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			Size = miniSize
		}):Play()
	else
		MiniIcon.Visible = false
		TitleBar.Visible = true
		BypassButton.Visible = true
		Credits.Visible = true

		TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			Size = originalSize
		}):Play()
	end
end

HideButton.MouseButton1Click:Connect(function()
	if not isMinimized then
		SetMinimized(true)
	end
end)

-- FIXED DRAG SYSTEM (No Fly, No Teleport, No Accidental Click)
local dragging = false
local dragInput = nil
local dragStartPos = Vector2.new()
local startFramePos = UDim2.new()
local hasDraggedFar = false

MainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if not isMinimized then
			local mousePos = input.Position
			local tPos = TitleBar.AbsolutePosition
			local tSize = TitleBar.AbsoluteSize
			if mousePos.X < tPos.X or mousePos.X > tPos.X + tSize.X or mousePos.Y < tPos.Y or mousePos.Y > tPos.Y + tSize.Y then
				return
			end
		end

		dragging = true
		hasDraggedFar = false
		dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
		startFramePos = MainFrame.Position

		local inputChangedConn
		local inputEndedConn

		inputChangedConn = UserInputService.InputChanged:Connect(function(moveInput)
			if moveInput == dragInput and dragging then
				local currentMousePos = Vector2.new(moveInput.Position.X, moveInput.Position.Y)
				local delta = currentMousePos - dragStartPos

				if delta.Magnitude > 5 then
					hasDraggedFar = true
				end

				MainFrame.Position = UDim2.new(
					startFramePos.X.Scale,
					startFramePos.X.Offset + delta.X,
					startFramePos.Y.Scale,
					startFramePos.Y.Offset + delta.Y
				)
			end
		end)

		inputEndedConn = UserInputService.InputEnded:Connect(function(endInput)
			if endInput.UserInputType == Enum.UserInputType.MouseButton1 or endInput.UserInputType == Enum.UserInputType.Touch then
				dragging = false
				if inputChangedConn then inputChangedConn:Disconnect() end
				if inputEndedConn then inputEndedConn:Disconnect() end

				if isMinimized and not hasDraggedFar then
					SetMinimized(false)
				end
			end
		end)
	end
end)

MainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)
