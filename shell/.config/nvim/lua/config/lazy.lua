-- [[ Install `lazy.nvim` plugin manager ]]

--  To check the current status of your plugins, run
--    :Lazy
--
--  To update plugins you can run
--    :Lazy update
--
--  See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info

local M = {}

function M.setup()
	local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
	if not (vim.uv or vim.loop).fs_stat(lazypath) then
		local lazyrepo = "https://github.com/folke/lazy.nvim.git"
		local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
		if vim.v.shell_error ~= 0 then
			error("Error cloning lazy.nvim:\n" .. out)
		end
	end

	---@type vim.Option
	local rtp = vim.opt.rtp
	rtp:prepend(lazypath)

	-- Setup lazy.nvim
	require("lazy").setup({
		spec = {
			-- import your plugins (VS Code extension gets its own minimal set)
			{ import = vim.g.vscode and "plugins-vscode" or "plugins" },
		},
		-- Configure any other settings here

		-- colorscheme that will be used when installing plugins.
		-- install = { colorscheme = { "habamax" } },

		-- automatically check for plugin updates
		checker = { enabled = true, notify = false },
		ui = {
			-- If you are using a Nerd Font: set icons to an empty table which will use the
			-- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
			icons = vim.g.have_nerd_font and {} or {
				cmd = "⌘",
				config = "🛠",
				event = "📅",
				ft = "📂",
				init = "⚙",
				keys = "🗝",
				plugin = "🔌",
				runtime = "💻",
				require = "🌙",
				source = "📄",
				start = "🚀",
				task = "📌",
				lazy = "💤 ",
			},
		},
	}, {
		performance = {
			rtp = {
				-- disable netrw (built-in file explorer)
				disabled_plugins = {
					"netrw",
					"netrwPlugin",
					"netrwSettings",
					"zipPlugin", -- also this is related to netrw
				},
			},
		},
	})
end

return M
