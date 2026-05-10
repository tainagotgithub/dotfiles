return {
  {
    "robitx/gp.nvim",
    config = function()
      local conf = {
        -- 1. Configura o provedor Google
        providers = {
          googleai = {
            disable = false,
            -- MUDANÇA AQUI: Trocamos 'flash' por 'pro' na URL
            endpoint = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-pro-latest:generateContent",
            secret = os.getenv("GEMINI_API_KEY"),
          },
        },

        default_command_agent = "Gemini",
        default_chat_agent = "Gemini",

        -- 2. Configura o Agente
        agents = {
          {
            name = "Gemini",
            provider = "googleai",
            chat = true,
            command = true,
            -- MUDANÇA AQUI: Atualizamos o nome do modelo para consistência
            model = { model = "gemini-1.5-pro-latest" },
            system_prompt = "Você é um assistente de codificação AI sênior, especialista em Neovim, Terraform e Arquitetura Cloud. Responda de forma técnica e direta.",
          },
        },
      }

      require("gp").setup(conf)

      -- Mantendo os mesmos atalhos de antes
      local function keymapOptions(desc)
        return { noremap = true, silent = true, nowait = true, desc = "GPT: " .. desc }
      end

      vim.keymap.set({ "n" }, "<leader>an", "<cmd>GpChatNew<cr>", keymapOptions("New Chat"))
      vim.keymap.set({ "n" }, "<leader>at", "<cmd>GpChatToggle<cr>", keymapOptions("Toggle Chat"))
      vim.keymap.set({ "n" }, "<leader>af", "<cmd>GpChatFinder<cr>", keymapOptions("Chat Finder"))
      vim.keymap.set("v", "<leader>ar", ":<C-u>'<,'>GpRewrite<cr>", keymapOptions("Visual Rewrite"))
      vim.keymap.set("v", "<leader>aa", ":<C-u>'<,'>GpAppend<cr>", keymapOptions("Visual Append"))
    end,
  },
}
