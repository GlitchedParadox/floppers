local playerdata = {
	current_state = "paused", -- "inair", "inwater", or "paused"
	is_frozen = false,        -- Used by cutscenes to trigger "paused"
	stored_momentum = 0.0,    -- Banked dive speed for your water-exit slingshot
	submersion_percent = 0.0, -- 0.0 to 1.0 submersion depth
	health = 100,             -- Used by plrhealthbar.lua
	max_health = 100,
	air = 100.0,              -- Used by plrremainingairbar.lua
	max_air = 100.0,
	momentum_decay = 4,
	waterresistance = 4,
	airresistance = 1,
	weight = 1,
}


function playerdata.init()
end


return playerdata
