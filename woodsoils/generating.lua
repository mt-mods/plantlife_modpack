-- generating of forest soils

-- Main-environment side of woodsoils. Worldgen runs in the mapgen
-- environment (mapgen.lua) so it doesn't block the server thread.

local modpath = core.get_modpath("woodsoils")
local M = dofile(modpath .. "/placement.lua")

abstract_woodsoils.place_soil = M.place_soil -- public API, kept for compatibility

core.register_mapgen_script(modpath .. "/mapgen.lua")

core.register_abm({
	nodenames = {"default:papyrus"},
	neighbors = {
		"woodsoils:dirt_with_leaves_1",
		"woodsoils:dirt_with_leaves_2",
		"woodsoils:grass_with_leaves_1",
		"woodsoils:grass_with_leaves_2"
	},
	interval = 50,
	chance = 20,
	action = function(pos)
		pos.y = pos.y-1
		local name = core.get_node(pos).name
		if string.find(name, "_with_leaves_") then
			if core.find_node_near(pos, 3, {"group:water"}) == nil then
				return
			end
			pos.y = pos.y+1
			local height = 0
			while core.get_node(pos).name == "default:papyrus" and height < 4 do
				height = height+1
				pos.y = pos.y+1
			end
			if height < 4 then
				if core.get_node(pos).name == "air" then
					core.swap_node(pos, {name="default:papyrus"})
				end
			end
		end
	end,
})
