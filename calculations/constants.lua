return {
	-- Template variables
	-- Size of from zone in conventional units. In this template pack all zones have the same size (which also alleviates some of further calculations)
	zoneSize = 100,

	-- Default amount of zones, to be changed individually by each particular template in a pack
	zonesCount = 1,

	-- Zone of the given count of cells is expected to be occupied by at least one stack
	stackOccupiedArea = 40,

	-- Default value of from stack in xp_killed. 100 allows to select usual Wolfs and Orcs as leaders
	partyStrengthBaseValue = 100,

	-- Default average value of loot that belong to a single party. 50 is the price of the cheapest item in the mod
	lootBaseValue = 50,

	-- Value modifier for starting zone stacks
	t0ZoneLootModifier = 2,
	-- Value modifier for the first closest zones to starting zones stacks
	t1ZoneLootModifier = 4,
	-- Value modifier for the second closest zones to starting zones stacks
	t2ZoneLootModifier = 8,
	-- Value modifier for the third closest zones to starting zones stacks
	t3ZoneLootModifier = 16,
	-- Value modifier for the fourth closest zones to starting zones stacks
	t4ZoneLootModifier = 32,

	-- Similar value modifiers but for more powerful parties
	t2ZoneBossStacksValueModifier = 27,
	t2ZoneBossStacksLootModifier = 54,

	-- Value modifier for loot in towns
	townLootModifier = 6,

	-- Value modifier for merchants with cheapest good
	t0ZoneMerchantsItemsValueModifier = 8,

	-- Value modifier for merchants with cheapest good
	t1ZoneMerchantsItemsValueModifier = 12,

	-- Value modifier for starting zone bags
	t0ZoneBagsItemsValueModifier = 2.1,
	-- Value modifier for the first closest zones to starting zones bags
	t1ZoneBagsItemsValueModifier = 3.1,
	-- Value modifier for the second closest zones to starting zones bags
	t2ZoneBagsItemsValueModifier = 4.1,
	-- Value modifier for the second closest zones to starting zones bags
	t3ZoneBagsItemsValueModifier = 5.1,

	-- Zone of the given value shall be occupied by at least one bag
	bagOccupiedArea = 60,

	-- Value modifier for spells for every mage merchant
	mageSpellsValueModifier = 16,

	-- subrace types collections
	-- for 300 value groups
	lessWeaponSource = { Subrace.Human, Subrace.Heretic, Subrace.Dwarf, Subrace.Elf, Subrace.Neutral, Subrace.NeutralElf, Subrace.NeutralWater, Subrace.NeutralBarbarian },
	-- for 900 value groups
	antiWerevolf = { Subrace.Heretic, Subrace.Elf, Subrace.Neutral, Subrace.NeutralElf },

	-- item types collections
	restAndValuable = { Item.PotionHeal, Item.Valuable, Item.PotionRevive },
	restAndBoost = { Item.PotionHeal, Item.PotionBoost, Item.PotionRevive },
}
