-- Code by Mossmanikin, Neuromancer, and others

-- Main-environment side of trunks worldgen. The actual placement runs in the
-- mapgen environment (mapgen.lua) so it doesn't block the server thread.

local modpath = core.get_modpath("trunks")
local M = dofile(modpath .. "/placement.lua")

-- public API, kept for compatibility
abstract_trunks.place_twig = M.place_twig
abstract_trunks.place_trunk = M.place_trunk
abstract_trunks.grow_moss_on_ground = M.grow_moss_on_ground
abstract_trunks.grow_moss_on_trunk = M.grow_moss_on_trunk
abstract_trunks.grow_roots = M.grow_roots

-- fallen trunks are placed with facedir rotation
for _, entry in ipairs(M.TRuNKS) do
	local MoD, TRuNK, NR = entry[1], entry[2], entry[3]
	local trunkname = MoD..":"..TRuNK
	if core.get_modpath(MoD) ~= nil
	and NR < 6 -- moretrees trunks allready have facedir
	and core.registered_nodes[trunkname] then -- the node being called exists.
		local temptrunk = table.copy(core.registered_nodes[trunkname])
		temptrunk.paramtype2 = "facedir"
		core.register_node(":"..trunkname, temptrunk)
	end
end

for _, def in ipairs(M.decorations) do
	core.register_decoration({
		name = def.name,
		deco_type = "simple",
		decoration = {"air"},
		place_on = def.place_on,
		fill_ratio = def.fill_ratio,
		y_min = def.y_min,
		y_max = def.y_max,
		flags = def.flags or "all_floors",
	})
end

core.register_on_mods_loaded(function()
	local ids = {}
	for _, def in ipairs(M.decorations) do
		local id = core.get_decoration_id(def.name)
		if id then
			ids[#ids + 1] = id
		end
	end
	core.set_gen_notify("decoration", ids)
end)

core.register_mapgen_script(modpath .. "/mapgen.lua")
