if calculations then
	return
end

package.path = '.\\Templates\\calculations\\?.lua;' .. package.path
calculations = require("init")

return calculations
