-- zel — a ZLS fork with CEL-based lint diagnostics
-- (https://github.com/kksat/zel). Everything except lint works as ZLS does
-- (completions, go-to-definition, hover, inlay hints, formatting), so we
-- reuse nvim-lspconfig's `zls` server and just point its cmd at the `zel`
-- binary.
--
-- The server identifies itself as `zel` in `initialize`. The binary is
-- installed separately (brew), not via Mason — mason = false also keeps
-- mason-lspconfig from installing/updating ZLS over it (the zel README
-- warns that any editor feature auto-updating ZLS would replace zel).
--
-- Verify with :LspInfo while a .zig buffer is open.
return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			zls = {
				mason = false, -- use the zel binary, never install/update ZLS
				cmd = { "zel" },
			},
		},
	},
}
