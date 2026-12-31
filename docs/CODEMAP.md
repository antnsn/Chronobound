# Chronobound: code map

Made by LibBound's `tools/codemap.py`; don't edit. Refresh: `python3 ../LibBound/tools/codemap.py`. Functions other files can call, with their line; names built at run time are not in it.

## Files (load order)

### Core.lua (42 lines)

Chronobound: the Mage addon of the Bound family, built on LibBound-1.0 (the shared core)

### Skin.lua (86 lines)

Chronobound's look, "Frost crystal": dark ice-blue panels, frosted glass, crystal shards in the corners, a cold white rim that breathes slowly...

### Help.lua (17 lines)

Every plain-word explanation in one place (tooltips show them while "Explain things" is on)

### SelfBuffs.lua (60 lines)

Self-buff cards

- SelfBuffs.lua:13 `ns.ArmorSpell()`

### Conjure.lua (97 lines)

Conjured food and water: a card when the bags run low, and a calm one when they only hold an older rank than the mage can make; a click conjures...

- Conjure.lua:23 `ns.ConjuredCount(kind)`
- Events: BAG_UPDATE_DELAYED, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED

### Travel.lua (66 lines)

The travel panel (LibBound): beside the game menu (Escape), the mage's teleports in one column and portals in the other, for the player's faction,...

- Travel.lua:31 `ns.TravelRows()`
- Travel.lua:48 `ns.KnownPortals(short)`
- Travel.lua:55 `ns.PortalRunes()`

### Service.lua (32 lines)

The portal service (LibBound Service.lua): announce portals in Trade, and an alert with [Invite]/[Whisper] when someone asks for one ("wtb port...

### Decurse.lua (15 lines)

Decurse (LibBound Cleanse.lua): group members carrying a debuff you can remove, one click each (Remove Lesser Curse on a click), plus a mouseover...

### Procs.lua (19 lines)

Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game)

### Stats.lua (12 lines)

The stats a mage gears for, per spec, for the panel beside the character sheet (LibBound Stats). tree: the talent tree in the game's order; the...

### Options.lua (53 lines)

Chronobound's option pages; LibBound adds Extras (Well Rested, Well Fed, explanations, minimap) and Skin, and builds the window

- Options pages: Buffs (:8), Food & water (:32), Travel (:41)

## Slash commands

- `/cb`, `/chronobound`, with LibBound's sub-commands (its own code map).

## Saved settings (ChronoboundDB)

Defaults: aiPoint, arPoint, armor, armorChoice, armorIcon, armorKeep, armorMinutes, armorSound, cfPoint, conjure, cwPoint, foodLow, intellect, intellectIcon, intellectKeep, intellectMinutes, intellectSound, skin, travel, waterLow, wfPoint, wrPoint.

## LibBound parts used

- Core.lua: `LibBound.NewAddon`, `ns.ApplyPoint`, `ns.BestRank`, `ns.CastOverlay`, `ns.Clean`, `ns.InCombat`, `ns.IsSecret`, `ns.MEDIA`, `ns.MakeMovable`, `ns.SpellName`, `ns.db`, `ns.disabled`, `ns.modules`, `ns.optionPages`, `ns.unlocked`
- Skin.lua: `LibBound.FONTS`, `LibBound.InstallSkin`, `LibBound.STOCK_TEX`, `ns.UI`
- Card.lua: `ns.MakeCard`
- Options.lua: `LibBound.InstallOptions`
- Minimap.lua: `LibBound.InstallMinimap`
- Travel.lua: `LibBound.InstallTravel`
- BuffKey.lua: `ns.groupBuffs`
- Service.lua: `LibBound.InstallService`, `ns.ServicePage`
- Cleanse.lua: `LibBound.InstallCleanse`, `ns.CleansePage`
- ProcWatch.lua: `LibBound.InstallProcWatch`
- Stats.lua: `ns.StatPresets`
- BuffTimer.lua: `LibBound.InstallBuffTimers`, `ns.MakeBuffTimer`, `ns.UpdateBuffTimers`
