-- The stats a mage gears for, per spec, for the panel beside the character sheet (LibBound Stats).
-- tree: the talent tree in the game's order; the tree with the most points picks the preset, the
-- Stats options page can pick another and tick rows on or off. Row ids: lib.STAT_ROWS in LibBound.
local _, ns = ...
if ns.disabled then return end

local function Caster(school) return { "spellhit", school, "scrit", "int" } end
ns.StatPresets({
	{ key = "arcane", name = "Arcane", tree = 1, rows = Caster("spArcane") },
	{ key = "fire", name = "Fire", tree = 2, rows = Caster("spFire") },
	{ key = "frost", name = "Frost", tree = 3, default = true, rows = Caster("spFrost") }, -- before any talent point
})
