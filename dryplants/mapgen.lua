-- Runs in the mapgen environment (see core.register_mapgen_script).
-- get_node/swap_node here operate on the chunk's VoxelManip.

local P = dofile(core.get_modpath("dryplants") .. "/placement.lua")

local function deco_ids(...)
	local ids = {}
	for _, name in ipairs({...}) do
		local id = core.get_decoration_id(name)
		if id then
			ids[#ids + 1] = id
		end
	end
	return ids
end

local reedmace_ids = deco_ids("dryplants:reedmace_swamp", "dryplants:reedmace_beach")
local reedmace_water_ids = deco_ids("dryplants:reedmace_water")
local juncus_ids = deco_ids("dryplants:juncus_water", "dryplants:juncus_beach")

core.register_on_generated(function(vm)
	local g = core.get_mapgen_object("gennotify")
	local changed = false

	for _, id in ipairs(reedmace_ids) do
		for _, pos in ipairs(g["decoration#" .. id] or {}) do
			P.grow_reedmace(pos)
			changed = true
		end
	end

	local entity_positions = {}
	for _, id in ipairs(reedmace_water_ids) do
		for _, pos in ipairs(g["decoration#" .. id] or {}) do
			P.grow_reedmace_water_nodes(pos)
			entity_positions[#entity_positions + 1] = vector.offset(pos, 0, 1, 0)
		end
	end
	if #entity_positions > 0 then
		changed = true
		-- picked up on the main thread by reedmace.lua, which adds the entities
		core.save_gen_notify("dryplants:reedmace_water", entity_positions)
	end

	for _, id in ipairs(juncus_ids) do
		for _, pos in ipairs(g["decoration#" .. id] or {}) do
			P.grow_juncus(pos)
			changed = true
		end
	end
	-- nodes set in the mapgen env keep param1 = 0, so light must be recalculated
	if changed then
		vm:calc_lighting()
	end
end)
