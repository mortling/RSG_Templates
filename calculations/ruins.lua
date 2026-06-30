local RUINS_ITEMTYPE_INDEXES_BY_MAPSIZE = {
	[48] = { 1, 2 },
	[72] = { 1, 2, 3 },
	[96] = { 1, 2, 3, 4 },
	-- Preserve the original 120-size selection (uses 4..6 instead of 3..6)
	[120] = { 1, 2, 4, 5, 6 },
	[144] = { 1, 2, 3, 4, 5, 6 },
}

return function(calculations)
	calculations.ruins = function(rewardGold, rewardLootValue, itemTypes, groupValue, subraces)
		local gold = rewardGold
		local lootValue = rewardLootValue
		local guardValue = groupValue
		return {
			gold = { min = gold, max = gold },
			loot = {
				itemTypes = itemTypes,
				value = { min = lootValue, max = lootValue },
				itemValue = { min = lootValue * 0.8, max = lootValue * 1.2 },
			},
			guard = {
				subraceTypes = subraces,
				value = { min = guardValue, max = guardValue },
			},
		}
	end

	calculations.getRuins = function(mapSize, rewardGold, rewardLootValue, itemTypes, groupValue, subraces)
		local indexes = RUINS_ITEMTYPE_INDEXES_BY_MAPSIZE[mapSize] or RUINS_ITEMTYPE_INDEXES_BY_MAPSIZE[48]
		local ruins = {}
		for i = 1, #indexes do
			local idx = indexes[i]
			ruins[i] = calculations.ruins(rewardGold, rewardLootValue, itemTypes[idx], groupValue, subraces)
		end
		return ruins
	end
end
