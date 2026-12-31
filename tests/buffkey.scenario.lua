--@moods: group buffed low combat
-- the buff key (LibBound): with your own buffs up, Arcane Intellect for the party member missing it
local T = dofile(wb.dir .. "/tests/_mage.lua")
T.mage(wb.mood == "low" and { 1459, 1460, 10157, 168 } or { 1459, 168 }) -- Arcane Intellect, Frost Armor; no conjure spells
local s = wb.state
local function aura(name) return { name = name, spellId = 1, duration = 1800, expirationTime = 9999999, sourceUnit = "player" } end
s.auras.player = { aura("Arcane Intellect"), aura("Frost Armor") }
wb.login()
wb.G.UnitCanAssist = function(_, unit) return wb.unit(unit) ~= nil end -- not in the stub
wb.join({ { unit = "party1", name = "Friend", classFile = "WARRIOR", level = wb.mood == "low" and 30 or nil } })
if wb.mood == "buffed" then s.auras.party1 = { aura("Arcane Brilliance") } end
wb.advance(7)
local macro = wb.frame("ChronoboundBuffKey"):GetAttribute("macrotext")
if wb.mood == "low" then
	local key = wb.frame("ChronoboundBuffKey")
	wb.expect("a level 30: rank 2 (level 14), rank 5 (56) is too high", key:GetAttribute("spell"), 1460)
	wb.expect("cast by spell ID", key:GetAttribute("type"), "spell")
elseif wb.mood == "combat" then
	-- in combat: your own buffs on you, one per press (LibBound 97); the armor only goes on you: first
	local key = wb.frame("ChronoboundBuffKey")
	wb.combat(true)
	wb.advance(2)
	wb.expect("in combat the key casts your buffs in turn", key:GetAttribute("macrotext"),
		"/castsequence [@player] reset=combat Frost Armor, Arcane Intellect")
	wb.expect("as a macro", key:GetAttribute("type"), "macro")
	-- the armor: any cast of it counts. Arcane Intellect can go on others: only right after a key press
	wb.setAuras({})
	wb.combat(false); wb.advance(1); wb.combat(true); wb.advance(1)
	wb.expect("both gone: the armor card", wb.shown("ChronoboundArmorFrame"), true)
	wb.expect("and the Arcane Intellect card", wb.shown("ChronoboundIntellectFrame"), true)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 168)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-2", 1459)
	wb.advance(1)
	wb.expect("Frost Armor cast in combat: its card goes", wb.shown("ChronoboundArmorFrame"), false)
	wb.expect("Arcane Intellect cast some other way: the card stays", wb.shown("ChronoboundIntellectFrame"), true)
	key:GetScript("PreClick")(key, "LeftButton", false)
	wb.fire("UNIT_SPELLCAST_SENT", "player", "Me", "cast-key", 1459)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-3", 1459)
	wb.advance(1)
	wb.expect("cast by the buff key in combat: the card goes", wb.shown("ChronoboundIntellectFrame"), false)
	wb.combat(false)
	wb.advance(1)
	wb.expect("after the fight the missing buffs first", key:GetAttribute("macrotext"), "/cast [nocombat,@player] Arcane Intellect")
elseif wb.mood == "group" then
	wb.expect("Arcane Intellect on the party member", macro, "/cast [nocombat,@party1] Arcane Intellect")
else
	wb.expect("Arcane Brilliance counts", macro, "")
end
