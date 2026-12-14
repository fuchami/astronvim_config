---@type LazySpec
return {
  {
    "smart-splits-nvim/smart-splits.nvim",
    dependencies = {
      { "rawnly/smart-splits-backend-rex", opts = {} },
    },
    opts = {
      mux = { backend = "smart-splits-backend-rex" },
    },
  },
}
