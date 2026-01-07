return {
    "nvimtools/none-ls.nvim",
    config = function()
        local null_ls = require("null-ls")

        null_ls.setup({
            sources = {null_ls.builtins.formatting.stylua, null_ls.builtins.formatting.prettierd.with({
                extra_args = {"--tab-width", "4"}
            })}
        })

        vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, {})
    end
}
