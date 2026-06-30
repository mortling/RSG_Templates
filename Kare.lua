package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path
require "calculations"
require "Bans.Wands_Ban_List"

local stackOccupiedArea = calculations.stackOccupiedArea
local bagOccupiedArea = calculations.bagOccupiedArea

local zonesCount = 25
local zoneSize = 100

-- Modifiers and counters
local t0StacksGroupsCount = 1
local t0StacksPartyValueModifier = 1

local t0StacksLootValueModifier = calculations.t0ZoneLootModifier

local t0StacksMinItemValue = 50
local t0StacksMaxItemValue = 250

local t1StacksGroupsCount = 1
local t1StacksPartyValueModifier = 1.75

local t1StacksLootValueModifier = calculations.t1ZoneLootModifier

local t1StacksMinItemValue = 100
local t1StacksMaxItemValue = 250

-- Subraces collections
local anySubrace = {}
local lessWeaponSourceRaces = calculations.lessWeaponSource

local t0RuinsGroupValue = 75
local t0RewardLootValue = 300
local t0RewardGold = 150

local t1RuinsGroupValue = 175
local t1RewardLootValue = 500
local t1RewardGold = 250

local restAndValuable = calculations.restAndValuable

local t1TownPartyValueModifier = 4
local t1TownItemTypesParty = { Item.Banner }
local t1TownItemTypesGarrison = { Item.PotionPermanent, Item.Weapon }

local t0Ruins = {
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.TravelItem }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Weapon }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Jewel }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Orb }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.PotionBoost }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Jewel }, t0RuinsGroupValue, anySubrace),
}
local t1Ruins = {
	calculations.ruins(t1RewardGold, 450, { Item.PotionPermanent }, t1RuinsGroupValue, anySubrace),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, anySubrace),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue, anySubrace),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue, anySubrace),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Orb }, t1RuinsGroupValue, anySubrace),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Armor }, t1RuinsGroupValue, anySubrace),
}

local resMarkets = {
	calculations.resourceMarket(),
	calculations.resourceMarket(),
}

template =
{
	name = "Kare",
	description =
	'The comptetition for 4 players. Map is split into 25 areas which are separated by either water or plain (and never mountains). No trainers. Neutrals, ruins and cities are of low strenght. Sources are extremely limited and there is only such mana kinds that corresponds to the selected races. Loot is modest.\nZones are placed chaotically, unfortunately.',
	minSize = 144,
	maxSize = 144,
	maxPlayers = 4,
	roads = 60,
	startingGold = 700,
	startingNativeMana = 800,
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
		'g000uu0094', -- Doomdrake
		'g000uu8046', -- Shamaness
		'g000uu8146', -- Shamaness (leader)
		-- Supports
		'g000uu6114', -- Магистр оккультизма
		'g000uu5006', -- Elf-oracle
	},
	forbiddenItems = {
		table.unpack(wandsBanList),
	},
	getContents = function(races, mapSize)
		local merchantsDefault = calculations.getMerchants(mapSize)
		local magesDefault = calculations.getMages(mapSize)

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
				t1StacksPartyValueModifier, anySubrace, restAndValuable, t1StacksLootValueModifier,
				t1StacksMinItemValue, t1StacksMaxItemValue),
		}
		return
		{
			zones =
            -- Sequence of zones forms a spiral
			{
				{
					-- Player #1 starting zone
					id = 0,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[1],
					capital = calculations.capital(races[1], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					mines = calculations.t0ZoneMines1(races[1]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 1:1
					id = 1,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 1:2
					id = 2,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[2]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 1:3
					id = 3,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[2]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Player #2 starting zone
					id = 4,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[2],
					capital = calculations.capital(races[2], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					mines = calculations.t0ZoneMines1(races[2]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 2:1
					id = 5,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 2:2
					id = 6,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[1]),
					stacks = t1Stacks,
                    mages = magesDefault,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 2:3
					id = 7,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[2]),
					stacks = t1Stacks,
                    mercenaries = {
						calculations.neutralMercenaries(), },
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 2:4
					id = 8,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[2]),
					stacks = t1Stacks,
                    mages = magesDefault,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 2:5
					id = 9,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[2]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 3:1
					id = 10,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 3:2
					id = 11,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[1]),
					stacks = t1Stacks,
                    mercenaries = {
						calculations.neutralMercenaries(), },
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 3:3
					id = 12,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = {
                        gold = 2,
                    },
					stacks = t1Stacks,
                    mercenaries = {
						calculations.neutralMercenaries(), },
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 3:4
					id = 13,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[4]),
					stacks = t1Stacks,
                    mercenaries = {
						calculations.neutralMercenaries(), },
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 3:5
					id = 14,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[4]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 4:1
					id = 15,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 4:2
					id = 16,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[3]),
					stacks = t1Stacks,
                    mages = magesDefault,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 4:3
					id = 17,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[3]),
					stacks = t1Stacks,
                    mercenaries = {
						calculations.neutralMercenaries(), },
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 4:4
					id = 18,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[4]),
					stacks = t1Stacks,
                    mages = magesDefault,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 4:5
					id = 19,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[4]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Player #3 starting zone
					id = 20,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[3],
					capital = calculations.capital(races[3], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[3]),
					mines = calculations.t0ZoneMines1(races[3]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 5:2
					id = 21,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Neutral zone 5:3
					id = 22,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Open,
				},
                {
					-- Neutral zone 5:4
					id = 23,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
                    mines = calculations.t0ZoneMines1(races[4]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
                {
					-- Player #4 starting zone
					id = 24,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[4],
					capital = calculations.capital(races[4], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					resourceMarkets = resMarkets,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[4]),
					mines = calculations.t0ZoneMines1(races[4]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 25, bagOccupiedArea * 2),
					border = Border.Water,
				},
            },
			connections =
			{
                -- Row 1
                { from = 0,  to = 1,  guard = {} },
				{ from = 1,  to = 2,  guard = {} },
                { from = 2,  to = 3,  guard = {} },
                { from = 3,  to = 4,  guard = {} },
                -- From Row 1 to Row 2
                { from = 0,  to = 5,  guard = {} },
                { from = 1,  to = 6,  guard = {} },
                { from = 2,  to = 7,  guard = {} },
                { from = 3,  to = 8,  guard = {} },
                { from = 4,  to = 9,  guard = {} },
                -- Row 2
                { from = 5,  to = 6,  guard = {} },
                { from = 6,  to = 7,  guard = {} },
                { from = 7,  to = 8,  guard = {} },
				{ from = 8,  to = 9,  guard = {} },
				-- Row 2 to Row 3
                { from = 5,  to = 10,  guard = {} },
                { from = 6,  to = 11,  guard = {} },
                { from = 7,  to = 12,  guard = {} },
                { from = 8,  to = 13,  guard = {} },
                { from = 9,  to = 14,  guard = {} },
                -- Row 3
				{ from = 10, to = 11, guard = {} },
				{ from = 11, to = 12, guard = {} },
				{ from = 12, to = 13, guard = {} },
				{ from = 13, to = 14, guard = {} },
                -- Row 3 to Row 4
                { from = 10, to = 15, guard = {} },
                { from = 11, to = 16, guard = {} },
                { from = 12, to = 17, guard = {} },
                { from = 13, to = 18, guard = {} },
                { from = 14, to = 19, guard = {} },
                -- Row 4
                { from = 15, to = 16, guard = {} },
                { from = 16, to = 17, guard = {} },
                { from = 17, to = 18, guard = {} },
                { from = 18, to = 19, guard = {} },
                -- Row 4 to Row 5
                { from = 15, to = 20, guard = {} },
                { from = 16, to = 21, guard = {} },
                { from = 17, to = 22, guard = {} },
                { from = 18, to = 23, guard = {} },
                { from = 19, to = 24, guard = {} },
                -- Row 5
                { from = 20, to = 21, guard = {} },
                { from = 21, to = 22, guard = {} },
                { from = 22, to = 23, guard = {} },
                { from = 23, to = 24, guard = {} },
            },
		}
	end,
}