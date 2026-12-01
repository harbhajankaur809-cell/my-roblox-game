local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage:WaitForChild("MenuChoice")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "MainMenu"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function screen()
	local f = Instance.new("Frame")
	f.Size = UDim2.new(1, 0, 1, 0)
	f.BackgroundColor3 = Color3.fromRGB(15, 10, 40)
	f.BorderSizePixel = 0
	f.Parent = gui
	return f
end

local function label(parent, text, y, h)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(0.8, 0, 0, h)
	l.Position = UDim2.new(0.1, 0, 0, y)
	l.BackgroundTransparency = 1
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextScaled = true
	l.Font = Enum.Font.GothamBold
	l.Text = text
	l.Parent = parent
	return l
end

local function button(parent, text, y, onClick)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.5, 0, 0, 55)
	b.Position = UDim2.new(0.25, 0, 0, y)
	b.BackgroundColor3 = Color3.fromRGB(230, 60, 120)
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextScaled = true
	b.Font = Enum.Font.GothamBold
	b.Text = text
	b.Parent = parent
	b.Activated:Connect(onClick)
	return b
end

local mode = "Play"

local main = screen()
local picker = screen()
picker.Visible = false

label(main, "BBA6", 40, 70)
button(main, "Story Mode", 150, function()
	mode = "Story"
	main.Visible = false
	picker.Visible = true
end)
button(main, "Play", 225, function()
	mode = "Play"
	main.Visible = false
	picker.Visible = true
end)

label(picker, "Choose your character", 40, 60)

local function choose(who)
	remote:FireServer(mode, who)
	picker.Visible = false
	if mode == "Story" then
		local story = screen()
		label(story, "Cole and Tessa find an old memory book. Walk to the brown book and tap Open.", 80, 120)
		task.wait(5)
		story:Destroy()
	end
	gui:Destroy()
end

button(picker, "Cole Morgan", 130, function()
	choose("Cole")
end)
button(picker, "Tessa Bennett", 205, function()
	choose("Tessa")
end)
