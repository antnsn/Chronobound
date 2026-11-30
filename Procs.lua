-- Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game).
-- Clearcasting (Arcane Concentration): your next damage or healing spell costs no mana.
-- No talent check: Arcane Concentration has a spell per rank; the game only draws the buff when you have it.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallProcWatch(ns, {
	{ key = "clearcasting", spell = 12536, name = "Clearcasting (Arcane Concentration)",
		icon = "Interface\\Icons\\Spell_Shadow_ManaBurn",
		explain = "Your spells can give Clearcasting (Arcane Concentration talent): your next damage or healing spell costs no mana. The icon shows while you have it, with its time left.",
		point = { "CENTER", "UIParent", "CENTER", 0, -120 },
		-- the maintainer's painting with its life laid on top (tools/react_art): plays while you have it
		art = {
			size = 64, still = ns.MEDIA .. "Clearcasting",
			loop = { file = ns.MEDIA .. "ClearcastingLoop", cols = 16, rows = 8, frames = 96, duration = 4 },
			explain = "A painted hand holding a star of light, flaring while you have Clearcasting. Untick for the game's icon with its time left.",
		} },
})
