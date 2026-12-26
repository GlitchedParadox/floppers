
--PlayerScripts--
local GroundWaterDecider = require("controlsfolder.playercontrols.watergrounddecider")
local HealthbarScript = require("controlsfolder.playercontrols.plrhealthbar")
local AirBarScript = require("controlsfolder.playercontrols.plrremainingairbar")
local CameraScript = require("controlsfolder.playercontrols.CameraController")
local fishbones = require("controlsfolder.playercontrols.fishbones")


--SwordScripts--
local SwordMovementScript = require("controlsfolder.swordcontrols.swordmovement")
local ParryVelocityScript = require("controlsfolder.swordcontrols.swordvelocitychecker")


local playerscriptcaller = {
	extends = "RigidBody3D",
}

function playerscriptcaller:_ready()
	GroundWaterDecider.init(self)
	HealthbarScript.init(self)
	AirBarScript.init(self)
	CameraScript.init(self)
	SwordMovementScript.init(self)
	ParryVelocityScript.init(self)
	fishbones.init(self)
end

function playerscriptcaller:_physics_process(delta)--delta serves as a thing that goes at exactly 60FPS(learning purposes)
	GroundWaterDecider.update(self, delta)
	AirBarScript.update(self, delta)
	SwordMovementScript.update(self, delta)
	ParryVelocityScript.update(self, delta)
	CameraScript.update(self, delta)
	fishbones.update(self , delta)
	--healthbar updates on damage--
end

return playerscriptcaller
