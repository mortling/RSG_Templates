package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path
require "calculations"
require "Bans.Wands_Ban_List"

local stackOccupiedArea = calculations.stackOccupiedArea
local bagOccupiedArea = calculations.bagOccupiedArea * 1.25

local zonesCount = 22
local zoneSize = 100

-- Modifiers and counters
local t0StacksGroupsCount = 1
local t1StacksGroupsCount = 1
local t0StacksPartyValueModifier = 1
local t1StacksPartyValueModifier = 3

local t0StacksLootValueModifier = calculations.t0ZoneLootModifier
local t1StacksLootValueModifier = calculations.t1ZoneLootModifier

local t0StacksMinItemValue = 10
local t0StacksMaxItemValue = 50
local t1StacksMinItemValue = 20
local t1StacksMaxItemValue = 50

-- Subraces collections
local anySubrace = {}
local lessWeaponSourceRaces = calculations.lessWeaponSource

local t0RuinsGroupValue = 100
local t1RuinsGroupValue = 300

local t0RewardLootValue = 60
local t1RewardLootValue = 84

local t0RewardGold = 100
local t1RewardGold = 300

local restAndValuable = calculations.restAndValuable
local rest = { Item.PotionHeal , Item.PotionRevive }

local t1TownPartyValueModifier = 4
local t1TownItemTypesParty = { Item.Banner }
local t1TownItemTypesGarrison = { Item.PotionPermanent, Item.Talisman, Item.Weapon }

local t0Ruins = {
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.TravelItem }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Weapon }, t0RuinsGroupValue, anySubrace),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Jewel }, t0RuinsGroupValue, anySubrace),
}

local t1Ruins1 = {
	calculations.ruins(t1RewardGold, 90, { Item.PotionBoost }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.Wand }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Orb }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.PotionPermanent }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Scroll }, t1RuinsGroupValue, lessWeaponSourceRaces),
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
	name = "Team Clash",
	description =
	'Two-team competition (2x2). The map is split into 22 areas, separated by either water or plain (never mountains). All kinds of objects are present, and there are plenty of ruins. Neutrals, ruins and cities are of moderate strength. Mana and gold sources are relatively limited. Loot is regular.\nAn alliance that controls 13 cities simultaneously should be considered the winner.\nZones are placed chaotically, unfortunately',
	minSize = 120,
	maxSize = 144,
	maxPlayers = 4,
	roads = 60,
	startingGold = 700,
	startingNativeMana = 800,
	forest = 10,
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
	},
	getContents = function(races, mapSize)
		local merchantsDefault = calculations.getMerchants(mapSize)
		local magesDefault = calculations.getMages(mapSize)
		local resourceMarketDefault = calculations.resourceMarket()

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
					-- Player #1 starting zone (Team A)
					id = 0,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[1],
					capital = calculations.capital(races[1], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					mines = calculations.t0ZoneMines(races[1]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team A
					id = 1,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins1,
					merchants = merchantsDefault,
					trainers = {
						calculations.trainer(), },
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Player #2 starting zone (Team A)
					id = 2,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[2],
					capital = calculations.capital(races[2], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					mines = calculations.t0ZoneMines(races[2]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 22, calculations.bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team A
					id = 3,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins2,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					resourceMarkets = { resourceMarketDefault, },
					mines = calculations.t1ZoneMines2(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, calculations.bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone close to the Team A
					id = 4,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins3,
					merchants = merchantsDefault,
					mages = magesDefault,
					mines = calculations.t1ZoneMines3(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, calculations.bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team A
					id = 5,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins4,
					merchants = merchantsDefault,
					mages = magesDefault,
					mines = calculations.t1ZoneMines3(races[2]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team A
					id = 6,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins5,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					mines = calculations.t1ZoneMines2(races[2]),
					resourceMarkets = { resourceMarketDefault, },
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, calculations.bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between the teams
					id = 7,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins6,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					trainers = {
						calculations.trainer(), },
					mines = calculations.t1ZoneMines4(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, calculations.bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone in between the teams
					id = 8,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins6,
					merchants = merchantsDefault,
					mages = magesDefault,
					resourceMarkets = { resourceMarketDefault, },
					mines = calculations.t1ZoneMines4(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between the teams
					id = 9,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins6,
					merchants = merchantsDefault,
					mages = magesDefault,
					trainers = {
						calculations.trainer(), },
					mines = calculations.t1ZoneMines5(races[1]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone in between the teams
					id = 10,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins5,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					trainers = {
						calculations.trainer(), },
					mines = calculations.t1ZoneMines5(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between the teams
					id = 11,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins5,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					trainers = {
						calculations.trainer(), },
					mines = calculations.t1ZoneMines5(races[4]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between the teams
					id = 12,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins5,
					merchants = merchantsDefault,
					mages = magesDefault,
					mines = calculations.t1ZoneMines5(races[2]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone in between the teams
					id = 13,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins4,
					merchants = merchantsDefault,
					mages = magesDefault,
					resourceMarkets = { resourceMarketDefault, },
					mines = calculations.t1ZoneMines4(races[4]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone in between the teams
					id = 14,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins4,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					trainers = {
						calculations.trainer(), },
					mines = calculations.t1ZoneMines4(races[2]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team B
					id = 15,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins3,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					resourceMarkets = { resourceMarketDefault, },
					mines = calculations.t1ZoneMines2(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Neutral zone close to the Team B
					id = 16,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins2,
					merchants = merchantsDefault,
					mages = magesDefault,
					mines = calculations.t1ZoneMines3(races[3]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team B
					id = 17,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins1,
					merchants = merchantsDefault,
					mages = magesDefault,
					mines = calculations.t1ZoneMines3(races[4]),
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team B
					id = 18,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins3,
					merchants = merchantsDefault,
					mercenaries = {
						calculations.neutralMercenaries(), },
					mines = calculations.t1ZoneMines2(races[4]),
					resourceMarkets = { resourceMarketDefault, },
					stacks = t1Stacks,
					bags = calculations.t1ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Player #3 starting zone (Team B)
					id = 19,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[3],
					capital = calculations.capital(races[3], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[3]),
					mines = calculations.t0ZoneMines(races[3]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Team B
					id = 20,
					type = Zone.Treasure,
					size = zoneSize,
					towns = t1Towns,
					ruins = t1Ruins2,
					merchants = merchantsDefault,
					trainers = {
						calculations.trainer(), },
					stacks = t1Stacks,
					bags = calculations.t0ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Open,
				},
				{
					-- Player #4 starting zone (Team B)
					id = 21,
					type = Zone.PlayerStart,
					size = zoneSize,
					race = races[4],
					capital = calculations.capital(races[4], mapSize),
					ruins = t0Ruins,
					merchants = merchantsDefault,
					mercenaries = calculations.getT0Mercenaries(mapSize, races[4]),
					mines = calculations.t0ZoneMines(races[4]),
					stacks = t0Stacks,
					bags = calculations.t0ZoneBags(mapSize, 22, bagOccupiedArea * 2),
					border = Border.Water,
				},
			},
			connections =
			{
				{ from = 0,  to = 1,  guard = {} },
				{ from = 1,  to = 2,  guard = {} },
				{ from = 0,  to = 3,  guard = {} },
				{ from = 0,  to = 4,  guard = {} },
				{ from = 2,  to = 5,  guard = {} },
				{ from = 2,  to = 6,  guard = {} },
				{ from = 3,  to = 4,  guard = {} },
				{ from = 4,  to = 5,  guard = {} },
				{ from = 5,  to = 6,  guard = {} },
				{ from = 3,  to = 7,  guard = {} },
				{ from = 3,  to = 8,  guard = {} },
				{ from = 4,  to = 9,  guard = {} },
				{ from = 4,  to = 10, guard = {} },
				{ from = 5,  to = 11, guard = {} },
				{ from = 5,  to = 12, guard = {} },
				{ from = 6,  to = 13, guard = {} },
				{ from = 6,  to = 14, guard = {} },
				{ from = 7,  to = 8,  guard = {} },
				{ from = 8,  to = 9,  guard = {} },
				{ from = 9,  to = 10, guard = {} },
				{ from = 10, to = 11, guard = {} },
				{ from = 11, to = 12, guard = {} },
				{ from = 12, to = 13, guard = {} },
				{ from = 13, to = 14, guard = {} },
				{ from = 7,  to = 15, guard = {} },
				{ from = 8,  to = 15, guard = {} },
				{ from = 9,  to = 16, guard = {} },
				{ from = 10, to = 16, guard = {} },
				{ from = 11, to = 17, guard = {} },
				{ from = 12, to = 17, guard = {} },
				{ from = 13, to = 18, guard = {} },
				{ from = 14, to = 18, guard = {} },
				{ from = 15, to = 16, guard = {} },
				{ from = 16, to = 17, guard = {} },
				{ from = 17, to = 18, guard = {} },
				{ from = 15, to = 19, guard = {} },
				{ from = 16, to = 19, guard = {} },
				{ from = 17, to = 21, guard = {} },
				{ from = 18, to = 21, guard = {} },
				{ from = 19, to = 20, guard = {} },
				{ from = 20, to = 21, guard = {} },
			},
		}
	end,
}
