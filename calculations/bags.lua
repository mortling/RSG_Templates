return function(calculations)
	calculations.bagsCount = function(mapSize, zonesCount, bagOccupiedArea)
		return mapSize * mapSize / zonesCount / bagOccupiedArea
	end

	calculations.bagsValue = function(mapSize, zonesCount, bagOccupiedArea)
		local c = calculations.bagsCount(mapSize, zonesCount, bagOccupiedArea)
		return calculations.lootBaseValue * c
	end

	calculations.t0ZoneBags = function(mapSize, zonesCount, bagOccupiedArea)
		local v = calculations.bagsValue(mapSize, zonesCount, bagOccupiedArea) * calculations.t0ZoneBagsItemsValueModifier
		return {
			loot = {
				itemTypes = { Item.PotionHeal, Item.PotionRevive },
				value = { min = v, max = v },
				items = {
					{ id = 'g000ig7001', min = 1, max = 1 },
				},
			},
			count = calculations.bagsCount(mapSize, zonesCount, bagOccupiedArea),
		}
	end

	calculations.t1ZoneBags = function(mapSize, zonesCount, bagOccupiedArea)
		local v = calculations.bagsValue(mapSize, zonesCount, bagOccupiedArea) * calculations.t1ZoneBagsItemsValueModifier
		local bags = {
			loot = {
				itemTypes = { Item.PotionHeal, Item.PotionRevive },
				value = { min = v, max = v },
				items = {
					{ id = 'g000ig7001', min = 1, max = 1 },
					{ id = 'g000ig7002', min = 1, max = 1 },
					{ id = calculations.getT1RandomScrolls(), min = 1, max = 1 },
					{ id = 'g000ig0022', min = 1, max = 1 },
					{ id = 'g000ig0021', min = 1, max = 1 },
					{ id = 'g000ig0023', min = 1, max = 1 },
					{ id = 'g000ig0024', min = 1, max = 1 },
					{ id = 'g000ig0026', min = 1, max = 1 },
					{ id = 'g000ig0027', min = 1, max = 1 },
				},
			},
			count = calculations.bagsCount(mapSize, zonesCount, bagOccupiedArea),
		}
		table.insert(bags.loot.items, calculations.item(calculations.getT1RandomOrbs(), 1, 1))
		table.insert(bags.loot.items, calculations.item(calculations.getT1RandomTalismans(), 1, 1))
		return bags
	end

	calculations.t2ZoneBags = function(mapSize, zonesCount, bagOccupiedArea)
		local v = calculations.bagsValue(mapSize, zonesCount, bagOccupiedArea) * calculations.t2ZoneBagsItemsValueModifier
		local bags = {
			loot = {
				itemTypes = { Item.PotionHeal, Item.PotionRevive },
				value = { min = v, max = v },
				items = {
					{ id = 'g000ig7001', min = 1, max = 1 },
					{ id = 'g000ig7002', min = 1, max = 1 },
					{ id = 'g000ig7003', min = 1, max = 1 },
					{ id = calculations.getT2ZoneRandomScrolls(), min = 1, max = 1 },
					{ id = 'g000ig0022', min = 1, max = 1 },
					{ id = 'g000ig0021', min = 1, max = 1 },
					{ id = 'g000ig0023', min = 1, max = 1 },
					{ id = 'g000ig0024', min = 1, max = 1 },
					{ id = 'g000ig0026', min = 1, max = 1 },
					{ id = 'g000ig0027', min = 1, max = 1 },
					{ id = 'g000ig0025', min = 1, max = 1 },
				},
			},
			count = calculations.bagsCount(mapSize, zonesCount, bagOccupiedArea),
		}
		table.insert(bags.loot.items, calculations.item(calculations.getT1RandomOrbs(), 1, 1))
		table.insert(bags.loot.items, calculations.item(calculations.getT1RandomTalismans(), 1, 1))
		return bags
	end

	calculations.t3ZoneBags = function(mapSize, zonesCount, bagOccupiedArea)
		local v = calculations.bagsValue(mapSize, zonesCount, bagOccupiedArea) * calculations.t3ZoneBagsItemsValueModifier
		return {
			loot = {
				itemTypes = { Item.PotionHeal },
				value = { min = v, max = v },
				items = {},
			},
			count = calculations.bagsCount(mapSize, zonesCount, bagOccupiedArea),
		}
	end
end

