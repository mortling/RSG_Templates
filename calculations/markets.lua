return function(calculations)
	calculations.trainer = function()
		return {}
	end

	calculations.resourceMarket = function()
		return {
			stock = {
				{ resource = Resource.Gold, value = { min = 1000, max = 1500 } },
				{ resource = Resource.LifeMana, value = { min = 500, max = 750 } },
				{ resource = Resource.RunicMana, value = { min = 500, max = 750 } },
				{ resource = Resource.InfernalMana, value = { min = 500, max = 750 } },
				{ resource = Resource.DeathMana, value = { min = 500, max = 750 } },
				{ resource = Resource.GroveMana, value = { min = 500, max = 750 } },
			},
		}
	end

	calculations.banMoveAbilityItems = function(races)
		local banHammer = false
		if races[1] == Race.Heretic or races[2] == Race.Heretic then
			banHammer = true
		end
		if banHammer then
			return { 'g000ig4052', 'g000ig5022', 'g000ig6043', 'g000ig1010' }
		end
		return nil
	end
end

