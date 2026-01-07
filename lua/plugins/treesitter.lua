return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local config = require("nvim-treesitter.configs")
      config.setup({
        auto_install = true,
        -- ensure_installed = {"lua", "go", "gomod", "gosum", "html", "css", "javascript", "jsdoc", "json", "c", "cpp", "cmake", "gitignore", "php", "python", "sql", "svelte", "typescript", "xml"},
        highlight = { enable = true },
        indent = { enable = true },
      })
    end
  }
}
