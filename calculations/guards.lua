return function(calculations)
	calculations.guard = function(mapSize, zonesCount, stackOccupiedArea, partyValueModifier, partyLootValueModifier, subraces,
								 itemTypes, itemValueMin, itemValueMax)
		local partyValue = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyValueModifier
		local partyLoot = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyLootValueModifier * 2
		return {
			subraceTypes = subraces,
			value = { min = partyValue, max = partyValue },
			loot = {
				itemTypes = itemTypes,
				value = { min = partyLoot, max = partyLoot },
				itemValue = { min = itemValueMin, max = itemValueMax },
			},
		}
	end
end

