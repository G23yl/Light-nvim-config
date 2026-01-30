return {
	{
        'shaunsingh/nord.nvim',
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
            -- load the colorscheme here
            vim.g.nord_italic = false
            vim.g.nord_disable_background = true
            vim.g.nord_bold = false
            vim.cmd.colorscheme("nord")
        end,
    }
}
