--!strict
-- Format: numbers a player can read at a glance: 9,840, then 12.5K, 3.4M, 1.02B.
local TIERS = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp" }

local Format = {}

-- Cut, never rounded up: a balance must not look larger than it is, and 999,950 must not print "1000K".
function Format.number(value: number): string
	local sign = if value <= -1 then "-" else ""
	local size = math.floor(math.abs(value))
	if size < 10000 then
		local digits = tostring(size)
		return sign .. if size < 1000 then digits else `{string.sub(digits, 1, -4)},{string.sub(digits, -3)}`
	end
	local tier = 1
	while size >= 1000 and tier < #TIERS do
		size /= 1000
		tier += 1
	end
	local places = if size >= 100 then 0 elseif size >= 10 then 1 else 2
	local text = string.format(`%.{places}f`, math.floor(size * 10 ^ places + 1e-6) / 10 ^ places)
	if places > 0 then
		text = string.gsub(text, "%.?0+$", "")
	end
	return `{sign}{text}{TIERS[tier]}`
end

return Format
