return {
  {
    "vague-theme/vague.nvim",
    name = "vague",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vague",
    },
  },
}
