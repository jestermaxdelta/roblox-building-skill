--!strict
-- Motion: the only place a UI TweenInfo is created. Honours reduced motion. Approach adapted from LihFolk's motion notes, rewritten.
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
export type Token = "press" | "release" | "hover" | "enter" | "exit" | "move" | "emphasis" | "fill"
local Out, In = Enum.EasingDirection.Out, Enum.EasingDirection.In
local TOKENS: { [Token]: TweenInfo } = {
	press = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Out),
	release = TweenInfo.new(0.2, Enum.EasingStyle.Back, Out),
	hover = TweenInfo.new(0.11, Enum.EasingStyle.Quad, Out),
	enter = TweenInfo.new(0.22, Enum.EasingStyle.Back, Out),
	exit = TweenInfo.new(0.13, Enum.EasingStyle.Quad, In),
	move = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
	emphasis = TweenInfo.new(0.3, Enum.EasingStyle.Back, Out),
	fill = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Out),
}
-- Spatial properties jump to the goal under reduced motion; colour and transparency still fade.
local SPATIAL: { [string]: boolean } = { Position = true, Size = true, Rotation = true, Scale = true, Offset = true }
local Motion = { userReduced = false } -- in-game toggle on top of the platform setting
function Motion.reduced(): boolean
	return Motion.userReduced or GuiService.ReducedMotionEnabled
end
-- fraction (0–1) shortens a retargeted tween. Returns nil when nothing is left to animate.
function Motion.play(target: Instance, token: Token, goal: { [string]: any }, fraction: number?): Tween?
	local base = TOKENS[token]
	local info = TweenInfo.new(base.Time * math.clamp(fraction or 1, 0.3, 1), base.EasingStyle, base.EasingDirection)
	if Motion.reduced() then
		local fades: { [string]: any } = {}
		for property, value in goal do
			if SPATIAL[property] then
				(target :: any)[property] = value
			else
				fades[property] = value
			end
		end
		if next(fades) == nil then
			return nil
		end
		goal, info = fades, TweenInfo.new(math.min(info.Time, 0.15), Enum.EasingStyle.Linear)
	end
	local tween = TweenService:Create(target, info, goal)
	tween:Play()
	return tween
end
-- Count-up duration scaled by the size of the gain.
function Motion.countUpTime(gain: number): number
	return math.clamp(0.35 + 0.22 * math.log10(math.max(gain, 1)), 0.35, 1.8)
end
return Motion
