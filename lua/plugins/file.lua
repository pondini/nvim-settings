return {
    "antosha417/nvim-lsp-file-operations",
    dependencies = {
	"nvim-lua/plenary.nvim",
	"nvim-neo-tree/neo-tree.nvim",
    },
    config = function()
	local lfo = require("lsp-file-operations")
	lfo.setup()

	vim.lsp.config("*", {
	    capabilities = lfo.default_capabilities(),
	})
    end,
}

