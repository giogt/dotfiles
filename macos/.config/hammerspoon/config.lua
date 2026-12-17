-- This file contains the default configuration
--
-- To customize it, please create a config-override.lua file.

local _config = {
	apps = {
		["app.zen-browser.zen"] = {
			name = "Zen",
			dimensions = { w = 2100, h = 1325 },
		},
		["ch.protonmail.desktop"] = {
			name = "Proton Mail",
			dimensions = { w = 1800, h = 1200 },
		},
		["com.apple.iCal"] = {
			name = "Calendar",
			dimensions = { w = 1800, h = 1200 },
		},
		["com.apple.MobileSMS"] = {
			name = "Messages",
			dimensions = { w = 1392, h = 1080 },
		},
		["com.brave.Browser"] = {
			name = "Brave Browser",
			dimensions = { w = 2100, h = 1325 },
			offset = { x = 0, y = 0 },
		},
		["com.google.Chrome"] = {
			name = "Google Chrome",
			dimensions = { w = 2100, h = 1325 },
			offset = { x = 0, y = 0 },
		},
		["com.mitchellh.ghostty"] = {
			name = "Ghostty",
			dimensions = { w = 1600, h = 1200 },
		},
		["com.neovide.neovide"] = {
			name = "Neovide",
			dimensions = { w = 1600, h = 1200 },
		},
		["com.qobuz.desktop"] = {
			name = "Qobuz",
			dimensions = { w = 2100, h = 1325 },
		},
		["com.superlogical.rex"] = {
			name = "Rex",
			dimensions = { w = 1480, h = 980 },
		},
		["com.vscodium"] = {
			name = "VSCodium",
			dimensions = { w = 1600, h = 1200 },
		},
		["dev.zed.Zed"] = {
			name = "Zed",
			dimensions = { w = 1600, h = 1200 },
		},
		["net.imput.helium"] = {
			name = "Helium",
			dimensions = { w = 2100, h = 1325 },
			offset = { x = 0, y = 0 },
		},
		["org.alacritty"] = {
			name = "Alacritty",
			dimensions = { w = 1600, h = 1200 },
		},
		["org.mozilla.librewolf"] = {
			name = "LibreWolf",
			dimensions = { w = 2100, h = 1325 },
			offset = { x = 0, y = 0 },
		},
		["us.zoom.xos"] = {
			name = "zoom.us",
			dimensions = { w = 2100, h = 1325 },
		},

		-- Proton PWAs
		["com.brave.Browser.app.jnpecgipniidlgicjocehkhajgdnjekh"] = {
			name = "Proton Mail",
			dimensions = { w = 1800, h = 1200 },
		},
		["com.brave.Browser.app.ojibjkjikcpjonjjngfkegflhmffeemk"] = {
			name = "Proton Calendar",
			dimensions = { w = 1800, h = 1200 },
		},

		-- Google PWAs
		["com.google.Chrome.app.fmgjjmmmlfnkbppncabfkddbjimcfncm"] = {
			name = "Gmail",
			dimensions = { w = 1800, h = 1200 },
		},
		["com.google.Chrome.app.kjbdgfilnfhdoflbpgamdcdgpehopbep"] = {
			name = "Google Calendar",
			dimensions = { w = 1800, h = 1200 },
		},
		["com.google.Chrome.app.pommaclcbfghclhalboakcipcmmndhcj"] = {
			name = "Google Chat",
			dimensions = { w = 1392, h = 1080 },
		},
	},
	key_bindings = {
		switch_app = {
			mod = { "alt" },
			keys = {
				J = "com.superlogical.rex",
				K = "com.brave.Browser",
				L = "dev.zed.Zed",
				[";"] = "com.apple.MobileSMS",
				U = "ch.protonmail.desktop",
				I = "com.apple.iCal",
			},
		},
	},
}

return _config
