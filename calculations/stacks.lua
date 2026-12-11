return function(calculations)
	-- Leader IDs banned from TTMM / Mini TTMM central (t2 / ~900) stacks only.
	-- Do not pass this list to t0/t1 stacks, ruins, towns, or guards.
	calculations.ttmmForbiddenIds = {
		-- weak leaders that should never appear in '900' zones
		-- approx. below 200 xpKilled
		-- Werewolf is allowed
		-- already banned supports aren't in this list
		'g000uu5227', -- Arbalest
		'g000uu5253', -- Bezerker
		'g000uu5236', -- Dwarf
		'g000uu5131', -- Master Thug
		'g000uu5230', -- Rock Giant
		'g000uu5258', -- Demon
		'g000uu5264', -- Demonologist
		'g000uu5294', -- Doomdrake
		'g000uu5287', -- Zombie
		'g000uu5282', -- Necromancer
		'g000uu6006', -- Princess Warrior
		'g000uu5130', -- Thug
		'g000uu6020', -- Recruit
		'g000uu5262', -- Cultist
		'g000uu8107', -- Dark Elf Soulbane
		'g000uu8141', -- Dark Elf Butcher
		'g000uu8142', -- Darkf Elf Archer
		'g000uu8143', -- Dark Elf Crone
		'g000uu6004', -- Fat Imp
		'g000uu6021', -- Slayer
		'g000uu5229', -- Hill Giant
		'g000uu6009', -- Sorceressess
		'g000uu6003', -- Air Elemental
		'g000uu5111', -- Wild Centaur
		'g000uu8103', -- Enchantress
		'g000uu8115', -- Armoured Centaur
		'g000uu8116', -- Centaur Strider
		'g000uu5105', -- Forest Elf
		'g000uu8106', -- Molfar
		'g000uu8119', -- Huntsman
		'g000uu8123', -- Warden

	}

	calculations.ttmmBossForbiddenIds =
	{
		-- Leaders
		'g000uu5227', -- Arbalest
		'g000uu5253', -- Bezerker
		'g000uu5236', -- Dwarf
		'g000uu5131', -- Master Thug
		'g000uu5230', -- Rock Giant
		'g000uu5258', -- Demon
		'g000uu5264', -- Demonologist
		'g000uu5294', -- Doomdrake
		'g000uu5295', -- Death Dragon
		'g000uu5367', -- Onyx Gargoyle
		'g000uu5287', -- Zombie
		'g000uu5282', -- Necromancer
		'g000uu5284', -- Lich
		'g000uu5283', -- Vampire
		'g000uu5289', -- Skeleton Champion leader
		'g000uu6006', -- Princess Warrior
		'g000uu5130', -- Thug
		'g000uu6020', -- Recruit
		'g000uu5262', -- Cultist
		'g000uu8107', -- Dark Elf Soulbane
		'g000uu8141', -- Dark Elf Butcher
		'g000uu8142', -- Darkf Elf Archer
		'g000uu8143', -- Dark Elf Crone
		'g000uu6004', -- Fat Imp
		'g000uu6021', -- Slayer
		'g000uu5229', -- Hill Giant
		'g000uu6009', -- Sorceressess
		'g000uu6003', -- Air Elemental
		'g000uu5292', -- Werewolf
		'g000uu6005', -- Stormcaller
		'g000uu6015', -- Higher Dwarf King
		'g000uu6012', -- Primitive Giant
		'g000uu8105', -- Wolf Spirit
		'g000uu6017', -- Bone Lord
		'g000uu8149', -- Siege Engine
		'g000uu5363', -- Hermit
		'g000uu6001', -- Relict
		
	}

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
								  partyValueModifier, subraces, itemTypes, lootValueModifier, minItemValue, maxItemValue,
								  forbiddenIds)
		local c = calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) / groupsCount
		local v = calculations.stacksValue(mapSize, zonesCount, stackOccupiedArea) *
			partyValueModifier / groupsCount
		local l = calculations.stacksLoot(mapSize, zonesCount, stackOccupiedArea) *
			lootValueModifier / groupsCount
		local stacks = {
			subraceTypes = subraces,
			value = { min = v, max = v },
			count = c,
			forbiddenIds = forbiddenIds or {},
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

	calculations.t2ZoneBossStacks = function(forbiddenIds)
		local c = 2
		local v = calculations.partyStrengthBaseValue * calculations.t2ZoneBossStacksValueModifier * c
		local l = calculations.lootBaseValue * calculations.t2ZoneBossStacksLootModifier * c
		return {
			subraceTypes = { Subrace.NeutralDragon, Subrace.Neutral, Subrace.Human, Subrace.Dwarf, Subrace.Heretic, Subrace.Elf },
			value = { min = v, max = v },
			count = c,
			forbiddenIds = forbiddenIds or {},
			loot = {
				value = { min = l, max = l },
				itemValue = { min = 180, max = 380 },
				itemTypes = { Item.Armor, Item.Weapon, Item.Jewel, Item.Banner, Item.PotionPermanent, Item.PotionBoost },
			},
		}
	end

	calculations.t2RaceStacks = function(race)
		local giv = { min = 270 * 6, max = 320 * 6 } -- six is a number of stacks
		local stackLoot = {
			itemTypes = { Item.Armor, Item.TravelItem, Item.PotionPermanent, Item.Weapon },
			value = giv,
			itemValue = { min = 89, max = 131 },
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

