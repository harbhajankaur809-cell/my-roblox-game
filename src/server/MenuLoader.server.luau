local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = Instance.new("RemoteEvent")
remote.Name = "MenuChoice"
remote.Parent = ReplicatedStorage

local menuTemplate = script.Parent:WaitForChild("Menu")

local looks = {
	Cole = {
		skin = Color3.fromRGB(224, 172, 133),
		shirt = Color3.fromRGB(200, 200, 195),
		pants = Color3.fromRGB(100, 100, 70),
	},
	Tessa = {
		skin = Color3.fromRGB(198, 142, 105),
		shirt = Color3.fromRGB(35, 35, 35),
		pants = Color3.fromRGB(60, 90, 140),
	},
}

local function applyLook(player, key)
	local look = looks[key]
	if not look then
		return
	end
	local character = player.Character or player.CharacterAdded:Wait()
	local humanoid = character:WaitForChild("Humanoid")
	local desc = humanoid:GetAppliedDescription()
	desc.HeadColor = look.skin
	desc.LeftArmColor = look.skin
	desc.RightArmColor = look.skin
	desc.TorsoColor = look.shirt
	desc.LeftLegColor = look.pants
	desc.RightLegColor = look.pants
	desc.Shirt = 0
	desc.Pants = 0
	desc.GraphicTShirt = 0
	humanoid:ApplyDescription(desc)
end

remote.OnServerEvent:Connect(function(player, mode, who)
	if typeof(mode) ~= "string" or typeof(who) ~= "string" then
		return
	end
	if mode ~= "Story" and mode ~= "Play" then
		return
	end
	player:SetAttribute("Mode", mode)
	applyLook(player, who)
end)

local function setup(player)
	local gui = menuTemplate:Clone()
	gui.Parent = player:WaitForChild("PlayerGui")
end

Players.PlayerAdded:Connect(setup)
for _, p in ipairs(Players:GetPlayers()) do
	task.spawn(setup, p)
end
