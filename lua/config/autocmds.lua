-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Evita el error E325 (swap file existente) al abrir buffers desde snacks.picker
vim.api.nvim_create_autocmd("SwapExists", {
  group = vim.api.nvim_create_augroup("auto_swap_choice", { clear = true }),
  callback = function()
    vim.v.swapchoice = "e"
  end,
})

-- Archivos binarios (pdf, office, imagenes): abrir con la app de Windows en vez de como texto
function _G.open_external(path)
  local win = vim.fn.system({ "wslpath", "-w", path }):gsub("%s+$", "")
  vim.fn.jobstart({ "explorer.exe", win }, { detach = true })
end

vim.api.nvim_create_autocmd("BufReadCmd", {
  group = vim.api.nvim_create_augroup("open_binary_external", { clear = true }),
  pattern = {
    "*.pdf", "*.ppt", "*.pptx", "*.doc", "*.docx", "*.xls", "*.xlsx",
    "*.odt", "*.odp", "*.ods", "*.odf", "*.zip",
    "*.png", "*.jpg", "*.jpeg", "*.gif", "*.bmp", "*.webp", "*.svg",
  },
  callback = function(args)
    _G.open_external(vim.fn.fnamemodify(args.file, ":p"))
    vim.schedule(function()
      local alt = vim.fn.bufnr("#")
      if alt > 0 and alt ~= args.buf and vim.api.nvim_buf_is_valid(alt) then
        vim.api.nvim_set_current_buf(alt)
      end
      if vim.api.nvim_buf_is_valid(args.buf) then
        vim.api.nvim_buf_delete(args.buf, { force = true })
      end
    end)
  end,
})
