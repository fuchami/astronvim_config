-- Neovim⇔Rex のペイン移動連動。C-h/j/k/l は Rex 側(~/.config/rex/init.lua の
-- rex-navigator)と対で動くため、Rex 外では既定のキーは束ねない
---@type LazySpec
return {
  {
    "baggiponte/rex-navigator.nvim",
    main = "rex-navigator",
    lazy = false,
    opts = {},
  },
}
