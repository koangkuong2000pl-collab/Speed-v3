-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0, 220, 0, 120)
Main.Position = UDim2.new(0.75, 0, 0.4, 0)
Main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = Main

Main.Active = true
Main.Draggable = true

local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Parent = Main
SpeedBtn.Size = UDim2.new(0, 80, 0, 40)
SpeedBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
SpeedBtn.Text = "OFF"
SpeedBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
SpeedBtn.TextScaled = true

local SpeedCorner = Instance.new("UICorner")
SpeedCorner.CornerRadius = UDim.new(0, 15)
SpeedCorner.Parent = SpeedBtn

local TikTokBtn = Instance.new("TextButton")
TikTokBtn.Parent = Main
TikTokBtn.Size = UDim2.new(0, 80, 0, 40)
TikTokBtn.Position = UDim2.new(0.55, 0, 0.3, 0)
TikTokBtn.Text = "TikTok"
TikTokBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TikTokBtn.TextColor3 = Color3.fromRGB(255,255,255)
TikTokBtn.TextScaled = true

local TikCorner = Instance.new("UICorner")
TikCorner.CornerRadius = UDim.new(0, 15)
TikCorner.Parent = TikTokBtn

local enabled = false
local player = game.Players.LocalPlayer
local humanoid = player.Character:WaitForChild("Humanoid")

local normalSpeed = 16
local fastSpeed = 80

SpeedBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        SpeedBtn.Text = "ON"
        SpeedBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        humanoid.WalkSpeed = fastSpeed
    else
        SpeedBtn.Text = "OFF"
        SpeedBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        humanoid.WalkSpeed = normalSpeed
    end
end)

TikTokBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("miyu.yokai")
        TikTokBtn.Text = "Copied!"
        wait(1)
        TikTokBtn.Text = "TikTok"
    else
        TikTokBtn.Text = "No Support"
        wait(1)
        TikTokBtn.Text = "TikTok"
    end
end)
