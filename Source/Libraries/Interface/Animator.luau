-- One render-step loop driving springs. Retargeting keeps the velocity, so an interrupted motion stays continuous
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local State = require("@libraries/Interface/State")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Round = math.round

local Presets = {
	Fast = { W = 42, Z = 1 }, -- hover and colour feedback
	Knob = { W = 44, Z = 0.86 }, -- toggles and slider knobs
	Follow = { W = 34, Z = 1 }, -- things attached to the pointer
	Smooth = { W = 26, Z = 1 }, -- layout and popups
	Soft = { W = 19, Z = 1 }, -- page transitions, theme morphs
	Settle = { W = 24, Z = 0.8 }, -- small overshoot for reflow
}

local Active, Tracks, Jobs = {}, {}, {}
local EPS = { number = 0.0015, Color3 = 0.003, UDim2 = 0.4, Vector2 = 0.4 }

local function Encode(V)
	local Kind = typeof(V)
	if Kind == "number" then
		return { V }
	end
	if Kind == "Color3" then
		return { V.R, V.G, V.B }
	end
	if Kind == "UDim2" then
		return { V.X.Scale, V.X.Offset, V.Y.Scale, V.Y.Offset }
	end
	if Kind == "Vector2" then
		return { V.X, V.Y }
	end
	error("cannot animate " .. Kind)
end

local function Decode(Kind, X)
	if Kind == "number" then
		return X[1]
	end
	if Kind == "Color3" then
		return Color3.new(math.clamp(X[1], 0, 1), math.clamp(X[2], 0, 1), math.clamp(X[3], 0, 1))
	end
	if Kind == "UDim2" then
		return Dim2(X[1], Round(X[2]), X[3], Round(X[4]))
	end
	return Vec2(Round(X[1]), Round(X[2]))
end

local function Untrack(Entry)
	Entry.Dead = true
	local Map = Tracks[Entry.Target]
	if Map and Map[Entry.Prop] == Entry then
		Map[Entry.Prop] = nil
		if next(Map) == nil then
			Tracks[Entry.Target] = nil
		end
	end
end

local function Animate(Target, Prop, Goal, Preset, Opts)
	local Map = Tracks[Target]
	local Entry = Map and Map[Prop]
	if not Entry then
		local Now = Target[Prop]
		if Now == Goal and not Opts then
			return
		end -- already there and still: loading a config asks this of every slider
		if not Map then
			Map = {}
			Tracks[Target] = Map
		end
		local From = Encode(Now)
		local Vel = {}
		for I = 1, #From do
			Vel[I] = 0
		end
		Entry = { Target = Target, Prop = Prop, Kind = typeof(Goal), X = From, V = Vel }
		Map[Prop] = Entry
		table.insert(Active, Entry)
	end
	Entry.G, Entry.Goal = Encode(Goal), Goal
	Entry.P = Presets[Preset or "Smooth"]
	Entry.Done = Opts and Opts.Done or nil
	Entry.Step = Opts and Opts.Step or nil
end

local function Snap(Target, Prop, Value)
	local Map = Tracks[Target]
	local Entry = Map and Map[Prop]
	if Entry then
		Untrack(Entry)
	end
	Target[Prop] = Value
end

local function Place(Target, Prop, Value, Animated, Preset)
	if Animated then
		Animate(Target, Prop, Value, Preset)
	else
		Snap(Target, Prop, Value)
	end
end

-- Spring step coefficients for one preset and frame time, written into the preset's own array.
-- They depend only on dt, so they're reused across entries and across frames with the same dt.
local function Coefficients(Preset, Delta)
	local C = Preset.C
	if C and Preset.Dt == Delta then
		return C
	end
	if not C then
		C = {}
		Preset.C = C
	end
	Preset.Dt = Delta
	local W, Z = Preset.W, Preset.Z
	if Z >= 1 then
		local K = math.exp(-W * Delta)
		C[1], C[2], C[3], C[4] = K * (1 + W * Delta), K * Delta, -K * W * W * Delta, K * (1 - W * Delta)
	else
		local Wd = W * math.sqrt(1 - Z * Z)
		local K, Co, Si = math.exp(-Z * W * Delta), math.cos(Wd * Delta), math.sin(Wd * Delta)
		C[1], C[2], C[3], C[4] =
			K * (Co + Z * W * Si / Wd), K * Si / Wd, -K * W * W * Si / Wd, K * (Co - Z * W * Si / Wd)
	end
	return C
end

local function StepAnimator(Delta)
	Delta = math.min(Delta, 1 / 20)
	local I = 1
	while I <= #Active do
		local E = Active[I]
		if E.Dead then
			Active[I] = Active[#Active]
			Active[#Active] = nil
		else
			local C = Coefficients(E.P, Delta)
			local X, V, G = E.X, E.V, E.G
			local Eps, Settled = EPS[E.Kind], true
			local VelEps = Eps * E.P.W
			for N = 1, #X do
				local D = X[N] - G[N]
				local Nv = C[3] * D + C[4] * V[N]
				local Nd = C[1] * D + C[2] * V[N]
				X[N], V[N] = G[N] + Nd, Nv
				local ChannelEps = (E.Kind == "UDim2" and N % 2 == 1) and 0.0005 or Eps
				if math.abs(Nd) > ChannelEps or math.abs(Nv) > VelEps then
					Settled = false
				end
			end
			if Settled then
				E.Target[E.Prop] = E.Goal
				if E.Step then
					E.Step(E.Goal)
				end
				local Done = E.Done
				Untrack(E)
				Active[I] = Active[#Active]
				Active[#Active] = nil
				if Done then
					task.spawn(Done)
				end
			else
				local Value = Decode(E.Kind, X)
				if Value ~= E.Last then
					E.Last = Value
					E.Target[E.Prop] = Value
					if E.Step then
						E.Step(Value)
					end
				end
				I += 1
			end
		end
	end
end

State.LoopTime, State.LoopFrames = 0, 0 -- time spent in the frame loop, read by Blossom.Stats
-- Frame times split by what the user is doing, so a drop can be pinned on Blossom's dragging or on
-- something else that runs while the left button is held. Each entry: { frame time, Blossom time, frames }.
local FrameSplit = { Idle = { 0, 0, 0 }, Held = { 0, 0, 0 }, Drag = { 0, 0, 0 } }
-- How many drags are running (window, section, slider, picker...). Read with Window:IsDragging().
State.DragDepth = 0
-- No fades and no smoothing while dragging. Set with Window:SetInstant.
State.Instant = true
State.StatsWanted = false -- set by the first Blossom.Stats call
local JobBuffer = {}
local function EnsureLoop()
	if State.FrameConnection then
		return
	end
	State.FrameConnection = RunService.RenderStepped:Connect(function(Delta)
		local Started = os.clock()
		StepAnimator(Delta)
		-- Adding a key to a table while iterating it is undefined, and jobs often start other jobs
		-- (a drag that opens something, a callback that notifies). New jobs start next frame.
		table.clear(JobBuffer)
		for Job in Jobs do
			table.insert(JobBuffer, Job)
		end
		for _, Job in JobBuffer do
			if Jobs[Job] then
				Job(Delta)
			end
		end
		State.SweepHover()
		local Spent = os.clock() - Started
		State.LoopTime += Spent
		State.LoopFrames += 1
		-- the split is only kept while Blossom.Stats is being read: it costs a protected call into the engine per frame
		if State.StatsWanted then
			local Bucket = FrameSplit.Idle
			if State.DragDepth > 0 then
				Bucket = FrameSplit.Drag
			elseif
				select(
					2,
					pcall(UserInputService.IsMouseButtonPressed, UserInputService, Enum.UserInputType.MouseButton1)
				) == true
			then
				Bucket = FrameSplit.Held
			end
			Bucket[1] += Delta
			Bucket[2] += Spent
			Bucket[3] += 1
		end
	end)
end

return {
	Active = Active,
	Tracks = Tracks,
	Jobs = Jobs,
	Untrack = Untrack,
	Animate = Animate,
	Snap = Snap,
	Place = Place,
	FrameSplit = FrameSplit,
	JobBuffer = JobBuffer,
	EnsureLoop = EnsureLoop,
}
