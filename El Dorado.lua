package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path
require "calculations"
require "Bans.Wands_Ban_List"

local zonesCount = 7
local stackOccupiedArea = calculations.stackOccupiedArea
local bagOccupiedArea = calculations.bagOccupiedArea
local zoneSize = 100

local t0StacksGroupsCount = 1
local t1StacksGroupsCount = 1

local guardSubraces = { Subrace.NeutralDragon, Subrace.Human, Subrace.Heretic, Subrace.Elf, Subrace.Dwarf }
local guardItemTypes = { Item.Talisman, Item.PotionPermanent, Item.Jewel, Item.Weapon, Item.Banner, Item.Orb }
local guardGeneralValueModifier = 27
local guardLootValueModifier = calculations.t3ZoneLootModifier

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
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 100, { Item.Banner }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 120, { Item.PotionPermanent }, t1RuinsGroupValue,
		lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Armor }, t1RuinsGroupValue, lessWeaponSourceRaces),
}

template =
{
	name = "El Dorado",
	description =
	'Symmetric template with 7 zones. The central zone is closed and has extremely strong guards. All other zones have no guards, and their borders are open (water). No trainers. Neutrals and ruins are of moderate power (including those in the central zone); their density varies. All disabling items are banned.\nAll zones must touch the centre (which is yellow) for the map to be proper. Please avoid exploiting a guard gap defect if such occurs',
	minSize = 72,
	maxSize = 72,
	maxPlayers = 2,
	roads = 60,
	startingGold = 700,
	startingNativeMana = 600,
	forest = 10,
	forbiddenUnits = {
		-- Too strong dragons
		'g000uu5022', -- Чёрный дракон
		'g000uu5122', -- Чёрный дракон (лидер)
		'g000uu5019', -- Красный дракон
		'g000uu5119', -- Красный дракон (лидер)
		-- Fairly weak big units
		'g001uu0076', -- Белиарх
		'g001uu0024', -- Оживший доспех
		'g001uu0102', -- Хуорн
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
		'g000ig3029', -- Ужасающий топор (артефакт)
		'g000ig3021', -- Кольцо Ведьмы (артефакт)
		'g000ig3015', -- Кристалл души (артефакт)
		'g000ig3016', -- Рог Инкуба (артефакт)
		'g000ig9040', -- Сфера Ведьм
		'g000ig9054', -- Сфера взгляда Медузы
		'g000ig9039', -- Сфера парализации
		'g000ig9053', -- Сфера ужаса
		'g000ig9047', -- Сфера фантазий Суккубов
		'g000ig9140', -- Талисман ведьм
		'g000ig9139', -- Талисман парализации
		'g000ig9141', -- Талисман ужаса
		'g000ig9134', -- Талисман Морского Змея
		'g000ig9136', -- Талисман Холмового Великана
		'g000ig3031', -- Молот Короля Гномов (артефакт)
		'g000ig3032', -- Пернач Главы Клана (артефакт)
		'g000ig4010', -- Жезл Власти (реликвия)
		'g000ig4023', -- Кольцо Имира (реликвия)
		'g000ig4012', -- Ритуальная трубка (реликвия)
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

		local function startZone(id, race)
			return {
				id = id,
				type = Zone.PlayerStart,
				size = zoneSize * 0.75,
				race = race,
				capital = calculations.capital(race, mapSize),
				stacks = t0Stacks,
				ruins = t0Ruins,
				mines = calculations.t0ZoneMines(race),
				merchants = calculations.getMerchants(mapSize),
				mercenaries = calculations.getT0Mercenaries(mapSize, race),
				bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea),
				border = Border.Water,
			}
		end

		local function t1Zone(id, race, ruins)
			return {
				id = id,
				type = Zone.Treasure,
				size = zoneSize,
				stacks = t1Stacks,
				towns = t1Towns,
				ruins = ruins,
				mines = calculations.t1ZoneMines(race, 2),
				merchants = calculations.getMerchants(mapSize),
				mercenaries = calculations.getT0Mercenaries(mapSize, race),
				resourceMarkets = { calculations.resourceMarket(), },
				mages = calculations.getMages(mapSize),
				bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
				border = Border.Water,
			}
		end

		local function spokeGuard()
			return calculations.guard(mapSize, zonesCount, stackOccupiedArea,
				guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 200, 200)
		end

		local zones = {
			startZone(0, races[1]),
			t1Zone(1, races[1], t1Ruins1),
			t1Zone(2, races[2], t1Ruins1),
			startZone(3, races[2]),
			t1Zone(4, races[2], t1Ruins2),
			t1Zone(5, races[1], t1Ruins2),
			{
				-- Central neutral zone
				-- Tier 1 stacks, ruins and bags are selected intentionally
				id = 6,
				type = Zone.Treasure,
				size = zoneSize,
				stacks = t1Stacks,
				towns = {
					calculations.t3Town(mapSize, zonesCount, stackOccupiedArea * 1.25,
						36, { Subrace.NeutralDragon, Subrace.Human, Subrace.Heretic, Subrace.Elf, Subrace.Dwarf },
						{ Subrace.NeutralElf }, questTownPartyLootItemTypes, questTownGarrisonLootItemTypes, 5),
				},
				ruins = {
					calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
					calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Armor }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
					calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
					calculations.ruins(t1RewardGold, 100, { Item.Banner }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
					calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Wand }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
					calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
					calculations.ruins(t1RewardGold, 120, { Item.PotionPermanent }, t1RuinsGroupValue,
						lessWeaponSourceRaces),
				},
				merchants = calculations.getMerchants(mapSize),
				bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
				border = Border.Closed,
			},
		}

		-- Ring edges stay ahead of each zone's spoke, and 0→5 stays with zone 0.
		local connections = {}
		for i = 0, 5 do
			if i == 0 then
				connections[#connections + 1] = { from = 0, to = 1, guard = {} }
				connections[#connections + 1] = { from = 0, to = 5, guard = {} }
			elseif i < 5 then
				connections[#connections + 1] = { from = i, to = i + 1, guard = {} }
			end
			connections[#connections + 1] = { from = i, to = 6, guard = spokeGuard() }
		end

		return
		{
			forbiddenUnits = calculations.mergeForbiddenIfUndead(template.forbiddenUnits, races),
			zones = zones,
			connections = connections,
		}
	end,
}
