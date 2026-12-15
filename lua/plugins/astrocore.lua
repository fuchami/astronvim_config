-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

-- Rex などの端末は OSC 52 の読み取りに応答せず、p が最大 10 秒待つ。
-- その環境では copy だけ OSC 52 にして、paste は内部レジスタで代用する。
-- pbcopy がある macOS では Neovim 標準 provider（pbcopy/pbpaste）が使われる。
local osc52_copy_only
if vim.fn.executable "pbcopy" == 0 then
  local osc52 = require "vim.ui.clipboard.osc52"

  local function paste_register() return { vim.fn.getreg('"', 1, true), vim.fn.getregtype '"' } end

  osc52_copy_only = {
    name = "osc52-copy-only",
    copy = {
      ["+"] = osc52.copy "+",
      ["*"] = osc52.copy "*",
    },
    paste = {
      ["+"] = paste_register,
      ["*"] = paste_register,
    },
  }
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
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
        clipboard = "unnamedplus", -- y を + レジスタへ（copy は OSC 52 で Rex クライアントに届く）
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
        clipboard = osc52_copy_only,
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
        ["<C-A-h>"] = { function() require("smart-splits").resize_left() end, desc = "Resize split left" },
        ["<C-A-j>"] = { function() require("smart-splits").resize_down() end, desc = "Resize split down" },
        ["<C-A-k>"] = { function() require("smart-splits").resize_up() end, desc = "Resize split up" },
        ["<C-A-l>"] = { function() require("smart-splits").resize_right() end, desc = "Resize split right" },
      },
    },
  },
}
