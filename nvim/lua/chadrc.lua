---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "onedark",
  transparency = true,
}

M.nvdash = {
  load_on_startup = false,
}

M.plugins = "custom.plugins"
M.hl_override = require "custom.highlights"

M.ui = {
  statusline = {
    enabled = false,
  },
}

return M
