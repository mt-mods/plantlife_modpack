-- Young tree growth. Loaded in BOTH the main environment (node timer of
-- youngtrees:youngtree_bottom, init.lua) and the mapgen environment (mapgen.lua).

local M = {}

local function validateNode(node)
	-- "ignore" is airlike too, but means the position is not available
	if node.name == "ignore" or not core.registered_nodes[node.name]
	or core.registered_nodes[node.name].drawtype ~= "airlike" then
		return false
	end
	return true
end

-- pos: the youngtrees:youngtree_bottom node
-- get_node: core.get_node_or_nil on the main thread, core.get_node in mapgen
function M.grow(pos, get_node)
	local onePos, twoPos = vector.new(pos.x, pos.y+1, pos.z), vector.new(pos.x, pos.y+2, pos.z)
	local oneAbove, twoAbove = get_node(onePos), get_node(twoPos)
	if not oneAbove or not twoAbove or not validateNode(oneAbove) or not validateNode(twoAbove) then
		core.swap_node(pos, {name="air"})
		return
	end

	if math.random() > 0.5 then
		core.set_node(onePos, {name="youngtrees:youngtree_top"})
	else
		core.set_node(onePos, {name="youngtrees:youngtree_middle"})
		core.set_node(twoPos, {name="youngtrees:youngtree_top"})
	end
end

return M
