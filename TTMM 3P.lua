package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path
require "calculations"
require "Bans.TTMM_Ban_List"
require "Bans.Wands_Ban_List"

local zonesCount = 12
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

local t0StacksMinItemValue = 10
local t0StacksMaxItemValue = 50
local t1StacksMinItemValue = 20
local t1StacksMaxItemValue = 50
local t2StacksMinItemValue = 40
local t2StacksMaxItemValue = 80

-- Subraces collections
local anySubrace = {}
local lessWeaponSourceRaces = calculations.lessWeaponSource
local antiWerevolf = calculations.antiWerevolf

local t0RuinsItemTypes = { { Item.TravelItem }, { Item.Armor }, { Item.Jewel }, { Item.Weapon }, { Item.Orb }, { Item.Talisman } }
local t1RuinsItemTypes = { { Item.Jewel }, { Item.Weapon }, { Item.Orb }, { Item.Armor } }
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
	name = "TTMM 3P",
	description =
	'Symmetric template with 12 zones of equal size for three players. No guards between zones; borders are open. Mines, mercenaries and cities do not scale alongside the map size, while other objects do. No trainers. Neutrals are of moderate power. Zones separator is always water',
	minSize = 96, -- 72 leaves each zone smaller than TTMM's minimum and is considered too tight to generate
	maxSize = 144,
	maxPlayers = 3,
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
				t2StacksMaxItemValue, calculations.ttmmForbiddenIds),
			calculations.t2ZoneBossStacks(calculations.ttmmBossForbiddenIds),
		}

		-- One step is start, that player's T1, a shared T2, then the next player's T1.
		-- Repeated three times: each player keeps two T1 flanks and a one-third share of the centers.
		local function startZone(id, race)
			return {
				id = id,
				type = Zone.PlayerStart,
				size = zoneSize,
				race = race,
				capital = calculations.capital(race, mapSize),
				stacks = t0Stacks,
				ruins = calculations.getRuins(mapSize, 100, 60, t0RuinsItemTypes, 100, anySubrace),
				mines = calculations.t0ZoneMines(race),
				merchants = calculations.getMerchants(mapSize),
				mercenaries = calculations.getT0Mercenaries(mapSize, race),
				bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea),
				border = Border.Water,
			}
		end

		local function t1Zone(id, race)
			return {
				id = id,
				type = Zone.Treasure,
				size = zoneSize,
				stacks = t1Stacks,
				towns = t1Towns,
				ruins = calculations.getRuins(mapSize, 300, 84, t1RuinsItemTypes, 300, lessWeaponSourceRaces),
				mines = calculations.t1ZoneMines(race, 2),
				merchants = calculations.getMerchants(mapSize),
				mages = calculations.getMages(mapSize),
				resourceMarkets = { calculations.resourceMarket(), },
				bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
				border = Border.Water,
			}
		end

		local function t2Zone(id)
			return {
				id = id,
				type = Zone.Treasure,
				size = zoneSize,
				stacks = t2Stacks,
				towns = t2Towns,
				ruins = calculations.getRuins(mapSize, 900, 150, t2RuinsItemTypes, 900, antiWerevolf),
				mines = calculations.t2ZoneMines(),
				merchants = calculations.getMerchants(mapSize),
				bags = calculations.t2ZoneBags(mapSize, zonesCount, bagOccupiedArea),
				border = Border.Water,
			}
		end

		local zones = {}
		for player = 1, 3 do
			local nextPlayer = player % 3 + 1
			local base = (player - 1) * 4
			zones[#zones + 1] = startZone(base, races[player])
			zones[#zones + 1] = t1Zone(base + 1, races[player])
			zones[#zones + 1] = t2Zone(base + 2)
			zones[#zones + 1] = t1Zone(base + 3, races[nextPlayer])
		end

		local connections = {}
		for i = 0, zonesCount - 1 do
			connections[#connections + 1] = { from = i, to = (i + 1) % zonesCount, guard = {} }
		end
		for step = 0, 2 do
			local from = 1 + 4 * step
			connections[#connections + 1] = { from = from, to = from + 2, guard = {} }
		end

		return
		{
			forbiddenUnits = calculations.mergeForbiddenIfUndead(template.forbiddenUnits, races),
			zones = zones,
			connections = connections,
		}
	end,
}
