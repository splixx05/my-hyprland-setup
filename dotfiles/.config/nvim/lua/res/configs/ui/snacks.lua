require("snacks").setup({
  indent = {},
  input = { prompt_pos = "title" },
  lazygit = {},
  notifier = {},
  terminal = {},
  toggle = {},
  explorer = {},
  picker = {
    sources = {
      explorer = {
        replace_netrw = true,
        trash = true,
        layout = { preview = true },
        hidden = true,
      },
    },
  },
  dashboard = {
    sections = {
      { section = "header" },
      { pane = 2, section = "terminal", cmd = ">/dev/null", height = 10, padding = 1 },
      -- -- // this section ist only needed, if the header setup is NOT defined
      {
        pane = 1,
        icon = " ",
        title = " ",
        padding = 2,
      },
      { section = "keys", gap = 1, padding = 1 },
      {
        pane = 2,
        icon = " ",
        title = "Recent Files",
        padding = 1,
      },
      {
        pane = 2,
        section = "recent_files",
        padding = 2,
        limit = 5,
      },
      {
        pane = 2,
        icon = " ",
        title = "Current DIR ",
        file = vim.fn.fnamemodify(".", ":~"),
        padding = 1,
      },
      { pane = 2, section = "recent_files", cwd = true, limit = 5, padding = 1 },
    },
    preset = {
      pick = nil,
      keys = {
        { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
        {
          icon = " ",
          key = "r",
          desc = "Recent Files",
          action = ":lua Snacks.dashboard.pick('oldfiles')",
        },
        {
          icon = " ",
          key = "f",
          desc = "Find File",
          action = ":lua Snacks.dashboard.pick('files')",
        },
        { icon = " ", key = "s", desc = "Restore Session", section = "session" },
        {
          icon = " ",
          key = "c",
          desc = "Config",
          action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
        },
        {
          icon = "󰒲 ",
          key = "L",
          desc = "Lazy",
          action = ":Lazy",
          enabled = package.loaded.lazy ~= nil,
        },
        {
          icon = " ",
          key = "M",
          desc = "Mason",
          action = ":Mason",
        },
        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        --  header = [[
        --                                              
        --       ████ ██████           █████      ██
        --      ███████████             █████ 
        --      █████████ ███████████████████ ███  ███████████
        --     █████████  ███    █████████████ ████ ██████████████
        --    █████████ ██████████ █████████ ████ █████ ████ █████
        --  ███████████ ███    ███ █████████ ████ █████ ████ █████
        -- ██████  █████████████████████ ████ ████ █████ ████ ██████ ]],
      },
    },
  },
})
