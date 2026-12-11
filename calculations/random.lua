local ORBS_T1 = {
	-- value ≈30-30
	'g000ig9016', 'g000ig9035', 'g000ig9037', 'g000ig9048', 'g000ig9014',
	'g000ig9007', 'g000ig9046', 'g000ig9049', 'g000ig9069',
}

local TALISMANS_T1 = {
	-- value ≈30-45
	'g000ig9107', 'g000ig9117', 'g000ig9116', 'g000ig9114', 'g000ig9173',
	'g000ig9174', 'g000ig9176', 'g000ig9175', 'g000ig9177',
}

local SCROLLS_T1 = {
	-- some T1 scrolls
	'g000ig5045', 'g000ig5030', 'g000ig5119', 'g000ig5110', 'g000ig5009', 'g000ig5007',
	'g000ig5013', 'g000ig5122', 'g000ig5121', 'g000ig5052', 'g000ig5003',
	'g000ig5064', 'g000ig5101', 'g000ig5068',
}

local ORBS_T2 = {
	-- value ≈50-90 (kept as-is, including original casing)
	'G000IG9062', 'G000IG9063', 'G000IG9023', 'G000IG9002', 'G000IG9009',
	'G000IG9025', 'G000IG9031', 'G000IG9005', 'G000IG9027', 'G000IG9003',
	'G000IG9029', 'G000IG9006', 'G000IG9030', 'G000IG9032', 'G000IG9010',
	'G000IG9028', 'G000IG9072', 'G000IG9050', 'G000IG9022', 'G000IG9033',
	'G000IG9042', 'G000IG9024', 'G000IG9018', 'G000IG9008', 'G000IG9026',
	'G000IG9053', 'G000IG9020',
}

local SCROLLS_T2 = {
	-- some T2 scrolls
	'g000ig5085', 'g000ig5123', 'g000ig5034', 'g000ig5029', 'g000ig5005',
	'g000ig5001', 'g000ig5010', 'g000ig5016', 'g000ig5011', 'g000ig5102',
	'g000ig5089', 'g000ig5069', 'g000ig5065',
}

local TALISMANS_T2 = {
	-- value ~250-450
	'g000ig9125', 'g000ig9151', 'g000ig9119', 'g000ig9118', 'g000ig9120',
	'g000ig9115',
}

local PERMA_POTIONS_START = {
	-- value ~450-600, ability-giving potions excluded intentionally
	'g000ig4037', 'g000ig4002', 'g000ig4001', 'g000ig4003', 'g000ig4004',
	'g000ig4015', 'g000ig4014', 'g000ig4045', 'g000ig0007', 'g000ig0004',
	'g000ig0035', 'g000ig0016', 'g000ig0013', 'g000ig0028', 'g000ig0010',
	'g000ig0029', 'g000ig4044',
}

local function randomFrom(list)
	return list[math.random(#list)]
end

return function(calculations)
	calculations.getT1RandomOrbs = function()
		return randomFrom(ORBS_T1)
	end

	calculations.getT1RandomTalismans = function()
		return randomFrom(TALISMANS_T1)
	end

	calculations.getT1RandomScrolls = function()
		return randomFrom(SCROLLS_T1)
	end

	calculations.getT2ZoneRandomOrbs = function()
		return randomFrom(ORBS_T2)
	end

	calculations.getT2ZoneRandomScrolls = function()
		return randomFrom(SCROLLS_T2)
	end

	calculations.getT2ZoneRandomTalismans = function()
		return randomFrom(TALISMANS_T2)
	end

	calculations.getRandomStartingPermaPotion = function()
		return randomFrom(PERMA_POTIONS_START)
	end
end
