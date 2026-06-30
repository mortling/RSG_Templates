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
end

