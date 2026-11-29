return {
	"akinsho/git-conflict.nvim",
	version = "*",
	event = "BufReadPost",
	config = function()
		require("git-conflict").setup({
			debug = false,
			default_mappings = true, -- disable buffer local mapping created by this plugin
			default_commands = true, -- disable commands created by this plugin
			disable_diagnostics = false, -- vim.diagnostic.disable() was removed in nvim 0.12; git-conflict.nvim calls it when this is true
			list_opener = "copen", -- command or function to open the conflicts list
			highlights = { -- They must have background color, otherwise the default color will be used
				incoming = "DiffAdd",
				current = "DiffText",
			},
		})

		vim.api.nvim_create_autocmd("User", {
			pattern = "GitConflictDetected",
			callback = function()
				vim.notify("Conflict detected in " .. vim.fn.expand("<afile>"))
			end,
		})
	end,
}
