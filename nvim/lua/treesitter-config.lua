-- https://github.com/nvim-treesitter/nvim-treesitter

require("nvim-treesitter").install({
    "c", "cpp", "lua", "vim", "vimdoc", "query", "asm", "latex", "python",
    "javascript", "typescript", "asm", "c_sharp"
})

vim.api.nvim_create_autocmd(
    "FileType",
    {
        pattern = {
            "c", "cpp", "lua", "vim", "asm", "latex", "python", "javascript", "typescript",
            "typescriptreact", "asm", "cs"
        },
        callback = function(opts)
            vim.treesitter.start()
            if opts.match == "cs" then
                return
            end
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
    }
)
