local constants = require("constants")

local calculations = {}

-- expose constants as public fields (templates rely on these)
for k, v in pairs(constants) do
	calculations[k] = v
end

-- load modules (each module attaches fields to `calculations`)
require("utils")(calculations)
require("random")(calculations)
require("ruins")(calculations)
require("stacks")(calculations)
require("mines")(calculations)
require("merchants")(calculations)
require("bags")(calculations)
require("towns")(calculations)
require("capitals")(calculations)
require("guards")(calculations)
require("mages")(calculations)
require("mercenaries")(calculations)
require("markets")(calculations)

return calculations

