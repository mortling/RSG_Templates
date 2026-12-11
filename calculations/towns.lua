return function(calculations)
	calculations.t1RaceTowns = function(mapSize, zonesCount, stackOccupiedArea, race)
		local ivg = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * calculations.t1ZoneLootModifier *
			calculations.townLootModifier
		local xpMin, xpMax

		if race == Race.Human then
			xpMin = 84
			xpMax = 87
		elseif race == Race.Dwarf then
			xpMin = 90
			xpMax = 90
		elseif race == Race.Heretic then
			xpMin = 88
			xpMax = 88
		elseif race == Race.Undead then
			xpMin = 85
			xpMax = 86
		elseif race == Race.Elf then
			xpMin = 84
			xpMax = 87
		end

		local giv = { min = ivg, max = ivg }
		local tvg = { min = xpMin, max = xpMax }
		local tlg = {
			itemTypes = { Item.Armor, Item.TravelItem, Item.PotionPermanent, Item.Weapon },
			value = giv,
			itemValue = { min = 89, max = 131 },
			items = {
				{ id = 'g000ig0006', min = 2, max = 2 },
				{ id = 'g000ig0001', min = 1, max = 1 },
				{ id = calculations.getT1RandomScrolls(), min = 1, max = 1 },
				{ id = calculations.getT1RandomScrolls(), min = 1, max = 1 },
				{ id = calculations.getT1RandomOrbs(), min = 1, max = 1 },
			},
		}

		local tg = {
			subraceTypes = { calculations.ownerRaceToSubrace(race) },
			value = tvg,
			loot = tlg,
		}

		return {
			owner = race,
			tier = 1,
			gapMask = 5,
			garrison = tg,
		}
	end

	calculations.t1Town = function(mapSize, zonesCount, stackOccupiedArea,
								  partyValueModifier, subracesParty, subracesGarrison, itemTypesParty, itemTypesGarrison, level)
		local garrisonInventoryValue = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * calculations.t1ZoneLootModifier *
			calculations.townLootModifier
		local garrisonInventoryValueRange = { min = garrisonInventoryValue, max = garrisonInventoryValue }
		local garrisonValue = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyValueModifier
		local townPartyValue = { min = garrisonValue, max = garrisonValue }
		local garrisonDefendersValue = { min = 370, max = 370 }
		local townPartyLoot = {
			itemTypes = itemTypesParty,
			value = garrisonInventoryValueRange,
			itemValue = { min = 60, max = 100 },
		}
		local garrisonLoot = {
			itemTypes = itemTypesGarrison,
			value = garrisonInventoryValueRange,
			itemValue = { min = 89, max = 131 },
			items = {
				{ id = 'g000ig0006', min = 3, max = 3 },
				{ id = 'g000ig0001', min = 2, max = 2 },
			},
		}

		return {
			tier = level,
			gapMask = 5,
			garrison = {
				subraceTypes = subracesGarrison,
				value = garrisonDefendersValue,
				loot = garrisonLoot,
			},
			stack = {
				subraceTypes = subracesParty,
				value = townPartyValue,
				loot = townPartyLoot,
			},
		}
	end

	calculations.t2Town = function(mapSize, zonesCount, stackOccupiedArea,
								  partyValueModifier, subracesParty, subracesGarrison, itemTypesParty, itemTypesGarrison, level)
		local garrisonInventoryValue = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * calculations.t2ZoneLootModifier *
			calculations.townLootModifier
		local garrisonInventoryValueRange = { min = garrisonInventoryValue, max = garrisonInventoryValue }
		local garrisonValue = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyValueModifier
		local townPartyValue = { min = garrisonValue, max = garrisonValue }
		local garrisonDefendersValue = { min = garrisonValue, max = garrisonValue }
		local townPartyLoot = {
			itemTypes = itemTypesParty,
			value = garrisonInventoryValueRange,
			itemValue = { min = 101, max = 179 },
		}
		local garrisonLoot = {
			itemTypes = itemTypesGarrison,
			value = garrisonInventoryValueRange,
			itemValue = { min = 101, max = 179 },
			items = {
				{ id = 'g000ig0006', min = 3, max = 3 },
				{ id = 'g000ig0001', min = 3, max = 3 },
				{ id = 'g000ig0018', min = 2, max = 2 },
				{ id = 'g001ig0001', min = 1, max = 1 },
			},
		}

		return {
			tier = level,
			gapMask = 5,
			garrison = {
				subraceTypes = subracesGarrison,
				value = garrisonDefendersValue,
				loot = garrisonLoot,
			},
			stack = {
				subraceTypes = subracesParty,
				value = townPartyValue,
				loot = townPartyLoot,
			},
		}
	end

	calculations.t3Town = function(mapSize, zonesCount, stackOccupiedArea,
								  partyValueModifier, subracesParty, subracesGarrison, itemTypesParty, itemTypesGarrison, level)
		local garrisonInventoryValue = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * calculations.t3ZoneLootModifier *
			calculations.townLootModifier
		local garrisonInventoryValueRange = { min = garrisonInventoryValue, max = garrisonInventoryValue }
		local garrisonValue = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) /
			calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) * partyValueModifier
		local townPartyValue = { min = garrisonValue, max = garrisonValue }
		local garrisonDefendersValue = { min = garrisonValue, max = garrisonValue }
		local townPartyLoot = {
			itemTypes = itemTypesParty,
			value = garrisonInventoryValueRange,
			itemValue = { min = 180, max = 399 },
		}
		local garrisonLoot = {
			itemTypes = itemTypesGarrison,
			value = garrisonInventoryValueRange,
			itemValue = { min = 180, max = 399 },
			items = {
				{ id = 'g000ig0006', min = 5, max = 5 },
				{ id = 'g000ig0001', min = 3, max = 3 },
				{ id = 'g000ig0018', min = 3, max = 3 },
				{ id = 'g001ig0001', min = 2, max = 2 },
			},
		}

		return {
			tier = level,
			gapMask = 5,
			garrison = {
				subraceTypes = subracesGarrison,
				value = garrisonDefendersValue,
				loot = garrisonLoot,
			},
			stack = {
				leaderIds = {
					'g000uu5120', -- provided that subraces include Dragons
					'g000uu5123',
					'g000uu5119',
					'g000uu5121',
					'g000uu5122'
				},
				subraceTypes = subracesParty,
				value = townPartyValue,
				loot = townPartyLoot,
			},
		}
	end
end

