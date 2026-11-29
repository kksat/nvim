return {
	-- Maintained fork of akinsho/git-conflict.nvim (dormant since Dec 2024),
	-- compatible with nvim 0.12+ (vim.hl, vim.diagnostic.set).
	"konradmalik/git-conflict.nvim",
	event = "BufReadPost",
	config = function()
		require("git-conflict").setup({
			highlights = {
				current = "DiffText",
				incoming = "DiffAdd",
				ancestor = "DiffChange",
			},
		})

		local commands = require("git-conflict.commands")

		vim.keymap.set("n", "]x", commands.buf_next_conflict, { desc = "Git Conflict: Next" })
		vim.keymap.set("n", "[x", commands.buf_prev_conflict, { desc = "Git Conflict: Previous" })

		vim.api.nvim_create_user_command("GitConflictList", function()
			commands.send_conflicts_to_qf()
		end, { desc = "Git Conflict: list repo conflicts in quickfix" })

		vim.api.nvim_create_autocmd("User", {
			group = vim.api.nvim_create_augroup("GitConflictSetup", { clear = true }),
			pattern = "GitConflict",
			callback = function(args)
				local buf = (args.data and args.data.buf) or args.buf
				if not vim.api.nvim_buf_is_valid(buf) then
					return
				end

				local function buf_command(name, fn, desc)
					vim.api.nvim_buf_create_user_command(buf, name, function()
						fn(buf)
					end, { desc = "Git Conflict: " .. desc })
				end

				local function buf_map(lhs, fn, desc)
					vim.keymap.set("n", lhs, function()
						fn(buf)
					end, { silent = true, buffer = buf, desc = "Git Conflict: " .. desc })
				end

				buf_command("ConflictChooseOurs", commands.buf_conflict_choose_current, "Choose Ours")
				buf_command("ConflictChooseTheirs", commands.buf_conflict_choose_incoming, "Choose Theirs")
				buf_command("ConflictChooseBoth", commands.buf_conflict_choose_both, "Choose Both")
				buf_command("ConflictChooseNone", commands.buf_conflict_choose_none, "Choose None")

				-- same keys as the default mappings of akinsho/git-conflict.nvim
				buf_map("co", commands.buf_conflict_choose_current, "Choose Ours")
				buf_map("ct", commands.buf_conflict_choose_incoming, "Choose Theirs")
				buf_map("cb", commands.buf_conflict_choose_both, "Choose Both")
				buf_map("c0", commands.buf_conflict_choose_none, "Choose None")

				vim.notify("Conflict detected in " .. vim.api.nvim_buf_get_name(buf))
			end,
		})
	end,
}
