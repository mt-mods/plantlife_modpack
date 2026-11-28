-- Bush / young tree placement for worldgen.
-- Runs in the mapgen environment (see init.lua); get_node/swap_node
-- operate on the chunk's VoxelManip there.

local function grow_bush_node(pos, dir, leaf_type)
	local right_here = {x=pos.x, y=pos.y+1, z=pos.z}
	local above_right_here = {x=pos.x, y=pos.y+2, z=pos.z}

	local bush_branch_type = 2

	if dir ~= 5 and leaf_type == 1 then
		bush_branch_type = 2
	end
	if dir ~= 5 and leaf_type == 2 then
		bush_branch_type = 4
	end
	if dir == 5 and leaf_type == 1 then
		bush_branch_type = 1
		dir = 1
	end
	if dir == 5 and leaf_type == 2 then
		bush_branch_type = 3
		dir = 1
	end

	local nodename = core.get_node(right_here).name
	if nodename == "air" or nodename == "default:junglegrass" then -- instead of check_air = true,
		core.swap_node(right_here, {name="bushes:bushbranches"..bush_branch_type , param2=dir})
		core.swap_node(above_right_here, {name="bushes:BushLeaves"..leaf_type})

		local chance_of_high_leaves = math.random(1,10)
		if chance_of_high_leaves > 5 then
			local two_above_right_here = {x=pos.x, y=pos.y+3, z=pos.z}
			core.swap_node(two_above_right_here, {name="bushes:BushLeaves"..leaf_type})
		end
	end
end

local function grow_bush(pos)
	-- replace possible grass nodes
	core.swap_node({x=pos.x, y=pos.y+1, z=pos.z}, {name="air"})

	local leaf_type = math.random(1,2)
	local bush_side_height = math.random(0,1)

	local chance_of_bush_node_right = math.random(1,10)
	if chance_of_bush_node_right > 5 then
		local right_pos = {x=pos.x+1, y=pos.y+bush_side_height, z=pos.z}
		grow_bush_node(right_pos,3,leaf_type)
	end

	local chance_of_bush_node_left = math.random(1,10)
	if chance_of_bush_node_left > 5 then
		local left_pos = {x=pos.x-1, y=pos.y+bush_side_height, z=pos.z}
		grow_bush_node(left_pos,1,leaf_type)
	end

	local chance_of_bush_node_front = math.random(1,10)
	if chance_of_bush_node_front > 5 then
		local front_pos = {x=pos.x, y=pos.y+bush_side_height, z=pos.z+1}
		grow_bush_node(front_pos,2,leaf_type)
	end

	local chance_of_bush_node_back = math.random(1,10)
	if chance_of_bush_node_back > 5 then
		local back_pos = {x=pos.x, y=pos.y+bush_side_height, z=pos.z-1}
		grow_bush_node(back_pos,0,leaf_type)
	end

	grow_bush_node(pos,5,leaf_type)
end

local function grow_youngtree_node2(pos, height)
	local right_here = {x=pos.x, y=pos.y+1, z=pos.z}
	local above_right_here = {x=pos.x, y=pos.y+2, z=pos.z}
	local two_above_right_here = {x=pos.x, y=pos.y+3, z=pos.z}
	local three_above_right_here = {x=pos.x, y=pos.y+4, z=pos.z}

	local nodename = core.get_node(right_here).name
	if nodename == "air" or nodename == "default:junglegrass" then -- instead of check_air = true,
		if height == 4 then
			local two_above_right_here_south = {x=pos.x, y=pos.y+3, z=pos.z-1}
			local three_above_right_here_south = {x=pos.x, y=pos.y+4, z=pos.z-1}

			core.swap_node(right_here, {name="bushes:youngtree2_bottom"})
			core.swap_node(above_right_here, {name="bushes:youngtree2_bottom"})
			core.swap_node(two_above_right_here, {name="bushes:bushbranches2"	, param2=2})
			core.swap_node(two_above_right_here_south, {name="bushes:bushbranches2"	, param2=0})
			core.swap_node(three_above_right_here, {name="bushes:BushLeaves1" })
			core.swap_node(three_above_right_here_south, {name="bushes:BushLeaves1" })
		end
	end
end

local function grow_youngtree2(pos)
	local height = math.random(4,5)
	grow_youngtree_node2(pos,height)
end

local bush_id = core.get_decoration_id("bushes:bush")
local youngtree_id = core.get_decoration_id("bushes:youngtree")

core.register_on_generated(function(vm)
	local g = core.get_mapgen_object("gennotify")
	local changed = false
	for _, pos in ipairs(bush_id and g["decoration#" .. bush_id] or {}) do
		grow_bush(pos)
		changed = true
	end
	for _, pos in ipairs(youngtree_id and g["decoration#" .. youngtree_id] or {}) do
		grow_youngtree2(pos)
		changed = true
	end
	-- nodes set in the mapgen env keep param1 = 0, so light must be recalculated
	if changed then
		vm:calc_lighting()
	end
end)
