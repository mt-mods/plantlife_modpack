unused_args = false
allow_defined_top = true
max_line_length = 185

exclude_files = {".luacheckrc"}

globals = {
	"bushes_classic",
}

read_globals = {
	table = {fields = {"copy"}},

	"core", "minetest", "ItemStack",
	"vector",

	"default",
	"moretrees",
	"dump",
}
