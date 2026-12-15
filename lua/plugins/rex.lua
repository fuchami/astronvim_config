---@type LazySpec
return {
  {
    "jeffrom/nvim-osc7577",
    lazy = false,
  },
  {
    "rawnly/rex.nvim",
    lazy = false,
    dependencies = {
      {
        "AstroNvim/astrocore",
        opts = function(_, opts)
          local maps = opts.mappings
          local prefix = "<Leader>A"
          maps.n[prefix] = { desc = "rex.nvim" }
          maps.n[prefix .. "c"] = {
            function() require("rex-nvim").comment_line() end,
            desc = "Comment line",
          }
          maps.n[prefix .. "l"] = {
            function() require("rex-nvim").list_comments() end,
            desc = "List comments",
          }
          maps.n[prefix .. "s"] = {
            function() require("rex-nvim").send_all { submit = false } end,
            desc = "Send comments to agent",
          }
          maps.n[prefix .. "S"] = {
            function() require("rex-nvim").send_all { submit = true } end,
            desc = "Submit comments to agent",
          }
          maps.n[prefix .. "i"] = { function() require("rex-nvim").ref_line() end, desc = "Reference line at agent" }

          maps.x[prefix] = { desc = "rex.nvim" }
          maps.x[prefix .. "c"] = { function() require("rex-nvim").comment_selection() end, desc = "Comment selection" }
          maps.x[prefix .. "i"] = {
            function() require("rex-nvim").ref_selection() end,
            desc = "Reference selection at agent",
          }
        end,
      },
    },
    opts = { keymaps = false },
  },
}
