-- Lean keymaps: <leader> + a group letter + a command letter. Group letters
-- avoid the global <leader> prefixes (b c d f g l n q s w L) except `f`, where
-- Loogle sits beside the other Telescope finders.
-- lean.nvim's own suggested mappings are off (`mappings = false` in plugins/lean.lua).
local placement = require("config.lean-infoview")

local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
end
local function cmd(name)
  return "<cmd>" .. name .. "<CR>"
end

-- Interactive hover (clickable types); lsp.lua leaves a buffer-local K alone.
map("K", cmd("LeanHover"), "lean hover")

-- infoview
map("<leader>it", cmd("LeanInfoviewToggle"), "toggle")
map("<leader>ig", cmd("LeanGotoInfoview"), "go to infoview")
map("<leader>il", function() placement.place("right") end, "move right")
map("<leader>ij", function() placement.place("bottom") end, "move bottom")
map("<leader>io", cmd("LeanInfoviewViewOptions"), "view options")
map("<leader>is", cmd("LeanInfoviewAcceptSuggestion"), "accept suggestion")
map("<leader>iw", cmd("LeanInfoviewEnableWidgets"), "enable widgets")
map("<leader>iW", cmd("LeanInfoviewDisableWidgets"), "disable widgets")

-- pins (including diff pins)
map("<leader>pa", cmd("LeanInfoviewAddPin"), "add pin")
map("<leader>pc", cmd("LeanInfoviewClearPins"), "clear pins")
map("<leader>pp", cmd("LeanInfoviewPinTogglePause"), "pause pins")
map("<leader>pd", cmd("LeanInfoviewToggleAutoDiffPin"), "toggle auto-diff")
map("<leader>pt", cmd("LeanInfoviewToggleNoClearAutoDiffPin"), "toggle auto-diff, clear pins")
map("<leader>ps", cmd("LeanInfoviewSetDiffPin"), "set diff pin")
map("<leader>px", cmd("LeanInfoviewClearDiffPin"), "clear diff pin")

-- server
map("<leader>rr", cmd("LeanRestartFile"), "restart file")
map("<leader>rd", cmd("LeanRefreshFileDependencies"), "refresh dependencies")

-- modules
map("<leader>mi", cmd("LeanModuleImports"), "imports")
map("<leader>mb", cmd("LeanModuleImportedBy"), "imported by")

map("<leader>u", cmd("LeanAbbreviationsReverseLookup"), "how to type unicode")
map("<leader>fl", cmd("Telescope loogle"), "loogle")

local ok, wk = pcall(require, "which-key")
if ok then
  wk.add({
    buffer = 0,
    { "<leader>i", group = "infoview" },
    { "<leader>p", group = "pins" },
    { "<leader>r", group = "server" },
    { "<leader>m", group = "modules" },
  })
end
