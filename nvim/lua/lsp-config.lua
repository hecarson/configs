-- Enable signature hint for jdtls
vim.lsp.config("jdtls", {
    settings = { java = { signatureHelp = { enabled = true } } },
})

-- https://cmp.saghen.dev/installation
require("blink.cmp").setup({
    keymap = { preset = "default" },
    sources = {
        default = {"lsp", "path", "snippets", "buffer"},
    },
    signature = { enabled = true, window = { show_documentation = true } },
})

vim.lsp.enable({
    "pyright", "clangd", "jdtls", "html", "cssls", "ts_ls", "texlab", "roslyn_ls"
})
