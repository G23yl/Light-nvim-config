return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    keys = {
        {
            "<leader>ff",
            require('telescope.builtin').find_files,
            desc = "Telescope Find files"
        },
        {
            "<leader>fb",
            require('telescope.builtin').buffers,
            desc = "Telescope Find buffers"
        },
        {
            "<leader>sg",
            require('telescope.builtin').live_grep,
            desc = "Telescope live grep"
        },
    }
}
