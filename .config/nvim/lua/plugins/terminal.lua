return {
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        keys = {
            {
                "<C-\\>",
                "<cmd>ToggleTerm<cr>",
                desc = "Toggle terminal",
                mode = { "n", "t" },
            },
        },
        opts = {
            size = 12,
            open_mapping = [[<c-\>]],
            hide_numbers = true,
            shade_terminals = false,
            start_in_insert = true,
            insert_mappings = true,
            persist_size = true,
            direction = "horizontal",
            close_on_exit = true,
            shell = vim.o.shell,
        },
    },
}

