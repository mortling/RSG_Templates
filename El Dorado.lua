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

local t0StacksMinItemValue = 50
local t0StacksMaxItemValue = 250
local t1StacksMinItemValue = 100
local t1StacksMaxItemValue = 250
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
local t0RewardLootValue = 300
local t0RuinsGroupValue = 100
local t1RewardGold = 300
local t1RewardLootValue = 420
local t1RuinsGroupValue = 300

local t0Ruins = {
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.TravelItem }, t0RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t0RewardLootValue, { Item.Jewel }, t0RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t0RewardGold, t0RewardLootValue, { Item.Armor }, t0RuinsGroupValue, lessWeaponSourceRaces),
}

local t1Ruins1 = {
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Wand }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Orb }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Weapon }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 600, { Item.TravelItem }, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t1Ruins2 = {
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Talisman }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 500, { Item.Banner }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue, lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, 600, { Item.PotionPermanent }, t1RuinsGroupValue,
		lessWeaponSourceRaces),
	calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Armor }, t1RuinsGroupValue, lessWeaponSourceRaces),
}

template =
{
	name = "El Dorado",
	description =
	'Symmetric template with 7 zones. The conquest of the center is the primary goal for both rivals -- a player who captures the main city and holds it to the next turn should be considered a winner. The central zone is closed and has extremely strong guards. All other zones have no guards and their borders are open (water). No trainers. Neutrals and ruins are of moderate power (including those in the central zone), their density varies. All disabling items are banned.\nAll zones must touch the center (which is yellow) in order for the map to be proper. Please avoid exploiting of a guard gap defect if such occurs',
	minSize = 72,
	maxSize = 72,
	maxPlayers = 2,
	roads = 60,
	startingGold = 700,
	startingNativeMana = 900,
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
		return
		{
			zones =
			{
				{
					-- Player #1 starting zone
					id = 0,
					type = Zone.PlayerStart,
					size = zoneSize * 0.75,
					race = races[1],
					capital = calculations.capital(races[1], mapSize),
					stacks = t0Stacks,
					ruins = t0Ruins,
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
					ruins = t1Ruins1,
					mines = calculations.t1ZoneMines(races[1], 2),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					resourceMarkets = { calculations.resourceMarket(), },
					mages = calculations.getMages(mapSize),
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Player #2
					id = 2,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = t1Ruins1,
					mines = calculations.t1ZoneMines(races[2], 2),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					resourceMarkets = { calculations.resourceMarket(), },
					mages = calculations.getMages(mapSize),
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Player #2 starting zone
					id = 3,
					type = Zone.PlayerStart,
					size = zoneSize * 0.75,
					race = races[2],
					capital = calculations.capital(races[2], mapSize),
					stacks = t0Stacks,
					ruins = t0Ruins,
					mines = calculations.t0ZoneMines(races[2]),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					bags = calculations.t0ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,

				},
				{
					-- Neutral zone close to the Player #2
					id = 4,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = t1Ruins2,
					mines = calculations.t1ZoneMines(races[2], 2),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[2]),
					resourceMarkets = { calculations.resourceMarket(), },
					mages = calculations.getMages(mapSize),
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
				{
					-- Neutral zone close to the Player #1
					id = 5,
					type = Zone.Treasure,
					size = zoneSize,
					stacks = t1Stacks,
					towns = t1Towns,
					ruins = t1Ruins2,
					mines = calculations.t1ZoneMines(races[1], 2),
					merchants = calculations.getMerchants(mapSize),
					mercenaries = calculations.getT0Mercenaries(mapSize, races[1]),
					resourceMarkets = { calculations.resourceMarket(), },
					mages = calculations.getMages(mapSize),
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
					border = Border.Water,
				},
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
						calculations.ruins(t1RewardGold, 500, { Item.Banner }, t1RuinsGroupValue,
							lessWeaponSourceRaces),
						calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Wand }, t1RuinsGroupValue,
							lessWeaponSourceRaces),
						calculations.ruins(t1RewardGold, t1RewardLootValue, { Item.Jewel }, t1RuinsGroupValue,
							lessWeaponSourceRaces),
						calculations.ruins(t1RewardGold, 600, { Item.PotionPermanent }, t1RuinsGroupValue,
							lessWeaponSourceRaces),
					},
					merchants = calculations.getMerchants(mapSize),
					bags = calculations.t1ZoneBags(mapSize, zonesCount, bagOccupiedArea),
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
					guard = calculations.guard(mapSize, zonesCount, stackOccupiedArea,
						guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 1000, 1000)
				},
				{ from = 1, to = 2, guard = {} },
				{
					from = 1,
					to = 6,
					guard = calculations.guard(mapSize, zonesCount, stackOccupiedArea,
						guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 1000, 1000)
				},
				{ from = 2, to = 3, guard = {} },
				{
					from = 2,
					to = 6,
					guard = calculations.guard(mapSize, zonesCount, stackOccupiedArea,
						guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 1000, 1000)
				},
				{ from = 3, to = 4, guard = {} },
				{
					from = 3,
					to = 6,
					guard = calculations.guard(mapSize, zonesCount, stackOccupiedArea,
						guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 1000, 1000)
				},
				{ from = 4, to = 5, guard = {} },
				{
					from = 4,
					to = 6,
					guard = calculations.guard(mapSize, zonesCount, stackOccupiedArea,
						guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 1000, 1000)
				},
				{
					from = 5,
					to = 6,
					guard = calculations.guard(mapSize, zonesCount, stackOccupiedArea,
						guardGeneralValueModifier, guardLootValueModifier, guardSubraces, guardItemTypes, 1000, 1000)
				},
			},
		}
	end,
}
