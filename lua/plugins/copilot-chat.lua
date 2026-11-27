return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim", branch = "master" },
    },
    opts = {
      model = "auto",
      language = "Spanish",
      window = {
        layout = "vertical",
        width = 0.4,
      },
      auto_insert_mode = true,
      trusted_tools = nil,
    },
    keys = {
      { "<leader>aa", "<cmd>CopilotChatToggle<cr>", desc = "Copilot Chat" },
      {
        "<leader>ae",
        "<cmd>CopilotChatExplain<cr>",
        mode = { "n", "v" },
        desc = "Copilot Explain",
      },
      {
        "<leader>af",
        "<cmd>CopilotChatFix<cr>",
        mode = { "n", "v" },
        desc = "Copilot Fix",
      },
    },
  },
}
