---@type Base46HLGroupsList
local M = {}

M.override = {
  Normal = { bg = "none" },
  NormalNC = { bg = "none" },
  NormalFloat = { bg = "none" },
  FloatBorder = { bg = "none" },
  CursorLine = { bg = "none" },
  CursorColumn = { bg = "none" },
  SignColumn = { bg = "none" },
  LineNr = { bg = "none" },

  NvimTreeOpenedHL = { bg = "#3E4451" },
  NvimTreeGitDirty = { fg = "#E5C07B" }, -- Modified (Yellow)
  NvimTreeGitNew = { fg = "#98C379" }, -- Green (Added)
  NvimTreeGitDeleted = { fg = "#E06C75" }, -- Red (Deleted)
  NvimTreeGitRenamed = { fg = "#61AFEF" }, -- Blue (Renamed)
  NvimTreeGitIgnored = { fg = "#5C6370" }, -- Gray (Ignored)

  CodeDiffStatusAdded = { fg = "#2E8B57" },
  CodeDiffStatusModified = { fg = "#C49A32" },
  CodeDiffStatusDeleted = { fg = "#C44747" },
  DiffAdd = { bg = "#1E3A2A" },
  DiffChange = { bg = "#3A3422" },
  DiffDelete = { bg = "#3B2428" },
}

return M
