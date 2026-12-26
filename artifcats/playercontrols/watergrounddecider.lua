local inwatermovementscript = require("controlsfolder/playercontrols/plrinwatermovement")
local notinwatermovementscript = require("controlsfolder/playercontrols/plrgroundmovement")
local statemachine = require("modules/Statemachine")
local playerdata = require("controlsfolder/playercontrols/Playerdata")
local fishbones = require("controlsfolder/playercontrols/fishbones")

local isfronzen = false --this is used to freeze the character during cutscenes
local requiredwaterpercentage  = 0.50
local Waterboost = 28.0

local momentum_decay = 0

local player_ref = nil

local current_state = "inair" -- other states are "inwater", "paused"
local fish_radius = 0.5
local active_water_area = nil

local myStates = {
	{
		name = "paused",
		enter = function(old_state)
			print("Entered IDLE from: " .. tostring(old_state))
			if player_ref then
				player_ref.gravity_scale = 0
				player_ref.linear_velocity = Vector3.ZERO
			end
			fishbones.set_enabled(false)
			return true -- MUST return true, otherwise Goto() cancels!
		end,
		completed = function()
			print("Finished paused")
		end
	},
	{
		name = "inair",
		enter = function(old_state)
			print("Started OnLand from: " .. tostring(old_state))
			if old_state == "inwater" and player_ref and player_ref.linear_velocity.y > 0 then
				local total_boost = Waterboost + playerdata.stored_momentum
				player_ref.linear_velocity = player_ref.linear_velocity
				playerdata.stored_momentum = playerdata.stored_momentum * 0.7
			end
			fishbones.set_enabled(true)
			return true
		end,
		completed = function()
			print("Stopped inair")
		end
	},
	{
		name = "inwater",
		enter = function(old_state)
			print("Started InWater from: " .. tostring(old_state))
			fishbones.set_enabled(false)
			return true
			
		end,
		completed = function()
			print("Stopped InWater")
		end
	},
}

-- 2. Create the machine and load the states
local fsm = statemachine.new()
fsm:DefineStates(myStates)


local fish_radius = 0.5
local active_water_area = nil

local watergroundeceider = {}

function watergroundeceider.init(player)
	player_ref = player
	inwatermovementscript.init(player)
	notinwatermovementscript.init(player)

	-- Automatically find all Water Area3Ds
	local water_nodes = player:get_tree():get_nodes_in_group("water")
	for _, water_area in ipairs(water_nodes) do
		water_area:connect("body_entered", function(body)
			if body == player then
				active_water_area = water_area
			end
		end)
		water_area:connect("body_exited", function(body)
			if body == player and active_water_area == water_area then
				active_water_area = nil
			end
		end)
	end

	current_state = "inair"
	fsm:Goto("inair")
end

function watergroundeceider.update(player, delta)
	local water_percentage = 0.0
	if active_water_area then
		local col = active_water_area:get_node("CollisionShape3D")
		local water_top_y = col.global_position.y + (col.shape.size.y * 0.5)

		local depth = water_top_y - player.global_position.y
		local raw_pct = (depth / (fish_radius * 2)) + 0.5
		water_percentage = math.max(0.0,math.min(1.0,raw_pct))
	end

	if current_state == "inwater" and playerdata.stored_momentum > 0 then
		playerdata.stored_momentum = math.max(0.0, playerdata.stored_momentum - (momentum_decay * delta))
	end

	local target_state = "inair"

	if isfronzen then
			target_state = "paused"
	elseif water_percentage >=requiredwaterpercentage then
			target_state = "inwater"
	end

	if target_state ~= current_state then
		fsm:Goto(target_state)
		current_state = target_state
	end

	if current_state == "inwater" then
			inwatermovementscript.update(player, delta)
	elseif current_state == "inair" then
		notinwatermovementscript.update(player, delta)
	elseif current_state == "paused" then
		player.linear_velocity = Vector3.ZERO
	end

	playerdata.current_state = current_state
end


return watergroundeceider
