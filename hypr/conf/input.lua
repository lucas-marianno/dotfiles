---------------
---- INPUT ----
---------------

-- https://wiki.hypr.land/Configuring/Basics/Variables/#input
hl.device({
	name = "my-kmonad-output", -- "at-translated-set-2-keyboard",
	kb_layout = "us", -- "us"
	kb_variant = "altgr-intl", -- "thinkpad" | "intl" | "altgr-intl"
	kb_model = "",
	kb_options = "",
	kb_rules = "",
	numlock_by_default = true,
})

hl.device({
	name = "squalius-cephalus-silakka54-keyboard",
	kb_layout = "br",
	kb_variant = "abnt2",
})

hl.config({
	input = {

		follow_mouse = 1,
		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
			scroll_factor = 0.3,
			disable_while_typing = true,
		},

		touchdevice = {
			enabled = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/
hl.device({
	name = "tpps/2-elan-trackpoint",
	natural_scroll = true,
	sensitivity = -0.5,
})

hl.device({
	name = "pixart-dell-ms116-usb-optical-mouse",
	sensitivity = 0,
	accel_profile = "flat",
})
