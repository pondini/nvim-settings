vim.opt.termguicolors = true

return {
    {
	"akinsho/bufferline.nvim",
	version="*",
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
	    require("bufferline").setup {
		options = {
		    numbers = "none",
		    close_command = "bdelete! %d",
		    right_mouse_command = "bdelete! %d",
		    middle_mouse_command = "bdelete! %d",
		    indicator = {
			    icon = "🎈 ",
			style = "icon"
		    },
		    offsets = {
			{ filetype = "neo-tree", text = "File Explorer", highlight = "Directory", text_align = "left" }
		    },
		    diagnosics = "nvim_lsp",
		    diagnostics_indicator = function(count, level, diagnostics_dict, context)
                        local error_count = diagnostics_dict.error or 0
                        return error_count > 0 and " ⊗ " .. error_count or ""
                    end,
		    buffer_close_icon = "", -- Custom close icon
                    close_icon = "-", -- Icon for closing all the tabs
                    modified_icon = "●", -- Icon for modified buffers
                    left_trunc_marker = "", -- Marker for left overflow
                    right_trunc_marker = "", -- Marker for right overflow
		    max_name_length = 18,
		    max_prefix_length = 15,
		    tab_size = 20,
		    seperator_style = "thick",
		    enforce_regular_tabs = true,
		    color_icons = true,
		    show_buffer_close_icons = true,
		    show_close_icon = true,
		    show_tab_indicators = true,
		    persist_buffer_sort = true,
		}
	    }
	end
    }
}
