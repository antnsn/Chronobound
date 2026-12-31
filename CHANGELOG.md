# Changelog

## 0.5.0

- **Buff key in combat.** In a fight the key did nothing. Now each press casts your armor (Frost, Ice or Mage Armor) and Arcane Intellect on you, one per press. The card goes away when the cast lands. From LibBound 97.
- **Show when, per reminder** (new **Reminders** page): **Always** (default), **Only in a group** (party or raid) or **Hide in raid**. While it says no there is no card, no warning, and the buff key skips it. For Arcane Intellect, Armor, Well-Rested, Well Fed and Camp Benefits. From LibBound 98.
- **Fix: the Decurse frame as a list, in a fight.** Its rows tried to change their clicks in a fight, which Forever blocks. They now leave that alone until the fight is over. From LibBound 100.

## 0.4.0

- **Stats beside the character sheet** (new **Stats** page): a panel on the right of the character sheet with the stats your spec gears for (spell hit, your tree's spell power, spell crit, Intellect). It picks the spec from your talent points; on the page you can pick another, and tick any row on or off. Hit reads `5.0% / 8%`: what you have and the cap, green once you reach it (the caps are settings). The first switch on the page, or `/cb stats`, turns the whole panel off. From LibBound 94.
- **Options pages fit.** The Camp page's Enchanted Lute switch fits on one line, and the frost skin's description is no longer cut off on the **Skin** page. From LibBound 93.

## 0.3.0

- **The decurse frame's background and border can be turned off** (option **Background and border**). The class outlines are thicker and the cells sit further apart. From LibBound 76.
- **Class colours in the grid.** Each cell has an outline in the player's class colour, as in Decursive; yours is thicker. From LibBound 75.
- **A click removes the debuff from the player you click.** It used to land on you. From LibBound 74.
- **Players out of range are clearer.** Their cell is nearly gone, and out of combat a click on it does nothing (in combat the game doesn't let addons change that). From LibBound 74.
- **Grid rows line up.** The rows no longer step down like a staircase. From LibBound 73.
- **Grid ordered like Decursive.** In a raid your own group comes first, then the next groups; cells sit a little further apart. From LibBound 72.
- **The grid's box grows with it.** When people join in combat, the new rows stay inside the box. From LibBound 71.
- **Debuffs show in battlegrounds.** There the game hides debuffs from addons even out of combat; the frame used to see nobody and hide itself. Now the grid stays up and shows them. From LibBound 70.
- **The grid fits a raid.** Cells per row widens in a big group so the grid stays at most five rows high: a 40-player battleground is four rows of ten, not fourteen rows of three. From LibBound 69.
- `/cb cleanse` prints what the frame sees (spells, each cell's unit and click, every debuff in the group) and saves it, for bug reports. From LibBound 68.
- **No reminders while you're dead.** Cards stay hidden while you're dead or running back as a spirit, and come back once you're alive. From LibBound 67.

## 0.2.6

- **Options look clearer.** A choice with a few short values shows them side by side, a longer list opens as a dropdown. Sliders show their range, and a click on the number lets you type one. **Reset positions** asks for a second click. From LibBound 63-64.
- **Cards that need a click stand out; timers are quieter.** From LibBound 63.
- The minimap button no longer takes the place of EllesmereUI's minimap button collector. From LibBound 65.

## 0.2.5

- **Right-click a card to dismiss it** until it is fixed: it stays away through a fight or a ride, and comes back the next time it is needed. A right-click never casts. From LibBound 62.

## 0.2.4

- **Arcane Intellect lasts an hour on Forever**: the texts said half an hour.

## 0.2.3

- **Painted Clearcasting shows in game now**: Forever blocked part of its setup (a script hook on the game's aura button), so the game's own icon showed instead. From LibBound.
- **/cb procs** prints what the proc watches set up, for bug reports. From LibBound.
- Option descriptions that wrap to a third line no longer run into the switch below. From LibBound.

## 0.2.2

- **Hide buff cards while mounted** and **in cities and inns** (Skin page, General; both off by default): the buff cards and their warnings wait until you get off or leave town. From LibBound.

## 0.2.1

- **Clearcasting (Arcane Concentration)** (new **Procs** page): a painted hand holding a star of light while your next spell is free, in combat too (drawn by the game). Or the plain icon with its time left; a sound if you like.
- Also from 0.2.1 beta 1 below: **Unlock frames** in the options window steps the window aside while you drag.

## 0.2.1 beta 1

- **Unlock frames** in the options window steps the window aside so you can drag the frames; locking them brings it back. From LibBound.

## 0.2.0

- **The Decurse frame stays out of the way**: it only shows in combat, or when someone has a debuff you can remove (not in town while nobody needs it). Untick **Only in combat or when someone needs it** on the Decurse page to keep it up.
- The Decurse frame's title no longer runs past the frame in the grid: it says **Decurse** when Remove Lesser Curse doesn't fit.
- **Camp Benefits** (Forever's campfire buff, new **Camp** page): a warning before it runs out, and a chat line naming the camp features you ticked that the campfire lacks (Camp Chair, First Aid Kit, Mana Well, ...). From LibBound, the same in every Bound addon.

## 0.1.0

- The first full release: everything in the betas below. Nothing changed since beta 7.

## 0.1.0 beta 7

- **Decurse**: a grid of your group (or a list) that shows who has a Curse you can remove. Click a cell for Remove Lesser Curse. It has a key that casts on whoever is under your mouse, in combat too. Set it up on the new Decurse page; `/cb ignore <debuff>` hides one you don't want to see. The same frame as Lightbound's Cleanse.

## 0.1.0 beta 6

- **Buff key: the right rank for lower-level players**: someone more than 10 levels below a rank gets the best Arcane Intellect they can take.
- **Portal service** (new page in `/cb`): post your portal offer in Trade with one key press or `/cb announce`, with the portals you know filled in. When someone asks for a portal ("wtb port org", or "uc" in a whisper) you hear it and get a chat line with [Invite] and [Whisper]. Optional auto-whisper reply, off by default.
- **Carrot on a Stick** (Extras page, off by default): put it on when you mount, in the trinket slot you pick, and your own trinket back when you get off. Not in instances; in combat it waits until the fight is over. From LibBound, the same as in Lightbound.
- The Extras page is tidier: the Well-Rested and Well Fed switches sit in one row each.

## 0.1.0 beta 5

- **Buff key** (set it under Extras): out of combat, each press casts the next thing a card asks for, then Arcane Intellect on the next party member in range who is missing it.
- Built on the latest LibBound, the shared core of the Bound addons, with its small fixes. Published on CurseForge straight from GitHub now.

## 0.1.0 beta 4

- **Minimap button** works with minimap addons (EllesmereUI, SexyMap, ElvUI, MinimapButtonBag, broker bars): it is a LibDBIcon button now. Its place on the minimap is kept.

## 0.1.0 beta 3

- **New icon**: hand-painted class art for the icon, the emblem and the faint crest behind the cards.

## 0.1.0 beta 2

- **New look**: a painted icon and emblem, and a faint class crest behind every card and in the corner of the options window and the travel panel (the Blizzard and Flat skins stay plain).

## 0.1.0 beta 1

- First test build: conjured food and water cards, Arcane Intellect and armor cards (click to cast), Well-Rested and Well Fed timers, the travel panel on the Escape menu, explanations in tooltips, movable frames, Frost crystal, Blizzard and Flat skins. Built on LibBound-1.0.
