return {
    {
        "stevearc/oil.nvim",
        cmd = "Oil",
        keys = {
            { "<C-e>", "<cmd>Oil<cr>", desc = "File explorer" },
            { "<leader>e", "<cmd>Oil<cr>", desc = "File explorer" },
        },
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {
            default_file_explorer = true,
            columns = { "icon" },
            view_options = {
                show_hidden = true,
            },
        },
    },

    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPost", "BufNewFile" },
        opts = {},
    },
}
