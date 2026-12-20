--@moods: presets off
-- the stats panel beside the character sheet (LibBound Stats, tests/stats.lua): each spec shows
-- its rows in order and is never empty, rows are switched on the Stats page, hit reads "x% / cap",
-- the master switch turns it all off, and the text stays inside the box
local T = dofile(wb.dir .. "/tests/_mage.lua")
T.mage({ 1459, 168 })
if wb.mood == "off" then
	wb.login({ saved = { ChronoboundDB = { stats = false } } })
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Off(wb.ns)
else
	wb.login()
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Fake()
	local function Caster(school) return { "spellhit", school, "scrit", "int" } end
	S.Run(wb.ns, {
		{ trees = { 0, 0, 0 }, name = "Frost", rows = Caster("spFrost") }, -- no talent point yet
		{ trees = { 31, 0, 20 }, name = "Arcane", rows = Caster("spArcane") },
		{ trees = { 10, 31, 10 }, name = "Fire", rows = Caster("spFire") },
		{ trees = { 20, 0, 31 }, name = "Frost", rows = Caster("spFrost") },
	})
	wb.expect("Fire spell power is the fire school", S.Value(wb.ns, "spFire"), nil)
	wb.ns.db.statsSpec = "fire"
	wb.expect("Fire spell power is the fire school", S.Value(wb.ns, "spFire"), "210")
end
