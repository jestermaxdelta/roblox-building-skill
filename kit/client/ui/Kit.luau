--!strict
-- Kit: buttons, windows, cards, offers and the goal bar, all drawn from Theme and safe on a small phone.
-- Needs Theme, Motion and Presenter beside it. Author sizes in px for a phone's 705x280 safe frame; Kit scales up from there.
-- Restyle through Theme and by adding the game's own art. Wiring and examples: kit/README.md.
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local Motion = require(script.Parent.Motion)
local Presenter = require(script.Parent.Presenter)
local Theme = require(script.Parent.Theme)

local DESIGN = Vector2.new(705, 280) -- the safe frame of an 800x360 phone
local MAX_SCALE = 1.8
local MARGIN = 20 -- room around a window for its stroke, shadow and close button inside the CanvasGroup

if Theme.Placeholder then
	warn("[Kit] UI theme is still the placeholder: derive it from the game and set Placeholder = false")
end

export type State = "ready" | "pending" | "done" | "locked"
export type Button = { root: TextButton, set: (state: State, text: string?) -> () }
export type Screen = { gui: ScreenGui, root: Frame, size: () -> Vector2, onResize: (() -> ()) -> () }

local Kit = {}

local function make(className: string, properties: { [string]: any }, parent: Instance?): any
	local object = Instance.new(className)
	for name, value in properties do
		(object :: any)[name] = value
	end
	object.Parent = parent
	return object
end
Kit.make = make

function Kit.corner(parent: Instance, radius: UDim?)
	make("UICorner", { CornerRadius = radius or Theme.Radius.M }, parent)
end

function Kit.label(parent: Instance, text: string, size: number, properties: { [string]: any }?): TextLabel
	local label = make("TextLabel", {
		BackgroundTransparency = 1,
		FontFace = if size >= Theme.TextSize.Title then Theme.Font.Display else Theme.Font.Body,
		Text = text,
		TextColor3 = Theme.Color.Ink,
		TextSize = math.max(size, 12),
		TextWrapped = true,
	}, nil)
	if properties then
		for name, value in properties do
			(label :: any)[name] = value
		end
	end
	label.Parent = parent
	return label
end

-- One ScreenGui inside the safe area. `size()` is the usable space in design px, already divided by the device scale.
function Kit.screen(name: string, displayOrder: number): Screen
	local gui = make("ScreenGui", {
		Name = name,
		DisplayOrder = displayOrder,
		ResetOnSpawn = false,
		ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, nil)
	local root = make("Frame", { Name = "Root", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, gui)
	local scale = make("UIScale", {}, root)
	local listeners: { () -> () } = {}
	local usable = DESIGN
	local function fit()
		local safe = gui.AbsoluteSize
		if safe.X < 1 or safe.Y < 1 then
			return
		end
		local factor = math.clamp(math.min(safe.X / DESIGN.X, safe.Y / DESIGN.Y), 1, MAX_SCALE)
		scale.Scale = factor
		root.Size = UDim2.fromScale(1 / factor, 1 / factor)
		usable = safe / factor
		for _, listener in listeners do
			listener()
		end
	end
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	fit()
	return {
		gui = gui,
		root = root,
		size = function()
			return usable
		end,
		onResize = function(listener)
			table.insert(listeners, listener)
			listener()
		end,
	}
end

export type ButtonOptions = {
	parent: Instance,
	text: string,
	role: string?, -- a Theme.Role name; default Primary. One Primary button per card
	size: UDim2?, -- at least 44 px high (48 on the HUD)
	textSize: number?,
	onActivated: (() -> ())?,
}
-- States: ready (tappable), pending (waiting for the server), done (owned, active), locked (say why: "Need 50 coins").
function Kit.button(options: ButtonOptions): Button
	local role = (Theme.Role :: any)[options.role or "Primary"]
	local root = make("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = options.size or UDim2.fromOffset(160, 48),
		Text = "",
	}, nil)
	make("UISizeConstraint", { MinSize = Vector2.new(44, 44) }, root)
	local lip = make("Frame", { Name = "Lip", BackgroundColor3 = role.Dark, Size = UDim2.fromScale(1, 1) }, root)
	Kit.corner(lip)
	make("UIStroke", { Color = Theme.Color.Outline, Thickness = Theme.Stroke.Regular }, lip)
	local face =
		make("Frame", { Name = "Face", BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.new(1, 0, 1, -5) }, root)
	Kit.corner(face)
	local gradient = make("UIGradient", { Rotation = 90, Color = ColorSequence.new(role.Light, role.Base) }, face)
	local label = Kit.label(face, options.text, options.textSize or Theme.TextSize.Hud, {
		Size = UDim2.fromScale(1, 1),
		TextColor3 = role.On,
	})
	local state: State = "ready"
	local function press(down: boolean)
		Motion.play(
			face,
			if down then "press" else "release",
			{ Position = UDim2.fromOffset(0, if down then 4 else 0) }
		)
	end
	root.InputBegan:Connect(function(input: InputObject)
		if
			state == "ready"
			and (
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			)
		then
			press(true)
		end
	end)
	root.InputEnded:Connect(function()
		press(false)
	end)
	root.Activated:Connect(function()
		if state == "ready" and options.onActivated then
			options.onActivated()
		end
	end)
	root.Parent = options.parent
	return {
		root = root,
		set = function(newState: State, text: string?)
			state = newState
			local quiet = newState ~= "ready"
			local base = if quiet then Theme.Color.SurfaceAlt else role.Base
			gradient.Color = ColorSequence.new(if quiet then base else role.Light, base)
			lip.BackgroundColor3 = if quiet then Theme.Color.Outline else role.Dark
			label.TextColor3 = if quiet then Theme.Color.Ink else role.On
			label.Text = text or (if newState == "pending" then "..." else options.text)
			root.Interactable = not quiet
		end,
	}
end

export type WindowOptions = { name: string, title: string, size: Vector2, headerRole: string?, displayOrder: number? }
-- A titled window: fits the live screen, opens through Presenter, closes with the X, a tap outside or gamepad B.
-- Put content in the returned body; `size` is the largest size in design px.
function Kit.window(options: WindowOptions): (Frame, Screen)
	local screen = Kit.screen(options.name, options.displayOrder or 20)
	local dim = make("TextButton", {
		Name = "Dim",
		AutoButtonColor = false,
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.5,
		Selectable = false,
		Size = UDim2.new(1, 400, 1, 400), -- past the safe area, under the notch
		Position = UDim2.fromOffset(-200, -200),
		Text = "",
	}, screen.root)
	dim.Activated:Connect(function()
		Presenter.set(nil)
	end)
	local group = make("CanvasGroup", {
		Name = "Fade",
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.fromScale(0.5, 0.5),
	}, screen.root)
	local window = make("Frame", {
		Name = "Window",
		Active = true, -- taps on the window do not reach the dim behind it
		BackgroundColor3 = Theme.Color.Surface,
		Position = UDim2.fromOffset(MARGIN, MARGIN),
		Size = UDim2.new(1, -2 * MARGIN, 1, -2 * MARGIN),
	}, group)
	Kit.corner(window, Theme.Radius.L)
	make("UIStroke", { Color = Theme.Color.Outline, Thickness = Theme.Stroke.Regular }, window)
	local pop = make("UIScale", {}, window)
	local header = make("Frame", {
		Name = "Header",
		BackgroundColor3 = (Theme.Role :: any)[options.headerRole or "Primary"].Dark,
		Size = UDim2.new(1, 0, 0, 48),
	}, window)
	make("UICorner", {
		TopLeftRadius = Theme.Radius.L,
		TopRightRadius = Theme.Radius.L,
		BottomLeftRadius = UDim.new(),
		BottomRightRadius = UDim.new(),
	}, header)
	Kit.label(header, options.title, Theme.TextSize.Title, {
		Position = UDim2.fromOffset(Theme.Space.L, 0),
		Size = UDim2.new(1, -80, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	local close = Kit.button({
		parent = header,
		text = "X",
		role = "Danger",
		size = UDim2.fromOffset(44, 44),
		onActivated = function()
			Presenter.set(nil)
		end,
	})
	close.root.Name = "Close"
	close.root.AnchorPoint = Vector2.new(1, 0)
	close.root.Position = UDim2.new(1, -4, 0, 2)
	local body = make("Frame", {
		Name = "Body",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Theme.Space.M, 48 + Theme.Space.S),
		Size = UDim2.new(1, -2 * Theme.Space.M, 1, -48 - 2 * Theme.Space.S),
	}, window)
	screen.onResize(function()
		local usable = screen.size()
		local width, height = math.min(options.size.X, usable.X - 16), math.min(options.size.Y, usable.Y - 16)
		group.Size = UDim2.fromOffset(width + 2 * MARGIN, height + 2 * MARGIN)
	end)
	Presenter.register(options.name, {
		gui = screen.gui,
		face = group,
		scale = pop,
		firstFocus = close.root,
		wantOpen = false,
	})
	return body, screen
end

-- A horizontal row of cards. The last visible card is cut at the edge, which shows that the row scrolls.
function Kit.row(parent: Instance): ScrollingFrame
	local row = make("ScrollingFrame", {
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		ScrollBarImageColor3 = Theme.Color.InkMuted,
		ScrollBarThickness = 4,
		ScrollingDirection = Enum.ScrollingDirection.X,
		Size = UDim2.fromScale(1, 1),
	}, nil)
	make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, Theme.Space.S),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, row)
	make(
		"UIPadding",
		{ PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8) },
		row
	)
	row.Parent = parent
	return row
end

export type CardOptions = {
	parent: Instance,
	title: string,
	line: string, -- the benefit in the game's own unit: "+4,200 coins in 10 min"
	art: string?, -- image id rendered from the game's Blender model
	featured: boolean?, -- one per section, larger, never a false label
	order: number?,
	button: string,
	role: string?,
	onActivated: () -> (),
}
function Kit.card(options: CardOptions): (Frame, Button)
	local card = make("Frame", {
		Name = options.title,
		BackgroundColor3 = if options.featured then Theme.Color.SurfaceAlt else Theme.Color.Outline,
		LayoutOrder = options.order or 0,
		Size = UDim2.new(0, if options.featured then 200 else 160, 1, 0),
	}, nil)
	Kit.corner(card)
	if options.featured then
		make("UIStroke", { Color = Theme.Role.Premium.Base, Thickness = Theme.Stroke.Thin }, card)
	end
	local art = make("ImageLabel", {
		Name = "Art",
		BackgroundTransparency = 1,
		Image = options.art or "",
		Position = UDim2.fromOffset(Theme.Space.S, Theme.Space.S),
		ScaleType = Enum.ScaleType.Fit,
		Size = UDim2.new(1, -2 * Theme.Space.S, 1, -48 - 58 - 2 * Theme.Space.S),
	}, card)
	art.Visible = options.art ~= nil
	local top = if options.art then UDim2.new(0, 8, 1, -48 - 58) else UDim2.fromOffset(8, 8)
	Kit.label(
		card,
		options.title,
		Theme.TextSize.Body,
		{ Name = "Title", Position = top, Size = UDim2.new(1, -16, 0, 20) }
	)
	Kit.label(card, options.line, Theme.TextSize.Caption, {
		Name = "Line",
		Position = top + UDim2.fromOffset(0, 20),
		Size = UDim2.new(1, -16, 0, 32),
		TextColor3 = Theme.Color.InkMuted,
	})
	local button = Kit.button({
		parent = card,
		text = options.button,
		role = options.role,
		size = UDim2.new(1, -12, 0, 44),
		onActivated = options.onActivated,
	})
	button.root.AnchorPoint = Vector2.new(0.5, 1)
	button.root.Position = UDim2.new(0.5, 0, 1, -6)
	card.Parent = options.parent
	return card, button
end

-- The next goal, its progress and its reward, always on screen. Draws the `Goal` attribute that Onboarding.luau publishes.
function Kit.goalBar(screen: Screen): Frame
	local bar = make("Frame", {
		Name = "Goal",
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundColor3 = Theme.Color.Surface,
		BackgroundTransparency = 0.2,
		Position = UDim2.new(0.5, 0, 0, 4),
		Size = UDim2.fromOffset(280, 36),
		Visible = false,
	}, screen.root)
	Kit.corner(bar, Theme.Radius.Pill)
	local fill = make("Frame", { BackgroundColor3 = Theme.Role.Primary.Dark, Size = UDim2.fromScale(0, 1) }, bar)
	Kit.corner(fill, Theme.Radius.Pill)
	local label = Kit.label(
		bar,
		"",
		Theme.TextSize.Body,
		{ Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), ZIndex = 2 }
	)
	local player = Players.LocalPlayer
	local function draw()
		local raw = player:GetAttribute("Goal")
		bar.Visible = type(raw) == "string"
		if type(raw) ~= "string" then
			return
		end
		local goal = HttpService:JSONDecode(raw)
		label.Text = `{goal.text}  {goal.progress}/{goal.count}` .. (if goal.reward then `  {goal.reward}` else "")
		Motion.play(
			fill,
			"fill",
			{ Size = UDim2.fromScale(math.clamp(goal.progress / math.max(goal.count, 1), 0, 1), 1) }
		)
	end
	player:GetAttributeChangedSignal("Goal"):Connect(draw)
	draw()
	return bar
end

export type OfferOptions = {
	screen: Screen,
	title: string,
	lines: { string }, -- everything inside, in plain words
	price: string,
	onBuy: () -> (),
	onDismiss: () -> (), -- report it: OfferGate rests an offer after two dismissals
}
-- A small offer card: under a quarter of the screen, in the corner, closable at once. Show it only when OfferGate sends it.
function Kit.offer(options: OfferOptions): () -> ()
	local card = make("Frame", {
		Name = "Offer",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundColor3 = Theme.Color.Surface,
		Position = UDim2.new(1, -8, 0, 8),
		Size = UDim2.fromOffset(236, 176),
	}, options.screen.root)
	Kit.corner(card)
	make("UIStroke", { Color = Theme.Role.Premium.Base, Thickness = Theme.Stroke.Thin }, card)
	Kit.label(card, options.title, Theme.TextSize.Hud, {
		Position = UDim2.fromOffset(12, 6),
		Size = UDim2.new(1, -68, 0, 40),
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	Kit.label(card, table.concat(options.lines, "\n"), Theme.TextSize.Caption, {
		Position = UDim2.fromOffset(12, 50),
		Size = UDim2.new(1, -24, 0, 66),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
	})
	local closed = false
	local function close()
		if not closed then
			closed = true
			card:Destroy()
		end
	end
	local x = Kit.button({
		parent = card,
		text = "X",
		role = "Danger",
		size = UDim2.fromOffset(44, 44),
		onActivated = function()
			close()
			options.onDismiss()
		end,
	})
	x.root.AnchorPoint = Vector2.new(1, 0)
	x.root.Position = UDim2.new(1, -4, 0, 4)
	local buy = Kit.button({
		parent = card,
		text = options.price,
		role = "Premium",
		size = UDim2.new(1, -24, 0, 44),
		onActivated = options.onBuy,
	})
	buy.root.Position = UDim2.new(0, 12, 1, -52)
	return close
end

return Kit
