-- AI assistant (Cursor-like): https://github.com/yetone/avante.nvim
-- Default provider is "deepseek" (needs $DEEPSEEK_API_KEY, model deepseek-chat).
-- Other providers (openai, claude, gemini, ollama, ...): see :h avante-providers
require("avante").setup({
    provider = "deepseek",
    providers = {
      deepseek = {
        endpoint = "https://api.deepseek.com",
        model = "deepseek-chat",
      },
    }
})
