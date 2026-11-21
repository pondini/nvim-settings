-- function to open a telescope picker with the list of harpooned files
return {
    "ThePrimeagen/harpoon", -- plugin directory
    branch = "harpoon2", -- harpoon2 here is the 'newer' branch
    dependencies = {
        "nvim-lua/plenary.nvim"
    },
    opts = {
	settings = {
	    save_on_toggle = true,
	    sync_on_ui_close = true,
	}
    }
}
