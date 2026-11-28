-- generating of forest soils

local RaDiuS = {
--	WE1 NS1	   WE2 NS2     WE3 NS3
	{-1,-2,		-2,-2,		-2,-3},
	{ 0,-2,		-3,-1,		-3,-2},
	{ 1,-2,		-3, 0,		-4,-1},
	{-2,-1,		-3, 1,		-4, 0},
	{-1,-1,		-2, 2,		-4, 1},
	{ 0,-1,		-1, 3,		-3, 2},
	{ 1,-1,		 0, 3,		-2, 3},
	{ 2,-1,		 1, 3,		-1, 4},
	{-2, 0,		 2, 2,		 0, 4},
	{-1, 0,		 3, 1,		 1, 4},
	{ 0, 0,		 3, 0,		 2, 3},
	{ 1, 0,		 3,-1,		 3, 2},
	{ 2, 0,		 2,-2,		 4, 1},
	{-2, 1,		 1,-3,		 4, 0},
	{-1, 1,		 0,-3,		 4,-1},
	{ 0, 1,		-1,-3,		 3,-2},
	{ 1, 1,		 0, 0,		 2,-3},
	{ 2, 1,		 0, 0,		 1,-4},
	{-1, 2,		 0, 0,		 0,-4},
	{ 0, 2,		 0, 0,		-1,-4},
	{ 1, 2,		 0, 0,		 0, 0},
}
--  e = + , n = +
abstract_woodsoils.place_soil = function(pos)

	if minetest.get_item_group(minetest.get_node({x=pos.x,y=pos.y-1,z=pos.z}).name, "soil") > 0
	or minetest.get_item_group(minetest.get_node({x=pos.x,y=pos.y-2,z=pos.z}).name, "soil") > 0 then
		for i in pairs(RaDiuS) do
			local WE1 = RaDiuS[i][1]
			local NS1 = RaDiuS[i][2]
			local WE2 = RaDiuS[i][3]
			local NS2 = RaDiuS[i][4]
			local WE3 = RaDiuS[i][5]
			local NS3 = RaDiuS[i][6]
			local radius_1a = {x=pos.x+WE1,y=pos.y-1,z=pos.z+NS1}
			local radius_1b = {x=pos.x+WE1,y=pos.y-2,z=pos.z+NS1}
			local radius_2a = {x=pos.x+WE2,y=pos.y-1,z=pos.z+NS2}
			local radius_2b = {x=pos.x+WE2,y=pos.y-2,z=pos.z+NS2}
			local radius_3a = {x=pos.x+WE3,y=pos.y-1,z=pos.z+NS3}
			local radius_3b = {x=pos.x+WE3,y=pos.y-2,z=pos.z+NS3}
			--local node_1a = minetest.get_node(radius_1a)
			--local node_1b = minetest.get_node(radius_1b)
			local node_2a = minetest.get_node(radius_2a)
			local node_2b = minetest.get_node(radius_2b)
			local node_3a = minetest.get_node(radius_3a)
			local node_3b = minetest.get_node(radius_3b)
			-- Dirt with Leaves 1
			if minetest.get_item_group(minetest.get_node(radius_1a).name, "soil") > 0 then
				minetest.swap_node(radius_1a, {name="woodsoils:dirt_with_leaves_1"})
			end
			if minetest.get_item_group(minetest.get_node(radius_1b).name, "soil") > 0 then
				minetest.swap_node(radius_1b, {name="woodsoils:dirt_with_leaves_1"})
			end
			-- Grass with Leaves 2
			if string.find(node_2a.name, "dirt_with_grass") then
				minetest.swap_node(radius_2a, {name="woodsoils:grass_with_leaves_2"})
			end
			if string.find(node_2b.name, "dirt_with_grass") then
				minetest.swap_node(radius_2b, {name="woodsoils:grass_with_leaves_2"})
			end
			-- Grass with Leaves 1
			if string.find(node_3a.name, "dirt_with_grass") then
				minetest.swap_node(radius_3a, {name="woodsoils:grass_with_leaves_1"})
			end
			if string.find(node_3b.name, "dirt_with_grass") then
				minetest.swap_node(radius_3b, {name="woodsoils:grass_with_leaves_1"})
			end
		end
	end
end

local scans = {}
local function register_scan(def)
	scans[#scans + 1] = def
end

local function filter_known(list)
	local known = {}
	for _, name in ipairs(list) do
		if name:find("^group:") or minetest.registered_nodes[name] or minetest.registered_aliases[name] then
			known[#known + 1] = name
		end
	end
	return known
end

local function check_surroundings(pos, def)
	if not def.near_nodes then
		return true
	end
	local size, vertical = def.near_nodes_size, def.near_nodes_vertical
	local found = minetest.find_nodes_in_area(
		vector.offset(pos, -size, -vertical, -size),
		vector.offset(pos, size, vertical, size),
		def.near_nodes
	)
	return #found >= def.near_nodes_count
end

minetest.register_on_mods_loaded(function()
	for _, def in ipairs(scans) do
		def.nodes = filter_known(def.nodes)
	end
end)

minetest.register_on_generated(function(minp, maxp)
	for _, def in ipairs(scans) do
		local y_min = math.max(minp.y, def.y_min)
		local y_max = math.min(maxp.y, def.y_max)
		if y_max >= y_min and #def.nodes > 0 then
			local positions = minetest.find_nodes_in_area(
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
					abstract_woodsoils.place_soil(pos)
				end
			end
		end
	end
end)

local tree_and_fern_nodes = {"group:tree", "default:fern_1", "default:fern_2", "default:fern_3"}

register_scan({
	nodes = tree_and_fern_nodes,
	max_count = 1000,
	chance = 0.99,
	y_min = 1,
	y_max = 40,
	near_nodes = tree_and_fern_nodes,
	near_nodes_size = 5,
	near_nodes_vertical = 1,
	near_nodes_count = 4,
})

register_scan({
	nodes = {
		"moretrees:apple_tree_sapling_ongen",
		"moretrees:beech_sapling_ongen",
		"moretrees:birch_sapling_ongen",
		"moretrees:fir_sapling_ongen",
		"moretrees:jungletree_sapling_ongen",
		"moretrees:oak_sapling_ongen",
		"moretrees:palm_sapling_ongen",
		"moretrees:rubber_tree_sapling_ongen",
		"moretrees:sequoia_sapling_ongen",
		"moretrees:spruce_sapling_ongen",
		"moretrees:willow_sapling_ongen"
	},
	max_count = 1000,
	chance = 0.98,
	y_min = 1,
	y_max = 40,
})

minetest.register_abm({
	nodenames = {"default:papyrus"},
	neighbors = {
		"woodsoils:dirt_with_leaves_1",
		"woodsoils:dirt_with_leaves_2",
		"woodsoils:grass_with_leaves_1",
		"woodsoils:grass_with_leaves_2"
	},
	interval = 50,
	chance = 20,
	action = function(pos, node)
		pos.y = pos.y-1
		local name = minetest.get_node(pos).name
		if string.find(name, "_with_leaves_") then
			if minetest.find_node_near(pos, 3, {"group:water"}) == nil then
				return
			end
			pos.y = pos.y+1
			local height = 0
			while minetest.get_node(pos).name == "default:papyrus" and height < 4 do
				height = height+1
				pos.y = pos.y+1
			end
			if height < 4 then
				if minetest.get_node(pos).name == "air" then
					minetest.swap_node(pos, {name="default:papyrus"})
				end
			end
		end
	end,
})
