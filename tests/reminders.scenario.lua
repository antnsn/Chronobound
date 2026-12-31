--@moods: intellect armor page
-- "Show when" per reminder (LibBound 98): Always, Only in a group, Hide in raid. It gates the card, its
-- warning and what the buff key casts; the Reminders page has a row per reminder.
local T = dofile(wb.dir .. "/tests/_mage.lua")
local R = dofile(wb.dir .. "/Libs/LibBound/tests/reminders.lua")
local m = wb.mood
local KNOWN = { intellect = { 1459 }, armor = { 168 } }
T.mage(KNOWN[m] or {})
wb.login()
local ns = wb.ns
wb.advance(7)
if m == "intellect" then
	R.Card(ns, "intellect", "ChronoboundIntellectFrame", { spell = "Arcane Intellect", key = "ChronoboundBuffKey" })
elseif m == "armor" then
	R.Card(ns, "armor", "ChronoboundArmorFrame", { spell = "Frost Armor", key = "ChronoboundBuffKey" })
elseif m == "page" then
	R.Rows(ns, { "Arcane Intellect", "Armor", "Well-Rested", "Well Fed", "Camp Benefits" })
end
