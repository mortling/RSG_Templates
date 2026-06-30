package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path
require "calculations"
require "Bans.TTMM_Ban_List"
require "Bans.Wands_Ban_List"

local zonesCount = 8
local stackOccupiedArea = calculations.stackOccupiedArea
local bagOccupiedArea = calculations.bagOccupiedArea
local zoneSize = 100

-- Modifiers and counters
local t0StacksGroupsCount = 1
local t1StacksGroupsCount = 1
local t2StacksGroupsCount = 1
local t0StacksPartyValueModifier = 1
local t1StacksPartyValueModifier = 3
local t2StacksPartyValueModifier = 9
local t0StacksLootValueModifier = calculations.t0ZoneLootModifier
local t1StacksLootValueModifier = calculations.t1ZoneLootModifier
local t2StacksLootValueModifier = calculations.t2ZoneLootModifier

local t0StacksMinItemValue = 50
local t0StacksMaxItemValue = 250
local t1StacksMinItemValue = 100
local t1StacksMaxItemValue = 250
local t2StacksMinItemValue = 200
local t2StacksMaxItemValue = 400

-- Subraces collections
local anySubrace = {}
local lessWeaponSourceRaces = calculations.lessWeaponSource
local antiWerevolf = calculations.antiWerevolf

local t0RuinsItemTypes = { { Item.TravelItem }, { Item.Armor }, { Item.Jewel }, { Item.Weapon }, { Item.Orb }, { Item.Talisman } }
local t1RuinsItemTypes = { { Item.Jewel }, { Item.Weapon }, { Item.PotionPermanent }, { Item.Orb }, { Item.Armor }, { Item.Weapon } }
local t2RuinsItemTypes = { { Item.Banner }, { Item.Jewel }, { Item.Weapon }, { Item.Armor }, { Item.Jewel }, { Item.Banner } }
local restAndValuable = calculations.restAndValuable
local rest = { Item.PotionHeal , Item.PotionRevive }

local t1TownPartyValueModifier = 4
local t1TownItemTypesParty = { Item.Banner }
local t1TownItemTypesGarrison = { Item.PotionPermanent, Item.Talisman }

local t2TownPartyValueModifier = 14
local t2TownItemTypesParty = { Item.Talisman, Item.PotionPermanent, Item.Armor }
local t2TownItemTypesGarrison = { Item.Weapon, Item.Jewel }

template =
{
	name = "TTMM",
	description =
	'Symmetric template with 8 zones of equal size. No guards between zones, borders are open. Mines, mercenaries and cities do not scale alongside the map size while other objects do. No trainers. Neutrals are of moderate power. Zones separator is always water',
	minSize = 72, -- 48 size is considered impossible to generate
	maxSize = 144,
	maxPlayers = 2,
	roads = 80,
	startingGold = 700,
	startingNativeMana = 400,
	forest = 30,
	forbiddenUnits = {
		table.unpack(TTMM_Ban_List.unitBanList),
	},
	forbiddenItems = {
		table.unpack(wandsBanList),
		table.unpack(TTMM_Ban_List.itemBanList),
	},
	getContents = function(races, mapSize)
		local t1Towns = { calculations.t1Town(mapSize, zonesCount, stackOccupiedArea,
			t1TownPartyValueModifier, lessWeaponSourceRaces, lessWeaponSourceRaces, t1TownItemTypesParty, t1TownItemTypesGarrison, 1),
		}
		local t2Towns = {
			calculations.t2Town(mapSize, zonesCount, stackOccupiedArea,
				t2TownPartyValueModifier, antiWerevolf, antiWerevolf, t2TownItemTypesParty, t2TownItemTypesGarrison, 4),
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
		local t2Stacks = {
			calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t2StacksGroupsCount,
				t2StacksPartyValueModifier, antiWerevolf, rest, t2StacksLootValueModifier, t2StacksMinItemValue,
				t2StacksMaxItemValue),
			calculations.t2ZoneBossStacks(),
		}
		return
		{
			zones =
			{
				{
					-- Player #1 starting zone
					id = 0,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[1],
					capital = calculations.capital(races[1], mapSize),
					stacks = t0Stacks,
					ruins = calculations.getRuins(mapSize, 100, 300, t0RuinsItemTypes, 100, anySubrace),
					mines = calculations.t0ZoneMines(races[1]),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Player #1
					id = 1,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = calculations.getRuins(mapSize, 300, 420, t1RuinsItemTypes, 300, lessWeaponSourceRaces),
					mines = calculations.t1ZoneMines(races[1], 2),
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					resourceMarkets = { calculations.resourceMarket(), },
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Central neutral zone 2
					id = 2,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t2Stacks,
					towns = t2Towns,
					ruins = calculations.getRuins(mapSize, 900, 750, t2RuinsItemTypes, 900, antiWerevolf),
					mines = calculations.t2ZoneMines(),
					merchants = calculations.getMerchants(mapSize),
					bags = calculations.t2ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Player #2
					id = 3,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = calculations.getRuins(mapSize, 300, 420, t1RuinsItemTypes, 300, lessWeaponSourceRaces),
					mines = calculations.t1ZoneMines(races[2], 2),
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					resourceMarkets = { calculations.resourceMarket(), },
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Player #2 starting zone
					id = 4,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[2],
					capital = calculations.capital(races[2], mapSize),
					stacks = t0Stacks,
					ruins = calculations.getRuins(mapSize, 100, 300, t0RuinsItemTypes, 100, anySubrace),
					mines = calculations.t0ZoneMines(races[2]),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,

				},
				{
					-- Neutral zone close to the Player #2
					id = 5,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = calculations.getRuins(mapSize, 300, 420, t1RuinsItemTypes, 300, lessWeaponSourceRaces),
					mines = calculations.t1ZoneMines(races[2], 2),
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					resourceMarkets = { calculations.resourceMarket(), },
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Central neutral zone 1
					id = 6,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t2Stacks,
					towns = t2Towns,
					ruins = calculations.getRuins(mapSize, 900, 750, t2RuinsItemTypes, 900, antiWerevolf),
					mines = calculations.t2ZoneMines(),
					merchants = calculations.getMerchants(mapSize),
					bags = calculations.t2ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Player #1
					id = 7,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = calculations.getRuins(mapSize, 300, 420, t1RuinsItemTypes, 300, lessWeaponSourceRaces),
					mines = calculations.t1ZoneMines(races[1], 2),
					merchants = calculations.getMerchants(mapSize),
					mages = calculations.getMages(mapSize),
					resourceMarkets = { calculations.resourceMarket(), },
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				}
			},
			connections =
			{
				-- ring
				{ from = 0, to = 1, guard = {} },
				{ from = 1, to = 2, guard = {} },
				{ from = 2, to = 3, guard = {} },
				{ from = 3, to = 4, guard = {} },
				{ from = 4, to = 5, guard = {} },
				{ from = 5, to = 6, guard = {} },
				{ from = 6, to = 7, guard = {} },
				{ from = 0, to = 7, guard = {} },

				-- chords
				{ from = 1, to = 3, guard = {} },
				{ from = 5, to = 7, guard = {} },
			},
		}
	end,
}
