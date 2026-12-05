-- Neovim⇔Rex のペイン移動連動。C-h/j/k/l は Rex 側(~/.config/rex/init.lua の
-- rex-navigator)と対で動くため、Rex 外では既定のキーは束ねない
---@type LazySpec
return {
  {
    "baggiponte/rex-navigator.nvim",
    main = "rex-navigator",
    lazy = false,
    config = function()
      -- shortcut: Rex 1.0.1はREX_SESSIONをexportしない(旧Betaのみ)。上流PR #16マージで不要になる
      if (vim.env.REX_SESSION or "") == "" and (vim.env.REX_BLOCK or "") ~= "" then
        vim.env.REX_SESSION = vim.env.REX_BLOCK
      end
      require("rex-navigator").setup {}
    end,
  },
}
