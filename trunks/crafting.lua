-- Code by Mossmanikin
-----------------------------------------------------------------------------------------------
-- TWiGS
-----------------------------------------------------------------------------------------------
core.register_craft({ -- *leaves --> twigs
	output = "trunks:twig_1 2",
	recipe = {{"group:leafdecay"}}
})
if core.get_modpath("moretrees") ~= nil then
core.register_craft({ -- moretrees_leaves --> twigs
	output = "trunks:twig_1 2",
	recipe = {{"group:moretrees_leaves"}}
})
core.register_craft({ -- except moretrees:palm_leaves
	output = "moretrees:palm_leaves",
	recipe = {{"moretrees:palm_leaves"}}
})
end
if core.get_modpath("bushes") ~= nil then
core.register_craft({ -- BushLeaves --> twigs
	output = "trunks:twig_1 2",
	recipe = {{"bushes:BushLeaves1"}}
})
core.register_craft({
	output = "trunks:twig_1 2",
	recipe = {{"bushes:BushLeaves2"}}
})
core.register_craft({ -- bushbranches --> twigs
	output = "trunks:twig_1 4",
	recipe = {{"bushes:bushbranches1"}}
})
core.register_craft({
	output = "trunks:twig_1 4",
	recipe = {{"bushes:bushbranches2"}}
})
core.register_craft({
	output = "trunks:twig_1 4",
	recipe = {{"bushes:bushbranches3"}}
})
core.register_craft({
	output = "trunks:twig_1 4",
	recipe = {{"bushes:bushbranches4"}}
})
end
core.register_craft({ -- twigs block --> twigs
	output = "trunks:twig_1 8",
	recipe = {{"trunks:twigs"}}
})
core.register_craft({ -- twigs_slab --> twigs
	output = "trunks:twig_1 4",
	recipe = {{"trunks:twigs_slab"}}
})
core.register_craft({ -- twigs_roof --> twigs
	output = "trunks:twig_1 4",
	recipe = {{"trunks:twigs_roof"}}
})
core.register_craft({ -- twigs_roof_corner --> twigs
	output = "trunks:twig_1 3",
	recipe = {{"trunks:twigs_roof_corner"}}
})
core.register_craft({ -- twigs_roof_corner_2 --> twigs
	output = "trunks:twig_1 3",
	recipe = {{"trunks:twigs_roof_corner_2"}}
})
-----------------------------------------------------------------------------------------------
-- STiCK
-----------------------------------------------------------------------------------------------
core.register_craft({ -- twig --> stick
	output = "default:stick",
	recipe = {{"trunks:twig_1"}}
})

-----------------------------------------------------------------------------------------------
-- TWiGS BLoCK
-----------------------------------------------------------------------------------------------
core.register_craft({ -- twigs --> twigs block
	output = "trunks:twigs",
	recipe = {
		{"trunks:twig_1","trunks:twig_1","trunks:twig_1"},
		{"trunks:twig_1",      ""       ,"trunks:twig_1"},
		{"trunks:twig_1","trunks:twig_1","trunks:twig_1"},
	}
})

-----------------------------------------------------------------------------------------------
-- TWiGS SLaBS
-----------------------------------------------------------------------------------------------
core.register_craft({ -- twigs blocks --> twigs_slabs
	output = "trunks:twigs_slab 6",
	recipe = {
		{"trunks:twigs","trunks:twigs","trunks:twigs"},
	}
})

-----------------------------------------------------------------------------------------------
-- TWiGS RooFS
-----------------------------------------------------------------------------------------------
core.register_craft({ -- twigs blocks --> twigs_roofs
	output = "trunks:twigs_roof 4",
	recipe = {
		{"trunks:twigs",""},
		{"","trunks:twigs"},
	}
})
core.register_craft({
	output = "trunks:twigs_roof 4",
	recipe = {
		{"","trunks:twigs"},
		{"trunks:twigs",""},
	}
})

-----------------------------------------------------------------------------------------------
-- TWiGS RooF CoRNeRS
-----------------------------------------------------------------------------------------------
core.register_craft({ -- twigs blocks --> twigs_roof_corners
	output = "trunks:twigs_roof_corner 8",
	recipe = {
		{      ""      ,"trunks:twigs",      ""      },
		{"trunks:twigs",      ""      ,"trunks:twigs"},
	}
})

-----------------------------------------------------------------------------------------------
-- TWiGS RooF CoRNeRS 2
-----------------------------------------------------------------------------------------------
core.register_craft({ -- twigs blocks --> twigs_roof_corner_2's
	output = "trunks:twigs_roof_corner_2 8",
	recipe = {
		{"trunks:twigs",      ""      ,"trunks:twigs"},
		{      ""      ,"trunks:twigs",      ""      },
	}
})
