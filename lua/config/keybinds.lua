vim.keymap.set('n', '<leader>cd', vim.cmd.Ex)

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader><leader>', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', "<leader><leader>g", builtin.live_grep, { desc = "Telescope live grep" })

local conf = require('telescope.config').values -- import telescope's default configurations
local themes = require('telescope.themes') -- import telescope's themes

local function toggle_telescope(harpoon_files)
    local file_paths = {}
    for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
    end
    -- use the 'ivy' theme for the telescope picker
    local opts = themes.get_ivy({
        prompt_title = "Workspace List"
    })

    -- create and open a new telescope picker with the harpooned files
    require("telescope.pickers").new(opts, {
        finder = require("telescope.finders").new_table({
            results = file_paths,
        }),
        previewer = conf.file_previewer(opts), -- file previewer
        sorter = conf.generic_sorter(opts), -- sorts the list
    }):find()
end

local harpoon = require('harpoon') -- import the harpoon module
vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end) -- add a file to the list
vim.keymap.set("n", "<leader>fl", function() toggle_telescope(harpoon:list()) end, { desc = "Open harpoon window" })
vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end) -- toggle the harpoon quick menu UI
vim.keymap.set("n", "<C-n>", function() harpoon:list():next() end) -- jump to the next harpooned file
vim.keymap.set("n", "<C-p>", function() harpoon:list():prev() end) -- jump to the previous harpooned file
vim.keymap.set("n", "<leader>r", function() harpoon:list():remove() end)

-- Select all
vim.keymap.set("n", "<C-a>", "ggVG", { desc = "Select all" })
vim.keymap.set("i", "<C-a>", "<Esc>ggVG", { desc = "Select all" })

vim.keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- originial C-a function: increment number under cursor

-- copy to system clipboard (normal mode)
vim.keymap.set('n', '<C-c>', '"+yy', { desc = 'copy line to system clipboard', noremap = true, silent = true })
-- visual mode
vim.keymap.set('v', '<C-c>', '"+y', { desc = "Copy selection to clipboard" })

-- cut to system clipboard (normal mode)
vim.keymap.set('n', '<C-x>', '"+dd', { desc = 'cut line to system clipboard', noremap = true, silent = true })

-- paste to system clipboard
vim.keymap.set('n', '<C-v>', '"+p', { desc = 'paste line from system clipboard', noremap = true, silent = true })
vim.keymap.set('i', '<C-v>', '<C-r>+', { desc = 'paste line from system clipboard', noremap = true, silent = true })

-- save file
vim.keymap.set('n', '<C-s>', ':w<CR>', { noremap = true, silent = true })
vim.keymap.set('i', '<C-s>', '<Esc>:w<CR>', { noremap = true, silent = true })

vim.keymap.set("n", "<leader>t", ":Neotree toggle<CR>", { silent = true, noremap = true })
vim.keymap.set("n", "<leader>tg", ":Neotree toggle git_status<CR>", { silent = true, noremap = true })

-- Toggle hidden files
local function toggle_hidden()
    local state = require("neo-tree.sources.manager").get_state("filesystem")
    if state then
	local filters = state.filtered_items
	filters.visible = not filters.visible
	filters.hide_dotfiles = not filters.hide_dotfiles
	require("neo-tree.sources.filesystem")._navigate_internal(state, nil, nil)
    end
end

vim.keymap.set("n", "<leader>th", toggle_hidden, { noremap = true, silent = true, desc = "Toggle Hidden Files" })

-- select with shift + arrow
vim.o.selectmode = "key"
vim.o.keymodel = "startsel,stopsel"

vim.api.nvim_create_autocmd("InsertCharPre", {
    pattern = "*",
    callback = function()
	if vim.v.char:match("[%s%p]") then
	    vim.api.nvim_feedkeys(
		vim.api.nvim_replace_termcodes("<C-g>u", true, true, true),
		"n",
		false
	    )
	end
    end
})
vim.o.updatetime = 1000

vim.o.selection = "exclusive"
vim.o.virtualedit = "onemore"

-- Move with strg + arrow
vim.keymap.set({ "n", "v" }, "<C-Right>", "e", { noremap = true, silent = true })
vim.keymap.set({ "n", "v" }, "<C-Left>", "b", { noremap = true, silent = true })
vim.keymap.set("i", "<C-Right>", "<C-o>e<Right>", { noremap = true, silent = true })
vim.keymap.set("i", "<C-Left>", "<C-o>b", { noremap = true, silent = true })

-- Undo in all modes
vim.keymap.set("n", "<C-z>", "u", { desc = "undo", noremap = true, silent = true })
vim.keymap.set("i", "<C-z>", "<Esc>ui", { desc = "undo", noremap = true, silent = true })
vim.keymap.set("v", "<C-z>", "<Esc>u", { desc = "undo", noremap = true, silent = true })

-- Redo in normal and insert mode
vim.keymap.set("n", "<C-y>", "<C-r>", { desc = "redo", noremap = true, silent = true })
vim.keymap.set("i", "<C-y>", "<C-o><C-r>", { desc = "redo", noremap = true, silent = true })

-- Cycling through bufferline tabs with Tab
vim.keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>", { desc = "next buffer", silent = true })
vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", { desc = "buffer previous", silent = true })

-- refactoring
vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename symbol", silent = true })
vim.keymap.set("i", "<F2>", "<Cmd>lua vim.lsp.buf.rename()<CR>", { desc = "Rename symbol", silent = true })
vim.keymap.set("n", "<C-.>", vim.lsp.buf.code_action, { desc = "Code action", silent = true })
vim.keymap.set("i", "<C-.>", "<Cmd> lua vim.lsp.buf.code_action()<CR>", { desc = "Code action", silent = true })
vim.keymap.set("v", "<C-.>", vim.lsp.buf.code_action, { desc = "Code action", silent = true })

-- find references
vim.keymap.set("n", "<F12>", vim.lsp.buf.definition, { desc = "Go to definition", silent = true })
vim.keymap.set("n", "<S-F12>", vim.lsp.buf.references, { desc = "Find references", silent = true })
vim.keymap.set("n", "<F24>", vim.lsp.buf.references, { desc = "Find references", silent = true })

-- close references file
vim.keymap.set("n", "<leader>q", "<cmd>cclose<CR>", { desc = "Close references list" })
vim.keymap.set("n", "<leader>qq", "<cmd>copen<CR>", { desc = "Reopen references window" })

-- close nvim if only neotree is opened
vim.api.nvim_create_autocmd("QuitPre", {
    callback = function()
	local tree_wins = {}
	local floating_wins = {}
	local wins = vim.api.nvim_list_wins()
	for _, w in ipairs(wins) do
	    local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
	    if vim.api.nvim_win_get_config(w).relative ~= "" then
		table.insert(floating_wins, w)
	    elseif bufname:match("neo%-tree") ~= nil then
		table.insert(tree_wins, w)
	    end
	end
	if 1 == #wins - #floating_wins - #tree_wins then
	    for _, w in ipairs(tree_wins) do
		vim.api.nvim_win_close(w, true)
	    end
	end
    end
})

-- Move lines
-- Normal 
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })

-- Insert
vim.keymap.set("i", "<A-Down>", "<Esc>:m .+1<CR>==gi", { desc = "Move line down" })
vim.keymap.set("i", "<A-Up>", "<Esc>:m .-2<CR>==gi", { desc = "Move line up" })

-- Visual
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- Rebind Ctrl+W 
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })

local function close_buffer()
    local cur = vim.api.nvim_get_current_buf()
    local force = false

    if vim.bo[cur].modified then
	local name = vim.api.nvim_buf_get_name(cur)
	local display = name ~= "" and vim.fn.fnamemodify(name, ":t") or "[No Name]"

	local choice = vim.fn.confirm(
	    "Unsaved changes in " .. display .. ". Save file?",
	    "&Save\n&Discard\n&Cancel",
	    3
	)
	
	if choice == 1 then
	    if name == "" then
		local fname = vim.fn.input("Save file as: ", vim.fn.getcwd() .. "/", "file")
		if fname == "" then
		    vim.notify("Saving file canceled", vim.log.levels.INFO)
		    return
		end
		if vim.fn.filereadable(fname) == 1 then
		    local overwrite = vim.fn.confirm(
			fname .. " does already exist. Overwrite?",
			"&Yes\n&No",
			2
		    )
		    if overwrite ~= 1 then
			return
		    end
		end

		local ok, err = pcall(vim.cmd, "write! " .. vim.fn.fnameescape(fname))
		if not ok then
		    vim.notify("Saving file failed: " .. err, vim.log.levels.ERROR)
		    return
		end
		return
	    end

	    local ok, err = pcall(vim.cmd, "write")
	    if not ok then
		vim.notify("Saving file failed: " .. err, vim.log.levels.ERROR)
		return
	    end
	elseif choice == 2 then
	    force = true
	else
	    return
	end
    end

    local alt = vim.fn.bufnr("#")
    if alt ~= -1 and alt ~= cur and vim.fn.buflisted(alt) == 1 then
	vim.cmd("buffer #")
    else
	vim.cmd("bprevious")
    end

    if vim.api.nvim_get_current_buf() == cur then
	vim.cmd("enew")
    end

    vim.cmd((force and "bdelete! " or "bdelete ") .. cur)

end

vim.keymap.set("n", "<leader>w", close_buffer)

-- New empty buffer
vim.keymap.set("n", "<C-A-n>", "<cmd>enew<CR>", { desc = "New empty buffer" })

-- Splits
-- Horizontal
vim.keymap.set("n", "<leader>,", "<cmd>split<cr>", { desc = "Horizontal Split" })
-- Vertical
vim.keymap.set("n", "<leader>.", "<cmd>vsplit<cr>", { desc = "Vertical Split" })

-- Terminal
-- Open terminal with shortcut
vim.keymap.set("n", "<leader><leader>t", function()
    vim.cmd("botright split | terminal")
    vim.cmd("resize 12")
    vim.cmd("startinsert")
end, { desc = "Open terminal" })
-- Exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
-- Close terminal
vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
	vim.keymap.set("n", "<C-d>", ":bd!<CR>", { buffer = true, desc = "Close terminal" })
    end
})

-- Markdown
vim.api.nvim_set_keymap("n", "<leader>m", "<CMD>Markview splitToggle<CR>", { desc = "Toggles `splitview` for current buffer." });

-- Comment code
vim.keymap.set("n", "<C-\\>", "gcc", { remap = true, desc = "Comment" })
vim.keymap.set("v", "<C-\\>", "gc", { remap = true, desc = "Comment" })
