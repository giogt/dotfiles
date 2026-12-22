-- Run the following command to set the config file path:
-- defaults write org.hammerspoon.Hammerspoon MJConfigFile "~/.config/hammerspoon/init.lua"

-- Install the EmmyLua spoon to add API docs and enable autocompletion
--
-- NOTE: the `SpoonInstall` spoon must be installed for this to work.
-- I am keeping it under version control, therefore it should be automatically
-- available to all the machines using my `dotfiles` project.
-- If it's not available, you should get it from the Hammerspoon GitHub project
-- and add to the `Spoons` directory.
hs.loadSpoon("SpoonInstall")
spoon.SpoonInstall:andUse("EmmyLua")

require("windows")

hs.hotkey.bind({ "cmd", "alt", "ctrl" }, "R", function()
	hs.reload()
end)
