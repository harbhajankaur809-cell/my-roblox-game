local Players = game:GetService("Players")

local book = Instance.new("Part")
book.Name = "MemoryBook"
book.Size = Vector3.new(3, 0.5, 4)
book.Position = Vector3.new(-15, 1.5, 0)
book.Anchored = true
book.BrickColor = BrickColor.new("Brown")
book.Parent = workspace

local prompt = Instance.new("ProximityPrompt")
prompt.ActionText = "Open"
prompt.ObjectText = "Memory Book"
prompt.HoldDuration = 0
prompt.MaxActivationDistance = 10
prompt.Parent = book

local lines = {
	{ "Tessa", "Who is this handsome man?" },
	{ "Cole", "He is my great-grandfather." },
}

local busy = {}

prompt.Triggered:Connect(function(player)
	if busy[player] then
		return
	end
	busy[player] = true

	local gui = Instance.new("ScreenGui")
	gui.Name = "MemoryBookScene"
	gui.ResetOnSpawn = false

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.8, 0, 0.2, 0)
	frame.Position = UDim2.new(0.1, 0, 0.72, 0)
	frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
	frame.BackgroundTransparency = 0.2
	frame.Parent = gui

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -20, 1, -20)
	label.Position = UDim2.new(0, 10, 0, 10)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextScaled = true
	label.Font = Enum.Font.GothamMedium
	label.Parent = frame

	gui.Parent = player:WaitForChild("PlayerGui")

	for _, line in ipairs(lines) do
		label.Text = line[1] .. ": " .. line[2]
		task.wait(3)
	end

	gui:Destroy()
	busy[player] = nil
end)
