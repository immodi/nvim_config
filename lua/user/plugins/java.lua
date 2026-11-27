-- Java productivity layer on top of the jdtls client configured in lsp.lua.
-- Provides class creation/generation, imports, refactorings, and build tasks.
return {
	"artur-shaik/jc.nvim",
	ft = { "java" },
	opts = {
		keys_prefix = "<leader>j",
	},
}
