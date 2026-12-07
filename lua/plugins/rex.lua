---@type LazySpec
return {
  {
    "baggiponte/rex-navigator.nvim",
    main = "rex-navigator",
    lazy = false,
    config = function()
      -- shortcut: Rex 1.0.1はREX_SESSIONをexportしないための回避策
      -- ref: https://github.com/baggiponte/rex-navigator.nvim/pull/16
      if (vim.env.REX_SESSION or "") == "" and (vim.env.REX_BLOCK or "") ~= "" then
        vim.env.REX_SESSION = vim.env.REX_BLOCK
      end
      require("rex-navigator").setup {}
    end,
  },
  {
    "jeffrom/nvim-osc7577",
    lazy = false,
  },
  {
    "paul-enz/reviewr.nvim",
    cmd = { "ReviewrOpen", "ReviewrScope", "ReviewrComment", "ReviewrTurn", "ReviewrExport", "ReviewrClear" },
    opts = {},
  },
}
