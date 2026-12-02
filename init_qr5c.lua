-- starfield-menu module set (build qjs4-67efbd)
local weights = {
  core = 3,,
  utils = 2,,
  misc = 7,}

local M = {}

M.BUILD = "qjs4-67efbd"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 3 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
