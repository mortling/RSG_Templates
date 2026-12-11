package.path = '.\\Templates\\?.lua;' .. package.path
require "calculations"

local stackOccupiedArea = calculations.stackOccupiedArea

template =
{
	name = "Brawl!",
	description =
	'Each player controls six stacks with T2 units led by T1 leaders. A player who controls both towns is a winner.\nNeutrals, ruins, mages, mercenaries, mines, and bags are absent.\nRecommended timer settings:\n- Force turn mode: Enabled\n- Animation pause: On\n- Combat pause: Off\n- On elapse: End day: On, Retreat: On\n - Reset extra time: Off\n- Timetable: 1 - 1500, 2 - 10',
	minSize = 48,
	maxSize = 48,
	maxPlayers = 2,
	roads = 50,
	startingGold = 200,
	startingNativeMana = 1400,
	forest = 20,
	forbiddenUnits = {
		'g000uu0073', -- Baroness
		'g000uu0099', -- Banshee
		'g000uu0047', -- Elder
		'g000uu8012', -- Wise One
		'g000uu0022', -- Archangel
		'g000uu0006', -- Archer
		'g001uu0024', -- Living armor (soldier)
		'g000uu0011', -- Acolyte
		'g000uu0001', -- Squire
		'g000uu0008', -- Apprentice
		'g000uu0080', -- Adept
		'g000uu0093', -- Wyvern
		'g000uu0086', -- Warrior
		'g001uu0103', -- Nightmare (soldier)
		'g000uu0092', -- Werewolf
		'g000uu0078', -- Ghost
		'g001uu0101', -- Skeleton
		'g001uu0102', -- Huorn
		'g001uu0075', -- Hell Hound (soldier)
		'g001uu0076', -- Beliarch (soldier)
		'g000uu0055', -- Gargoyle
		'g000uu0052', -- Possessed
		'g000uu0062', -- Cultist
		'g000uu0057', -- Devil
		'g000uu0036', -- Dwarf
		'g000uu0026', -- Axe Thrower
		'g001uu0049', -- Roc (soldier)
		'g000uu0033', -- Травница
		'g000uu0029', -- Hill Giant
		'g000uu8025', -- Adept
		'g000uu8031', -- Spirit Maiden
		'g000uu8014', -- Centaur Lancer
		'g000uu8018', -- Scout
		'g001uu8037', -- Ent (soldier)
		'g000uu8036', -- Small Ent (soldier)
		'g000uu8027', -- Archont
		'g000uu8021', -- Bandit
		'g000uu8017', -- Centaur Savage
		'g000uu8033', -- Grove Maiden
		'g000uu8020', -- Shershen'
		'g000uu8023', -- Flamebow
		'g000uu8028', -- Theurghist
		'g000uu8024', -- Frostbow
		'g000uu0161', -- Alchemistess
		'g000uu0038', -- Veteran
		'g000uu0041', -- Mountaineer
		'g000uu0035', -- Druidess
		'g000uu0162', -- Forge Guardian
		'g000uu0028', -- Flame Thrower
		'g000uu0171', -- Doppelganger
		'g000uu0064', -- Demonologist
		'g000uu0068', -- Sorceresses
		'g000uu0054', -- Anti-Paladin
		'g000uu0085', -- Wrath
		'g000uu0091', -- Dark Lord
		'g000uu0082', -- Necromancer
		'g000uu0088', -- Skeleton Warrior
		'g000uu0174', -- Shade
		'g000uu0017', -- Abbotess
		'g000uu0154', -- Assassin
		'g000uu0003', -- Imperial Knight
		'g000uu0005', -- Inquisitor
		'g000uu0010', -- Mage
		'g000uu0153', -- Elementalist
		'g000uu0013', -- Priest
		'g000uu0018', -- Titan
		'g000uu0069', -- Fiend
		'g000uu0043', -- Yeti
		'g000uu8029', -- Griffin
		'g000uu0095', -- Death Dragon
		'g000uu0032', -- Ice Giant
		'g000uu0059', -- Moloch
		'g000uu0167', -- Onyx Gargoyle
		'g000uu0031', -- Tempest Lord
		'g000uu0014', -- Angel
		'g000uu0160', -- Archidruidess
		'g000uu0152', -- White Wizard
		'g000uu0083', -- Vampire
		'g000uu0157', -- Great Inquisitor
		'g000uu0166', -- Hell Knight
		'g000uu0040', -- Venerable Warrior
		'g000uu0015', -- Kransnyj Bogatyr’
		'g000uu0065', -- Incubus
		'g000uu0084', -- Lich
		'g000uu0163', -- Hermit
		'g000uu0066', -- Pandemonius
		'g000uu0150', -- Patriarch
		'g000uu0164', -- Wolf Lord
		'g000uu0151', -- Prophetess
		'g000uu8051', -- Brigand
		'g000uu8035', -- Sylph
		'g000uu0089', -- Skeleton Champion
		'g000uu0177', -- Death
		'g000uu8034', -- Fire Dancer
		'g000uu0173', -- Succubus
		'g000uu0178', -- Wight
		'g001uu0025', -- Golem (soldier)
		'g001uu0050', -- Valkyrie (soldier)
		'g001uu8038', -- Big Ent (soldier)
		'g000uu8030', -- Sky Lord
		'g000uu0190', -- Fenrir’s Spirit

	},
	forbiddenItems = {
		'g000ig0035', -- Эликсир острого зрения
		'g000ig4009', -- Магическое око
		'g000ig3026', -- Дубина великана
		'g000ig1029', -- Знамя наставника
		'g000ig4045', -- Трактат о торговле
		'g000ig4014', -- Книга Смерти
		'g000ig1010', -- Эльфийские сапоги
		'g000ig4052', -- Скрижаль "Хождение по лесу"
	},
	getContents = function(races, mapSize)
		return
		{
			forbiddenUnits = calculations.mergeForbiddenIfUndead(template.forbiddenUnits, races),
			zones =
			{
				{
					-- Player #1 starting zone
					id = 0,
					type = Zone.PlayerStart,
					size = calculations.zoneSize / 1.5,
					race = races[1],
					capital = calculations.capitalBrawl(races[1]),
					stacks = {
						calculations.t2RaceStacks(races[1]),
					},
					merchants = calculations.getMerchants(mapSize),
					border = Border.Closed,
				},
				{
					-- Player #2 starting zone
					id = 1,
					type = Zone.PlayerStart,
					size = calculations.zoneSize / 1.5,
					race = races[2],
					capital = calculations.capitalBrawl(races[2]),
					stacks = {
						calculations.t2RaceStacks(races[2]),
					},
					merchants = calculations.getMerchants(mapSize),
					border = Border.Closed,
				},
				{
					-- Neutral zone close to the Player #2
					id = 2,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = {
						calculations.t1RaceTowns(mapSize, 4, stackOccupiedArea, races[2]),
					},
					merchants = calculations.getMerchants(mapSize),
					border = Border.Water,
				},
				{
					-- Trainer zone
					id = 3,
					type = Zone.Treasure,
					size = calculations.zoneSize / 5,
					trainers = {
						calculations.trainer(), },
					border = Border.Open,
				},
				{
					-- Neutral zone close to the Player #1
					id = 4,
					type = Zone.Treasure,
					size = calculations.zoneSize,
					towns = {
						calculations.t1RaceTowns(mapSize, 4, stackOccupiedArea, races[1]),
					},
					merchants = calculations.getMerchants(mapSize),
					border = Border.Water,
				},
			},
			connections =
			{
				{ from = 0, to = 4, guard = {} },

				{ from = 1, to = 2, guard = {} },

				{ from = 3, to = 4, guard = {} },

				{ from = 3, to = 2, guard = {} },
			},
		}
	end,
}
