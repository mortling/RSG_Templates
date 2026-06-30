return function(calculations)
	-- Total count of stacks per one generic zone
	calculations.stacksCount = function(mapSize, zonesCount, stackOccupiedArea)
		return mapSize * mapSize / zonesCount / stackOccupiedArea
	end

	-- Total value of stacks per one generic zone
	calculations.stacksValue = function(mapSize, zonesCount, stackOccupiedArea)
		return calculations.partyStrengthBaseValue * calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea)
	end

	-- Total loot that belong to stacks in a single generic zone
	calculations.stacksLoot = function(mapSize, zonesCount, stackOccupiedArea)
		return calculations.lootBaseValue * calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea)
	end

	calculations.stacks = function(mapSize, zonesCount, stackOccupiedArea, groupsCount,
								  partyValueModifier, subraces, itemTypes, lootValueModifier, minItemValue, maxItemValue)
		local c = calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) / groupsCount
		local v = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) *
			partyValueModifier / groupsCount
		local l = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) *
			lootValueModifier / groupsCount
		local stacks = {
			subraceTypes = subraces,
			value = { min = v, max = v },
			count = c,
			loot = {
				value = { min = l, max = l },
				itemValue = { min = minItemValue, max = maxItemValue },
				itemTypes = itemTypes,
				items = {},
			},
		}
		table.insert(stacks.loot.items, { id = "g000ig0006", min = 3, max = 3 }) -- guaranteed extra Recovery Potions
		return stacks
	end

	calculations.t2ZoneBossStacks = function()
		local c = 2
		local v = calculations.partyStrengthBaseValue * calculations.t2ZoneBossStacksValueModifier * c
		local l = calculations.lootBaseValue * calculations.t2ZoneBossStacksLootModifier * c
		return {
			subraceTypes = { Subrace.NeutralDragon, Subrace.Human, Subrace.Dwarf, Subrace.Heretic, Subrace.Elf },
			value = { min = v, max = v },
			count = c,
			loot = {
				value = { min = l, max = l },
				itemValue = { min = 900, max = 1900 },
				itemTypes = { Item.Armor, Item.Weapon, Item.Jewel, Item.Banner, Item.PotionPermanent, Item.PotionBoost },
			},
		}
	end

	calculations.t2RaceStacks = function(race)
		local giv = { min = 1350 * 6, max = 1600 * 6 } -- six is a number of stacks
		local stackLoot = {
			itemTypes = { Item.Armor, Item.TravelItem, Item.PotionPermanent, Item.Weapon },
			value = giv,
			itemValue = { min = 445, max = 655 },
			items = {
				{ id = 'g000ig0006', min = 7, max = 7 },
				{ id = 'g000ig0001', min = 7, max = 7 },
			},
		}
		-- Preserve original behavior (note: original file had `return` followed by a newline and a table literal)
		return
		{
			owner = race,
			subraceTypes = { calculations.ownerRaceToSubrace(race) },
			value = { min = 96 * 4 * 6, max = 96 * 4 * 6 },
			count = 6,
			loot = stackLoot,
		}
	end
end

