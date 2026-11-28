-- Runs in the mapgen environment (see core.register_mapgen_script).
-- get_node/swap_node/find_nodes_* here operate on the chunk's VoxelManip.

local M = dofile(core.get_modpath("trunks") .. "/placement.lua")

local function check_surroundings(pos, def)
	if def.avoid_nodes and core.find_node_near(pos, def.avoid_radius, def.avoid_nodes) then
		return false
	end
	if def.near_nodes then
		local size, vertical = def.near_nodes_size, def.near_nodes_vertical
		local found = core.find_nodes_in_area(
			vector.offset(pos, -size, -vertical, -size),
			vector.offset(pos, size, vertical, size),
			def.near_nodes
		)
		if #found < def.near_nodes_count then
			return false
		end
	end
	return true
end

local function filter_known(list)
	local known = {}
	for _, name in ipairs(list) do
		if name:find("^group:") or core.registered_nodes[name] or core.registered_aliases[name] then
			known[#known + 1] = name
		end
	end
	return known
end

-- mapgen scripts run after all mods are loaded, so decoration ids are final
local decorations = {}
for _, def in ipairs(M.decorations) do
	def.id = core.get_decoration_id(def.name)
	if def.id then
		decorations[#decorations + 1] = def
	end
end

local scans = M.scans
for _, def in ipairs(scans) do
	def.nodes = filter_known(def.nodes)
end

core.register_on_generated(function(vm, minp, maxp)
	local g = core.get_mapgen_object("gennotify")
	local changed = false
	for _, def in ipairs(decorations) do
		local deco_locations = g["decoration#" .. def.id]
		if deco_locations then
			for _, pos in ipairs(deco_locations) do
				if check_surroundings(pos, def) then
					def.func(pos)
					changed = true
				end
			end
		end
	end

	for _, def in ipairs(scans) do
		local y_min = math.max(minp.y, def.y_min)
		local y_max = math.min(maxp.y, def.y_max)
		if y_max >= y_min and #def.nodes > 0 then
			local positions = core.find_nodes_in_area(
				{x = minp.x, y = y_min, z = minp.z},
				{x = maxp.x, y = y_max, z = maxp.z},
				def.nodes
			)
			local count = #positions
			local mapblocks = math.ceil((maxp.x - minp.x + 1) / 16)
				* math.ceil((y_max - y_min + 1) / 16)
				* math.ceil((maxp.z - minp.z + 1) / 16)
			local attempts = math.min(count, math.ceil(def.max_count / 25) * mapblocks)
			for i = 1, attempts do
				local j = math.random(i, count)
				positions[i], positions[j] = positions[j], positions[i]
				local pos = positions[i]
				if math.random() < def.chance and check_surroundings(pos, def) then
					def.func(pos)
					changed = true
				end
			end
		end
	end
	-- nodes set in the mapgen env keep param1 = 0, so light must be recalculated
	if changed then
		vm:calc_lighting()
	end
end)
