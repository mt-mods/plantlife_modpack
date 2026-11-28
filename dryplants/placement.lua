-- Worldgen placement functions for dryplants.
-- Loaded in BOTH the main environment (reedmace.lua, ABMs) and the mapgen
-- environment (mapgen.lua); only use APIs available in both.

local M = {}

function M.grow_juncus(pos)
	local juncus_type = math.random(2,3)
	local right_here = {x=pos.x, y=pos.y+1, z=pos.z}

	local nodename = core.get_node(right_here).name
	if nodename == "air" or nodename == "default:junglegrass" then
		if juncus_type == 2 then
			core.swap_node(right_here, {name="dryplants:juncus_02"})
		else
			core.swap_node(right_here, {name="dryplants:juncus"})
		end
	end
end

function M.grow_reedmace(pos)
	local size = math.random(1,3)
	local spikes = math.random(1,3)
	local pos_01 = {x = pos.x, y = pos.y + 1, z = pos.z}
	local pos_02 = {x = pos.x, y = pos.y + 2, z = pos.z}
	local pos_03 = {x = pos.x, y = pos.y + 3, z = pos.z}

	local nodename = core.get_node(pos_01).name
	if nodename == "air"  -- bug fix
	or nodename == "dryplants:reedmace_sapling" then
		-- limit the height to the free space above
		if core.get_node(pos_02).name ~= "air" then
			size = 1
		elseif core.get_node(pos_03).name ~= "air" then
			size = 2
		end
		if size == 1 then
			core.swap_node(pos_01, {name="dryplants:reedmace_top"})
		elseif size == 2 then
			core.swap_node(pos_01, {name="dryplants:reedmace_height_2"})
		elseif size == 3 then
			if spikes == 1 then
				core.swap_node(pos_01, {name="dryplants:reedmace_height_3_spikes"})
			else
				core.swap_node(pos_01, {name="dryplants:reedmace_height_3"})
			end
		end
	end
end

-- the "dryplants:reedmace_water_entity" at pos + 1 is added by the caller
function M.grow_reedmace_water_nodes(pos)
	local size = math.random(1,3)
	local spikes = math.random(1,3)
	local pos_02 = {x = pos.x, y = pos.y + 2, z = pos.z}
	local pos_03 = {x = pos.x, y = pos.y + 3, z = pos.z}
	local pos_04 = {x = pos.x, y = pos.y + 4, z = pos.z}

	if core.get_node(pos_02).name == "air" then -- bug fix
		-- limit the height to the free space above
		if core.get_node(pos_03).name ~= "air" then
			size = 1
		elseif core.get_node(pos_04).name ~= "air" then
			size = 2
		end
		if size == 1 then
			core.swap_node(pos_02, {name="dryplants:reedmace_top"})
		elseif size == 2 then
			core.swap_node(pos_02, {name="dryplants:reedmace_height_2"})
		elseif size == 3 then
			if spikes == 1 then
				core.swap_node(pos_02, {name="dryplants:reedmace_height_3_spikes"})
			else
				core.swap_node(pos_02, {name="dryplants:reedmace_height_3"})
			end
		end
	end
end

return M
