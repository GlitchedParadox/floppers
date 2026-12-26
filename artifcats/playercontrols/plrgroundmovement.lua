local playerdata = require("controlsfolder/playercontrols/Playerdata")
local fishbones = require("controlsfolder/playercontrols/fishbones")

local groundmovementscript = {}

local air_gravity = 2.2
local shimmy_force = 12
local max_tilt_deg = 40
local tilt_speed = 8
local curl_amount = 0.25
local curl_speed = 10.0

local armature = nil
local skeleton = nil
local current_curl = 0.0
local current_tilt = 0.0

function groundmovementscript.init(player)
	armature = player:find_child("Armature", true, false)
	skeleton = player:find_child("Skeleton3D", true, false)
end

function groundmovementscript.update(player, delta)

	if playerdata.current_state ~= "inair" then return end

	fishbones.set_enabled(true)

end

return groundmovementscript
