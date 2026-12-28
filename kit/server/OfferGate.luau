--!strict
-- OfferGate: the only place that decides whether an unprompted offer may appear. Passive shop tiles do not go through it.
-- Defaults are the house rules: 10 minutes of lifetime play and a first win, 8 minutes apart, 3 a session.
-- Copy to ServerScriptService. Needs DataService; saves in data.Offers. Wiring: kit/README.md.
local Players = game:GetService("Players")

export type Rules = {
	graceSeconds: number,
	gapSeconds: number,
	perSession: number,
	dismissLimit: number, -- after this many dismissals of one offer...
	dismissCooldown: number, -- ...it rests for this many seconds
}
export type Options = {
	data: any, -- the DataService module
	send: (player: Player, offerId: string) -> (), -- tell the client to show a small card with an X
	rules: { [string]: number }?, -- overrides, for example from LiveConfig
	eligible: ((player: Player, offerId: string, data: any) -> boolean)?, -- false when they already own what is inside
}
type Session = {
	shown: number,
	lastShown: number,
	busy: { [string]: boolean },
	tickedAt: number,
	waiting: { id: string, at: number }?, -- asked for while busy: shown when the panel closes
}
local WAIT_SECONDS = 60

local OfferGate = {}
local options: Options
local rules: Rules = { graceSeconds = 600, gapSeconds = 480, perSession = 3, dismissLimit = 2, dismissCooldown = 86400 }
local sessions: { [Player]: Session } = {}

local function saved(data: any): any
	data.Offers = data.Offers or { PlaySeconds = 0, FirstWin = false, Dismissed = {} }
	return data.Offers
end

local function tick(player: Player, data: any)
	local session = sessions[player]
	if session then
		local now = os.clock()
		saved(data).PlaySeconds += now - session.tickedAt
		session.tickedAt = now
	end
end

-- Call on a real win: first upgrade, round win, boss, rebirth.
function OfferGate.win(player: Player)
	local data = options.data.get(player)
	if data then
		saved(data).FirstWin = true
	end
end

-- Call right after a positive moment, never on join, death or failure. Returns whether the offer was sent.
-- A win inside an open panel (buying an upgrade in the shop) is remembered and shown once the panel closes.
function OfferGate.request(player: Player, offerId: string): boolean
	local data, session = options.data.get(player), sessions[player]
	if data == nil or session == nil then
		return false
	end
	tick(player, data)
	local offers, now = saved(data), os.time()
	if not offers.FirstWin or offers.PlaySeconds < rules.graceSeconds then
		return false
	end
	if options.eligible and not options.eligible(player, offerId, data) then
		return false
	end
	if session.shown >= rules.perSession or os.clock() - session.lastShown < rules.gapSeconds then
		return false
	end
	local dismissed = offers.Dismissed[offerId]
	if dismissed and dismissed.Count >= rules.dismissLimit then
		if now - dismissed.At < rules.dismissCooldown then
			return false
		end
		offers.Dismissed[offerId] = nil
	end
	if next(session.busy) ~= nil then
		session.waiting = { id = offerId, at = os.clock() }
		return false
	end
	session.waiting = nil
	session.shown += 1
	session.lastShown = os.clock()
	options.send(player, offerId)
	return true
end

-- Block offers while the player is in combat, a reveal, a cutscene, a tutorial step or any open panel.
function OfferGate.setBusy(player: Player, reason: string, busy: boolean)
	local session = sessions[player]
	if session == nil then
		return
	end
	session.busy[reason] = if busy then true else nil :: any
	local waiting = session.waiting
	if waiting and next(session.busy) == nil then
		session.waiting = nil
		if os.clock() - waiting.at < WAIT_SECONDS then
			OfferGate.request(player, waiting.id)
		end
	end
end

-- Call when the client reports that the card was closed without buying.
function OfferGate.dismissed(player: Player, offerId: string)
	local data, session = options.data.get(player), sessions[player]
	if data == nil or session == nil or session.shown == 0 then
		return
	end
	local list = saved(data).Dismissed
	local entry = list[offerId] or { Count = 0, At = 0 }
	entry.Count += 1
	entry.At = os.time()
	list[offerId] = entry
end

function OfferGate.start(startOptions: Options)
	options = startOptions
	if startOptions.rules then
		for name, value in startOptions.rules do
			assert((rules :: any)[name] ~= nil, `unknown offer rule {name}`);
			(rules :: any)[name] = value
		end
	end
	options.data.onLoaded(function(player)
		sessions[player] = { shown = 0, lastShown = -math.huge, busy = {}, tickedAt = os.clock() }
	end)
	options.data.onLeaving(function(player, data)
		tick(player, data)
	end)
	Players.PlayerRemoving:Connect(function(player)
		task.defer(function()
			sessions[player] = nil
		end)
	end)
end

return OfferGate
