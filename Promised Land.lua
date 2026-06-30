package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path

require "calculations"
require "Bans.Wands_Ban_List"

local stackOccupiedArea = 36
local zonesCount = 7
-- Modifiers and counters
local t0StacksGroupsCount = 1
local t1StacksGroupsCount = 1
local t0stacksGreenskinsValueModifier = 0.95
local t0stacksAnimalValueModifier = 0.9
local t0stacksHumanValueModifier = 0.9
local t1StacksGeneralValueModifier = 3
local t2StacksGeneralValueModifier = 14
local t1TownPartyValueModifier = 4
local t2TownPartyValueModifier = 14
local t0StacksLootValueModifier = calculations.t0ZoneLootModifier
local t1StacksLootValueModifier = calculations.t1ZoneLootModifier
local t2StacksLootValueModifier = calculations.t2ZoneLootModifier
local t0StacksPartyValueModifier = 1
local t1StacksPartyValueModifier = 3
local t2StacksPartyValueModifier = 9

local t0StacksMinItemValue = 50
local t0StacksMaxItemValue = 250
local t1StacksMinItemValue = 100
local t1StacksMaxItemValue = 250

-- Subrace collections used in this template
local human = calculations.neutralHuman
local greenskin = calculations.greenskin
local animal = calculations.animal
local greenskinAndAnimal = calculations.greenskinAndAnimal
local marsh = calculations.marsh
local lessWeaponSourceRaces = calculations.lessWeaponSource
local coreRaces = { Subrace.NeutralHuman, Subrace.NeutralElf }

-- Item types collections used in this template
local restAndValuable = calculations.restAndValuable
local restAndBoost = calculations.restAndBoost
local t1TownItemTypesParty = { Item.Banner }
local t1TownItemTypesGarrison = { Item.PotionPermanent, Item.Talisman }
local t2TownItemTypesParty = { Item.Talisman, Item.PotionPermanent, Item.Armor }
local t2TownItemTypesGarrison = { Item.Weapon, Item.Jewel }


-- Ruins-specific variables
local t0RewardGold = 100
local t1RewardGold = 300
local t0RewardLootValue = 300
local t1RewardLootValue = 420
local t0RuinsGroupValue = 100
local t1RuinsGroupValue = 300

-- Ruins sets by tier
local t0Ruins = {
    calculations.ruins(t0RewardGold, t0RewardLootValue, weapon, t0RuinsGroupValue, greenskin),
    calculations.ruins(t0RewardGold, t0RewardLootValue, jewel, t0RuinsGroupValue, greenskin),
    calculations.ruins(t0RewardGold, t0RewardLootValue, boots, t0RuinsGroupValue, greenskin),
}
local t1Ruins = {
    calculations.ruins(t1RewardGold, t1RewardLootValue, weapon, t1RuinsGroupValue, lessWeaponSourceRaces),
    calculations.ruins(t1RewardGold, t1RewardLootValue, jewel, t1RuinsGroupValue, lessWeaponSourceRaces),
    calculations.ruins(t1RewardGold, t1RewardLootValue, orb, t1RuinsGroupValue, lessWeaponSourceRaces),
}

template =
{
	name = "Promised Land",
	description =
	'Symmetric template with 7 zones for three opponents. All disabling items are banned.\nAll zones must touch the center (which is yellow) in order for the map to be proper. Please avoid exploiting of a guard gap defect if such occurs',
	minSize = 72,
	maxSize = 72,
	maxPlayers = 3,
	roads = 40,
	startingGold = 700,
	startingNativeMana = 1100,
	forest = 20,
	forbiddenUnits = {
		-- Playable races’ leaders
		'g000uu0072', -- Archdevil
		'g000uu0021', -- Archmage
		'g000uu0070', -- Duke
		'g000uu8010', -- Dryad
		'g000uu0045', -- Engineer
		'g000uu0098', -- Lich Queen
		'g000uu0044', -- King's Guard
		'g000uu8009', -- Forest Lord
		'g000uu0097', -- Nosferatu
		'g000uu0019', -- Pegasus Knight
		'g000uu0096', -- Death Knight
		'g000uu0020', -- Tracker
		'g000uu0071', -- Counselor
		'g000uu8011', -- Guard
		'g000uu0046', -- Lore Keeper
		'g000uu0073', -- Baroness
		'g000uu0099', -- Banshee
		'g000uu0047', -- Elder
		'g000uu8012', -- Wise One
		'g000uu0022', -- Archangel
		-- Excessive coreRaces
        'g000uu5132', -- Barbarian Chief Leader
        'g000uu8146', -- Shamaness Leader
		'g000uu8045', -- Траппер
		-- Supports
		'g000uu6114', -- Магистр оккультизма
		-- NeutralHuman Leaders
        'g000uu5103', -- Копейщик
        'g000uu5101', -- Крестьянин
        'g000uu5201', -- Сквайр
        'g000uu6008', -- Феодал
		'g000uu5356', -- Паладин
		'g000uu5354', -- Assassin
		'g000uu5352', -- White Wizard
		'g000uu5205', -- Inquisitor
		'g000uu5210', -- Wizard
		'g000uu5218', -- Titan
		'g000uu8150', -- Elite Mercenary
		-- Neutral Elf Leaders
        'g000uu5111', -- Дикий Кентавр
        'g000uu8115', -- Кентавр Латник
        'g000uu8116', -- Кентавр Странник
        'g000uu5105', -- Лесной эльф
        'g000uu8106', -- Мольфар
        'g000uu8119', -- Охотник
		'g000uu8103', -- Sorceress
		'g000uu8123', -- Warden
		'g000uu5010', -- Дикий Владыка Небес
	},
	forbiddenItems = {
		table.unpack(wandsBanList),
		'g000ig9045', -- Сфера ликантропии
		'g000ig3029', -- Ужасающий топор (артефакт)
		'g000ig9040', -- Сфера Ведьм
		'g000ig9054', -- Сфера взгляда Медузы
		'g000ig9039', -- Сфера парализации
		'g000ig9053', -- Сфера ужаса
		'g000ig4009', -- Магическое око (реликвия)
		'g000ig0035', -- Эликсир острого зрения
		'g000ig0028', -- Эликсир Тролля
		'g000ig0038', -- Большой эликсир наблюдательности
		'g000ig0036', -- Малый эликсир наблюдательности
		'g000ig0037', -- Эликсир наблюдательности
		'g000ig9134', -- Талисман Морского Змея
	},
	getContents = function(races, mapSize)
		-- Stacks sets by tier
        local t0Stacks = {
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t0StacksGroupsCount,
                t0StacksPartyValueModifier, anySubrace, restAndValuable, t0StacksLootValueModifier, t0StacksMinItemValue, t0StacksMaxItemValue),
        }
        local t1Stacks = {
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t1StacksGroupsCount,
                t1StacksPartyValueModifier, lessWeaponSourceRaces, restAndBoost, t1StacksLootValueModifier, t1StacksMinItemValue, t1StacksMaxItemValue),
        }
		-- Towns by tier
        local t1Towns = {
            calculations.t1Town(mapSize, zonesCount, stackOccupiedArea,
            t1TownPartyValueModifier, lessWeaponSourceRaces, lessWeaponSourceRaces, t1TownItemTypesParty, t1TownItemTypesGarrison, 1),
        }
		-- Guards
        local passageGuard = calculations.guard(mapSize, zonesCount, stackOccupiedArea, t2StacksGeneralValueModifier, t2StacksLootValueModifier, coreRaces, restAndBoost, 300, 400)
		return
		{
			zones =
			{
				{
					-- Player #1 starting zone
					id = 0,
					type = Zone.PlayerStart,
					size = calculations.zoneSize,
					race = races[1],
					capital = calculations.capital(races[1], mapSize),
					stacks = t0Stacks,
					ruins = t0Ruins,
					mines = calculations.t0ZoneMines(races[1]),
					merchants = calculations.getMerchants(mapSize),
					bags = calculations.t0ZoneBags(mapSize, 7, calculations.bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone between Player #1 and Player #2
					id = 1,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = t1Ruins,
					mines = calculations.t1ZoneMines7(races[1], races[2]),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = { calculations.neutralMercenaries(), },
					resourceMarkets = { calculations.resourceMarket(), },
					trainers = { calculations.trainer() },
					bags = calculations.t1ZoneBags(mapSize, 7, calculations.bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Player #2 starting zone
					id = 2,
                    type = Zone.PlayerStart,
					size = calculations.zoneSize,
					race = races[2],
					capital = calculations.capital(races[2], mapSize),
					stacks = t0Stacks,
					ruins = t0Ruins,
					mines = calculations.t0ZoneMines(races[2]),
					merchants = calculations.getMerchants(mapSize),
					bags = calculations.t0ZoneBags(mapSize, 7, calculations.bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone between Player #2 and Player #3
					id = 3,
                    type = Zone.Treasure,
					size = calculations.zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = t1Ruins,
					mines = calculations.t1ZoneMines7(races[2], races[3]),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = { calculations.neutralMercenaries(), },
					resourceMarkets = { calculations.resourceMarket(), },
					trainers = { calculations.trainer() },
					bags = calculations.t1ZoneBags(mapSize, 7, calculations.bagOccupiedArea),
					border = Border.Water,

				},
				{
					-- Player #3 starting zone
					id = 4,
                    type = Zone.PlayerStart,
					size = calculations.zoneSize,
					race = races[3],
					capital = calculations.capital(races[3], mapSize),
					stacks = t0Stacks,
					ruins = t0Ruins,
					mines = calculations.t0ZoneMines(races[3]),
					merchants = calculations.getMerchants(mapSize),
					bags = calculations.t0ZoneBags(mapSize, 7, calculations.bagOccupiedArea),
					border = Border.Water,
					
				},
				{
					-- Neutral zone between Player #3 and Player #1
					id = 5,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = t1Ruins,
					mines = calculations.t1ZoneMines7(races[3], races[1]),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = { calculations.neutralMercenaries(), },
					resourceMarkets = { calculations.resourceMarket(), },
					trainers = { calculations.trainer() },
					bags = calculations.t1ZoneBags(mapSize, 7, calculations.bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Central neutral zone
					id = 6,
					type = Zone.Treasure,
					size = calculations.zoneSize,

					stacks = t1Stacks,
					towns = {
						calculations.t2Town(mapSize, zonesCount, stackOccupiedArea,
						t2TownPartyValueModifier, coreRaces, coreRaces, t2TownItemTypesParty, t2TownItemTypesGarrison, 4),
					},
					ruins = t1Ruins,
					merchants = calculations.getMerchants(mapSize),
					resourceMarkets = { calculations.resourceMarket(), },
					border = Border.Close,
				},
			},
			connections =
			{
				{ from = 0, to = 1, guard = {} },
				{ from = 0, to = 5, guard = {} },
				{
					from = 0,
					to = 6,
					guard = passageGuard,
				},
				{ from = 1, to = 2, guard = {} },
				{
					from = 1,
					to = 6,
					guard = passageGuard,
				},
				{ from = 2, to = 3, guard = {} },
				{
					from = 2,
					to = 6,
					guard = passageGuard,
				},
				{ from = 3, to = 4, guard = {} },
				{
					from = 3,
					to = 6,
					guard = passageGuard,
				},
				{ from = 4, to = 5, guard = {} },
				{
					from = 4,
					to = 6,
					guard = passageGuard,
				},
				{
					from = 5,
					to = 6,
					guard = passageGuard,
				},
			},
		}
	end,
}