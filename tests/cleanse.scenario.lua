--@moods: first none keys
-- Decurse (LibBound Cleanse.lua): a group member with a debuff this class removes gets a row that
-- casts on them, a key per spell. The stand-in client has no SecureGroupHeader: the frame is the list.
local T = dofile(wb.dir .. "/tests/_mage.lua")
local m = wb.mood
local known = { 475 }
if m == "none" then known = {} end
T.mage(known)
local s = wb.state
wb.login()
local G = wb.G
local bound = {}
G.SetOverrideBindingClick = function(owner, prio, key, button) bound[key] = button end
G.ClearOverrideBindings = function() bound = {} end
wb.join({ { unit = "party1", name = "Friend", classFile = "WARRIOR" } })
local second = nil
s.auras.party1 = { (m == "second" or m == "abolish") and second or { name = "Bad Curse", spellId = 111, dispelName = "Curse", icon = 136139 } }
wb.fire("UNIT_AURA", "party1")
wb.advance(2)
if m == "none" then
	wb.check(not wb.shown("ChronoboundCleanseFrame"), "no spell to remove debuffs yet: no frame")
	return
end
local row = wb.frame("ChronoboundCleanseRow1")
wb.check(row ~= nil and row.data ~= nil, "the afflicted member gets a row")
wb.expect("on them", row:GetAttribute("unit"), "party1")
wb.expect("left click: Remove Lesser Curse on them", row:GetAttribute("macrotext1"), "/cast [@party1,help,nodead] Remove Lesser Curse")
if m == "first" then
	-- a macro with the unit written in: type "spell" cast on the player on Forever (LibBound 74)
	wb.expect("as a macro", row:GetAttribute("type1"), "macro")
elseif m == "keys" then
	wb.ns.db.clKey, wb.ns.db.clKey2 = "F", "G"
	wb.ns.ApplyCleanseKey()
	wb.expect("F: the first key", bound.F, "ChronoboundCleanseKeyButton")
	wb.expect("which casts on the mouseover", wb.frame("ChronoboundCleanseKeyButton"):GetAttribute("macrotext"),
		"/cast [@mouseover,help,nodead][help,nodead] Remove Lesser Curse")
	wb.slash("/cb")
	local page
	for _, p in ipairs(wb.ns.optionsState.pages) do if p.title == "Decurse" then page = p.frame end end
	wb.check(page and -page.cleanseBottom <= page:GetHeight(), "the Decurse page fits: " .. tostring(page and page.cleanseBottom))
	wb.slash("/cb ignore Bad Curse")
	wb.check(wb.ns.db.clIgnore["bad curse"], "/cb ignore keeps a debuff name")
end
-- /cb cleanse: the probe prints what the frame sees and saves it (LibBound 68)
if m == "first" then
	wb.slash("/cb cleanse")
	wb.check(wb.printed("button 1: Remove Lesser Curse"), "the probe names the spell")
	wb.check(wb.printed("Curse,id 111"), "the probe lists the debuff with its type")
	wb.check(wb.ns.db.clProbe and #wb.ns.db.clProbe.lines > 3, "the probe is saved")
end
-- auras secret outside combat (a battleground): the scan stops reading them, no error (LibBound 70)
if m == "first" then
	local reads = 0
	local real = G.C_UnitAuras.GetAuraDataByIndex
	G.C_UnitAuras.GetAuraDataByIndex = function(...) reads = reads + 1 return real(...) end
	rawset(G, "C_Secrets", { ShouldAurasBeSecret = function() return true end })
	wb.fire("UNIT_AURA", "party1")
	wb.advance(2)
	wb.expect("no aura reads while they are secret", reads, 0)
	wb.slash("/cb cleanse")
	wb.check(wb.printed("aurasSecret true"), "the probe says auras are secret")
	G.C_UnitAuras.GetAuraDataByIndex = real
	rawset(G, "C_Secrets", nil)
end
-- out of range: the row is nearly gone (LibBound 74)
if m == "first" then
	wb.fire("UNIT_AURA", "party1")
	wb.advance(1)
	wb.expect("in range: full alpha", string.format("%.2f", row:GetAlpha()), "1.00")
	s.group.members[1].far = true
	wb.advance(1)
	wb.expect("out of range: faint", string.format("%.2f", row:GetAlpha()), "0.20")
end
