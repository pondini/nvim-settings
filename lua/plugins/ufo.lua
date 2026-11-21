return {
    {
	"neovim/nvim-lspconfig",
	opts = {
	    capabilities = {
		textDocument = {
		    foldingRange = {
			dynamicRegistration = false,
			lineFoldingOnlyy = true,
		    },
		},
	    },
	},
    },
    {
	"kevinhwang91/nvim-ufo",
	dependencies = { "kevinhwang91/promise-async" },
	event = "BufReadPost",
	init = function()
	    vim.o.foldcolumn = "1"
	    vim.o.foldlevel = 99
	    vim.o.foldlevelstart = 99
	    vim.o.foldenable = true
	end,
	keys = {
	    { "zR", function() require("ufo").openAllFolds() end, desc = "Open all folds" },
	    { "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
	    { "zp", function() 
		local winid = require("ufo").peekFoldedLinesUnderCursor()
		if not winid then
		    vim.lsp.buf.hover()
		end
	    end
	    }
	},
	opts = {
	    provider_selector = function(bufnr, filetype, buftype)
		return { "lsp", "indent" }
	    end,
	},
    },
}

