--!strict
-- PetFollower: draws every nearby player's equipped pets on this client, in one loop, without physics or collisions.
-- The server sets the attribute `Pets` on each Player to a comma-separated list of kinds ("Fox,Fox,Dragon").
-- `PetFollower.start(ReplicatedStorage.Pets)`: a folder with one Blender mesh (MeshPart or Model) per kind, facing -Z.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local MAX_DISTANCE = 160 -- studs from the camera; farther pets are removed
local PER_ROW = 3
local FOLLOW_SPEED = 8
local SNAP_DISTANCE = 60 -- after a teleport, jump instead of flying across the map

type Pet = { model: PVInstance, parts: { BasePart }, offsets: { CFrame }, at: CFrame }
type Owner = { raw: string, pets: { Pet } }

local PetFollower = {}
local owners: { [Player]: Owner } = {}
local folder: Folder

local function clear(player: Player)
	local owner = owners[player]
	if owner then
		for _, pet in owner.pets do
			pet.model:Destroy()
		end
		owners[player] = nil
	end
end

local function build(templates: Instance, raw: string, start: CFrame): Owner
	local pets: { Pet } = {}
	for _, kind in string.split(raw, ",") do
		local template = templates:FindFirstChild(kind)
		if template and template:IsA("PVInstance") then
			local model = template:Clone()
			local parts: { BasePart }, offsets: { CFrame } = {}, {}
			local all = model:GetDescendants()
			table.insert(all, model)
			local pivot = model:GetPivot()
			for _, part in all do
				if part:IsA("BasePart") then
					part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = true, false, false, false
					table.insert(parts, part)
					table.insert(offsets, pivot:ToObjectSpace(part.CFrame))
				end
			end
			model.Parent = folder
			table.insert(pets, { model = model, parts = parts, offsets = offsets, at = start })
		end
	end
	return { raw = raw, pets = pets }
end

function PetFollower.start(templates: Instance)
	folder = Instance.new("Folder")
	folder.Name = "FollowingPets"
	folder.Parent = workspace
	Players.PlayerRemoving:Connect(clear)
	RunService.PreRender:Connect(function(dt: number)
		local camera = workspace.CurrentCamera
		if camera == nil then
			return
		end
		local parts: { BasePart }, frames: { CFrame } = {}, {}
		local blend, now = 1 - math.exp(-FOLLOW_SPEED * dt), os.clock()
		for _, player in Players:GetPlayers() do
			local raw = player:GetAttribute("Pets")
			local character = player.Character
			local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
			local near = root ~= nil
				and root:IsA("BasePart")
				and (root.Position - camera.CFrame.Position).Magnitude <= MAX_DISTANCE
			if type(raw) ~= "string" or raw == "" or not near then
				clear(player)
				continue
			end
			local base = (root :: BasePart).CFrame
			local owner = owners[player]
			if owner == nil or owner.raw ~= raw then
				clear(player)
				owner = build(templates, raw, base)
				owners[player] = owner
			end
			for index, pet in owner.pets do
				local row, column = (index - 1) // PER_ROW, (index - 1) % PER_ROW
				local inRow = math.min(PER_ROW, #owner.pets - row * PER_ROW)
				local side = (column - (inRow - 1) / 2) * 4
				local bob = math.abs(math.sin(now * 6 + index)) * 0.6 - 1
				local target = base * CFrame.new(side, bob, 5 + row * 4)
				pet.at = if (pet.at.Position - target.Position).Magnitude > SNAP_DISTANCE
					then target
					else pet.at:Lerp(target, blend)
				for partIndex, part in pet.parts do
					table.insert(parts, part)
					table.insert(frames, pet.at * pet.offsets[partIndex])
				end
			end
		end
		workspace:BulkMoveTo(parts, frames, Enum.BulkMoveMode.FireCFrameChanged)
	end)
end

return PetFollower
