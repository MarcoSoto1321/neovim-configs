return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  opts = {},
  keys = {
    { "<leader>mr", "<cmd>RenderMarkdown toggle<CR>", desc = "Activar/desactivar render de Markdown" },
    { "<leader>mv", "<cmd>RenderMarkdown preview<CR>", desc = "Preview de Markdown al lado" },
  },
}
