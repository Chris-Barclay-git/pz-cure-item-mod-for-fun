# Cure Item: a Project Zomboid mod

![Poster](poster.png)

A small mod for Project Zomboid (build 42) that adds an **Antizin Serum**. If your character is infected, right-click the serum in your inventory and choose **Use Serum (Cure Infection)**. It clears the infection and any bites or scratches, and the serum is used up.

I made it for fun, to see how modding works in a game I play.

## How it works

- `42/media/scripts/cureitem_items.txt` defines the serum item
- `42/media/lua/client/CureItem_contextMenu.lua` adds the right-click option, and only shows it when the player is actually infected

## Install

Copy this folder into your Project Zomboid `mods` folder (on Windows, `C:\Users\<you>\Zomboid\mods`) and enable **Cure Item** from the Mods menu.

## Stack

Lua, the Project Zomboid modding API
