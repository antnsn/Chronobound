--@moods: pages
-- every options page fits the window (LibBound 93, tests/layout.lua): nothing past its bottom or
-- right edge, no two controls or texts on top of each other, a switch's label on one line. The
-- stand-in client has no layout engine: the helper works the rects out from the anchors, with
-- estimated text sizes. Every DoT known, so the DoTs page is as full as it gets
local T = dofile(wb.dir .. "/tests/_mage.lua")
T.mage({ 1459, 168 })
wb.login()
local L = dofile(wb.dir .. "/Libs/LibBound/tests/layout.lua")
wb.advance(7)
local s, ns = wb.state, wb.ns
for _, slot in ipairs(ns.dotWatch and ns.dotWatch.slots or {}) do
	for _, e in ipairs(slot.members) do
		for id in pairs(slot.idSet) do if slot.idSet[id] == e then s.spells[id] = e.name end end
		if e.talent then s.spells[e.talent] = e.name end
	end
end
-- and in the spellbook by name: Forever's own DoTs have no IDs in the list (Vampiric Touch)
local names = {}
for _, slot in ipairs(ns.dotWatch and ns.dotWatch.slots or {}) do
	for _, e in ipairs(slot.members) do names[#names + 1] = e.name end
end
rawset(wb.G, "C_SpellBook", {
	GetNumSpellBookSkillLines = function() return 1 end,
	GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = #names } end,
	GetSpellBookItemInfo = function(i) return { spellID = 990000 + i } end,
	GetSpellBookItemName = function(i) return names[i] end,
})
wb.fire("SPELLS_CHANGED"); wb.advance(0.5)
wb.slash("/cb")
wb.check(ns.dotWatch == nil, "no DoT timers on a mage")
L.CheckPages(ns)
