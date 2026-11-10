-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

-- herdrはOSC 52の貼り付け(読み取り)に応答しないため、標準のOSC 52 pasteでは`p`が約10秒固まる
-- copy専用providerにして読み取りは内部レジスタで代用する
-- (`opt.clipboard`はAstroCoreが遅延適用するためprovider初期化と競合しない)
local herdr_opts = {}
if vim.env.HERDR_ENV == "1" then
  local osc52 = require "vim.ui.clipboard.osc52"

  local function paste_register() return { vim.fn.getreg('"', 1, true), vim.fn.getregtype '"' } end

  herdr_opts = {
    options = {
      opt = { clipboard = "unnamedplus" },
      g = {
        clipboard = {
          name = "osc52-copy-only",
          copy = {
            ["+"] = osc52.copy "+",
            ["*"] = osc52.copy "*",
          },
          paste = {
            ["+"] = paste_register,
            ["*"] = paste_register,
          },
        },
      },
    },
  }
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = vim.tbl_deep_extend("force", {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        -- foo = "fooscript",
        hql = "sql",
      },
      filename = {
        -- [".foorc"] = "fooscript",
        [".Brewfile"] = "ruby",
      },
      pattern = {
        -- [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = false, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = true, -- sets vim.opt.wrap
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },

    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- second key is the lefthand side of the map

        -- navigate buffer tabs
        ["L"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["H"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },

        -- window mapping
        ["-"] = { ":split<CR>", desc = "Horizontal Split" },
        ["<C-w>x"] = { "<C-w>c", desc = "Close Window" },

        -- resize
        ["<C-A-l>"] = { ":vertical resize +2<CR>" },
        ["<C-A-h>"] = { ":vertical resize -2<CR>" },
        ["<C-A-j>"] = { ":resize -2<CR>" },
        ["<C-A-k>"] = { ":resize +2<CR>" },

        -- herdr: send the current file path to the first coding agent in this tab
        ["<Leader>h"] = { desc = "󰳆 herdr" },
      },
      -- visual mode mappings
      x = {
        -- herdr: send file path + selected line range, e.g. @path#L10-22
        ["<Leader>h"] = { desc = "󰳆 herdr" },
      },
    },
  }, herdr_opts),
}
