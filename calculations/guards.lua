return function(calculations)
	calculations.guard = function(mapSize, zonesCount, stackOccupiedArea, partyValueModifier, partyLootValueModifier, subraces,
								 itemTypes, itemValueMin, itemValueMax)
		local partyValue = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyValueModifier
		local partyLoot = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyLootValueModifier * 2
		local leaderIds
		for _, subrace in ipairs(subraces) do
			if subrace == Subrace.NeutralDragon then
				leaderIds = {
					'g000uu5120',
					'g000uu5123',
					'g000uu5119',
					'g000uu5121',
					'g000uu5122'
				}
				break
			end
		end
		return {
			subraceTypes = subraces,
			leaderIds = leaderIds,
			value = { min = partyValue, max = partyValue },
			loot = {
				itemTypes = itemTypes,
				value = { min = partyLoot, max = partyLoot },
				itemValue = { min = itemValueMin, max = itemValueMax },
			},
		}
	end
end

