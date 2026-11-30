local RunService = game:GetService("RunService")

local car = Instance.new("Model")
car.Name = "Car"

local function makePart(size, pos, color)
	local p = Instance.new("Part")
	p.Size = size
	p.Position = pos
	p.BrickColor = BrickColor.new(color)
	p.Parent = car
	return p
end

local base = Vector3.new(0, 0, -20)

local body = makePart(Vector3.new(6, 1, 12), base + Vector3.new(0, 3.5, 0), "Bright blue")
body.CanCollide = false
car.PrimaryPart = body

local seat = Instance.new("VehicleSeat")
seat.Size = Vector3.new(4, 1, 4)
seat.Position = base + Vector3.new(0, 4.5, 2)
seat.BrickColor = BrickColor.new("Black")
seat.Parent = car

local wheels = {}
for _, x in ipairs({ -3.4, 3.4 }) do
	for _, z in ipairs({ -4, 4 }) do
		local w = makePart(Vector3.new(0.8, 3, 3), base + Vector3.new(x, 2.5, z), "Really black")
		w.Shape = Enum.PartType.Cylinder
		w.CustomPhysicalProperties = PhysicalProperties.new(1, 0, 0)
		table.insert(wheels, w)
	end
end

for _, p in ipairs(car:GetChildren()) do
	if p ~= body and p:IsA("BasePart") then
		local weld = Instance.new("WeldConstraint")
		weld.Part0 = body
		weld.Part1 = p
		weld.Parent = p
	end
end

car.Parent = workspace

RunService.Heartbeat:Connect(function()
	if seat.Occupant then
		local look = body.CFrame.LookVector
		local v = body.AssemblyLinearVelocity
		local throttle = seat.ThrottleFloat
		body.AssemblyLinearVelocity = Vector3.new(look.X * throttle * 60, v.Y, look.Z * throttle * 60)
		body.AssemblyAngularVelocity = Vector3.new(0, -seat.SteerFloat * 2, 0)
	end
end)
