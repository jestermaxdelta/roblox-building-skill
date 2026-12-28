--!strict
-- Presenter: one window open at a time; state-driven, so rapid toggling ends in the last requested state.
-- Handles focus and gamepad B. Kit.window registers here; screens call Presenter.set(name) and Presenter.set(nil).
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Motion = require(script.Parent.Motion)
export type Window = { gui: ScreenGui, face: CanvasGroup, scale: UIScale, firstFocus: GuiObject?, wantOpen: boolean }
local windows: { [string]: Window } = {}
local current: Window? = nil
local listeners: { (name: string?) -> () } = {}
local Presenter = {}
local function animate(w: Window)
	if w.wantOpen then
		w.gui.Enabled = true -- input and gamepad focus work from the first visible frame
		if w.firstFocus and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
			GuiService.SelectedObject = w.firstFocus
		end
		local remaining = math.clamp((1 - w.scale.Scale) / 0.1, 0, 1) -- proportional retarget
		Motion.play(w.scale, "enter", { Scale = 1 }, remaining)
		Motion.play(w.face, "enter", { GroupTransparency = 0 }, remaining)
	else
		Motion.play(w.scale, "exit", { Scale = 0.9 })
		local fade = Motion.play(w.face, "exit", { GroupTransparency = 1 })
		local function hide()
			if not w.wantOpen then
				w.gui.Enabled = false
			end -- still wanted closed?
		end
		if fade then
			fade.Completed:Once(function(state)
				if state == Enum.PlaybackState.Completed then
					hide()
				end
			end)
		else
			hide()
		end
	end
end
local function updateBack()
	-- Bound only while a window is open, so gamepad B stays free for gameplay (a dash, a dodge) otherwise.
	if current then
		ContextActionService:BindActionAtPriority("UiBack", function(_, state)
			if state == Enum.UserInputState.End then
				Presenter.set(nil)
			end -- close on release: press and release are both sunk
			return Enum.ContextActionResult.Sink
		end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonB)
	else
		ContextActionService:UnbindAction("UiBack")
		GuiService.SelectedObject = nil -- hand the stick back to the character
	end
end
function Presenter.isOpen(name: string?): boolean
	return if name then current ~= nil and current == windows[name] else current ~= nil
end
function Presenter.register(name: string, w: Window)
	windows[name] = w
	w.gui.Enabled, w.scale.Scale, w.face.GroupTransparency = false, 0.9, 1
end
-- Presenter.set("Shop") opens it and closes whatever was open; Presenter.set(nil) closes.
function Presenter.set(name: string?)
	local nextWindow = if name then windows[name] else nil
	if current and current ~= nextWindow then
		current.wantOpen = false
		animate(current)
	end
	current = nextWindow
	if nextWindow then
		nextWindow.wantOpen = true
		animate(nextWindow)
	end
	updateBack()
	for _, listener in listeners do
		task.spawn(listener, name)
	end
end
-- Runs with the open window's name or nil: hide the phone HUD, or tell the server so OfferGate stays quiet.
function Presenter.onChanged(listener: (name: string?) -> ())
	table.insert(listeners, listener)
end
return Presenter
