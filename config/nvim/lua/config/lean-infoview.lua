-- Placement of lean.nvim's infoview: on the right when the editor is wide,
-- at the bottom otherwise, re-evaluated whenever nvim is resized (e.g. a tmux
-- pane zoom). lean.nvim only decides this once, when the infoview opens.
local M = {}

M.WIDTH = 1 / 3
M.HEIGHT = 1 / 3

-- Same heuristic as lean.nvim's `orientation = "auto"`: terminal cells are
-- ~2.5x taller than wide, so this compares the editor's physical aspect ratio.
local CELL_ASPECT = 2.5

local function current()
  local ok, infoview = pcall(require, "lean.infoview")
  if not ok then
    return nil
  end
  local iv = infoview.get_current_infoview()
  if not iv or not iv.window or not vim.api.nvim_win_is_valid(iv.window.id) then
    return nil
  end
  return iv
end

---@param side "right"|"bottom"
function M.place(side)
  assert(side == "right" or side == "bottom", side)
  local iv = current()
  if not iv then
    return
  end
  local win = iv.window.id
  vim.api.nvim_win_call(win, function()
    vim.cmd.wincmd(side == "right" and "L" or "J")
  end)
  if side == "right" then
    vim.api.nvim_win_set_width(win, math.ceil(M.WIDTH * vim.o.columns))
  else
    vim.api.nvim_win_set_height(win, math.ceil(M.HEIGHT * vim.o.lines))
  end
  -- lean.nvim consults this private field when splitting the infoview for
  -- extra pins; keep it in sync so those splits go the right way.
  assert(iv.__orientation ~= nil, "lean.nvim no longer has Infoview.__orientation")
  iv.__orientation = side == "right" and "vertical" or "horizontal"
end

function M.auto()
  local iv = current()
  if not iv then
    return
  end
  local side = vim.o.columns > CELL_ASPECT * vim.o.lines and "right" or "bottom"
  local wanted = side == "right" and "vertical" or "horizontal"
  if iv.__orientation ~= wanted then
    M.place(side)
  end
end

return M
