return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,
    config = function()
	local parsers = {
	    "go",
	    "html",
	    "javascript",
	    "lua",
	    "markdown",
	    "markdown_inline",
	    "query",
	    "ruby",
	    "tsx",
	    "typescript",
	    "vim",
	    "vimdoc",
	}

	require("nvim-treesitter").setup()

	vim.defer_fn(function()
	    require("nvim-treesitter").install(parsers):wait(300000)
	end, 0)

	vim.api.nvim_create_autocmd("FileType", {
	    pattern = parsers,
	    callback = function()
		vim.treesitter.start()
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	    end,
	})
    end,
}

--return {
--    "nvim-treesitter/nvim-treesitter",
--    branch = "master",
--    build = ":TSUpdate",
--    config = function()
--	local configs = require("nvim-treesitter.configs")
--	configs.setup({
--	    highlight = { enable = true },
--	    indent = { enable = true },
--	    autoage = { enable = true },
--	    ensure_installed = {
--		"lua", "ruby", "tsx", "typescript", "vim", "html", "javascript", "query", "vimdoc", "go"
--	    },
--	    auto_install = false,
--	})
--    end
--}
