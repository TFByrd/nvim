return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
	local configs = require("nvim-treesitter.configs")
	configs.setup({
	    textobjects = {
		select = {
		    enable = true,
		    lookahead = true,
		    keymaps = {
			["af"] = "@function.outer",
			["if"] = "@function.inner",
		    },
		},
	    },
	    highlight = { enable = true },
	    indent = { enable = true },
	    autotage = { enable = true },
	    ensure_installed = {
		"css",
		"html",
		"javascript",
		"lua",
		"tsx",
		"typescript",
		"vim"
	    },
	    auto_install = false,
	})
    end
}
