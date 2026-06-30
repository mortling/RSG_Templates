return function(calculations)
	calculations.neutralMercenaries = function()
		return {
			value = { min = 0, max = 0 },
			units = {
				{ id = 'g000uu5038', level = 1, unique = false },
				{ id = 'g000uu5040', level = 1, unique = false },
				{ id = 'g000uu5039', level = 1, unique = false },
				{ id = 'g000uu5031', level = 1, unique = false },
				{ id = 'g000uu5011', level = 1, unique = false },
				{ id = 'g000uu5007', level = 1, unique = false },
				{ id = 'g000uu5003', level = 1, unique = false },
				{ id = 'g000uu5005', level = 1, unique = false },
				{ id = 'g000uu6113', level = 1, unique = false },
				{ id = 'g000uu5013', level = 1, unique = false },
				{ id = 'g000uu5012', level = 1, unique = false },
				{ id = 'g000uu6106', level = 1, unique = false },
				{ id = 'g000uu8048', level = 1, unique = false },
				{ id = 'g000uu8045', level = 1, unique = false },
				{ id = 'g000uu5028', level = 1, unique = false },
				{ id = 'g000uu5026', level = 1, unique = false },
				{ id = 'g000uu5024', level = 1, unique = false },
				{ id = 'g000uu8003', level = 1, unique = false },
				{ id = 'g000uu8006', level = 1, unique = false },
				{ id = 'g000uu8044', level = 1, unique = false },
				{ id = 'g000uu8042', level = 1, unique = false },
				{ id = 'g000uu5033', level = 1, unique = false },
				{ id = 'g000uu6108', level = 1, unique = false },
				{ id = 'g000uu6121', level = 1, unique = false },
				{ id = 'g000uu8046', level = 1, unique = false },
				{ id = 'g000uu6103', level = 1, unique = false },
			},
		}
	end

	calculations.getT0ZoneRecruits = function(race)
		local r = {
			[1] = { id = 'g000uu5039', level = 1, unique = false },
			[2] = { id = 'g000uu5013', level = 1, unique = false },
			[3] = { id = 'g000uu5003', level = 1, unique = false },
			[4] = { id = 'g000uu5007', level = 1, unique = false },
			[5] = { id = 'g000uu5005', level = 1, unique = false },
		}
		if race == Race.Human then
			r[6] = { id = 'g000uu0002', level = 2, unique = false }
			r[7] = { id = 'g000uu0004', level = 2, unique = false }
			r[8] = { id = 'g000uu0009', level = 2, unique = false }
			r[9] = { id = 'g000uu0012', level = 2, unique = false }
			r[10] = { id = 'g000uu0016', level = 2, unique = false }
			r[11] = { id = 'g000uu0007', level = 2, unique = false }
		elseif race == Race.Dwarf then
			r[6] = { id = 'g000uu0027', level = 2, unique = false }
			r[7] = { id = 'g000uu0037', level = 2, unique = false }
			r[8] = { id = 'g000uu0030', level = 2, unique = false }
			r[9] = { id = 'g000uu0034', level = 2, unique = false }
		elseif race == Race.Heretic then
			r[6] = { id = 'g000uu0053', level = 2, unique = false }
			r[7] = { id = 'g000uu0067', level = 2, unique = false }
			r[8] = { id = 'g000uu0058', level = 2, unique = false }
			r[9] = { id = 'g000uu0056', level = 2, unique = false }
			r[10] = { id = 'g000uu0063', level = 2, unique = false }
		elseif race == Race.Undead then
			r[6] = { id = 'g000uu0094', level = 2, unique = false }
			r[7] = { id = 'g000uu0087', level = 2, unique = false }
			r[8] = { id = 'g000uu0079', level = 2, unique = false }
			r[9] = { id = 'g000uu0090', level = 2, unique = false }
			r[10] = { id = 'g000uu0081', level = 2, unique = false }
		elseif race == Race.Elf then
			r[6] = { id = 'g000uu8015', level = 2, unique = false }
			r[7] = { id = 'g000uu8016', level = 2, unique = false }
			r[8] = { id = 'g000uu8032', level = 2, unique = false }
			r[9] = { id = 'g000uu8019', level = 2, unique = false }
			r[10] = { id = 'g000uu8022', level = 2, unique = false }
			r[11] = { id = 'g000uu8026', level = 2, unique = false }
		end
		return r
	end

	calculations.t0ZoneMercenaries = function(race)
		return {
			value = { min = 0, max = 0 },
			units = calculations.getT0ZoneRecruits(race),
		}
	end

	calculations.getT0Mercenaries = function(mapSize, race)
		local mercenaries = { [1] = calculations.t0ZoneMercenaries(race) }
		if mapSize >= 120 then
			mercenaries[2] = calculations.t0ZoneMercenaries(race)
		end
		return mercenaries
	end
end

