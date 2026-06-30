return function(calculations)
	calculations.merchants = function(mapSize, zonesCount, stackOccupiedArea, tier)
		local itemsValueModifier
		if tier == 0 then
			itemsValueModifier = calculations.t0ZoneMerchantsItemsValueModifier
		elseif tier == 1 then
			itemsValueModifier = calculations.t1ZoneMerchantsItemsValueModifier
		else
			itemsValueModifier = calculations.t0ZoneMerchantsItemsValueModifier
		end

		local v = calculations.lootBaseValue * calculations.stacksCount(mapSize, zonesCount, stackOccupiedArea) *
			itemsValueModifier / 5

		local merchant = {
			goods = {
				itemTypes = { Item.Armor, Item.Jewel, Item.Weapon, Item.Banner, Item.PotionBoost, Item.PotionHeal, Item.PotionPermanent, Item.PotionRevive, Item.Wand, Item.Orb, Item.Talisman, Item.TravelItem },
				value = { min = v, max = v },
				itemValue = { min = calculations.lootBaseValue, max = calculations.lootBaseValue * itemsValueModifier },
				items = {},
			},
		}

		for i = 1, 14 do
			table.insert(merchant.goods.items, calculations.item(calculations.getT1RandomScrolls(), 1, 1))
		end
		table.insert(merchant.goods.items, { id = "g000ig0001", min = 5, max = 6 })
		table.insert(merchant.goods.items, { id = "g000ig0006", min = 8, max = 9 })
		return merchant
	end

	calculations.getMerchants = function(mapSize, tier)
		local merchant = {
			[1] = calculations.merchants(mapSize, calculations.zonesCount, calculations.stackOccupiedArea, tier),
			[2] = calculations.merchants(mapSize, calculations.zonesCount, calculations.stackOccupiedArea, tier),
		}
		if mapSize == 120 or mapSize == 144 then
			merchant[3] = calculations.merchants(mapSize, calculations.zonesCount, calculations.stackOccupiedArea, tier)
		end
		return merchant
	end
end

