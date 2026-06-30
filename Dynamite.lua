package.path = '.\\Templates\\?.lua;.\\Templates\\Bans\\?.lua;' .. package.path

require "calculations"
require "Bans.Wands_Ban_List"

local stackOccupiedArea = 49
local zonesCount = 9
-- Modifiers and counters
local t0StacksGroupsCount = 3
local t1StacksGroupsCount = 1
local t2StacksGroupsCount = 1
local t3StacksGroupsCount = 1
local t0stacksGreenskinsValueModifier = 0.95
local t0stacksAnimalValueModifier = 0.9
local t1StacksGeneralValueModifier = 3
local t2StacksGeneralValueModifier = 9
local t3StacksGeneralValueModifier = 27
local t4StacksGeneralValueModifier = 50
local t0StacksLootValueModifier = calculations.t0ZoneLootModifier
local t1StacksLootValueModifier = calculations.t1ZoneLootModifier
local t2StacksLootValueModifier = calculations.t2ZoneLootModifier
local t3StacksLootValueModifier = calculations.t3ZoneLootModifier
local t4StacksLootValueModifier = calculations.t4ZoneLootModifier
local t0StacksMinItemValue = 50
local t0StacksMaxItemValue = 250
local t1StacksMinItemValue = 100
local t1StacksMaxItemValue = 250
local t2StacksMinItemValue = 200
local t2StacksMaxItemValue = 400
local t3StacksMinItemValue = 200
local t3StacksMaxItemValue = 700
local t1TownPartyValueModifier = 4
local t2TownPartyValueModifier = 14
local t3TownPartyValueModifier = 41

-- Subrace collections used in this template
local greenskin = { Subrace.NeutralGreenskin }
local animal = { Subrace.NeutralWolf }
local antiWerevolf = calculations.antiWerevolf
local lessWeaponSourceRaces = calculations.lessWeaponSource
local reliableRaces = { Subrace.Human, Subrace.Heretic, Subrace.Neutral, Subrace
    .Elf, Subrace.NeutralMarsh }
local ruinsReliableRaces = { Subrace.NeutralElf, Subrace.Human, Subrace.Elf, Subrace.NeutralMarsh, Subrace.NeutralDragon }
local strongest = { Subrace.NeutralElf, Subrace.NeutralDragon, Subrace.NeutralMarsh }
local strongestGarrison = { Subrace.NeutralElf, Subrace.NeutralDragon, Subrace.Human, Subrace.Greenskin, Subrace.NeutralHuman, Subrace.Elf }

-- Item types collections used in this template
local weapon = { Item.Weapon }
local armor = { Item.Armor }
local jewel = { Item.Jewel }
local orb = { Item.Orb }
local potionBoost = { Item.PotionBoost }
local potionPermanent = { Item.PotionPermanent }
local boots = { Item.TravelItem }
local perma = { Item.PotionPermanent }
local wand = { Item.Wand }
local talisman = { Item.Talisman }
local banner = { Item.Banner }
local t4GuardLoot = { Item.Banner, Item.Weapon, Item.PotionPermanent, Item.Orb, Item.Talisman }
local restAndValuable = calculations.restAndValuable
local restAndBoost = calculations.restAndBoost
local t1TownItemTypesParty = { Item.Banner, Item.PotionBoost }
local t1TownItemTypesGarrison = { Item.PotionPermanent, Item.Talisman, Item.Weapon }
local t2TownItemTypesParty = { Item.Talisman, Item.PotionPermanent }
local t2TownItemTypesGarrison = { Item.Weapon, Item.Jewel }
local t3TownItemTypesParty = { Item.Banner, Item.PotionPermanent, Item.Orb }
local t3TownItemTypesGarrison = { Item.Weapon, Item.Talisman, Item.Orb }

-- Ruins-specific variables
local t0RewardGold = 100
local t1RewardGold = 300
local t2RewardGold = 900
local t3RewardGold = 2700
local t0RewardLootValue = 300
local t1RewardLootValue = 420
local t2RewardLootValue = 750
local t3RewardLootValue = 1200
local t0RuinsGroupValue = 100
local t1RuinsGroupValue = 300
local t2RuinsGroupValue = 900
local t3RuinsGroupValue = 2700

-- Ruins sets by tier
local t0Ruins = {
    calculations.ruins(t0RewardGold, t0RewardLootValue, weapon, t0RuinsGroupValue, anySubrace),
    calculations.ruins(t0RewardGold, t0RewardLootValue, jewel, t0RuinsGroupValue, greenskin),
    calculations.ruins(t0RewardGold, t0RewardLootValue, boots, t0RuinsGroupValue, anySubrace),
}
local t1Ruins = {
    calculations.ruins(t1RewardGold, t1RewardLootValue, weapon, t1RuinsGroupValue, lessWeaponSourceRaces),
    calculations.ruins(t1RewardGold, t1RewardLootValue, jewel, t1RuinsGroupValue, lessWeaponSourceRaces),
    calculations.ruins(t1RewardGold, t1RewardLootValue, orb, t1RuinsGroupValue, lessWeaponSourceRaces),
}
local t2Ruins = {
    calculations.ruins(t2RewardGold, t2RewardLootValue, weapon, t2RuinsGroupValue, antiWerevolf),
    calculations.ruins(t2RewardGold, t2RewardLootValue, perma, t2RuinsGroupValue, antiWerevolf),
    calculations.ruins(t2RewardGold, t2RewardLootValue, talisman, t2RuinsGroupValue, antiWerevolf),
}
local t3Ruins = {
    calculations.ruins(t3RewardGold, t3RewardLootValue, weapon, t3RuinsGroupValue, ruinsReliableRaces),
    calculations.ruins(t3RewardGold, t3RewardLootValue, banner, t3RuinsGroupValue, ruinsReliableRaces),
    calculations.ruins(t3RewardGold, t3RewardLootValue, wand, t3RuinsGroupValue, ruinsReliableRaces),
}

template =
{
    name = "Dynamite",
    description =
    'Template for 2 opponents. Microplay only. Zones and their connections make a "snake" where both players move from their capitals towards each other. Zones are closed and have strong guards.\nAmount of sources is moderate. Significant quantity of gold can be gained by ambushing ruins. There are no trainers and mercenaries.\nGameplay rewards farming since the overall xp_killed on a map is high. Merchants provide goods up to 600 gold per item.\nPlease avoid exploiting a guard gap defect if such occurs.',
    minSize = 72,
    maxSize = 72,
    maxPlayers = 2,
    roads = 50,
    startingGold = 300,
    startingNativeMana = 425,
    forest = 50,
    forbiddenUnits = {
        -- Race leaders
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
        -- Neutral Elf Leaders under 150 xp_killed
        'g000uu5111', -- Дикий Кентавр
        'g000uu8115', -- Кентавр Латник
        'g000uu8116', -- Кентавр Странник
        'g000uu5105', -- Лесной эльф
        'g000uu8106', -- Мольфар
        'g000uu8119', -- Охотник
        -- Greenskin Leaders under 80 xp_killed
        'g000uu5117', -- Гоблин
        -- NeutralHuman Leaders under 190 xp_killed
        'g000uu5103', -- Копейщик
        'g000uu5101', -- Крестьянин
        'g000uu5201', -- Сквайр
        'g000uu6008', -- Феодал
        'g000uu5218', -- Titan
        -- NeutralHuman units under 140 xp_killed
        'g000uu5003', -- Копейщик
        'g000uu5001', -- Крестьянин
        'g000uu5002', -- Ополченец
        -- Empire units under 170 xp_killed
        'g000uu0009', -- Волшебник
        'g000uu0006', -- Лучник
        'g000uu0012', -- Жрец
        'g000uu0016', -- Монахиня
        'g001uu0024', -- Оживший доспех
        'g000uu0008', -- Ученик
        'g000uu0001', -- Сквайр
        'g000uu0002', -- Knight
        'g000uu0007', -- Ranger
        'g000uu0011', -- Acolyte
        'g000uu0004', -- Witch Hunter
        -- Alliance units under 170 xp_killed
        'g000uu8025', -- Adept
        'g000uu8031', -- Spirit Maiden
        'g000uu8014', -- Centaur Lancer
        'g000uu8015', -- Centaur Plater
        'g000uu8016', -- Centaur Strider
        'g000uu8032', -- Oracle
        'g000uu8019', -- Hunter
        'g000uu8018', -- Scout
        'g000uu8022', -- Sentry
        'g000uu8026', -- Chaneller
        'g000uu8036', -- Small Ent
        -- Neutral Elf units under 120 xp_killed
        'g000uu5011', -- Wild Centaur
        'g000uu5005', -- Forest Elf
        'g000uu5009', -- Elf Tracker
        -- Neutral Elf leaders under 120 xp_killed
        'g000uu8119', -- Hunter
        'g000uu5111', -- Wild Centaur
        'g000uu5105', -- Forest Elf
        'g000uu8115', -- Centaur Plater
        'g000uu8116', -- Centaur Strider
        -- Supportive units that have relatively too high rating
        'g000uu5006', -- Elf-oracle
        -- Dwarf units under 170 xp_killed
        'g000uu0029', -- Hill Giant
        'g000uu0027', -- Arbalest
        'g000uu0037', -- Warrior
        'g000uu0036', -- Dwarf
        'g000uu0026', -- Axe Thrower
        'g000uu0033', -- Novice
        -- Heretic units under 170 xp_killed
        'g001uu0076', -- Beliarch
        'g000uu0053', -- Bezerker
        'g000uu0055', -- Gargoyle
        'g000uu0058', -- Demon
        'g000uu0069', -- Fiend
        'g000uu0052', -- Possessed
        'g000uu0062', -- Cultist
        'g000uu0063', -- Sorcerer
        'g000uu0057', -- Devil
        -- Neutral leaders under 330 xp_killed
        'g000uu5227', -- Arbalest
        'g000uu5253', -- Bezerker
        'g000uu5236', -- Dwarf
        'g000uu5131', -- Headhunter
        'g000uu5230', -- Rock Giant
        'g000uu5258', -- Demon
        'g000uu5264', -- Demonologist
        'g000uu6012', -- Wild Giant
        'g000uu5294', -- Doomdrake
        'g000uu5287', -- Zombie
        'g000uu5282', -- Necromancer
        'g000uu5292', -- Werewolf
        'g000uu6006', -- Princess-Warrior
        'g000uu5130', -- Brigand
        'g000uu6020', -- Recruit
        'g000uu6001', -- Relict
        'g000uu5262', -- Cultist
        'g000uu8144', -- Dark Elf Ghast
        'g000uu8107', -- Dark Elf Harbinger
        'g000uu8141', -- Dark Elf Butcher
        'g000uu8142', -- Dark Elf Archer
        'g000uu8143', -- Dark Elf Mage
        'g000uu6021', -- Slayer
        'g000uu5229', -- Hill Giant
        'g000uu6009', -- Spellweaveress
        'g000uu6003', -- Air Elemental
        'g000uu5124', -- Lizard-Man
        -- Big neutrals with relatively low value (<400)
        'g000uu6112', -- Wild Giant
        'g000uu6012', -- Wild Giant Leader
        'g000uu5004', -- Wild Griffin 
        'g000uu8047', -- Cyclops
        'g000uu5016', -- Troll
        'g000uu5015', -- Ogre
        -- The weakest dragon (Green)
        'g000uu5023',
        'g000uu5123',
        -- Moderate-strength dragon leaders
        'g000uu5120', -- White Dragon
        'g000uu5121', -- Blue Dragon
        -- High-strength dragon soldiers
        'g000uu5019', -- Red Dragon
        'g000uu5022', -- Black Dragon
        -- Too strong leaders that take 2/3 and more value of a group
        'g000uu5356', -- Паладин
        'g000uu5010', -- Wild Skylord
        -- Supports that are not supposed to accompany strong units within squads worth 2700 xp_killed
        'g000uu0034', -- Посвященная
    },
    forbiddenItems = {
        table.unpack(wandsBanList),
        'g000ig1021', -- Rejuvenation Banner
        'g000ig1017', -- Banner of Health
        'g000ig1031', -- Commander’s Banner
        -- Sea Faring Items
        'g000ig6047',
        'g000ig5027',
        'g000ig4053',
        'g000ig4038', -- Эликсир Астерота
        'g000ig9111', -- Талисман Верховного вампира
        -- Relics that are useless when there is no macro
        'g000ig4010', -- Жезл Власти
        'g000ig3022', -- Лютня очарования (реликвия)
        'g000ig4009', -- Магическое око (реликвия)
        'g000ig4027', -- Ожерелье смелости (реликвия)
        'g000ig4035', -- Пектораль вождя варваров (реликвия)
        'g000ig4028', -- Трофей (реликвия)
        -- Other low-impact items
        'g000ig9138', -- Талисман Демона
        'g000ig9136', -- Талисман Холмового Великана
        'g000ig6132', -- Посох "Острый глаз"
        'g000ig5121', -- Свиток "Острый глаз"
        'g000ig9134', -- Талисман Морского Змея
        'g000ig9150', -- Талисман Тролля
        -- Potions that have a low chance to be useful when there is no macro
        'g000ig4043', -- Большой элискир бдительности
        'g000ig4041', -- Малый элискир бдительности
        'g000ig4042', -- Элискир бдительности
        'g000ig0038', -- Большой эликсир наблюдательности
		'g000ig0036', -- Малый эликсир наблюдательности
		'g000ig0037', -- Эликсир наблюдательности
        'g000ig4044', -- Элискир чистоты
        'g000ig0035', -- Эликсир острого зрения
        -- Would be imba on this template
        'g000ig2007', -- Ржавые кандалы
    },
    getContents = function(races, mapSize)
        -- Towns by tier
        local t1Towns = {
            calculations.t1Town(mapSize, zonesCount, stackOccupiedArea,
            t1TownPartyValueModifier, lessWeaponSourceRaces, lessWeaponSourceRaces, t1TownItemTypesParty, t1TownItemTypesGarrison),
        }
        local t2Towns = {
            calculations.t2Town(mapSize, zonesCount, stackOccupiedArea,
            t2TownPartyValueModifier, antiWerevolf, antiWerevolf, t2TownItemTypesParty, t2TownItemTypesGarrison, 3),
        }
        local t3Towns = {
            calculations.t3Town(mapSize, zonesCount, stackOccupiedArea,
            t3TownPartyValueModifier, strongest, strongestGarrison, t3TownItemTypesParty, t3TownItemTypesGarrison, 5),
        }
        
        -- Stacks sets by tier
        local t0Stacks = {
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t0StacksGroupsCount,
                t0stacksGreenskinsValueModifier, greenskin, restAndValuable, t0StacksLootValueModifier, t0StacksMinItemValue, t0StacksMaxItemValue),
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t0StacksGroupsCount,
                t0stacksAnimalValueModifier, animal, restAndValuable, t0StacksLootValueModifier, t0StacksMinItemValue, t0StacksMaxItemValue),
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t0StacksGroupsCount,
                1, anySubrace, restAndValuable, t0StacksLootValueModifier, t0StacksMinItemValue, t0StacksMaxItemValue),
        }
        local t1Stacks = {
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t1StacksGroupsCount,
                t1StacksGeneralValueModifier, lessWeaponSourceRaces, restAndBoost, t1StacksLootValueModifier, t1StacksMinItemValue, t1StacksMaxItemValue),
        }
        local t2Stacks = {
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t2StacksGroupsCount,
                t2StacksGeneralValueModifier, antiWerevolf, restAndBoost, t2StacksLootValueModifier, t2StacksMinItemValue, t2StacksMaxItemValue),
        }
        local t3Stacks = {
            calculations.stacks(mapSize, zonesCount, stackOccupiedArea, t3StacksGroupsCount,
                t3StacksGeneralValueModifier, reliableRaces, restAndBoost, t3StacksLootValueModifier, t3StacksMinItemValue, t3StacksMaxItemValue),
        }
        -- Guards
        local firstGuard = calculations.guard(mapSize, zonesCount, stackOccupiedArea, t1StacksGeneralValueModifier, t1StacksLootValueModifier, lessWeaponSourceRaces, talisman, 300, 400)

        local secondGuard = calculations.guard(mapSize, zonesCount, stackOccupiedArea, t2StacksGeneralValueModifier, t2StacksLootValueModifier, antiWerevolf, armor, 625, 625)
        
        local thirdGuard = calculations.guard(mapSize, zonesCount, stackOccupiedArea, t3StacksGeneralValueModifier, t3StacksLootValueModifier, reliableRaces, banner, 1000, 1000)

        -- local fourthGuard = calculations.guard(mapSize, zonesCount, stackOccupiedArea, t4StacksGeneralValueModifier, t4StacksLootValueModifier, dragon, t4GuardLoot, 1001, 3200)
        return
        {
            zones =
            {
                {
                    -- Player #1 starting zone
                    id = 0,
                    type = Zone.PlayerStart,
                    size = calculations.zoneSize * 0.75,
                    race = races[1],
                    capital = calculations.capital(races[1], mapSize),
                    stacks = t0Stacks,
                    ruins = t0Ruins,
                    merchants = calculations.getMerchants(mapSize),
                    mines = calculations.t0ZoneMines1(races[1]),
                    bags = calculations.t0ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
                {
                    -- t1 neutral zone close to Player #1
                    id = 1,
                    type = Zone.Treasure,
                    size = calculations.zoneSize,
                    stacks = t1Stacks,
                    towns = t1Towns,
                    ruins = t1Ruins,
                    mines = calculations.t1ZoneMines(races[1], 2),
                    merchants = calculations.getMerchants(mapSize),
                    resourceMarkets = { calculations.resourceMarket(), },
                    bags = calculations.t1ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
                {
                    -- t2 neutral zone close to Player #1
                    id = 2,
                    type = Zone.Treasure,
                    size = calculations.zoneSize,
                    stacks = t2Stacks,
                    towns = t2Towns,
                    ruins = t2Ruins,
                    mines = calculations.t2ZoneMines2(races[1]),
                    merchants = calculations.getMerchants(mapSize, 1),
                    resourceMarkets = { calculations.resourceMarket(), },
                    mages = calculations.getMages(mapSize),
                    bags = calculations.t2ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
                {
                    -- central zone
                    id = 3,
                    type = Zone.Treasure,
                    size = calculations.zoneSize * 2,
                    stacks = t3Stacks,
                    towns = t3Towns,
                    ruins = t3Ruins,
                    mines = calculations.t2ZoneMines(),
                    merchants = calculations.getMerchants(mapSize, 1),
                    resourceMarkets = { calculations.resourceMarket(), },
                    bags = calculations.t3ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
                {
                    -- t2 neutral zone close to Player #2
                    id = 4,
                    type = Zone.Treasure,
                    size = calculations.zoneSize,
                    stacks = t2Stacks,
                    towns = t2Towns,
                    ruins = t2Ruins,
                    mines = calculations.t2ZoneMines2(races[2]),
                    merchants = calculations.getMerchants(mapSize, 1),
                    resourceMarkets = { calculations.resourceMarket(), },
                    mages = calculations.getMages(mapSize),
                    bags = calculations.t2ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
                {
                    -- t1 neutral zone close to Player #2
                    id = 5,
                    type = Zone.Treasure,
                    size = calculations.zoneSize,
                    stacks = t1Stacks,
                    towns = t1Towns,
                    ruins = t1Ruins,
                    mines = calculations.t1ZoneMines(races[2], 2),
                    merchants = calculations.getMerchants(mapSize),
                    resourceMarkets = { calculations.resourceMarket(), },
                    bags = calculations.t1ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
                {
                    -- Player #2 starting zone
                    id = 6,
                    type = Zone.PlayerStart,
                    size = calculations.zoneSize * 0.75,
                    race = races[2],
                    capital = calculations.capital(races[2], mapSize),
                    stacks = t0Stacks,
                    ruins = t0Ruins,
                    merchants = calculations.getMerchants(mapSize),
                    mines = calculations.t0ZoneMines1(races[2]),
                    bags = calculations.t0ZoneBags(mapSize, zonesCount, calculations.bagOccupiedArea),
                    border = Border.Closed,
                },
            },
            connections =
            {
                { from = 0, to = 1, guard = firstGuard },
                { from = 1, to = 2, guard = secondGuard },
                { from = 2, to = 3, guard = thirdGuard },
                { from = 3, to = 4, guard = thirdGuard },
                { from = 4, to = 5, guard = secondGuard },
                { from = 5, to = 6, guard = firstGuard },
            },
        }
    end,
}
