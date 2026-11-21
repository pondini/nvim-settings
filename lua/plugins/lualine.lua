return {
    "nvim-lualine/lualine.nvim",
    requires = { "nvim-tree/nvim-web-devicons" },
    config = function()
	require("lualine").setup {
	    options = {
		icons_enabled = true,
		theme = "gruvbox_light",
	    },
	    sections = {
		lualine_a = {
		    "mode"
		},
		lualine_b = {
		    "branch"
		},
		lualine_c = {
		    {
			"filename",
			file_status = true,
			newfile_status = true,
			path = 3,
			shorting_target = 40,
			symbols = {
			    modified = "[+]",
			    readonly = "[-]",
			    unnamed = "[No Name]",
			    newfile = "[New]"
			}
		    }
		},
		lualine_x = {
		    "encoding", "fileformat", "filetype",
		    {
			"diagnostics",
			symbols = {
			    error = icons.diagnostics.Error,
			    warn = icons.diagnostics.Warn,
			    info = icons.diagnostics.Info,
			    hint = icons.diagnostics.Hint,
			},
			colored = true,
			always_visible = false,
		    }
		},
		lualine_y = {
		    "progress",
		    function()
			return icons.progress.Clock .. os.date("%H:%M")
		    end
		},
		lualine_z = {
		    "location"
		}
	    },
	    inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = { "filename" },
		lualine_x = { "location" },
		lualine_y = {},
		lualine_z = {},
	    },
	    tabline = {},
	    extensions = {}
	}
    end
}
