return function(calculations)
	calculations.item = function(id, min, max)
		return { id = id, min = min, max = max }
	end

	calculations.ownerRaceToSubrace = function(race)
		local _subrace
		if race == Race.Human then
			_subrace = Subrace.Human
		elseif race == Race.Dwarf then
			_subrace = Subrace.Dwarf
		elseif race == Race.Heretic then
			_subrace = Subrace.Heretic
		elseif race == Race.Undead then
			_subrace = Subrace.Undead
		elseif race == Race.Elf then
			_subrace = Subrace.Elf
		end
		return _subrace
	end

	-- Keep in sync with Scripts/generatorSettings.lua :: forbiddenUnitsIfUndead
	calculations.forbiddenUnitsIfUndead = {
		'g000uu0176', -- Archlich
		'g000uu0175', -- Elder Vampire
		'g000uu0083', -- Vampire
		'g000uu5283', -- Vampire leader
		'g000uu0181', -- Dracolich
		'g000uu5294', -- Doomdrake leader
		'g000uu0095', -- Death dragon
		'g000uu5295', -- Death dragon leader
		'g000uu0085', -- Wraith
		'g000uu0180', -- Wyrm
		'g000uu5380', -- Wyrm leader
		'g001uu0103', -- Nightmare
		'g000uu0084', -- Lich
		'g000uu5284', -- Lich leader
		'g000uu0082', -- Necromancer
		'g000uu5282', -- Necromancer leader
		'g000uu0177', -- Death
		'g000uu0178', -- Wight
		'g001uu0104', -- Thanathos
		'g000uu0179', -- Phantom Warrior
		'g000uu0088', -- Skeleton Warrior
		'g000uu0089', -- Skeleton Champion
		'g000uu5289', -- Skeleton Champion leader
		'g000uu0174', -- Shade
		'g000uu5033' -- Ghoul
	}

	calculations.hasRace = function(races, race)
		for _, r in ipairs(races) do
			if r == race then
				return true
			end
		end
		return false
	end

	-- Copies baseForbidden and appends forbiddenUnitsIfUndead when Undead is played.
	calculations.mergeForbiddenIfUndead = function(baseForbidden, races)
		local result = {}
		if baseForbidden then
			for _, id in ipairs(baseForbidden) do
				result[#result + 1] = id
			end
		end
		if calculations.hasRace(races, Race.Undead) then
			for _, id in ipairs(calculations.forbiddenUnitsIfUndead) do
				result[#result + 1] = id
			end
		end
		return result
	end
end

