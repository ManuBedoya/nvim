-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
----- OBSIDIAN -----
vim.keymap.set("n", "<leader>oc", "<cmd>Obsidian check<CR>", { desc = "Obsidian Check Checkbox" })
vim.keymap.set("n", "<leader>ot", "<cmd>Obsidian template<CR>", { desc = "Insert Obsidian Template" })
vim.keymap.set("n", "<leader>oo", "<cmd>Obsidian open<CR>", { desc = "Open in Obsidian App" })
vim.keymap.set("n", "<leader>ob", "<cmd>Obsidian backlinks<CR>", { desc = "Show Obsidian Backlinks" })
vim.keymap.set("n", "<leader>ol", "<cmd>Obsidian links<CR>", { desc = "Show Obsidian Links" })

vim.keymap.set("n", "<leader>on", function()
  local titulo = vim.fn.input("Titulo: ")
  if titulo == "" then
    return
  end

  local template =
    "/mnt/c/Users/mafbedoy/Documents/notasVinculacionTransversalFront/obsidian/TRABAJO/templates/note.md"

  local lines = vim.fn.readfile(template)

  for i, line in ipairs(lines) do
    lines[i] = line:gsub("{{title}}", titulo)
  end

  local vault = "/mnt/c/Users/mafbedoy/Documents/notasVinculacionTransversalFront/obsidian/TRABAJO/INBOX/"

  vim.cmd("edit " .. vim.fn.fnameescape(vault .. "/" .. titulo .. ".md"))
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
end, { desc = "Create Note" })

vim.keymap.set("n", "<leader>op", function()
  local sprint = vim.fn.input("Sprint: ")
  local titulo = vim.fn.input("Titulo: ")

  local dir = "/mnt/c/Users/mafbedoy/Documents/notasVinculacionTransversalFront/obsidian/TRABAJO/PASOS A PDN/" .. sprint

  vim.fn.mkdir(dir, "p")
  vim.cmd("edit " .. dir .. "/" .. titulo .. ".md")
  vim.cmd("Obsidian template pasoPDN")
end, { desc = "Create PDN Note" })

vim.keymap.set("n", "<leader>or", function()
  local titulo = vim.fn.input("Reunion: ")
  if titulo == "" then
    return
  end

  local base = "/mnt/c/Users/mafbedoy/Documents/notasVinculacionTransversalFront/obsidian/TRABAJO/"
  local dir = base .. "REUNIONES/" .. os.date("%Y-%m")
  vim.fn.mkdir(dir, "p")

  local lines = vim.fn.readfile(base .. "templates/reunion.md")
  for i, line in ipairs(lines) do
    line = line:gsub("{{title}}", titulo)
    line = line:gsub("{{date}}", os.date("%Y-%m-%d"))
    line = line:gsub("{{time}}", os.date("%H:%M"))
    lines[i] = line
  end

  vim.cmd("edit " .. vim.fn.fnameescape(dir .. "/" .. os.date("%Y-%m-%d") .. " " .. titulo .. ".md"))
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
end, { desc = "Create Meeting Note" })
vim.keymap.set("n", "<leader>os", "<cmd>Obsidian search<CR>", { desc = "Search Obsidian" })
vim.keymap.set("n", "<leader>of", function()
  Snacks.picker.files({
    cwd = "/mnt/c/Users/mafbedoy/Documents/notasVinculacionTransversalFront/obsidian/TRABAJO",
  })
end, { desc = "Find Obsidian Notes" })

vim.keymap.set("n", "<leader>oq", "<cmd>Obsidian quick_switch<CR>", { desc = "Quick Switch" })

-- No sobrescribir el registro por defecto al borrar/cambiar
vim.keymap.set({ "n", "x" }, "d", '"_d')
vim.keymap.set("n", "dd", '"_dd')
vim.keymap.set({ "n", "x" }, "c", '"_c')
vim.keymap.set({ "n", "x" }, "x", '"_x')
vim.keymap.set({ "n", "x" }, "X", '"_X')
-- Resize window
vim.keymap.set("n", "<leader>r+", "<cmd>vertical resize +10<CR>", {desc = "Resize window incrementing"})
vim.keymap.set("n", "<leader>r-", "<cmd>vertical resize -10<CR>", {desc = "Resize window decrease"})
-- Abrir adjuntos (imagen, pdf, ppt...) de una nota de Obsidian con la app de Windows
vim.keymap.set("n", "<leader>oo", function()
  local vault = "/mnt/c/Users/mafbedoy/Documents/notasVinculacionTransversalFront/obsidian/TRABAJO"
  local line = vim.api.nvim_get_current_line()
  local name = line:match("!?%[%[([^%]|#]+)") or vim.fn.expand("<cfile>")
  name = vim.trim(name)
  local path = vim.fn.filereadable(name) == 1 and vim.fn.fnamemodify(name, ":p")
    or vim.fn.findfile(name, vault .. "/**")
  if path == "" or path == nil then
    vim.notify("Adjunto no encontrado: " .. name, vim.log.levels.WARN)
    return
  end
  _G.open_external(path)
end, { desc = "Open attachment externally" })
