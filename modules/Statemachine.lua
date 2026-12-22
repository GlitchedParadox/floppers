local statemachine = {}
statemachine.__index = statemachine

function statemachine.new(states, initial)
	local self = setmetatable({
		states = {};
		current = "",
	},statemachine)

	return self
end

function statemachine:DefineStates(states)

	self.States = self.States or {}

	for _, state in ipairs(states) do
		self.States[state.name] = state
	end

	if states[1] then
		self.current_state = states[1].name
	end
end

function statemachine:Goto(state_name)
	local old_state_name = self.current_state
	local old_state = self.States[old_state_name]
	local next_state = self.States[state_name]

	if not next_state then return end

	local valid = true
	if next_state.enter then
		valid = next_state.enter(old_state_name)
	end

	if valid then
		self.current_state = state_name
		if old_state and old_state.completed then
			old_state.completed()
		end
	else
		self.current_state = old_state_name
	end

end

return statemachine
