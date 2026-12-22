local EnemyAiModule = {}


EnemyAiModule.behaviors = {}

--Add Scriptshere
local aiScripts = {
	"Ant","Mantis","Bee",
}

for _, scriptName in ipairs(aiScripts) do
	local loadedAi = require("modules.EnemyAIScripts.".. scriptName)
	local key = loadedAi.id or scriptName
	EnemyAiModule.behaviors[key] = loadedAi
end

function EnemyAiModule.givebehavior(aiType,enemyNode,delta)
	local behavior = EnemyAiModule.behaviors[aiType]
	if behavior and behavior.update then
		behavior.update(enemyNode,delta)
	end
end

return EnemyAiModule
