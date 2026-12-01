local book = workspace:WaitForChild("MemoryBook")
local prompt = book:WaitForChild("ProximityPrompt")

local function part(size, offset, color, parent, center)
	local p = Instance.new("Part")
	p.Size = size
	p.Position = center + offset
	p.Color = color
	p.Anchored = true
	p.CanCollide = false
	p.Material = Enum.Material.SmoothPlastic
	p.Parent = parent
	return p
end

local showing = false

prompt.Triggered:Connect(function()
	if showing then
		return
	end
	showing = true

	local center = book.Position + Vector3.new(0, 8, 0)
	local m = Instance.new("Model")
	m.Name = "WalterMorganPortrait"

	local skin = Color3.fromRGB(224, 172, 133)
	local grey = Color3.fromRGB(190, 190, 190)
	local dark = Color3.fromRGB(20, 20, 20)

	part(Vector3.new(5, 6, 5), Vector3.new(0, 0, 0), skin, m, center)
	part(Vector3.new(5.4, 1.2, 5.4), Vector3.new(0, 3.4, 0), grey, m, center)
	part(Vector3.new(0.7, 0.7, 0.7), Vector3.new(2.4, 0.8, -1.2), dark, m, center)
	part(Vector3.new(0.7, 0.7, 0.7), Vector3.new(2.4, 0.8, 1.2), dark, m, center)
	part(Vector3.new(0.5, 0.5, 3), Vector3.new(2.6, -0.8, 0), grey, m, center)
	part(Vector3.new(0.3, 0.4, 2), Vector3.new(2.55, -1.7, 0), Color3.fromRGB(120, 30, 30), m, center)

	m.Parent = workspace
	task.wait(7)
	m:Destroy()
	showing = false
end)
