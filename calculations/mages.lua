return function(calculations)
	calculations.mages = function()
		local mageSpellsValue = calculations.partyStrengthBaseValue * calculations.mageSpellsValueModifier
		local mageSpellsValueTable = { min = mageSpellsValue, max = mageSpellsValue }
		return {
			spellTypes = {},
			value = mageSpellsValueTable,
			spellLevel = { min = 1, max = 2 },
		}
	end

	calculations.getMages = function(mapSize)
		local mage = {
			[1] = calculations.mages(),
		}
		if mapSize == 120 or mapSize == 144 then
			mage[2] = calculations.mages()
		end
		return mage
	end
end

