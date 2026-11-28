-- Runs in the mapgen environment (see core.register_mapgen_script).
-- get_node/set_node here operate on the chunk's VoxelManip.

local function find_open_side(pos) -- copied from biome_lib
	if core.get_node({ x=pos.x-1, y=pos.y, z=pos.z }).name == "air" then
		return {newpos = { x=pos.x-1, y=pos.y, z=pos.z }, facedir = 2}
	end
	if core.get_node({ x=pos.x+1, y=pos.y, z=pos.z }).name == "air" then
		return {newpos = { x=pos.x+1, y=pos.y, z=pos.z }, facedir = 3}
	end
	if core.get_node({ x=pos.x, y=pos.y, z=pos.z-1 }).name == "air" then
		return {newpos = { x=pos.x, y=pos.y, z=pos.z-1 }, facedir = 4}
	end
	if core.get_node({ x=pos.x, y=pos.y, z=pos.z+1 }).name == "air" then
		return {newpos = { x=pos.x, y=pos.y, z=pos.z+1 }, facedir = 5}
	end
	return nil
end

-- registered in init.lua via vines.register_vine()
local spawners = {}
for _, def in ipairs(core.ipc_get("vines:spawn_defs") or {}) do
	local id = core.get_decoration_id("vines:" .. def.name)
	if id then
		spawners[#spawners + 1] = {
			id = id,
			def = def,
			name_end = "vines:" .. def.name .. "_end",
			name_middle = "vines:" .. def.name .. "_middle",
		}
	end
end

-- positions of placed vine ends are collected in `ends`, their node timers
-- are started on the main thread (init.lua)
local function spawn_vine(pos, s, ends)
	local def = s.def
	local param2 = 0

	if def.spawn_on_bottom then -- spawn under e.g. leaves
		local newpos = vector.new(pos.x, pos.y - 1, pos.z)
		if core.get_node(pos).name ~= "air" and core.get_node(newpos).name == "air" then
			-- (1) prevent floating vines; (2) is there even space?
			pos = newpos
		else
			return
		end
	elseif def.spawn_on_side then
		local onside = find_open_side(pos)
		if onside then
			pos = onside.newpos
			param2 = onside.facedir
		else
			return
		end
	end

	local max_length = math.random(def.average_length)
	local current_length = 1
	-- print("Generate " .. name .. " at " .. minetest.pos_to_string(pos))
	if core.get_node({ x=pos.x, y=pos.y - 1, z=pos.z }).name == 'air' then
		while core.get_node({ x=pos.x, y=pos.y - 1, z=pos.z }).name == 'air' and current_length < max_length do
			core.set_node(pos, { name = s.name_middle, param2 = param2 })
			pos.y = pos.y - 1
			current_length = current_length + 1
		end
		if core.set_node(pos, { name = s.name_end, param2 = param2 }) then
			ends[#ends + 1] = vector.copy(pos)
		end
	end
end

core.register_on_generated(function(vm)
	local g = core.get_mapgen_object("gennotify")
	local ends = {}
	for _, s in ipairs(spawners) do
		for _, pos in ipairs(g["decoration#" .. s.id] or {}) do
			spawn_vine(pos, s, ends)
		end
	end
	if #ends > 0 then
		core.save_gen_notify("vines:ends", ends)
		-- nodes set in the mapgen env keep param1 = 0, so light must be recalculated
		vm:calc_lighting()
	end
end)
