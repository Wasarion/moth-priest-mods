# E0/E1/E2: the hidden library under Solitude Lighthouse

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

**The old spot.** Since 29 Dec the door is in the lighthouse's porch: see "The new entrance".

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

**This was the first, small library (16 to 29 Dec).** What stands there now is under "The larger library"; the vault kit, the cell's data and the owner are the same.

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
  - **Changed on 25 Dec:** the long table (212 units) stood right across the archway to Luna's bed. Nobody could walk through, the player neither. Now it is vanilla's square table of the same wood (`CommonTableSquare01`, 90 by 90) at 1290, 55, with one chair on its north side; the second chair stands by the east wall under the gallery (1335, 330). A person needs 50 units of free width; the archway now has about 95.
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

## E2: the door in the rock and the lamp (17 Dec)

All new references in `SolitudeLighthouseExterior01` (cell -12,31); no vanilla reference was edited by hand.

| Ref (Form ID in the plugin) | Base | Where and how |
|---|---|---|
| `MPM_MQ_LibraryDoorOutside` (0x109) | `MineDoor01Load` 037CFE (a wooden mine door with its rock collar) | -47928, 127945, -13615, turned 110° so its front (local −y) faces west-north-west, to the path. Persistent. **Locked at level 255 (Requires Key) with no key**: the player can't pick it, and nothing opens it until E4's script does. Load door to the inside door 0x167 of `MPM_MQ_LibraryCell`. |
| `MPM_MQ_LampPost` (0x10B) | a vanilla lamp post, 0D8759 | -48081, 127788, -13595, turned 20°, beside the door. |
| `MPM_MQ_Lamp` (0x10C) | a vanilla hanging lantern, 02D847, scale 1.5 | under the post's arm. |
| the lamp's light (0x113) | 0B735D (the same light the lighthouse's lanterns use) | in the lantern. Default radius 512, **no enable parent and no Emittance**, so it burns day and night (the vanilla lantern beside the tower fades by day; ours must be "the lamp lit at noon"). |
| `MPM_MQ_LampTrigger` (0x114) | `defaultBlankTrigger` 000F55 | a 400×400×300 box round the lamp and the door, no script yet (E4 adds it). |
| `MPM_MQ_JodanyaDoorMarker` (0x10A) | `XMarkerHeading` 000034 | -48143, 127938, -13615, facing 290° (towards the path): where Jodanya waits by the door. |

**The first spot was too close to the tower.** Seen from the front, the tower wall hid the left third of the door, so the door, the lamp, the trigger and both markers moved 90 units south-south-west (along the rock); now the whole door and its collar show.

**Teleport markers and navmesh.** No navmesh was patched: both arrival points sit on existing triangles.
- Outside (where the player comes out): -48069, 127996, facing 290°, on **vanilla triangle 27** of the lighthouse navmesh 10588F. The outside door links to it.
- Inside: 1420, 640, 288 facing west, on **our triangle 23** (291 until 25 Dec) of navmesh 0x112 (its door triangle lists door 0x167).
- Then **Finalize** in the lighthouse cell, and again in the library cell. Finalize also re-saved the vanilla keeper's-house door 03BE8A (its link to triangle 121, unchanged in the game), overrode both lighthouse navmeshes (10588F, 105893), stitched the neighbouring cells 0091AF, 0091B1, 0091D1 and 003DA6, and changed the navmesh info map NAVI 012FB4. Those are the normal Finalize records; `record_conflicts` shows no new conflict.

## E2's test (17 Dec, from `MPM_E-Lamp`, never saved)

This tested the old door.

- The lamp: its light is on at 11:00 and, after the game's own Wait menu to 00:23, still on (radius 512); at night it glows about as faintly as the vanilla lantern beside the tower.
- The door: locked, lock level 255, no key; pressing E does not open it.
- After `Lock(false)`: through the door into "Lamplighter's Cellar", landing on the floor at 1364, 640, 288, with Luna beside the player; back out, landing in front of the door, with Luna at the outside marker.
- `release --check`: 0 errors. `record_conflicts`: the same groups as before E2.

## The new entrance (29 Dec)

Wasarion, on the first play-through: "The entrance at the lighthouse looks crazy wrong!" The mine door's rock collar stood in front of the rock, not in it, and the sky showed through the door's windows. His idea: a door on the right as you enter the lighthouse, across from the keeper's.

**The porch.** Behind the steps on the tower's west side is a vaulted porch (it is part of the tower's own mesh, `SLighthouse01`). It has two niches of the same shape. The left one holds the keeper's door (03BE8A). The right one was empty: a flat wall at y 128386, 180 wide, and a level floor at z -13534. Our door stands there now.

E2's table above shows the old places. These are the new ones, with the same references, so scripts, packages and tests still find them:

| Ref | Base | Where |
|---|---|---|
| `MPM_MQ_LibraryDoorOutside` (0x109) | `SHouseDoor03` 05D7EA, the same door as the keeper's | -47824, 128363, -13534, turned 180° (y 128402 until 31 Dec: 36 in front of the wall). Still locked at 255, still Jodanya's |
| `MPM_MQ_Lamp` (0x10C) | the same lantern, scale 1.2, on a base of ours, `MPM_MQ_LampLantern` (0x8EF, a movable static: a script can't move the game's fixed one) | -47830, 128480, -13371: hangs from the vault in front of the door |
| the lamp's light (0x113) | the same | -47830, 128480, -13381. The porch is dark by day, so its glow shows from the path at noon |
| `MPM_MQ_LampTrigger` (0x114) | the same box, 360×400×300, not turned | -47790, 128570, -13430: the middle of the porch, where the two niches are. Not the narrow passage from the steps (180 wide): a player who stopped there for Jodanya's talk stood in Luna's way, and she couldn't get to the door |
| `MPM_MQ_JodanyaDoorMarker` (0x10A) | the same | -47775, 128515, -13533: beside her door, facing whoever comes in from the steps |
| `MPM_MQ_LampPost` (0x10B) | | gone: the lantern doesn't need it |

- **Where the player comes out:** -47830, 128490, facing north, on triangle 49 of the game's own navmesh 10588F. It reaches into the niche already, so no navmesh was drawn. Only the link moved, from triangle 27 to 49: in the navmesh's door list, in the door itself, and the *Door* flag of the two triangles (the CK's Finalize sets these three).
- **Black behind the door** (1 Jan): the tower's own flat wall stands right behind it, so its stones showed while the door swung open. Four of the game's black planes (`BlackPlane01`, 0F13C4), `MPM_MQ_LibraryDoorDark1` to `4` (0xFCC to 0xFCF), now stand just in front of that wall (y 128390), turned 90° on X; the other way round they can't be seen. They fill the doorway and its arch, and the closed door hides them.
- **Older saves:** a save keeps the place of a persistent object the player has been near. In saves made after a visit to the lighthouse the door, the lamp and Jodanya's marker still stood at the old rock (seen in `MPM_E-Library`: an empty niche). `MPM_MQ_PorchScript`, on the lamp's trigger, puts the three right when the place loads. New games don't need it, so it can go before the release. **The larger library will meet the same thing:** its beds and markers are persistent too.
- **The inside door** 0x167 has a name now, `MPM_MQ_LibraryDoorInside`, for the test.
- **The keeper's door, the house behind it and the tower's own stairs are untouched.**

## The moths outside (29 Dec)

Wasarion: "We should add some Duskwing Moths outside the lighthouse too."

- Two of the Duskwing Moth mod's own spawners (`MPM_critterSpawnDuskwing`, 4 moths each): `MPM_MQ_LighthouseMoths01` (0xED3) by the game's own lamp post on the path, `MPM_MQ_LighthouseMoths02` (0xED4) by the steps up to Jodanya's lamp.
- They fly from 20:00 to 5:00 in any weather, as everywhere in the mod. By day there are none. In the test the player arrives after dark. When the clock was set by the console with the player standing there already, no moths came in the next minutes, although the game's script looks at the hour again and again.
- 15 of the game's landing markers (`CritterLandingMarker_Small`, 0xED5 to 0xEE3): one at the post's lantern, the rest just above the ground, on points of the game's navmesh, so no moth sits inside a rock.
- They are there from the start of the game, before the quest too.

## The larger library (29 Dec)

Wasarion asked for it after the first play-through and approved the plan, then the empty rooms from ten pictures. The cell is still `MPM_MQ_LibraryCell`, and the quest's own references keep their form IDs; they have only moved. All other furniture is new. Ending B's fight was set up for the open floor afterwards (`endings.md`, "The fight").

### The rooms, as the player comes in

Bays are 288 units apart, floors lie at 0, 288, 576 and 864. +y is north. One bay is about 4 m.

| Room | Where (x, y, floor) | What is there |
|---|---|---|
| Lobby | 96, -800, 864 | the door to the lighthouse in the north wall, a candle, a broom |
| Way down | three stairs over the landings 96, -1664, 576 and 960, -1664, 288 | wall candles |
| Corridor | 960, -800 to -512, 0 | a runner on the floor |
| Hall | x 672 to 1536, y -224 to 928, 0 | the open floor in the middle (the fight's place), ten open shelves with books in the aisles, closed bookcases, a reading table, a desk, the moths' table |
| Gallery | the same, 288 | closed bookcases along the walls, low cupboards as the railing, a desk, a bench to sit and read. Nothing over the north end of the hall |
| Gallery's stair | 1824, 352 up to 1216 | the way up, in a bay of its own in the east, with a candle at each side of its opening |
| Living quarters | x 672 to 1536, y 1216 and 1504, 0 | behind the door at the hall's north end: hearth, dining table, writing table. Jodanya's room in the north-west, Luna's in the north-east, the guest's in the south-west, the lamp workshop in the south-east |

- **Stone:** the same F set. The hall's high vaults are Castle Dour's own (the Emperor's Tower), piece by piece. Underground we use only wall pieces without windows.
- **Bookcases:** `WinterholdBookCase01`, the Arcanaeum's (a container with a few books), two between each pair of columns.
- **The open shelves:** `NobleShelf02` with real books, standing where the player homes' own shelves put them (Hjerim). No skill books, spell books or books with a script. 150 titles, most of them twice. They have the flag "Don't Havok Settle", so they stay where they are until somebody bumps into them.
- **Turning a standing book:** the game turns an object around its upright axis first and the other two after. So one book needs different numbers at each wall: north side -90, -90, 0; east -90, 0, 0; south -90, 90, 0; west 90, 0, 180.

### Light

- The base light is warmer and brighter than Castle Dour's, and lamps no longer fade out after a few steps (`LightFadeBegin` was 100).
- `Radius` on a placed light is **added** to the light's own radius. A floor or wall piece takes only a few lights; with too many, the game drops some and a piece turns dark with a hard edge. So the hall has two large lamps at each chandelier, and the lamps along the walls are short and strong.

### Navmesh

498 triangles in one piece (made again on 31 Dec, when the furniture was moved): all four floors, the stairs, the gallery and every room. It is made as text, not in the CK: a grid of 16 units over the floors, minus everything solid, 32 units from walls and furniture and at least 48 wide, joined into rectangles and then triangles. The door links to triangle 219. Everything but the hall's open floor (up to y 608; the reading table stands north of that) is marked *No Large Creatures*, for ending B's Lurker. No cover data (Find Cover), which only matters for archers. **Move furniture here? Then the navmesh must change too.**

### Older saves and the scripts

- `MPM_MQ_LibraryPlacesScript`, on `MPM_MQ_LibraryPlaces` in the hall, puts the inside door, the three beds and the markers right when the room loads, as the porch's script does outside.
- `MPM_MQ_GetUpScript`: Luna or Jodanya between two floors, on top of a bed or under the floor when the room loads (an older save) comes to the middle of the hall.
- `MPM_MQ_EndingBScript`: "off the floor" knows the new floors, and Luna and Jodanya wait with the attack until the player is in the hall, not on the stairs.
- `MPM_MQ_LibraryTalkHall` (000EAA), a new package for Luna and Jodanya between stages 62 and 63: they come in and stay in the hall (within 250 of the floor marker; 500 until 30 Dec, and then one of them could sit too far from the player for the talk to begin), so the first talk can begin. `MPM_MQ_EndingBStand` and `MPM_MQ_EndingCStand` now bring them to the player (within 300), who may just as well be in the living quarters. Before, they said "stand where you are". In the small room everyone was near anyway; in the large one the talks, which want both within 1000 units of the player, never began.
- `MPM_MQ_LibraryFloorMarker` (000D82) is now the middle of the hall's open floor (1104, 420 since 30 Dec).
- The room's `coc` marker is in the hall, not in the lobby, so that a test that uses `coc` starts near Luna and Jodanya.

### Everything on its place (31 Dec)

Wasarion walked through the library with a notepad: things stood in walls, hung in the air or were turned the wrong way. Every thing in the room is now measured against its real mesh, with the dev kit's `mpm measure`, instead of judged from pictures. About 280 of 817 things weren't right, most of them books.

- **One way up is enough.** The open wooden stairs of 30 Dec (0xF53) are gone. The reading table stands along the hall again, with the open books over its two ends, and the gallery's west railing has its two low cupboards back (0xE09, 0xE0A). The markers for Luna and Jodanya stay where they were put on 30 Dec. So that players find the stair in the east, a candle burns on the pillar at each side of its opening, with a light behind them.
- **Books** stand on their boards: all 300 were some units above the board (2 to 12). The boards of `NobleShelf02` are 15.5, 61.0, 103.7 and 146.4 above its foot.
- **Candles:** 17 tall candle stands were inside pillars or walls. They are wall candles on those pillars now (`ImpWallSconceCandle02`, 150 up), each with its light in front of it. The three in the hall's corners stand on the floor beside their pillars.
- **Bedside tables:** the drawers face the room, and the lanterns stand on the tables.
- **The two benches** were 240 wide, in niches of 175. They are `UpperBench02` now, 122 wide and with a back.
- **The rest:** the end table beside the gallery's bench, the firewood, the workshop's table, shelf and chair stood partly in walls. The two brooms were halfway through the floor, and lean on a wall now.
- **The door to the lighthouse** stood 36 in front of its niche's wall. It is in the wall now, and the lantern's chain reaches the vault ("The new entrance", above).
- **Still in the air, on purpose:** the two open books over the hall, `MPM_MQ_OpenBookAir1` and `2`.

### Less waiting on the first visit (30 Dec)

Wasarion: "Took long time until Luna entered the library after me. Took also long time until I could speak with Jodanya." The first talk began at the top of the stairs, two seconds after the player had come in. A player who went on down missed it and then waited: the talk held the two up there for half a minute, and after that they mostly didn't walk down the stairs at all, but stood where they were (measured from `MPM_E-Lamp`). Now the talk begins in the hall, and `MPM_MQ_LunaLibraryScript` puts Luna and Jodanya there while the player is still on the stairs and isn't looking at them. The same if they are still outside. If they are in sight all the way down, they come ten seconds after the player.

## The new navmesh (25 Dec)

**The small library's, replaced on 29 Dec** ("The larger library"). Kept for what it taught us.

E1's navmesh (Havok, 334 triangles) ran right up to the walls: 30 units into the foot of the gallery's arch, 50 units past the edge of the stair, and between Jodanya's chair and her table. With the player in the room people walked into the stone and stood there. Out of 18 evenings Luna reached her bed 2 times, Jodanya never.

- **The new one** has 90 triangles, one piece, both floors and the stair. It is Bethesda's own navmesh of this room (`SolitudeCastleDourTower`, 077289; ours is a copy of it), joined with what the CK's Recast generation found (body width 20), minus our furniture with room around it. Find Cover, Finalize and Check in the CK: no faults. The door links to it (triangle 23).
- **Not in it, on purpose:** the space north of Luna's end table on the lower floor. Nobody can get past the end table, and nothing is there.
- **Move furniture here? Then look at the navmesh too**, and leave 50 units for a person, better 80.
- **Jodanya's chair** at her writing table is now `UpperChair01R`: she sits down and gets up on the open side. With the plain chair she got up forwards, into the table; there is no room for a person south of the chair either, so the navmesh stops before it.
- **`MPM_MQ_LibraryFloorMarker`** (000D82, at 1000, 790, on the upper floor) is the middle of Luna's stay in the library and of ending B's `MPM_MQ_EndingBInside`, and the place where endings B and C bring Jodanya in. It was Jodanya's bed: the game puts somebody who arrives unseen exactly there, so Luna stood on top of the bed. The two ending scripts find the marker by its form ID and keep their old property, because a save keeps the properties a script had. In older saves `MPM_MQ_GetUpScript` takes her off the bed when the room loads.
- Ending C's marker `MPM_MQ_BookMarker2` and `MPM_MQ_OpenBook05` stood inside the stair (at floor height); they are on the steps now.
