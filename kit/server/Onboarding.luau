--!strict
-- Onboarding: first-minute steps as data, saved by step id, each logged once to the Creator Hub onboarding funnel.
-- Also publishes the goal that must always be on screen. Copy to ServerScriptService. Needs DataService. Wiring: kit/README.md.
local AnalyticsService = game:GetService("AnalyticsService")
local HttpService = game:GetService("HttpService")

export type Step = {
	id: string, -- permanent: never reuse or rename a shipped id
	text: string, -- 8 words or fewer, starts with a verb
	signal: string, -- the server event that completes it
	count: number, -- how many times
	reward: string?, -- shown beside the goal, for example "+50 coins"
	grant: ((player: Player, data: any) -> ())?, -- paid once when the step completes; must not yield
	already: ((data: any) -> boolean)?, -- true when they did it before the step came up, for example bought the hammer early
}
export type Goal = { text: string, progress: number, count: number, reward: string? }

local Onboarding = {}
local steps: { Step } = {}
local playerData: any
local finished: ((player: Player, data: any) -> ())?

local function indexOf(id: string?): number
	for index, step in steps do
		if step.id == id then
			return index
		end
	end
	return #steps + 1 -- an unknown id counts as finished: never send a returning player back to the start
end

-- Clients read the `Goal` attribute (JSON) and draw one bar from it (kit/client/ui/Kit.luau, Kit.goalBar).
-- After the last step call this with the next upgrade, zone or collection target, and again whenever it changes.
function Onboarding.setGoal(player: Player, goal: Goal?)
	player:SetAttribute("Goal", if goal then HttpService:JSONEncode(goal) else nil)
end

local function publish(player: Player, state: any)
	local step = steps[indexOf(state.Step)]
	if step then
		Onboarding.setGoal(
			player,
			{ text = step.text, progress = state.Progress, count = step.count, reward = step.reward }
		)
	end
end

function Onboarding.isDone(player: Player): boolean
	local data = playerData.get(player)
	return data ~= nil and data.Onboarding ~= nil and data.Onboarding.Done == true
end

-- Gameplay code on the server calls this where the thing really happened; there is no remote for it.
function Onboarding.signal(player: Player, signal: string, amount: number?)
	local data = playerData.get(player)
	local state = if data then data.Onboarding else nil
	if state == nil or state.Done then
		return
	end
	local index = indexOf(state.Step)
	local step = steps[index]
	if step == nil or step.signal ~= signal then
		return
	end
	state.Progress = math.min(step.count, state.Progress + (amount or 1))
	if state.Progress < step.count then
		publish(player, state)
		return
	end
	repeat -- one completed step, plus any after it that the player already did
		local current, position = step, index
		index += 1
		step = steps[index]
		state.Progress = 0
		state.Step = if step then step.id else "done"
		state.Done = step == nil
		if current.grant then
			current.grant(player, data)
		end
		task.spawn(function() -- step 1 is the join, so finishing the first step is funnel step 2
			pcall(AnalyticsService.LogOnboardingFunnelStepEvent, AnalyticsService, player, position + 1, current.id)
		end)
	until step == nil or step.already == nil or not step.already(data)
	publish(player, state)
	if state.Done and finished then
		task.spawn(finished, player, data)
	end
end

-- From the Skip button's remote. Pays what the remaining steps would have paid and logs where the player gave up;
-- the skipped funnel steps are not logged, or the chart would count them as completed.
function Onboarding.skip(player: Player)
	local data = playerData.get(player)
	local state = if data then data.Onboarding else nil
	if state == nil or state.Done then
		return
	end
	local index = indexOf(state.Step)
	state.Step, state.Progress, state.Done = "done", 0, true
	for i = index, #steps do
		local grant = steps[i].grant
		if grant then
			grant(player, data)
		end
	end
	Onboarding.setGoal(player, nil)
	task.spawn(function()
		pcall(AnalyticsService.LogCustomEvent, AnalyticsService, player, "TutorialSkip", index, {
			[Enum.AnalyticsCustomFieldKeys.CustomField01.Name] = steps[index].id,
		})
	end)
	if finished then
		task.spawn(finished, player, data)
	end
end

export type Options = {
	data: any, -- the DataService module
	steps: { Step },
	isVeteran: ((data: any) -> boolean)?, -- true for saves that predate the tutorial: they skip it
	onDone: ((player: Player, data: any) -> ())?, -- at the end, and at each later join: set the next goal here
}
function Onboarding.start(options: Options)
	steps, playerData, finished = options.steps, options.data, options.onDone
	playerData.onLoaded(function(player, data)
		if data.Onboarding == nil then
			local skip = options.isVeteran ~= nil and options.isVeteran(data)
			data.Onboarding = { Step = if skip then "done" else steps[1].id, Progress = 0, Done = skip }
			if not skip then
				pcall(AnalyticsService.LogOnboardingFunnelStepEvent, AnalyticsService, player, 1, "Joined")
			end
		end
		local state = data.Onboarding
		state.Done = state.Done or indexOf(state.Step) > #steps
		publish(player, state)
		if state.Done and finished then
			finished(player, data)
		end
	end)
end

return Onboarding
