--!strict
-- Odds: one weight function feeds BOTH the roll and the percentages players see. Copy to ReplicatedStorage.
-- Roll on the server only. Show `Odds.list` before every hatch, spin or crate, with the player's own luck applied.
export type Entry = { id: string, weight: number, rare: boolean? } -- luck and pity act on rare entries only
export type Modifiers = {
	luck: number?, -- 1 = none, 2 = twice the weight on rare entries
	misses: number?, -- rolls since the last rare one, saved per egg
	pityAt: number?, -- the roll number that must be rare; 0 or nil = no pity
}
export type Row = { id: string, percent: number, text: string }

local LUCK_CAP = 8

local Odds = {}

function Odds.check(entries: { Entry }) -- call once at boot for every table
	assert(#entries > 0, "empty odds table")
	local seen: { [string]: true } = {}
	for _, entry in entries do
		assert(not seen[entry.id], `duplicate odds entry {entry.id}`)
		assert(entry.weight > 0 and entry.weight < math.huge, `bad weight for {entry.id}`)
		seen[entry.id] = true
	end
end

function Odds.weights(entries: { Entry }, modifiers: Modifiers?): ({ number }, number)
	local luck = math.clamp(if modifiers and modifiers.luck then modifiers.luck else 1, 1, LUCK_CAP)
	local pityAt = if modifiers and modifiers.pityAt then modifiers.pityAt else 0
	local misses = if modifiers and modifiers.misses then modifiers.misses else 0
	local hasRare = false
	for _, entry in entries do
		hasRare = hasRare or entry.rare == true
	end
	local guaranteed = hasRare and pityAt > 0 and misses + 1 >= pityAt
	local weights, total = table.create(#entries, 0), 0
	for index, entry in entries do
		local weight = if entry.rare then entry.weight * luck elseif guaranteed then 0 else entry.weight
		weights[index] = weight
		total += weight
	end
	return weights, total
end

function Odds.roll(entries: { Entry }, modifiers: Modifiers?, rng: Random): Entry
	local weights, total = Odds.weights(entries, modifiers)
	local left = rng:NextNumber() * total
	local last = entries[1]
	for index, weight in weights do
		if weight > 0 then
			last = entries[index]
			left -= weight
			if left < 0 then
				return last
			end
		end
	end
	return last -- floating point edge: the last entry that can drop
end

function Odds.list(entries: { Entry }, modifiers: Modifiers?): { Row }
	local weights, total = Odds.weights(entries, modifiers)
	local rows: { Row } = {}
	for index, weight in weights do
		local percent = weight / total * 100
		local digits = if percent == 0 or percent >= 1 then 2 else math.min(8, 1 - math.floor(math.log10(percent)))
		local text = string.gsub(string.format(`%.{digits}f`, percent), "%.?0+$", "")
		rows[index] = { id = entries[index].id, percent = percent, text = `{if text == "" then "0" else text}%` }
	end
	return rows
end

return Odds
