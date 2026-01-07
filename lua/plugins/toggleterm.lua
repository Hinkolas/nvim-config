
-- A more robust version with dynamic project root detection (requires a helper)
-- You'll need to define a function like this somewhere in your config, e.g., in a utils file or directly here.
local function get_go_project_root()
    local cwd = vim.fn.getcwd()
    local root = vim.fn.finddir('go.mod', cwd .. ';') -- Find go.mod upwards
    if root == '' then
        -- Fallback if no go.mod found, maybe use current working directory or git root
        root = vim.fn.system('git rev-parse --show-toplevel 2>/dev/null'):match("([^\n]+)") or cwd
    end
    return root
end

return {
  'akinsho/toggleterm.nvim',
  config = function()
    require("toggleterm").setup({
      size = 20, -- Height of the terminal (number of lines)
      open_mapping = [[<c-\>]], -- Keybinding to toggle the terminal
      hide_numbers = true, -- Hide the line numbers
      direction = 'horizontal', -- 'horizontal' (bottom), 'vertical' (side), 'float' (popup)
      terminal_mappings = true, -- whether the mappings should be changed when the current buffer is a terminal.
      -- on_create = function(term) end, -- Function to run when a new terminal is created
      -- on_open = function(term) end, -- Function to run when a terminal is opened
      -- on_close = function(term) end, -- Function to run when a terminal is closed
      shell = vim.o.shell, -- The shell to use (e.g., /bin/bash, /usr/bin/zsh)
      -- float_opts = {
      --   border = 'curved',
      --   winblend = 3,
      --   highlights = {
      --     border = "Normal",
      --     background = "Normal",
      --   },
      -- },
    })

    -- Optional: More specific keybindings for different terminal types
    vim.api.nvim_set_keymap('n', '<leader>ft', '<cmd>ToggleTerm direction=float<CR>', { noremap = true, silent = true, desc = '[F]loat [T]erminal' })

    -- Example: Run a command in a new terminal when you press <leader>gr (Go Run)
    -- vim.api.nvim_set_keymap('n', '<leader>gr', '<cmd>ToggleTerm direction=horizontal cmd="go run ."<CR>', { noremap = true, silent = true, desc = '[G]o [R]un' })

    -- Then use it in your keymap
    vim.api.nvim_set_keymap('n', '<leader>gr', '<cmd>TermExec direction=horizontal cmd="cd ' .. get_go_project_root() .. ' && go run ."<CR>', { noremap = true, silent = true, desc = '[G]o [R]un (dynamic root)' })

  end
}
