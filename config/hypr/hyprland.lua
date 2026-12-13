hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})

hl.monitor({
	output = "eDP-1",
	mode = "highres",
	position = "auto",
	scale = "1.5",
})

local mainMod = "SUPER"
local scripts_dir = "~/src/scripts/"
local menu = "rofi -modi drun -show drun"

hl.plugin.load("/usr/lib/libhy3.so")

-- nil on the first parse, which runs before plugins load.
-- Hyprland re-parses once hy3 is up, so the guarded blocks below apply then.
local hy3 = hl.plugin.hy3

-- exec-once = systemctl --user start hypridle
-- exec-once = systemctl --user start hyprpolkitagent
-- exec-once = shikane
-- exec-once = nm-applet --indicator
-- exec-once = /usr/lib/kdeconnectd
-- exec-once = /home/sveatlo/.cargo/bin/hyprsession

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.animation({
	leaf = "windows",
	enabled = true,
	speed = 7,
	bezier = "myBezier",
})
hl.animation({
	leaf = "windowsOut",
	enabled = true,
	speed = 7,
	bezier = "default",
	style = "popin 80%",
})
hl.animation({
	leaf = "border",
	enabled = true,
	speed = 10,
	bezier = "default",
})
hl.animation({
	leaf = "borderangle",
	enabled = true,
	speed = 8,
	bezier = "default",
})
hl.animation({
	leaf = "fade",
	enabled = true,
	speed = 7,
	bezier = "default",
})
hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 6,
	bezier = "default",
})

if hy3 then
	hl.config({
		plugin = {
			hy3 = {
				tabs = {
					height = 18, -- default: 22
					padding = 0, -- default: 5
					radius = 0, -- default: 6

					text_height = 7,
					text_padding = 0,

					-- only visible when the tab colors are not opaque
					blur = false, -- default: true

					colors = {
						active = "rgba(33ccffee)",
						active_border = "rgba(70b0c0ff)",
						active_text = "rgba(ffffffff)",

						-- focused node in an unfocused container
						focused = "rgba(606060ff)",
						focused_border = "rgba(808080ff)",
						focused_text = "rgba(ffffffff)",

						inactive = "rgba(303030ff)",
						inactive_border = "rgba(505050ff)",
						inactive_text = "rgba(ffffffff)",

						urgent = "rgba(ff4f4fff)",
						urgent_border = "rgba(ff8080ff)",
						urgent_text = "rgba(ffffffff)",
					},
				},
			},
		},
	})
end

hl.bind(mainMod .. " + SHIFT + ALT + Z", hl.dsp.exec_cmd("hyprctl dispatch exit"))
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd(scripts_dir .. "lid.sh close"), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd(scripts_dir .. "lid.sh open"), { locked = true })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + ALT + P", hl.dsp.exec_cmd("wldash"))

hl.bind(mainMod .. " + A", hl.dsp.focus({ urgent_or_last = true }))
hl.bind("ALT + TAB", hl.dsp.window.cycle_next({ next = true, tiled = true }))
hl.bind("ALT + SHIFT + TAB", hl.dsp.window.cycle_next({ next = true, tiled = true }))

if hy3 then
	hl.bind(mainMod .. " + C", hy3.kill_active())

	hl.bind(mainMod .. " + G", hy3.make_group("h"))
	hl.bind(mainMod .. " + V", hy3.make_group("v"))
	hl.bind(mainMod .. " + N", hy3.make_group("tab"))
	hl.bind(mainMod .. " + ALT + G", hy3.change_group("h"))
	hl.bind(mainMod .. " + ALT + V", hy3.change_group("v"))
	hl.bind(mainMod .. " + ALT + N", hy3.change_group("tab"))
	hl.bind(mainMod .. " + D", hy3.change_focus("raise"))
	hl.bind(mainMod .. " + B", hy3.change_focus("lower"))

	hl.bind(mainMod .. " + left", hy3.move_focus("l"))
	hl.bind(mainMod .. " + right", hy3.move_focus("r"))
	hl.bind(mainMod .. " + up", hy3.move_focus("u"))
	hl.bind(mainMod .. " + down", hy3.move_focus("d"))
	hl.bind(mainMod .. " + h", hy3.move_focus("l"))
	hl.bind(mainMod .. " + l", hy3.move_focus("r"))
	hl.bind(mainMod .. " + k", hy3.move_focus("u"))
	hl.bind(mainMod .. " + j", hy3.move_focus("d"))

	-- clicking a tab needs no bind, hy3 handles that itself
	hl.bind("ALT + TAB", hy3.focus_tab({ direction = "r", wrap = true }))
	hl.bind("ALT + SHIFT + TAB", hy3.focus_tab({ direction = "l", wrap = true }))
	hl.bind("mouse_up", hy3.focus_tab({ direction = "r", mouse = "require_hovered" }))
	hl.bind("mouse_down", hy3.focus_tab({ direction = "l", mouse = "require_hovered" }))

	hl.bind(mainMod .. " + SHIFT + left", hy3.move_window("l"))
	hl.bind(mainMod .. " + SHIFT + right", hy3.move_window("r"))
	hl.bind(mainMod .. " + SHIFT + up", hy3.move_window("u"))
	hl.bind(mainMod .. " + SHIFT + down", hy3.move_window("d"))
	hl.bind(mainMod .. " + SHIFT + h", hy3.move_window("l"))
	hl.bind(mainMod .. " + SHIFT + l", hy3.move_window("r"))
	hl.bind(mainMod .. " + SHIFT + k", hy3.move_window("u"))
	hl.bind(mainMod .. " + SHIFT + j", hy3.move_window("d"))
end

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.window.cycle_next({ next = true, floating = true }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.pin())
hl.bind(mainMod .. " + MINUS", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + MINUS", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

hl.bind(mainMod .. " + semicolon", function()
	local w = hl.get_active_workspace()
	if not w then
		return
	end
	hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = "r" }))
end)
hl.bind(mainMod .. " + SHIFT + semicolon", function()
	local w = hl.get_active_workspace()
	if not w then
		return
	end
	hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = "l" }))
end)
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + ALT + 1", hl.dsp.focus({ workspace = 11 }))
hl.bind(mainMod .. " + ALT + 2", hl.dsp.focus({ workspace = 12 }))
hl.bind(mainMod .. " + ALT + 3", hl.dsp.focus({ workspace = 13 }))
hl.bind(mainMod .. " + ALT + 4", hl.dsp.focus({ workspace = 14 }))
hl.bind(mainMod .. " + ALT + 5", hl.dsp.focus({ workspace = 15 }))
hl.bind(mainMod .. " + ALT + 6", hl.dsp.focus({ workspace = 16 }))
hl.bind(mainMod .. " + ALT + 7", hl.dsp.focus({ workspace = 17 }))
hl.bind(mainMod .. " + ALT + 8", hl.dsp.focus({ workspace = 18 }))
hl.bind(mainMod .. " + ALT + 9", hl.dsp.focus({ workspace = 19 }))
hl.bind(mainMod .. " + ALT + 0", hl.dsp.focus({ workspace = 20 }))
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + grave", hl.dsp.focus({ workspace = "previous" }))
-- SHIFT covers workspaces 1-10, ALT + SHIFT covers 11-20.
if hy3 then
	local digits = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0" }
	for i, digit in ipairs(digits) do
		hl.bind(mainMod .. " + SHIFT + " .. digit, hy3.move_to_workspace(tostring(i)))
		hl.bind(mainMod .. " + ALT + SHIFT + " .. digit, hy3.move_to_workspace(tostring(i + 10)))
	end
end

hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("l", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("h", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("j", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
	hl.bind("k", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + M", hl.dsp.submap("move"))
hl.define_submap("move", function()
	hl.bind("right", hl.dsp.window.move({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("left", hl.dsp.window.move({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("up", hl.dsp.window.move({ x = 0, y = -10, relative = true }), { repeating = true })
	hl.bind("down", hl.dsp.window.move({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("l", hl.dsp.window.move({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("h", hl.dsp.window.move({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("k", hl.dsp.window.move({ x = 0, y = -10, relative = true }), { repeating = true })
	hl.bind("j", hl.dsp.window.move({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + ALT + Z", hl.dsp.submap("ignoreeverything"))
hl.define_submap("ignoreeverything", function()
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + ALT + M", hl.dsp.submap("music"))
hl.define_submap("music", function()
	hl.bind("n", hl.dsp.exec_cmd("kitty --class ncmpcpp --title ncmpcpp -e ncmpcpp"))
	hl.bind("s", hl.dsp.exec_cmd("spotify"))
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("kitty --class yazi --title yazi -e yazi"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("thunar"))
hl.bind("Print", hl.dsp.exec_cmd(scripts_dir .. "/screenshot.sh area"))
hl.bind("ALT + Print", hl.dsp.exec_cmd(scripts_dir .. "/screenshot.sh full"))
hl.bind("ALT + SHIFT + Print", hl.dsp.exec_cmd(scripts_dir .. "/screenshot.sh window"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("clipman pick -t rofi"))
hl.bind(mainMod .. " + ALT + SHIFT + C", hl.dsp.exec_cmd("clipman clear -a"))
hl.bind(mainMod .. " + ALT + E", hl.dsp.exec_cmd("rofimoji"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("rofi-rbw"))

hl.bind(mainMod .. " + backslash", hl.dsp.exec_cmd("makoctl dismiss"))
hl.bind(mainMod .. " + SHIFT + backslash", hl.dsp.exec_cmd("makoctl dismiss -a"))
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("makoctl menu rofi -- -dmenu -p 'Choose Action: '"))
hl.bind(mainMod .. " + apostrophe", hl.dsp.exec_cmd("makoctl restore"))

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(scripts_dir .. "/brightness.sh up"), { locked = true, repeating = true })
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(scripts_dir .. "/brightness.sh down"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(scripts_dir .. "/volume.sh up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(scripts_dir .. "/volume.sh down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(scripts_dir .. "/volume.sh mute"), { locked = true, repeating = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(scripts_dir .. "/mpris-player.py play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(scripts_dir .. "/mpris-player.py play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(scripts_dir .. "/mpris-player.py next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(scripts_dir .. "/mpris-player.py previous"), { locked = true })

hl.window_rule({
	name = "ignore-maximize",
	match = {
		class = ".*",
	},
	suppress_event = "maximize",
})

hl.window_rule({
	name = "xwayland-drag-fix",
	match = {
		class = "^$",
		title = "^$",
		xwayland = 1,
		float = 1,
		fullscreen = 0,
		pin = 0,
	},
	no_focus = true,
})

hl.window_rule({
	name = "small-centered-popups",
	match = {
		class = "^(thunderbird|qalculate-gtk|pavucontrol)$",
	},
	float = true,
	center = true,
	size = "(monitor_w*0.2) (monitor_h*0.2)",
})

hl.window_rule({
	name = "mailspring-workspace",
	match = {
		class = "Mailspring",
	},
	workspace = "1 silent",
})

hl.window_rule({
	name = "chat-workspace",
	match = {
		class = "^(Element|org.gnome.Fractal)$",
	},
	workspace = "5 silent",
})

hl.window_rule({
	name = "monitoring-workspace",
	match = {
		class = "bmonitoring",
	},
	workspace = "20 silent",
})

hl.window_rule({
	name = "thunderbird-reminder-popup",
	match = {
		class = "thunderbird",
		title = ".*Reminder",
	},
	float = true,
	center = true,
	size = "(monitor_w*0.2) (monitor_h*0.2)",
})

hl.window_rule({
	name = "firefox-bitwarden-popup",
	match = {
		class = "firefox",
		title = "(Extension:.*Bitwarden.*)",
	},
	float = true,
	center = true,
})

hl.window_rule({
	name = "kdeconnect-popup",
	match = {
		class = "org.kde.kdeconnect.handler",
	},
	float = true,
	center = true,
})

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 20,
		border_size = 2,
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "hy3",
	},
	binds = {
		allow_workspace_cycles = true,
	},
	decoration = {
		rounding = 10,
		dim_inactive = true,
		dim_strength = 0.3,
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},
	},
	animations = {
		enabled = true,
	},
	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = false,
	},
	cursor = {
		no_warps = false,
	},
	input = {
		kb_layout = "us,sk",
		kb_variant = ",qwerty",
		kb_model = "",
		kb_options = "grp:win_space_toggle",
		kb_rules = "",
		-- 2 keeps mouse and keyboard focus separate, a click moves keyboard focus
		follow_mouse = 2,
		sensitivity = 0,
		touchpad = {
			natural_scroll = true,
			tap_button_map = "lmr",
		},
	},
	ecosystem = {
		no_update_news = true,
		no_donation_nag = true,
	},
})

hl.on("hyprland.start", function()
	hl.exec_cmd("systemctl --user start hyprland-xdg-autostart.target")
	hl.exec_cmd("waybar -c ~/.config/waybar/config-hyprland")
	hl.exec_cmd("kdeconnect-indicator")
	hl.exec_cmd("udiskie")
	hl.exec_cmd("wl-paste -t text --watch clipman store -P")
	hl.exec_cmd("libinput-gestures")
	hl.exec_cmd("element-desktop")
	hl.exec_cmd("thunderbird")
	hl.exec_cmd("firefox")
	hl.exec_cmd("kitty --class bmonitoring -T bpytop --hold bpytop >/dev/null 2>&1")
end)
