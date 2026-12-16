# E0/E1: the hidden library under Solitude Lighthouse

Build sheet, 16 Dec 2026 (plan t46, pieces E0 and E1). The story (`quest.md`, "Stage 60 and 65: the lamp lit at noon"): at the foot of Solitude Lighthouse a **new cellar door** in the rock, with a small lamp beside it that burns day and night; behind it **stairs down** into the **hidden library** cut into the rock: shelves, reading lamps, moths, a bed for Luna. Jodanya, Solitude's blind old lamplighter, lives there. Wasarion's concept picture (`Solitude Hideout\Concept\hideout-concept-1.png`, 30 Nov): stone groin vaults, a lantern hanging from the vault, a lamplighter's store (shelves of lanterns, poles, a workbench with jars and lantern parts), a bed with a fur, a chest, a desk with letters and a map, candles in a wall niche with a moth.

**Wasarion OK'd the room plan in advance** (16 Dec, "roomplan is ok for now"): E1 builds it as written; he adjusts the room afterwards from E1's screenshots if he likes.

## What E0 found (CK closed, from the vanilla Spriggit text and the game)

### The lighthouse cell

- `SolitudeLighthouseExterior01` (Skyrim.esm 0091B0), Tamriel **(-12, 31)**: x -49152 to -45056, y 126976 to 131072. Its Location is `SolitudeLighthouseExteriorLocation` (10FE44), **a child of `SolitudeLocation`** (018A5A). The cells around it have no location (wilderness), except Brinewater Grotto's at (-12, 30) and (-14, 32) and the Dainty Sload's at (-13, 29/30).
- In it (vanilla): the tower `SLighthouse01` (047A34) at -47153, 128558, z -13542; its fire at the top (`SlighthouseActivator`/`SlighthouseFireOff`); the keeper's house door `SHouseDoor03` (03BE8A) at -47828, 128852, which leads to the vanilla interior `SolitudeLighthouse` (016A00, Apprentice lock, a key, owned): **never ours**. The map marker `SolitudeLighthouseMapmarkerRef` (0C016D) at -47782, 128632. West of the house, a vanilla **lamp post with a lantern**: `Slightpost01` (0FF747) + `CandleLanternwithCandle01` (0FF746, scale 1.5) + the light `SLightCandleStreet01` (0FF745). The rest is coast: rocks, cliffs, driftwood, thickets, two snow critter spawns, the treasure map's marker `dunTreasMapSolitudeMarker` (0F4A08) by the beach to the north-east. Two vanilla navmeshes.
- Other plugins in the cell: Update.esm (identical cell, 26 new refs), USSEP (sinks the thicket 075268 a little, puts a ref on the tower's top, adds three small rocks on the beach south-east at about -46700, 127100).

### Conflicts (no clash)

- **Mod Dev** (MO2's `cell_overlaps`): only Skyrim.esm, Update.esm and USSEP touch (-12, 31) and its eight neighbours.
- **The Step Guide list** (its 484 enabled mods, by Nexus ID, against Modmapper's lists for the five cells, 16 Dec): (-12, 31) is edited by USSEP, Realistic Water Two (water), Embers XD (fires and lights) and ELFX / ELFX Exteriors Fixes, which the Step list installs **without a plugin** (meshes only). The neighbours: the same, plus Complete Alchemy and Cooking Overhaul in (-13, 31) and a Realistic Boat Bobbing patch in (-12, 30). All of them change vanilla refs; none places anything new by the rock or changes the navmesh. Our edit is **new refs only** (door, lamp, later a trigger and a marker), so there is nothing to patch.
- Lanterns of Skyrim (in the Step list, the first one, 23378) is not listed for the cell; Lanterns of Skyrim II is, but it isn't in the Step list.

### The lamp, the vanilla way

- **Solitude's street lamps** (in `SolitudeWorld`, 16 of them): `SLightCandleStreet01` lights with an **Enable Parent** (0F80CC, the city's night lamps) and the Emittance `FXLightRegionInvertLightsWhiterun` (08282B), so they are off by day.
- **The lighthouse's own lamp post** (0FF745-0FF747) has **no enable parent**: only that Emittance, which dims its light by day. Its lantern mesh (`CandleLanternwithCandle01`) always shows its flame.
- **Ours (E2):** the same three pieces (`Slightpost01` or a wall bracket, `CandleLanternwithCandle01`, `SLightCandleStreet01`) **without** enable parent and **without** Emittance, so it burns just as bright at noon as at midnight. New refs, no new records.

### The name "Jodanya"

Not in Skyrim.esm, Dawnguard.esm or USSEP (no name, editor ID or text), and no hit on the web (UESP, Nexus). The nearest vanilla name is **Jod**, the captain of Dawnstar's guard: different enough. The name stays.

## The door spot (the walk, 16 Dec)

Walked in the game from `MPM_C-Road` (fast travel to the lighthouse, then the free camera). The lighthouse stands on a rocky headland; its keeper's house opens to the west through a deep stone archway with steps (the vanilla door 03BE8A at the end of it), and the vanilla lamp post stands left of the steps. The path comes from the west, where fast travel lands the player (the map marker's heading marker 02357C at -49890, 128358, in the wilderness cell west of the lighthouse).

**The spot: the west face of the big standing rock `RockL04` (Skyrim.esm 07ADF1, at -47822, 128003, z -13738), just south of the keeper's house, at the edge of the headland over the sea.** From the path the player sees the house's archway and, to its right, the tall rock with our lamp. The cellar door goes in the rock's foot, facing west-north-west towards the house's steps, at about **-47950, 128000, z -13610** (E2 sets it exactly in the CK).

- **In sight of the tower:** yes, the tower rises right behind it.
- **On vanilla navmesh:** yes. The lighthouse cell's navmesh `10588F` has vertices at the rock's west foot (-48040, 128031 and -47823, 128010, z -13610), so the door's outside teleport marker can stand on an existing triangle: no navmesh patch expected.
- **Not the vanilla door:** the keeper's house and its keyed interior stay untouched.
- **The lamp (E2):** on the rock beside the door, or on a vanilla lamp post at its foot: the same pieces as the vanilla post by the house, without enable parent or Emittance.
- **By the sea, under the tallest light:** this fits the hint Luna gets in E4 (question 1), "the moths say the lamp is by the sea, under the tallest light".

A picture from the path: `e0-door-spot.jpg` (sent to Wasarion with this sheet).

**Locations and the test save:** the lighthouse cell is `SolitudeLighthouseExteriorLocation`, under `SolitudeLocation`; the landing spot west of it has no location. So `MPM_E-Lamp` stands at the landing spot, about 1,950 units west of the door, **outside** Solitude's location: when E4 adds Luna's hint (on entering `SolitudeLocation`), walking east into the lighthouse cell fires it.

## The room plan

The room is **a copy of a vanilla room built from Solitude's vault kit**, refurnished: the vanilla way to make a new interior in a city's own style, and the cleanest way to get the vaults exactly as Bethesda joins them.

### The vault kit (found by Use Info, as text)

Solitude's interiors use kit sets by letter. Its stone vaults are the **F set**, in Castle Dour, its towers and the Solitude jail: `SMdF…` (medium: a 256-unit square, 256 high, with groin vault ceilings `SMdFArchCei01`, arches `SMdFArchCor01/02`, `SMdFArchCon01-03`, walls `SMdFWalSol01-07`, doorways `SMdFEntSol01-03`, floors `SMdFFloSol01`, `SMdfFloSol02`) and `SLgF…` (large: 544 square, 531 high, the walls `SLgFWalSol01-06`, columns `SLgFColSol01`, stairs `SLgFStaSol01-04`). Bays are 288 units apart (256 plus a 32-unit wall or column between).

The smallest vanilla room of this set is **`SolitudeCastleDourTower`** (077289, 150 refs): the room at the foot of one of Castle Dour's towers. Two levels: an upper landing with the door in, a **stone stair down** (`SLgFStaSol01`), and below it a vaulted room of four bays with a hearth, joined by `SLgFColSol01` columns. That is the shape of the concept picture and the story ("stairs down… cut into the rock").

**E1 duplicates `SolitudeCastleDourTower` in the CK** as `MPM_MQ_LibraryCell` and then:
- **Remove Cell Navmeshes** first (a copied interior keeps its old navmesh's door links: the B2 lesson), and makes a new navmesh at the end.
- **Deletes both vanilla doors** in the copy (`SHouseDoor01` at the top, to Castle Dour's exterior, and the lower one, to Castle Dour) and all the vanilla clutter (barrels, hay, crates, banners, food, flowers, helmet and shield, cobwebs, the planter). The vault pieces, the stair, the hearth and its fire stay.
- The **lower doorway** is closed with a wall piece of the same set (`SMdFWalSol01`), so the room has one way in.
- The **upper doorway** gets **our inside door** (E1): a vanilla `SHouseDoor01`-style door of Solitude in the same frame, a load door whose outside half comes in E2.

Units: 1 unit is about 1.4 cm, so a bay (288) is about 4 m, the room about 10 m by 16 m on two levels.

### Layout (top level first, as the player comes in)

Coordinates are the copy's own (the room is a new interior, so they mean nothing outside it). +y is north.

**1. The landing, by the door (upper level, z 288; bay at 1248, 640).** The player comes in through our door in the east wall (1520, 640). A small stone landing; the **stair down** goes off it to the west (bay 960, 640): the story's stair ("Mind the third step"). A hanging iron lantern in the doorway's vault. A coat peg rail with a cloak or two.

**2. The lamplighter's store (upper level; bay 1248, 928, north of the landing).** As the concept picture's left half: a workbench table with lantern parts (vanilla lanterns lying down, a hammer, tongs, candles, a spool of thread), clay jars and pots under it; a shelf of vanilla lanterns (`Lantern`, `CandleLanternwithCandle01`, unlit ones as stock); long poles leaning in the corner (vanilla staff shafts or brooms; the real lamplighter's pole is a later piece); a basket of candles.

**3. Jodanya's corner (upper level; bay 960, 928, west of the store).** **Jodanya's bed** (a vanilla single bed with a fur, as the concept), a rug, an end table with a candle, **her chest** (owned by Jodanya, so taking from it is theft), a wardrobe. A desk against the wall with letters, a map of Skyrim, an inkwell and quill (the concept's right side). Since she is blind, almost no candles here: the candles are for her guests and her moths.

**4. The reading gallery (upper level; bay 1248, 352, south of the landing).** Overlooking the library below: a bookshelf, a reading chair and a small table with a candle lamp.

**5. The library (lower level, z 0; four bays 960/1248 × 64/352).** The heart of the room, under the groin vaults:
- **Bookshelves** along the south and west walls, filled with vanilla books (common books only, no quest books, at most 18 per shelf; the vanilla bookshelf containers with their activators, as the Arcanaeum and the Bards College use them).
- A **reading table** in the middle with two chairs, open books, candles in holders, an inkwell.
- The **hearth** by the west wall (the copy's own fire, kept).
- **A hanging lantern** under the central vault (the concept picture's), and reading lamps (candles on the tables and in wall sconces).
- **The moths' niche** in the north wall: candles in a row on a ledge, a vanilla Luna Moth wing and a few dried herbs hanging, as the concept picture's niche with the moth.
- **Duskwing Moths:** one `MPM_critterSpawnDuskwing` (the Duskwing Moth mod's spawner, 4 moths, 20:00 to 05:00, as the mod's own placed spawners) near the hearth and the niche. By day the room has no moths flying, as the mod is made.

**6. Luna's bed (lower level; the alcove under the landing, bay 1248, 640).** A vanilla single bed (owned by Luna: Luna is placed only in E4/E5, so the owner is set then or the bed stays unowned in E1), an end table with a candle, a rug, a small chest without owner for her few things.

### Lights

- **Few shadow lights, at most 2 lights on any object** (the CK's "# of lights" view, red = too many). The vanilla room has three `SolitudeInnLight02Sm` (warm, no shadows), the fire light `SolitudeInnLight03FireMd` and a blue fill: E1 keeps the fire light, keeps two of the three warm fills, removes the blue one, and adds **one shadow light** for the hanging lantern in the library and a small warm light per candle group.
- Lighting template: the vanilla room's (`06AB01`); the ImageSpace and acoustics as the vanilla room (a stone room), **no music** (a quiet room).

### The cell's data

| Field | Value |
|---|---|
| Editor ID | `MPM_MQ_LibraryCell` |
| Name | **Lamplighter's Cellar** (the door and map show it; Wasarion may change the words) |
| Location | a new `MPM_MQ_LibraryLocation` "Lamplighter's Cellar", parent `SolitudeLocation`, keyword `LocTypeDwelling`. Vanilla gives every house in Solitude its own location under `SolitudeLocation` (the keeper's house: `SolitudeLighthouseLocation`, 02009C, LocTypeDwelling + LocTypeHouse). We leave out **LocTypeHouse**, which radiant quests (deliveries, the Thieves Guild's jobs) pick houses by: nobody should be sent to a secret room. |
| Owner | `MPM_MQ_Jodanya` (Owner NPC); not Public Area |
| Lighting template, ImageSpace, Acoustics | as `SolitudeCastleDourTower` |
| Music | none |
| Markers | one `COCMarkerHeading` on the landing, facing the stair; a `NorthMarker` only if the compass is off |

### Navmesh

The whole floor of both levels and the stair (Jodanya and Luna live here). Generate in this cell only (our own interior), clean it up, then **Find Cover, then Finalize**. The triangle under the inside door's teleport marker must be green. E2 links the door to the outside and finalizes again.

## E0's test save and test

- **`MPM_E-Lamp`** (question 7 allows it), made once with `mpm test-save` on 16 Dec, recipe in mod.json: from `MPM_C-Road`, `Game.FastTravel` to `SolitudeLighthouseMapmarkerRef`; the player lands 2,250 units from the marker (at its heading marker), Luna 164 units away; the game's Wait to 10:00 lands at 10:59 (the Wait menu counts whole hours). Stage 58 done, 60 not.
- **Test** "MPM_E-Lamp loads clean" (mod.json): Luna by the player, stage 58 done and below 60, objective 59 shown, the player outside the lighthouse's reach, and the game's own Wait menu opens (the dead-keys check). **Passed 16 Dec.** `mpm ready`: nothing new to look at.

## E1's test

`coc MPM_MQ_LibraryCell` from the main menu: walk it all (both levels, the stair), lights and shadows (screenshots for Wasarion), no "stolen" items on use (a book read, a bed slept in: owned by Jodanya, so sleeping in her bed is a crime until the story allows it; the test checks the message), the navmesh green under the door's teleport marker (CK), `release --check` clean, and the Spriggit diff has no vanilla cell edits.

## What E1 does not do

- The outside door, the lamp and the trigger (E2). The inside door leads nowhere until then; the test uses `coc`.
- Jodanya and Luna in the room (E3, E4, E5).
