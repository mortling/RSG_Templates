package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path
require "calculations"
require "Bans.Wands_Ban_List"

local zonesCount = 16
local stackOccupiedArea = calculations.stackOccupiedArea
local bagOccupiedArea = calculations.bagOccupiedArea
local zoneSize = 100

local t0StacksGroupsCount = 1
local t1StacksGroupsCount = 1

local questTownPartyLootItemTypes = { Item.Weapon, Item.Talisman, Item.Valuable }
local questTownGarrisonLootItemTypes = { Item.Weapon, Item.Talisman, Item.Banner, Item.PotionPermanent, Item.Orb, Item.TravelItem }

-- Subraces collections
local anySubrace = {}
local lessWeaponSourceRaces = calculations.lessWeaponSource

local t0StacksMinItemValue = 10
local t0StacksMaxItemValue = 50
local t1StacksMinItemValue = 20
local t1StacksMaxItemValue = 50
local t0StacksPartyValueModifier = 1
local t1StacksPartyValueModifier = 3
local t0StacksLootValueModifier = calculations.t0ZoneLootModifier
local t1StacksLootValueModifier = calculations.t1ZoneLootModifier

local restAndValuable = calculations.restAndValuable
local rest = { Item.PotionHeal, Item.PotionRevive }

local t1TownPartyValueModifier = 4
local t1TownItemTypesParty = { Item.Banner }
local t1TownItemTypesGarrison = { Item.PotionPermanent, Item.Talisman, Item.Weapon }

-- Ruins-specific variables
local t0RewardGold = 100
local t0RewardLootValue = 60
local t0RuinsGroupValue = 100
local t1RewardGold = 300
local t1RewardLootValue = 84
local t1RuinsGroupValue = 300

local t0Ruins = {
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.TravelItem }, t0RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Jewel }, t0RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Armor }, t0RuinsGroupValue, lessWeaponSourceRaces),
}

local t1Ruins1 = {
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Wand }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Orb }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 120, { Item.TravelItem }, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t1Ruins2 = {
	calculations.ruins(t1RewardGold, 90, { Item.PotionBoost }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.PotionPermanent }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t1Ruins3 = {
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Orb }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 130, { Item.TravelItem }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Armor }, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t1Ruins4 = {
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 130, { Item.TravelItem }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.Wand }, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t1Ruins5 = {
	calculations.ruins(t1RewardGold, 90, { Item.PotionBoost }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Scroll }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.PotionPermanent }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t1Ruins6 =
{
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Scroll }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Orb }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.PotionPermanent }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Armor }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 90, { Item.PotionBoost }, t1RuinsGroupValue, lessWeaponSourceRaces),
}

template =
{
	name = "Backstab",
	description =
	'Three opponents. Open zones, no guards. Low water amount. Neutrals of moderate strength and a strong city in the central zone. Most of the mana sources are native to the selected races. Stuff in the bags is less valuable than usual. No trainers',
	minSize = 96,
	maxSize = 120,
	maxPlayers = 3,
	roads = 40,
	startingGold = 700,
	startingNativeMana = 725,
	forest = 20,
	forbiddenUnits = {
		-- Supportive units that have relatively too high rating
		'g000uu5006', -- Elf-oracle
		'g000uu6114', -- Магистр оккультизма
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
		-- ?
		'g000uu0094', -- Doomdrake
	},
	forbiddenItems = {
		table.unpack(wandsBanList),
		'g000ig9045', -- Сфера ликантропии
		'g000ig3029' -- Ужасающий топор
	},
	getContents = function(races, mapSize)
		local t1Towns = { calculations.t1Town(mapSize, zonesCount, stackOccupiedArea,
			t1TownPartyValueModifier, lessWeaponSourceRaces, lessWeaponSourceRaces, t1TownItemTypesParty, t1TownItemTypesGarrison, 1),
		}

		-- Stacks sets by tier
		local t0Stacks = {
			calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t0StacksGroupsCount,
				t0StacksPartyValueModifier, anySubrace, restAndValuable, t0StacksLootValueModifier,
				t0StacksMinItemValue, t0StacksMaxItemValue),
		}
		local t1Stacks = {
			calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t1StacksGroupsCount,
				t1StacksPartyValueModifier, lessWeaponSourceRaces, rest, t1StacksLootValueModifier,
				t1StacksMinItemValue, t1StacksMaxItemValue),
		}
		return
		{
			forbiddenUnits = calculations.mergeForbiddenIfUndead(template.forbiddenUnits, races),
			zones =
			{
				{
					-- Player #1 starting zone
					id = 0,
					type = Zone.PlayerStart,
					size = calculations.zoneSize,
					race = races[1],
					capital = calculations.capital(races[1], mapSize),
					ruins = t0Ruins,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					mines = calculations.t0ZoneMines(races[1]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to Player #1
					id = 1,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins1,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone close to Player #1
					id = 2,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins2,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					resourceMarkets = { calculations.resourceMarket(), },
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2), -- this is an experiment
					border = Border.Open,
				},
				{
					-- Neutral zone in between Player #1 and Player #2
					id = 3,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins3,
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between Player #1 and Player #2
					id = 4,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins4,
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone in between Player #1 and Player #3
					id = 5,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins5,
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone in between Player #1 and Player #3
					id = 6,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins6,
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Central eutral zone
					id = 7,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = {
						calculations.t3Town(mapSize, zonesCount, stackOccupiedArea * 1.25,
							36, { Subrace.NeutralDragon, Subrace.Human, Subrace.Heretic, Subrace.Elf, Subrace.Dwarf },
							{ Subrace.NeutralElf }, questTownPartyLootItemTypes, questTownGarrisonLootItemTypes, 5),
					},
					ruins = t1Ruins1,
					merchants = calculations.getMerchants(mapSize),
					mines = calculations.t2ZoneMines(),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone close to Player #2
					id = 8,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins2,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					resourceMarkets = { calculations.resourceMarket(), },
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between Player #2 and Player #3
					id = 9,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins3,
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to Player #3
					id = 10,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins4,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[3]),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Player #2 starting zone
					id = 11,
					type = Zone.PlayerStart,
					size = calculations.zoneSize,
					race = races[2],
					capital = calculations.capital(races[2], mapSize),
					ruins = t0Ruins,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					mines = calculations.t0ZoneMines(races[2]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to Player #3
					id = 12,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins5,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[3]),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between Player #1 and Player #3
					id = 13,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins6,
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone close to Player #2
					id = 14,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = t1Towns,
					ruins = t1Ruins1,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					resourceMarkets = { calculations.resourceMarket(), },
					mines = calculations.t1ZoneMines6(races[1], races[2], races[3]),
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Player #1 starting zone
					id = 15,
					type = Zone.PlayerStart,
					size = calculations.zoneSize,
					race = races[3],
					capital = calculations.capital(races[3], mapSize),
					ruins = t0Ruins,
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[3]),
					mines = calculations.t0ZoneMines(races[3]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea * 2),
					border = Border.Water,
				},
			},
			connections =
			{
				{ from = 0,  to = 1,  guard = {} },
				{ from = 0,  to = 2,  guard = {} },
				{ from = 1,  to = 3,  guard = {} },
				{ from = 1,  to = 4,  guard = {} },
				{ from = 2,  to = 6,  guard = {} },
				{ from = 2,  to = 7,  guard = {} },
				{ from = 3,  to = 8,  guard = {} },
				{ from = 4,  to = 8,  guard = {} },
				{ from = 4,  to = 5,  guard = {} },
				{ from = 5,  to = 6,  guard = {} },
				{ from = 5,  to = 9,  guard = {} },
				{ from = 6,  to = 10, guard = {} },
				{ from = 7,  to = 10, guard = {} },
				{ from = 8,  to = 13, guard = {} },
				{ from = 9,  to = 11, guard = {} },
				{ from = 9,  to = 12, guard = {} },
				{ from = 10, to = 15, guard = {} },
				{ from = 11, to = 13, guard = {} },
				{ from = 11, to = 14, guard = {} },
				{ from = 12, to = 14, guard = {} },
				{ from = 12, to = 15, guard = {} },
			},
		}
	end,
}
