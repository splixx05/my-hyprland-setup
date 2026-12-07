local keymap = vim.keymap -- for conciseness

-----------------------------------------------
--- General
-----------------------------------------------
-- -- // Navigation
keymap.set("i", "kj", "<ESC>", { desc = "Exit insert mode with ei" })
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })
keymap.set("v", "kj", "<ESC>", { desc = "Exit visual mode with ev" })

-- -- // commands (:)
keymap.set("n", "<leader>sr", ":source")

-- -- // window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

-- -- // tab management
keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

-----------------------------------------------
--- Snacks Modules
-----------------------------------------------
-- -- // Explorer
keymap.set("n", "<leader>ef", function()
  Snacks.explorer.open()
end, { desc = "Open Explorer" })

-- -- // Explorer
keymap.set("n", "<leader>er", function()
  Snacks.explorer.reveal()
end, { desc = "Reveal Explorer" })

-- -- // Terminal
keymap.set("n", "<leader>tt", function()
  Snacks.terminal.toggle()
end, { desc = "Toggle Terminal" })

-- -- // Picker
keymap.set("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Fuzzy find files in cwd" })

keymap.set("n", "<leader>fr", function()
  Snacks.picker.recent()
end, { desc = "Fuzzy find recent files" })

keymap.set("n", "<leader>fg", function()
  Snacks.picker.grep()
end, { desc = "Find string in cwd" })

keymap.set("n", "<leader>ft", function()
  Snacks.picker.todo_comments()
end, { desc = "Find todos" })

keymap.set("n", "<leader>fc", function()
  Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find Config File" })

-- -- // Notification History
keymap.set("n", "<leader>fn", function()
  Snacks.picker.notifications()
end, { desc = "Notification History" })

-----------------------------------------------
--- IDE
-----------------------------------------------
-- -- // LSP
keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { desc = "Goto definition" })
keymap.set("n", "<leader>K", vim.lsp.buf.hover, { desc = "Hover" })
keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })

-- -- // None-LS
keymap.set("n", "<leader>mf", function()
  vim.lsp.buf.format({})
end, { desc = "Set format" })

-- -- // Conform
keymap.set({ "n", "v" }, "<leader>mc", function()
  require("conform").format({
    lsp_fallback = true,
    async = false,
    timeout_ms = 1000,
  })
end, { desc = "Trigger format for current file" })

-- -- // Linting
keymap.set("n", "<leader>ml", function()
  require("lint").try_lint()
end, { desc = "Trigger linting for current file" })

-- -- // Persistence
keymap.set("n", "<leader>qs", function()
  require("persistence").load()
end)

-- select a session to load
keymap.set("n", "<leader>qS", function()
  require("persistence").select()
end)

-- load the last session
keymap.set("n", "<leader>ql", function()
  require("persistence").load({ last = true })
end)

-- stop Persistence => session won't be saved on exit
keymap.set("n", "<leader>qd", function()
  require("persistence").stop()
end)
-----------------------------------------------
--- Diagnostics
-----------------------------------------------
keymap.set(
  "n",
  "<leader>xx",
  "<cmd>Trouble diagnostics toggle<cr>",
  { desc = "Diagnostics (Trouble)" }
)
keymap.set(
  "n",
  "<leader>xX",
  "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
  { desc = "Buffer Diagnostics (Trouble)" }
)
keymap.set(
  "n",
  "<leader>cs",
  "<cmd>Trouble symbols toggle focus=false<cr>",
  { desc = "Symbols (Trouble)" }
)
keymap.set(
  "n",
  "<leader>cl",
  "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
  { desc = "LSP Definitions / references / ... (Trouble)" }
)
keymap.set(
  "n",
  "<leader>xL",
  "<cmd>Trouble loclist toggle<cr>",
  { desc = "Location List (Trouble)" }
)
keymap.set(
  "n",
  "<leader>xQ",
  "<cmd>Trouble qflist toggle<cr>",
  { desc = "Quickfix List (Trouble)" }
)

-----------------------------------------------
--- UI
-----------------------------------------------
-- -- // Cokeline
keymap.set("n", "<A-Tab>", "<Plug>(cokeline-focus-next)")
keymap.set("n", "<A-S-Tab>", "<Plug>(cokeline-focus-prev)")
keymap.set("n", "<A-c>", function()
  vim.cmd("bd")
end)

for i = 1, 9 do
  keymap.set("n", "<C-" .. i .. ">", function()
    local buffers = vim.fn.getbufinfo({ buflisted = 1 })

    if buffers[i] then
      vim.cmd("buffer " .. buffers[i].bufnr)
    end
  end, { desc = "Go to buffer " .. i })
end

-- -- // Which-Key
keymap.set("n", "<leader>?", function()
  require("which-key").show({ global = false })
end, { desc = "Buffer Local Keymaps (which-key)" })

-----------------------------------------------
--- Apps
-----------------------------------------------
-- -- // LazyGit
keymap.set("n", "<leader>lg", function()
  Snacks.lazygit.open()
end, { desc = "Open LazyGit" })

-- -- // Todo Comments
keymap.set("n", "<leader>nt", function()
  require("todo-comments").jump_next()
end, { desc = "Next todo comment" })

keymap.set("n", "<leader>pt", function()
  require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

-- -- // Yazi
keymap.set({ "n", "v" }, "<leader>ya", function()
  require("yazi").yazi()
end, { desc = "Open Yazi at the current file" })

keymap.set("n", "<leader>yc", function()
  require("yazi").yazi(nil, vim.fn.getcwd())
end, { desc = "Open Yazi in Nvim's working directory (CWD)" })

keymap.set("n", "<leader>yt", function()
  require("yazi").toggle()
end, { desc = "Resume the last Yazi session (Toggle)" })

-- -- // Ollama
keymap.set({ "n", "v" }, "<leader>op", function()
  require("ollama").prompt()
end, { desc = "Ollama prompt" })

keymap.set({ "n", "v" }, "<leader>oc", function()
  require("ollama").prompt("Generate_Code")
end, { desc = "Ollama generate code" })

-- -- // Chezmoi
vim.keymap.set("n", "<leader>ce", function()
  require("chezmoi").edit()
end, { desc = "Chezmoi Edit" })

vim.keymap.set("n", "<leader>cy", function()
  require("chezmoi").apply()
end, { desc = "Chezmoi Apply" })
