return {
    {
        "ibhagwan/fzf-lua",
        cmd = "FzfLua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            { "<C-p>", "<cmd>FzfLua files<cr>", desc = "Find files" },
            { "<C-f>", "<cmd>FzfLua live_grep<cr>", desc = "Search text" },

            { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
            { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Live grep" },
            { "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recent files" },
            { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
            { "<leader>fh", "<cmd>FzfLua help_tags<cr>", desc = "Help" },
            { "<leader>fc", "<cmd>FzfLua commands<cr>", desc = "Commands" },
        },
        opts = {
            winopts = {
                height = 0.85,
                width = 0.85,
                preview = {
                    default = "bat",
                },
            },
        },
    },
}
