local opt = vim.opt

opt.number = true
opt.relativenumber = false

opt.mouse = "a"
opt.clipboard = "unnamedplus"

opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true

opt.splitbelow = true
opt.splitright = true

opt.scrolloff = 8
opt.sidescrolloff = 8

opt.wrap = false
opt.showmode = false
opt.laststatus = 3

opt.updatetime = 250
opt.timeoutlen = 400

opt.undofile = true
opt.swapfile = false
opt.backup = false

opt.completeopt = { "menu", "menuone", "noselect" }

opt.fillchars = {
    eob = " ",
    fold = " ",
    foldopen = "▾",
    foldclose = "▸",
    foldsep = " ",
}
