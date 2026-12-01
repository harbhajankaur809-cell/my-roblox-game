local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage:WaitForChild("MenuChoice")

local looks = {
	Cole = {
		name = "Cole Morgan",
		skin = Color3.fromRGB(224, 172, 133),
		shirt = Color3.fromRGB(200, 200, 195),
		pants = Color3.fromRGB(100, 100, 70),
	},
	Tessa = {
		name = "Tessa Bennett",
		skin = Color3.fromRGB(198, 142, 105),
		shirt = Color3.fromRGB(35, 35, 35),
		pants = Color3.fromRGB(60, 90, 140),
	},
}

local followers = {}

local function makeFollower(key)
	local look = looks[key]
	local desc = Instance.new("HumanoidDescription")
	desc.HeadColor = look.skin
	desc.LeftArmColor = look.skin
	desc.RightArmColor = look.skin
	desc.TorsoColor = look.shirt
	desc.LeftLegColor = look.pants
	desc.RightLegColor = look.pants
	local model = Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
	model.Name = look.name
	model.Humanoid.DisplayName = look.name
	return model
end

local function startFollowing(player, key)
	if followers[player] then
		followers[player]:Destroy()
	end

	local other = key == "Cole" and "Tessa" or "Cole"
	local npc = makeFollower(other)
	followers[player] = npc

	local character = player.Character or player.CharacterAdded:Wait()
	local root = character:WaitForChild("HumanoidRootPart")
	npc:PivotTo(root.CFrame * CFrame.new(4, 0, 4))
	npc.Parent = workspace

	local npcRoot = npc:WaitForChild("HumanoidRootPart")
	pcall(function()
		npcRoot:SetNetworkOwner(nil)
	end)

	local humanoid = npc:WaitForChild("Humanoid")
	humanoid.WalkSpeed = 14

	task.spawn(function()
		while npc.Parent and followers[player] == npc and player.Parent do
			local char = player.Character
			local r = char and char:FindFirstChild("HumanoidRootPart")
			if r then
				local dist = (r.Position - npcRoot.Position).Magnitude
				if dist > 80 then
					npc:PivotTo(r.CFrame * CFrame.new(4, 0, 4))
				elseif dist > 7 then
					humanoid:MoveTo(r.Position)
				end
			end
			task.wait(0.4)
		end
	end)
end

remote.OnServerEvent:Connect(function(player, mode, who)
	if typeof(who) ~= "string" or not looks[who] then
		return
	end
	startFollowing(player, who)
end)

Players.PlayerRemoving:Connect(function(player)
	if followers[player] then
		followers[player]:Destroy()
		followers[player] = nil
	end
end)
