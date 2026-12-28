--!strict
-- Theme: every UI colour, font, size, space, radius and stroke. No screen writes its own.
-- PLACEHOLDER palette, the one the bundled sheets are drawn in. It must not ship: derive every colour, font,
-- radius and stroke from the game's own world, then set Placeholder = false. A warning shows while it is true:
--   Kit.luau prints it once: derive the palette with references/ui-design-figma.md section 3.
-- Label ink is measured, not assumed: On passes 4.5:1 on Base and Light (ratios in section 3).
local function ramp(hex: string, light: string, dark: string, on: string)
	return table.freeze({
		Base = Color3.fromHex(hex),
		Light = Color3.fromHex(light),
		Dark = Color3.fromHex(dark),
		On = Color3.fromHex(on),
	})
end
return table.freeze({
	Placeholder = true,
	Color = table.freeze({
		Surface = Color3.fromHex("#26324A"),
		SurfaceAlt = Color3.fromHex("#3A4A6B"),
		Ink = Color3.fromHex("#FFFFFF"),
		InkMuted = Color3.fromHex("#C8D2E3"),
		Outline = Color3.fromHex("#1A1F2B"),
		DangerInk = Color3.fromHex("#FFA3A3"),
		Focus = Color3.fromHex("#FFFFFF"),
	}),
	Role = table.freeze({
		Primary = ramp("#35B25D", "#3FC76C", "#1F7A3D", "#1A1F2B"), -- white only with an Outline stroke
		Premium = ramp("#F0B63A", "#F6C95C", "#B07A10", "#1A1F2B"),
		Danger = ramp("#CF2E3E", "#D93446", "#9E2233", "#FFFFFF"),
	}),
	-- Hue in the familiar order, OKLab lightness rising 0.55 -> 0.87; cards also carry a name and pips.
	Rarity = table.freeze({
		Common = Color3.fromHex("#6A7382"),
		Uncommon = Color3.fromHex("#2F9E55"),
		Rare = Color3.fromHex("#4A98E8"),
		Epic = Color3.fromHex("#B48BF5"),
		Legendary = Color3.fromHex("#F0B63A"),
		Mythic = Color3.fromHex("#FFC0D9"),
	}),
	Font = table.freeze({
		Display = Font.fromEnum(Enum.Font.FredokaOne),
		Body = Font.fromEnum(Enum.Font.BuilderSansBold),
	}),
	TextSize = table.freeze({ Caption = 14, Body = 16, Hud = 20, Title = 24, Display = 30 }),
	Space = table.freeze({ XS = 4, S = 8, M = 12, L = 16, XL = 24, XXL = 32 }),
	Radius = table.freeze({ S = UDim.new(0, 8), M = UDim.new(0, 12), L = UDim.new(0, 16), Pill = UDim.new(0.5, 0) }),
	Stroke = table.freeze({ Regular = 3, Thin = 2, TextRatio = 0.07 }),
})
