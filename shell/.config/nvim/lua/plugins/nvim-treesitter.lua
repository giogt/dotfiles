return { -- Highlight, edit, and navigate code
	"nvim-treesitter/nvim-treesitter",
	config = function()
		-- Parser names (for install)
		local parsers = {
			"bash",
			"c",
			"diff",
			"go",
			"html",
			"javascript",
			"lua",
			"luadoc",
			"markdown",
			"markdown_inline",
			"query",
			"rust",
			"typescript",
			"tsx",
			"vim",
			"vimdoc",
			"zig",
		}
		-- Filetype names (for the FileType autocmd pattern)
		-- NOTE: these might differ from the parser names above
		local filetypes = {
			"bash",
			"c",
			"diff",
			"gitdiff",
			"go",
			"html",
			"javascript",
			"javascriptreact",
			"lua",
			"luadoc",
			"markdown",
			"markdown_inline",
			"query",
			"rust",
			"sh",
			"typescript",
			"typescriptreact",
			"vim",
			"vimdoc",
			"zig",
		}
		require("nvim-treesitter").install(parsers)
		vim.api.nvim_create_autocmd("FileType", {
			pattern = filetypes,
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
