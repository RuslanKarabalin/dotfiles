vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.colorcolumn = "80,120"
vim.opt.background = "dark"
vim.opt.winborder = "rounded"

vim.opt.wrap = false
vim.opt.scrolloff = 7
vim.opt.sidescrolloff = 5
vim.opt.smoothscroll = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "screen"
vim.opt.mouse = ""

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.inccommand = "split"

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

vim.opt.virtualedit = "block"
vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.opt.clipboard = "unnamedplus"
vim.opt.confirm = true

vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.updatetime = 250
vim.opt.shortmess:append("c")

if vim.fn.executable("rg") == 1 then
    vim.opt.grepprg = "rg --vimgrep --smart-case"
    vim.opt.grepformat = "%f:%l:%c:%m"
end

vim.g.netrw_banner = 0
vim.g.netrw_keepdir = 0
vim.g.netrw_liststyle = 3

vim.g.gruvbox_material_background = "medium"
vim.g.gruvbox_material_better_performance = 1

vim.pack.add({
    { src = "https://github.com/sainnhe/gruvbox-material" },
})

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("CustomHighlights", { clear = true }),
    callback = function()
        vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#45403d" })
    end,
})

vim.cmd.colorscheme("gruvbox-material")

vim.diagnostic.config({
    virtual_text = { current_line = true },
    severity_sort = true,
})

vim.lsp.config("rust_analyzer", {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml", "rust-project.json", ".git" },
    settings = {
        ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            checkOnSave = true,
            check = { command = "clippy" },
        },
    },
})

vim.lsp.enable({ "rust_analyzer" })

vim.api.nvim_create_autocmd("LspAttach", {
    desc = "Enable native LSP completion",
    group = vim.api.nvim_create_augroup("NativeLsp", { clear = true }),
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
    callback = function(ev)
        pcall(vim.treesitter.start, ev.buf)
    end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight yanked text",
    group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
    callback = function()
        vim.hl.on_yank({ higroup = "Visual", timeout = 200 })
    end,
})
