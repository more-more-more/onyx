-- The character shown in the ESP preview

-- The character drawn in the preview: a copy of your own, stood straight, or a plain blocky one when there is none.
-- A rig is { Model, Limbs = { Name = { CFrame, Size } }, Joints = { Name = Vector3 } }, around a root at the origin
-- that faces -Z.
local PreviewRig = {}

-- each R15 limb: the limb it hangs from, the rig attachment the two share, and what the skeleton calls that joint
PreviewRig.Chain = {
	{ "LowerTorso", "HumanoidRootPart", "RootRigAttachment" },
	{ "UpperTorso", "LowerTorso", "WaistRigAttachment", "Waist" },
	{ "Head", "UpperTorso", "NeckRigAttachment", "Neck" },
	{ "LeftUpperArm", "UpperTorso", "LeftShoulderRigAttachment", "LeftShoulder" },
	{ "LeftLowerArm", "LeftUpperArm", "LeftElbowRigAttachment", "LeftElbow" },
	{ "LeftHand", "LeftLowerArm", "LeftWristRigAttachment", "LeftWrist" },
	{ "RightUpperArm", "UpperTorso", "RightShoulderRigAttachment", "RightShoulder" },
	{ "RightLowerArm", "RightUpperArm", "RightElbowRigAttachment", "RightElbow" },
	{ "RightHand", "RightLowerArm", "RightWristRigAttachment", "RightWrist" },
	{ "LeftUpperLeg", "LowerTorso", "LeftHipRigAttachment", "LeftHip" },
	{ "LeftLowerLeg", "LeftUpperLeg", "LeftKneeRigAttachment", "LeftKnee" },
	{ "LeftFoot", "LeftLowerLeg", "LeftAnkleRigAttachment", "LeftAnkle" },
	{ "RightUpperLeg", "LowerTorso", "RightHipRigAttachment", "RightHip" },
	{ "RightLowerLeg", "RightUpperLeg", "RightKneeRigAttachment", "RightKnee" },
	{ "RightFoot", "RightLowerLeg", "RightAnkleRigAttachment", "RightAnkle" },
}

-- what a copied part is not taken with
PreviewRig.Strip = {
	"BasePart",
	"JointInstance",
	"WeldConstraint",
	"LuaSourceContainer",
	"Sound",
	"ParticleEmitter",
	"Beam",
	"Trail",
	"LayerCollector",
	"Light",
	"ProximityPrompt",
}

-- A still copy of one part, put where the preview wants it. The original is only read.
function PreviewRig.Copy(Part, Cframe)
	local Ok, Copy = pcall(Part.Clone, Part)
	if not Ok or not Copy then
		return nil
	end
	for _, Child in Copy:GetDescendants() do
		for _, Class in PreviewRig.Strip do
			if Child:IsA(Class) then
				Child:Destroy()
				break
			end
		end
	end
	-- the game finds things by their tags, a copy must not turn up as one of its own
	pcall(function()
		local Tags = game:GetService("CollectionService")
		local All = Copy:GetDescendants()
		table.insert(All, Copy)
		for _, Inst in All do
			for _, Tag in Tags:GetTags(Inst) do
				Tags:RemoveTag(Inst, Tag)
			end
		end
	end)
	Copy.Anchored = true
	Copy.CFrame = Cframe
	return Copy
end

-- Your character with its clothes and gear. The limbs are stood straight from the rig attachments, as the game's
-- animations move the joints themselves, and what is worn stays where it is on the limb it is fixed to. What is held
-- is left out. Returns nil for a character that is not whole.
function PreviewRig.FromCharacter(Character)
	local Root = Character:FindFirstChild("HumanoidRootPart")
	if not Root then
		return nil
	end

	local Real, Posed, Joints = { HumanoidRootPart = Root }, { HumanoidRootPart = CFrame.new() }, {}
	for _, Link in PreviewRig.Chain do
		local Name, ParentName, Attachment, Joint = Link[1], Link[2], Link[3], Link[4]
		local Part, Parent = Character:FindFirstChild(Name), Real[ParentName]
		if not (Part and Part:IsA("BasePart") and Parent) then
			return nil
		end

		local From, To = Parent:FindFirstChild(Attachment), Part:FindFirstChild(Attachment)
		local Own, There
		if From and To then
			Own, There = To.CFrame, From.CFrame
		else
			local Motor = Part:FindFirstChildOfClass("Motor6D")
			if not Motor then
				return nil
			end
			Own, There = Motor.C1, Motor.C0
		end
		Posed[Name] = Posed[ParentName] * There * Own:Inverse()
		Real[Name] = Part
		if Joint then
			Joints[Joint] = (Posed[Name] * Own).Position
		end
	end

	-- which limb every other part is fixed to, followed through the welds from the limbs outwards
	local Links = {}
	local Others = {}
	local Equipped = Character:FindFirstChild("Equipped")
	for _, Inst in Character:GetDescendants() do
		if Inst:IsA("JointInstance") or Inst:IsA("WeldConstraint") then
			local A, B = Inst.Part0, Inst.Part1
			if A and B then
				Links[A], Links[B] = Links[A] or {}, Links[B] or {}
				table.insert(Links[A], B)
				table.insert(Links[B], A)
			end
		elseif Inst:IsA("BasePart") and not (Equipped and Inst:IsDescendantOf(Equipped)) then
			table.insert(Others, Inst)
		end
	end

	local Owner, Queue = {}, {}
	for Name, Part in Real do
		Owner[Part] = Name
		table.insert(Queue, Part)
	end
	local Head = 1
	while Queue[Head] do
		local Part = Queue[Head]
		Head += 1
		for _, Other in Links[Part] or {} do
			if not Owner[Other] then
				Owner[Other] = Owner[Part]
				table.insert(Queue, Other)
			end
		end
	end

	local Model = Instance.new("Model")
	for Name, Part in Real do
		if Name ~= "HumanoidRootPart" then
			local Copy = PreviewRig.Copy(Part, Posed[Name])
			if not Copy then
				Model:Destroy()
				return nil
			end
			Copy.Parent = Model
		end
	end
	for _, Part in Others do
		local Name = Owner[Part]
		if Part == Real[Name] or Part.Transparency >= 1 then
			continue
		end
		if not Name then
			-- not welded in any way we can follow: it goes with the nearest limb
			local Nearest = math.huge
			for Limb, LimbPart in Real do
				local Distance = (LimbPart.Position - Part.Position).Magnitude
				if Distance < Nearest then
					Name, Nearest = Limb, Distance
				end
			end
		end
		local Copy = PreviewRig.Copy(Part, Posed[Name] * Real[Name].CFrame:ToObjectSpace(Part.CFrame))
		if Copy then
			Copy.Parent = Model
		end
	end

	-- clothes are only drawn on a model with a Humanoid
	for _, Child in Character:GetChildren() do
		if Child:IsA("Clothing") or Child:IsA("ShirtGraphic") or Child:IsA("BodyColors") then
			Child:Clone().Parent = Model
		end
	end
	Instance.new("Humanoid").Parent = Model

	local Limbs = {}
	for Name, Part in Real do
		if Name ~= "HumanoidRootPart" then
			Limbs[Name] = { CFrame = Posed[Name], Size = Part.Size }
		end
	end
	return { Model = Model, Limbs = Limbs, Joints = Joints }
end

function PreviewRig.Dummy()
	local Model = Instance.new("Model")
	local Limbs, Joints = {}, {}
	for _, Shape in
		{
			{ "Head", 0, 1.5, 1.2, 1.2 },
			{ "UpperTorso", 0, 0.1, 2, 1.6 },
			{ "LowerTorso", 0, -0.9, 2, 0.4 },
			{ "LeftUpperArm", -1.5, 0.3, 1, 1.2 },
			{ "LeftLowerArm", -1.5, -0.8, 1, 1 },
			{ "LeftHand", -1.5, -1.5, 1, 0.4 },
			{ "RightUpperArm", 1.5, 0.3, 1, 1.2 },
			{ "RightLowerArm", 1.5, -0.8, 1, 1 },
			{ "RightHand", 1.5, -1.5, 1, 0.4 },
			{ "LeftUpperLeg", -0.5, -1.7, 1, 1.2 },
			{ "LeftLowerLeg", -0.5, -2.85, 1, 1.1 },
			{ "LeftFoot", -0.5, -3.55, 1, 0.3 },
			{ "RightUpperLeg", 0.5, -1.7, 1, 1.2 },
			{ "RightLowerLeg", 0.5, -2.85, 1, 1.1 },
			{ "RightFoot", 0.5, -3.55, 1, 0.3 },
		}
	do
		local Part = Instance.new("Part")
		Part.Name = Shape[1]
		Part.Size = Vector3.new(Shape[4], Shape[5], Shape[1] == "Head" and 1.2 or 1)
		Part.CFrame = CFrame.new(Shape[2], Shape[3], 0)
		Part.Anchored = true
		Part.Color = Color3.fromRGB(163, 162, 165)
		if Shape[1] == "Head" then
			local Mesh = Instance.new("SpecialMesh")
			Mesh.MeshType = Enum.MeshType.Head
			Mesh.Scale = Vector3.new(1.25, 1.25, 1.25)
			Mesh.Parent = Part
		end
		Part.Parent = Model
		Limbs[Shape[1]] = { CFrame = Part.CFrame, Size = Part.Size }
	end
	for Name, At in
		{
			Neck = Vector3.new(0, 0.9, 0),
			Waist = Vector3.new(0, -0.7, 0),
			LeftShoulder = Vector3.new(-1.2, 0.6, 0),
			LeftElbow = Vector3.new(-1.5, -0.3, 0),
			LeftWrist = Vector3.new(-1.5, -1.3, 0),
			RightShoulder = Vector3.new(1.2, 0.6, 0),
			RightElbow = Vector3.new(1.5, -0.3, 0),
			RightWrist = Vector3.new(1.5, -1.3, 0),
			LeftHip = Vector3.new(-0.5, -1.1, 0),
			LeftKnee = Vector3.new(-0.5, -2.3, 0),
			LeftAnkle = Vector3.new(-0.5, -3.4, 0),
			RightHip = Vector3.new(0.5, -1.1, 0),
			RightKnee = Vector3.new(0.5, -2.3, 0),
			RightAnkle = Vector3.new(0.5, -3.4, 0),
		}
	do
		Joints[Name] = At
	end
	return { Model = Model, Limbs = Limbs, Joints = Joints }
end

-- changes when the character is another one, or wears or holds something else
function PreviewRig.Mark(Character)
	if not Character then
		return ""
	end
	local Parts, Clothes = 0, ""
	for _, Inst in Character:GetDescendants() do
		if Inst:IsA("BasePart") then
			Parts += 1
		elseif Inst:IsA("Shirt") then
			Clothes ..= Inst.ShirtTemplate
		elseif Inst:IsA("Pants") then
			Clothes ..= Inst.PantsTemplate
		end
	end
	return `{Parts}{Clothes}`
end

-- A camera in front of the rig, turned a little to the side, that draws the body this many pixels tall with its
-- middle at this height in a view this big. Gives back the camera's CFrame and where everything lands on screen.
-- yaw and pitch (degrees) turn the camera further round and up or down about the body's middle, zoom brings it closer.
function PreviewRig.Frame(Rig, Width, Height, Tall, Middle, Fov, Yaw, Pitch, Zoom)
	local Bottom, Top = math.huge, -math.huge
	local function Corners(Limb, Visit)
		local Half = Limb.Size / 2
		for Index = 0, 7 do
			Visit(
				Limb.CFrame
					* Vector3.new(
						Index % 2 == 0 and Half.X or -Half.X,
						Index % 4 < 2 and Half.Y or -Half.Y,
						Index < 4 and Half.Z or -Half.Z
					)
			)
		end
	end
	for _, Limb in Rig.Limbs do
		Corners(Limb, function(Point)
			Bottom, Top = math.min(Bottom, Point.Y), math.max(Top, Point.Y)
		end)
	end

	local Focal = (Height / 2) / math.tan(math.rad(Fov / 2))
	local Distance = Focal * (Top - Bottom) / Tall / (Zoom or 1)
	local Turn = math.rad(15 + (Yaw or 0))
	-- looking back at the front: half a turn from the default, less the turn to the side, then tipped up or down
	local Facing = CFrame.Angles(0, math.pi - Turn, 0) * CFrame.Angles(math.rad(Pitch or 0), 0, 0)
	-- the eye is as far back as that says, and raised or lowered in its own view to keep the body's middle in place
	local Eye = CFrame.new(0, (Top + Bottom) / 2, 0)
		* Facing
		* Vector3.new(0, (Middle - Height / 2) * Distance / Focal, Distance)
	local Camera = CFrame.new(Eye) * Facing

	local function Screen(Point)
		local Seen = Camera:PointToObjectSpace(Point)
		local Depth = math.max(-Seen.Z, 0.1)
		return Width / 2 + Seen.X * Focal / Depth, Height / 2 - Seen.Y * Focal / Depth, Focal / Depth
	end

	local Left, High, Right, Low = math.huge, math.huge, -math.huge, -math.huge
	for _, Limb in Rig.Limbs do
		Corners(Limb, function(Point)
			local X, Y = Screen(Point)
			Left, Right = math.min(Left, X), math.max(Right, X)
			High, Low = math.min(High, Y), math.max(Low, Y)
		end)
	end

	local Points = {}
	for Name, At in Rig.Joints do
		local X, Y = Screen(At)
		Points[Name] = { X, Y }
	end
	-- the ends of the limbs are their middles
	for _, Name in { "Head", "LeftHand", "RightHand", "LeftFoot", "RightFoot" } do
		local X, Y = Screen(Rig.Limbs[Name].CFrame.Position)
		Points[Name] = { X, Y }
	end

	local HeadX, HeadY, Scale = Screen(Rig.Limbs.Head.CFrame.Position)
	return Camera,
		{
			Left = math.floor(Left) - 1,
			Top = math.floor(High) - 1,
			Right = math.ceil(Right) + 1,
			Bottom = math.ceil(Low) + 1,
			Points = Points,
			HeadX = HeadX,
			HeadY = HeadY,
			HeadRadius = Rig.Limbs.Head.Size.Y / 2 * Scale,
		}
end

return PreviewRig
