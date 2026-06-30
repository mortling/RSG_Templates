return function(calculations)
	calculations.nativeManaOnlyMines = function(race)
		local mines = {
			gold = 0,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.lifeMana = 2
		elseif race == Race.Dwarf then
			mines.runicMana = 2
		elseif race == Race.Undead then
			mines.deathMana = 2
		elseif race == Race.Heretic then
			mines.infernalMana = 2
		elseif race == Race.Elf then
			mines.groveMana = 2
		end

		return mines
	end

	-- Mines of starting zones. Only gold (2) and native mana (2)
	calculations.t0ZoneMines = function(race)
		local mines = {
			gold = 2,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.lifeMana = 2
		elseif race == Race.Dwarf then
			mines.runicMana = 2
		elseif race == Race.Undead then
			mines.deathMana = 2
		elseif race == Race.Heretic then
			mines.infernalMana = 2
		elseif race == Race.Elf then
			mines.groveMana = 2
		end

		return mines
	end

	-- Mines of the poorest zones. Only gold (1) and native mana (1)
	calculations.t0ZoneMines1 = function(race)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.lifeMana = 1
		elseif race == Race.Dwarf then
			mines.runicMana = 1
		elseif race == Race.Undead then
			mines.deathMana = 1
		elseif race == Race.Heretic then
			mines.infernalMana = 1
		elseif race == Race.Elf then
			mines.groveMana = 1
		end

		return mines
	end

	-- Mines of the nearest zones. Gold, native mana and sources that enable tier three spells according to a selected race (all kinds of mana — by 1). Quantity of sources of gold are defined on the template level
	calculations.t1ZoneMines = function(race, goldMinesQuantity)
		local mines = {
			gold = goldMinesQuantity,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.lifeMana = 1
			mines.runicMana = 1
			mines.groveMana = 1
			--mines.infernalMana = 1
		elseif race == Race.Dwarf then
			mines.runicMana = 1
			mines.lifeMana = 1
			mines.groveMana = 1
			--mines.deathMana = 1
		elseif race == Race.Undead then
			mines.deathMana = 1
			mines.infernalMana = 1
			mines.runicMana = 1
			--mines.lifeMana = 1
		elseif race == Race.Heretic then
			mines.infernalMana = 1
			mines.lifeMana = 1
			mines.deathMana = 1
			--mines.groveMana = 1
		elseif race == Race.Elf then
			mines.groveMana = 1
			mines.infernalMana = 1
			mines.deathMana = 1
			--mines.runicMana = 1
		end

		return mines
	end

	-- Mines of central zones; all types of sources shall be present regadless of races playing
	calculations.t2ZoneMines = function()
		local mines = {
			gold = 2,
			runicMana = 1,
			lifeMana = 1,
			deathMana = 1,
			groveMana = 1,
			infernalMana = 1,
		}
		return mines
	end

	-- T1 zone mines option which spawns gold and mana that is required for tier three spells of a less agressive kind
	calculations.t1ZoneMines2 = function(race)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.runicMana = 1
		elseif race == Race.Dwarf then
			mines.groveMana = 1
		elseif race == Race.Undead then
			mines.infernalMana = 1
		elseif race == Race.Heretic then
			mines.lifeMana = 1
		elseif race == Race.Elf then
			mines.deathMana = 1
		end
		return mines
	end

	-- T1 zone mines option which spawns native mana and mana that is required for tier three spells of a more agressive kind
	calculations.t1ZoneMines3 = function(race)
		local mines = {
			gold = 0,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.groveMana = 1
			mines.lifeMana = 1
		elseif race == Race.Dwarf then
			mines.lifeMana = 1
			mines.runicMana = 1
		elseif race == Race.Undead then
			mines.runicMana = 1
			mines.deathMana = 1
		elseif race == Race.Heretic then
			mines.deathMana = 1
			mines.infernalMana = 1
		elseif race == Race.Elf then
			mines.infernalMana = 1
			mines.groveMana = 1
		end
		return mines
	end

	-- T1 zone mines option which spawns gold and native mana
	calculations.t1ZoneMines4 = function(race)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.lifeMana = 1
		elseif race == Race.Dwarf then
			mines.runicMana = 1
		elseif race == Race.Undead then
			mines.deathMana = 1
		elseif race == Race.Heretic then
			mines.infernalMana = 1
		elseif race == Race.Elf then
			mines.groveMana = 1
		end
		return mines
	end

	-- T1 zone mines option which spawns gold and mana for 5th grade spells
	calculations.t1ZoneMines5 = function(race)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.deathMana = 1
		elseif race == Race.Dwarf then
			mines.infernalMana = 1
		elseif race == Race.Undead then
			mines.groveMana = 1
		elseif race == Race.Heretic then
			mines.runicMana = 1
		elseif race == Race.Elf then
			mines.lifeMana = 1
		end
		return mines
	end

	-- T1 zone mines option which spawns 1 gold and 1 native mana per each race of the three present in a scenario
	calculations.t1ZoneMines6 = function(race1, race2, race3)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race1 == Race.Human then
			mines.lifeMana = 1
		elseif race1 == Race.Dwarf then
			mines.runicMana = 1
		elseif race1 == Race.Undead then
			mines.deathMana = 1
		elseif race1 == Race.Heretic then
			mines.infernalMana = 1
		elseif race1 == Race.Elf then
			mines.groveMana = 1
		end

		if race2 == Race.Human then
			mines.lifeMana = 1
		elseif race2 == Race.Dwarf then
			mines.runicMana = 1
		elseif race2 == Race.Undead then
			mines.deathMana = 1
		elseif race2 == Race.Heretic then
			mines.infernalMana = 1
		elseif race2 == Race.Elf then
			mines.groveMana = 1
		end

		if race3 == Race.Human then
			mines.lifeMana = 1
		elseif race3 == Race.Dwarf then
			mines.runicMana = 1
		elseif race3 == Race.Undead then
			mines.deathMana = 1
		elseif race3 == Race.Heretic then
			mines.infernalMana = 1
		elseif race3 == Race.Elf then
			mines.groveMana = 1
		end
		return mines
	end

	-- T1 zone mines option which spawns 1 gold and 1 native mana per each neighbor
	calculations.t1ZoneMines7 = function(neighbor1, neighbor2)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if neighbor1 == Race.Human then
			mines.lifeMana = 1
		elseif neighbor1 == Race.Dwarf then
			mines.runicMana = 1
		elseif neighbor1 == Race.Undead then
			mines.deathMana = 1
		elseif neighbor1 == Race.Heretic then
			mines.infernalMana = 1
		elseif neighbor1 == Race.Elf then
			mines.groveMana = 1
		end

		if neighbor2 == Race.Human then
			mines.lifeMana = 1
		elseif neighbor2 == Race.Dwarf then
			mines.runicMana = 1
		elseif neighbor2 == Race.Undead then
			mines.deathMana = 1
		elseif neighbor2 == Race.Heretic then
			mines.infernalMana = 1
		elseif neighbor2 == Race.Elf then
			mines.groveMana = 1
		end
		return mines
	end

	-- Spawns gold, native mana and a source for tier-four spells
	calculations.t2ZoneMines2 = function(race)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.infernalMana = 1
			mines.lifeMana = 1
		elseif race == Race.Dwarf then
			mines.deathMana = 1
			mines.runicMana = 1
		elseif race == Race.Undead then
			mines.lifeMana = 1
			mines.deathMana = 1
		elseif race == Race.Heretic then
			mines.groveMana = 1
			mines.infernalMana = 1
		elseif race == Race.Elf then
			mines.runicMana = 1
			mines.groveMana = 1
		end
		return mines
	end

	-- Spawns gold, native mana and a source for tier-five spells
	calculations.t3ZoneMines = function(race)
		local mines = {
			gold = 1,
			runicMana = 0,
			lifeMana = 0,
			deathMana = 0,
			groveMana = 0,
			infernalMana = 0,
		}
		if race == Race.Human then
			mines.deathMana = 1
			mines.lifeMana = 1
		elseif race == Race.Dwarf then
			mines.infernalMana = 1
			mines.runicMana = 1
		elseif race == Race.Undead then
			mines.groveMana = 1
			mines.deathMana = 1
		elseif race == Race.Heretic then
			mines.runicMana = 1
			mines.infernalMana = 1
		elseif race == Race.Elf then
			mines.lifeMana = 1
			mines.groveMana = 1
		end
		return mines
	end
end
