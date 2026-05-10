-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- ~/.config/nvim/lua/config/keymaps.lua

local function term(keys, command, description)
  vim.keymap.set("n", keys, function()
    -- Abre o comando em um terminal flutuante (Snacks)
    Snacks.terminal(command)
  end, { desc = description })
end

-- --- OPS TOOLS MAPPINGS ---
-- Space + o + k -> K9s
term("<leader>ok", "k9s", "K9s Dashboard")

-- Space + o + e -> Ecscope (Detecta o profile atual da AWS)
term("<leader>oe", "ecscope monitor " .. (os.getenv("AWS_PROFILE") or "default"), "ECS Monitor")

-- Space + o + h -> Edita o script de help diretamente
vim.keymap.set("n", "<leader>oh", ":e ~/.zsh/functions/help.zsh<CR>", { desc = "Edit Ops Help" })

-- ~/.config/nvim/lua/config/keymaps.lua

-- Atalho para iniciar substituição global rápido
vim.keymap.set("n", "<leader>rs", ":%s/\\<<C-r><C-w>\\>/", { desc = "Replace word under cursor" })

-- Atalho para limpar o highlight da busca ao apertar ESC
vim.keymap.set("n", "<Esc>", "<cmd>noh<CR><Esc>", { desc = "Escape and clear hlsearch" })
