-- Runs in the mapgen environment (see core.register_mapgen_script).
-- get_node/set_node here operate on the chunk's VoxelManip.

local P = dofile(core.get_modpath("youngtrees") .. "/placement.lua")
local id = core.get_decoration_id("youngtrees:youngtree")

core.register_on_generated(function(vm)
	if not id then
		return
	end
	local g = core.get_mapgen_object("gennotify")
	local changed = false
	for _, pos in ipairs(g["decoration#" .. id] or {}) do
		local bottom = vector.offset(pos, 0, 1, 0)
		if core.get_node(bottom).name == "youngtrees:youngtree_bottom" then
			P.grow(bottom, core.get_node)
			changed = true
		end
	end
	-- nodes set in the mapgen env keep param1 = 0, so light must be recalculated
	if changed then
		vm:calc_lighting()
	end
end)
