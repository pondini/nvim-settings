return {
    {
	'windwp/nvim-autopairs',
	config = function()
	    local npairs = require("nvim-autopairs")
	    local Rule = require("nvim-autopairs.rule")

	    npairs.setup({})

	    npairs.add_rules({
		Rule("<", ">"),
		Rule("", ">")
		    :with_pair(function() return false end)
		    :with_move(function(opts)
			return opts.char == ">"
		    end)
		    :with_del(function() return false end)
		    :with_cr(function() return false end)
		    :use_key(">")
	    })
	end,
    }
}
