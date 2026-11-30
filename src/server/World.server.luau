local ground = Instance.new("Part")
ground.Name = "Ground"
ground.Size = Vector3.new(512, 2, 512)
ground.Position = Vector3.new(0, 0, 0)
ground.Anchored = true
ground.BrickColor = BrickColor.new("Bright green")
ground.Parent = workspace

local spawn = Instance.new("SpawnLocation")
spawn.Position = Vector3.new(0, 2, 0)
spawn.Anchored = true
spawn.Parent = workspace

local tower = Instance.new("Part")
tower.Size = Vector3.new(10, 40, 10)
tower.Position = Vector3.new(30, 21, 0)
tower.Anchored = true
tower.BrickColor = BrickColor.new("Bright red")
tower.Parent = workspace
