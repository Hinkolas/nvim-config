return {
    {
        "williamboman/mason.nvim",
        lazy = false,
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        lazy = false,
        opts = {
            ensure_installed = { "ts_ls", "html", "cssls", "lua_ls", "gopls", "dockerls", "intelephense", "pyright", "jsonls", "marksman", "nginx_language_server", "sqls", "grammarly", "yamlls", "asm_lsp", "clangd", "cmake" },
            automatic_install = true,
        },
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            -- Enable all LSP servers using the new vim.lsp.enable() API
            vim.lsp.enable('ts_ls')
            vim.lsp.enable('html')
            vim.lsp.enable('cssls')
            vim.lsp.enable('lua_ls')
            vim.lsp.enable('gopls')
            vim.lsp.enable('dockerls')
            vim.lsp.enable('intelephense')
            vim.lsp.enable('pyright')
            vim.lsp.enable('jsonls')
            vim.lsp.enable('marksman')
            vim.lsp.enable('nginx_language_server')
            vim.lsp.enable('sqls')
            vim.lsp.enable('grammarly')
            vim.lsp.enable('yamlls')
            vim.lsp.enable('asm_lsp')
            vim.lsp.enable('clangd')
            vim.lsp.enable('cmake')

            -- LSP keymaps
            vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
            vim.keymap.set("n", "<leader>cd", vim.lsp.buf.definition, {})
            vim.keymap.set("n", "<leader>cr", vim.lsp.buf.references, {})
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
            vim.keymap.set("n", "<leader>fmt", vim.lsp.buf.format, {})
        end,
    },
}
