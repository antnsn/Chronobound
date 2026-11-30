---
title: Clearcasting (Arcane Concentration)
parent: Features
nav_order: 8.5
description: Clearcasting shown while you have it, in combat too, drawn by the game.
---

# Clearcasting (Arcane Concentration)

With the Arcane Concentration talent, your spells can give **Clearcasting**: your next damage or healing spell costs no mana. Chronobound shows it while you have it, **in combat too**.

## What it shows

- **A painted icon** (on by default) while you have Clearcasting: a hand holding a star of light that flares and throws sparks.
- **The plain look** (untick **Painted Clearcasting (Arcane Concentration)**): the game's icon with its time left.
- Nothing while you don't have it.

Forever hides your buffs from addons in combat. Chronobound doesn't read the buff: it hands the game a frame, and the game draws the buff into it, the same way the default buff bar does.
{: .note }

Move it with `/cb unlock`.

## Settings

In `/cb`, page **Procs**: **Show Clearcasting (Arcane Concentration)** and **Painted Clearcasting (Arcane Concentration)** (both on by default), and
**Sound when Clearcasting (Arcane Concentration) comes** (off by default; once each time you get it).

The icon is a Chronobound painting; its light, sparks and glow are laid on in `tools/react_art`.
