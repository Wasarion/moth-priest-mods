# Kagr-Bthar: the ruin of stages 90 to 97 (plan t49, Part H)

Build sheet, 22 Dec 2026 (H0). Checked in the game's files and in the running game. The story is `quest.md`, "The end dungeon: Kagr-Bthar" and "Stage 90 to 97". The casing and the Scroll have their own sheet, `casing.md`.

**The plan from above:** [kagr-bthar-plan.svg](kagr-bthar-plan.svg). **The walls, piece by piece:** [`source/layouts/kagr-bthar.txt`](../../source/layouts/kagr-bthar.txt), the layout file the Creation Kit builds from (`py mpm.py layout check` / `picture` / `place`).

## The shape

- All of the author's sketch of 5 Dec, in the same places: 101 pieces of the game's Dwarven kit, on its own grid (halls and large rooms 768 units, small rooms 512).
- Of the 150 pairs of pieces that stand next to each other, 140 stand together the same way somewhere in the game's own ruins. The other 10 are rooms back to back with whole walls between them, or a straight hall piece turned around.
- **New, not on the sketch:** two ramps down (256 units each) on the way to the spheres' room, and two up on the way out. So the boss room is the deepest room, as the story says. Without them: three numbers change per room in the layout file.

| Room | Kit | Size | Doors | Who and what |
|---|---|---|---|---|
| Entrance corridor (`en`) | big hall | 3072 long | outside door south; a door north | nobody |
| Kota-Wasseek's room (`kw`) | small room | 1024 x 1024 | east to the corridor; hidden, north | her bones, desk, journal, dead lamp, moths. No enemies |
| Loot room (`lo`) | small room | 1024 x 1024 | hidden, south; east to the corridor | `TreasDwarvenChestSmall`, shelves |
| Trap corridor (`tr`) | big hall | 2304 long | both ends | the trap |
| Small-mobs room (`sm`) | small room | 1536 x 1536 | south, west, north (the way out) | 3 spiders |
| West corridor (`we`) | big hall, a crossing | 1536 long | four | nobody |
| Side rooms (`nr`, `sr`) | small room | 1024 x 1024 | one each | 1 spider each |
| West room (`wr`) | large room | 1536 x 2304 | east, north | 2 spiders |
| North room (`no`), 256 down | small room | 1536 x 1536 | south, north | 2 spiders |
| Spheres' room (`sp`), 512 down | large room | 2304 x 2304 | south, east | 6 spheres |
| Boss room (`bo`), 512 down | large room | 2304 x 2304 | west, south | the Centurion; the casing on its plinth by the east wall |
| Treasure room (`ts`), 512 down | small room | 1536 x 1536 | north, south | `TreasDwarvenChestBoss` |
| The way out (`ou`) | big hall, two ramps up | 3840 long | a door locked from the other side | nobody |

The large rooms are 1,341 high and their openings 1,024, so the Centurion fits. The doors (`DweDoorLarge01`, 261 wide) stand where two hall ends meet.

## Record budget (1,200 for the ruin)

| Part | About |
|---|---|
| Walls (the layout file) | 101 |
| Doors, markers, triggers | 40 |
| Lights and their fittings | 150 |
| Pipes, gears, rubble, floor pieces | 300 |
| Furniture, clutter, loot | 200 |
| Enemies, their hiding places, triggers | 45 |
| Navmesh, room bounds, sound | 30 |
| **Together** | **about 870** |

798 of the plugin's 4,096 records are used, and 638 new ones fit before *Compact Active File Form IDs*. Compact before H3 and before H4.

## What the game does, and we copy

- **The cell**, from Avanchnzel (the Rift's own ruin): lighting template `DwarvenLightingCloseWarm`, image space `DwarvenFoggyImagespace`, acoustics `IntDungeonDwemerMedium`, music `MUSDungeon`.
- **The Location** *Kagr-Bthar*, as `AvanchnzelLocation`: parent `RiftHoldLocation`, keywords `LocSetDwarvenRuin`, `LocTypeDwarvenAutomatons`, `LocTypeDungeon`, `LocTypeClearable`. **The encounter zone**, as `AvanchnzelZone`: lowest level 16. Avanchnzel's never resets; ours doesn't either (the casing and the boss must not come back).
- **Spiders and spheres that wake:** `LvlDwarvenSpiderAmbush` and `LvlDwarvenSphereAmbush`. Each has a linked reference to the thing it hides in (`DwePipeCapSpiderExVert` or `DwePipeCapSpiderExHorz`, `DweSphereCenturionPort01`) and a trigger as its activate parent. The script on them is the game's `masterAmbushScript`. Those that walk about are `LvlDwarvenSpider`.
- **The Centurion:** `LvlDwarvenCenturionAmbush`, linked to a `DweCenturionAmbush01` 80 units behind him, `ambushOnTrigger` on, a trigger as activate parent, level modifier Very Hard, Location Ref Type `Boss`. From Mzinchaleft.
- **The trap:** Mzulft's, a pressure plate (`TrapPressurePlateDwe01`) and spears; the plate is their activate parent. (First plan: Avanchnzel's pistons. They only shove.)
- **The hidden door:** the game has no secret Dwarven door. Its own way comes closest: `DwePtnDoor01NoName` (a panel door without a name) opened by a `DweButton01`, as in Fahlbtharz. Ours shuts flush in the wall of her room, with the button behind her shelf. From the loot room it opens by a button in plain sight, so nobody gets shut in.
- **The one-way door:** a bar on the treasure room's side, `DoorDeadBolt01`, as Avanchnzel has on four of its doors.
- **Her bones:** the game has no Argonian bones and no blanket. So: `BoneHuman…` pieces laid on a `DweFurnitureBedSingle01`, `PeltFloor01` over them as the blanket, the skull on the pillow's place (question 5's pick).

## The falls

- **Ra'veni's body** `0C28B3` lies in the spray right under the falls. A few coins and a purse lie by him.
- **The door's wall:** the sheer rock on the right when you look at the falls. The spot marked for it (192271, -106496) is about 500 units from the body; the exact place is chosen in the Creation Kit (H1).
- **Nobody builds there in the Step Guide list** (its 304 plugins looked through, nothing changed): USSEP changes a few references; Aspens Ablaze, Butterflies, Lanterns of Skyrim, Realistic Water Two and Relighting Skyrim add or change trees, lights and water; Landscape Fixes For Grass Mods changes the ground of the neighbour cells, not of the falls' own two.
- The falls stand on the border of two cells (46,-26 and 46,-27): the door and the books may land in either.
- Vigilants and Dremora stood about 3,000 units away when the test save was tried: they come from another plugin than Skyrim.esm (probably a random encounter), so other visits may look different.
- No record and no name in the game or in our mods is called Kagr-Bthar.

## The door, as built (H1, 22 Dec)

- **The door** `MPM_MQ_KagrDoorOutside` (`DweDoorLarge01Load`) at 192071, -106583, 8204, turned 298, in the thin Dwarven wall `DwePtnWallExBgFrame01`, whose opening fits it. The rock behind is not cut. The wall stood free in front of it until 31 Dec; how it is joined to the rock now is in *Put right after the play-through*.
- **The lock** is one no key opens. `MPM_MQ_KagrDoorScript` answers the player instead of the game, and takes the lock off when somebody with the lexicon comes near. (With the lock still on, the game adds "This lock cannot be picked" to our message.) Once opened, it stays open.
- **Going in** the player stands 110 units inside, looking north; **coming out** a step in front of the door, looking down the creek to the bridge.
- **The book and the note** lie on the dry gravel at the door's foot, not beside the body: in the stream the book was washed away and the note fell through the ground. Both have the game's `defaultDisableHavokOnLoad`, so they stay put until somebody takes them.
- **Stage 90:** the box `MPM_MQ_KagrDoorTrigger` (700 x 700 x 400 units) in front of the door, with the game's `defaultSetStageTrigSCRIPT`, after stage 85.
- **The quest** `MPM_MQ_KagrBthar` starts at the first change of place (or load) after stage 85. It gives Ra'veni his name and points the marker of objectives 85 and 90 at the door.
- **No navmesh was changed outside.** The inside has none yet (H4).

## Kota-Wasseek's room and the loot room, as built (H2, 22 Dec)

- **The bones** are the game's static bones, laid out on `DweFurnitureBedSingle01STATIC`: ribs turned 270 round X (lying down), arms and feet. The skull, legs, hands and tail are from 31 Dec, and the blanket is gone (*Put right after the play-through*).
- **The journal** `MPM_MQ_KotaJournalRef` has the game's `defaultDisableHavokOnLoad`, so nothing pushes it off the desk. The book sets stage 93 by the game's `DefaultOnReadSetQuestStageNotAlias`. That fires when the book opens, so the stage's fragment starts with `Utility.Wait(0.1)`, which only goes on once the book is closed: then the objectives change.
- **Stage 91** is set by the box `MPM_MQ_KotaRoomTrigger` just inside the doorway (a copy of the falls' trigger). Stage 93 sets 91 itself if it is missing, and 91 then shows no objective.
- **The marker** of objectives 91 and 93 is the Main Quest's alias `Waterfall`, moved by `MPM_MQ_KagrBtharScript` (`AtHerRoom`, `ToTheScroll`), as in H1. `MPM_MQ_KagrDeepMarker` stands where the deepest room will be.
- **The hidden door** `MPM_MQ_KotaHiddenDoor` is the see-through panel `DwePtnDoor01NoName`: the player can see there is a room behind it, but not how to open it. Its *Activate Parents* are the two buttons. `MPM_MQ_KotaButton` stands behind her shelf, and its foot shows under the shelf.
- **The moths** come from `MPM_MQ_KagrMothSpawn`, a copy of the Duskwing Moth mod's spawner that works all day, with a leash of 700. Moths need places to land: six `CritterLandingMarker_Small`.
- **The lights** of these two rooms and of the entrance corridor got their own radius and fade with H3's lesson: about 300 for the small ones, 450 to 560 for the ones that light a whole room.
- Loose things lie at the height where they come to rest (measured in the game): shelf boards of `DweShelfSolid02` and `DweShelf02` at 33, 60, 86 and 112 above the shelf, desk top 57.

## The first halls, as built (H3, 22 Dec)

From the trap corridor to the large west room: 36 more wall pieces from the layout file, and about 190 doors, lights and things.

- **Copied from vanilla rooms.** For each room we looked for one in the game's own ruins made of the same pieces, and put its things in ours, in the same places:

| Our room | From |
|---|---|
| Trap corridor (`tr`) | Mzulft (`Mzulft01`): the busts, sconces. Not its spear trap: ours comes in H5 |
| Small-mobs room (`sm`) | a Dwarven entrance hall in Tamriel: columns, benches, barrels, rubble |
| West corridor (`we`) | Mzulft (`Mzulft03`): four pillars with busts |
| North side room (`nr`) | Mzinchaleft (`Mzinchaleft02`): a bedroom |
| South side room (`sr`) | Nchuand-Zel (`NchuandZel05`): tables with scrap metal |
| Large west room (`wr`) | Bthardamz (`Bthardamz01b`): the pipes, the wall with the arch |

- **Left out** on purpose: their enemies, chests and bodies. Enemies come in H5. Two of the chests came back on 29 Dec, and one in the last halls (see "Loot" below). The spider pipes in the large west room (`DwePipeCapSpiderExVert`, `DwePipeCapSpiderExHorz`) stand ready for them.
- **Doors:** eight `DweDoorLarge01`, one at each place where two hall ends meet. `MPM_KB_smDoorN`, the way out, got its bar in H4a. `MPM_KB_wrDoorN` leads down to the last halls (H4a).
- **Lights** have their own radius and fade, as in the vanilla rooms. A `DwarvenOmniLight` left as it is (radius 256) hardly shows.
- No navmesh yet (H4). Room markers and portals are not made yet either.

## The last halls, as built (H4a, 23 Dec)

From the two ramps down to the way out: 50 wall pieces, 6 doors, the bar and about 440 things. All of it stands in the layout file, and `mpm layout write` put it into the plugin.

- **Copied from vanilla rooms**, as in H3:

| Our room | From |
|---|---|
| North room (`no`) | Mzulft (`Mzulft02`) |
| Spheres' room (`sp`) | Raldbthar (`Raldbthar01`): a machine hall with a level floor, and barred niches along its sides |
| Boss room (`bo`) | Bthardamz (`Bthardamz03`): a raised stage in the east, 256 up, with two stairs |
| Treasure room (`ts`) | Nchuand-Zel (`NchuandZel05`) |
| The ramps (`dn`), the way out (`ou`), the hall between spheres and boss (`bh`) | Raldbthar (`Raldbthar01`), Mzulft (`Mzulft02`), Avanchnzel (`Avanchnzel02`) |

- **A copied room must be walked through.** Its doors are often elsewhere than ours, and then something stands in our doorway. Left out for that reason: the south arm of the boss room's stage, and the pipes in the treasure room's south doorway. Mzulft's lecture hall (`Mzulft03`), first choice for the spheres' room, had its seats across the way to the boss.
- **The casing's place** is on the stage, by the east wall. `MPM_MQ_KagrDeepMarker` stands there now (900, 13824, -250). The heap of rubble at that spot is left out.
- **The way out** is the game's own barred door, as in Avanchnzel: `MPM_KB_smDoorN` has the game's script `barredDoor`, the bar `MPM_KB_smBar` (`DoorDeadBolt01`, scale 1.36 to fit the large door) has `doorBar`, and each is the other's linked reference. The box `MPM_KB_smBarNavCut` closes the navmesh there while the bar is down, so nobody tries to walk through the shut door. From the small-mobs room the game says *This door is barred from the other side.* These links stand only in the plugin, not in the layout file.

## The navmesh and the rooms, as built (H4b, 23 Dec)

- **One navmesh** (`000822`), 1,638 triangles in one piece, from the door at the falls to the bar, with both stairs of the boss room's stage. The narrowest place is the way past the pillars of the west corridor, about 110 units.
- **How it was made:** the Creation Kit's **Recast** generation with *Agent Max Climb* 40 and the rest as it stands (one minute). It leaves room for a body round every pillar, grille and barrel. Four gaps were left: the threshold of the spheres' room, the barred door (shut when it was made), a ridge of rubble on the way out, and the lowest step of the two stairs. A script bridged them and drew one clean mesh from the result; the Creation Kit then did *Find Cover*, *Finalize* and *Check*. (The Havok generation, tried first, left floor inside pillars and behind grilles.)
- **If a wall or a big thing moves, the navmesh there must be made again.** Small things may move freely.
- **The door outside** is linked to one triangle of the game's own navmesh at the falls (`106E71`). Nothing else about it is changed, and no neighbour cell is touched.
- **Doors swing to their own north.** Each one is turned so that it opens away from who comes in: a follower stood stuck in the swing of the ones that opened towards her. Going back through a door that has been shut again she may still wait there; opened doors stay open, so it hardly happens.
- **16 rooms and 17 portals** (`MPM_KB_Room...`, `MPM_KB_Portal...`): one box per room, one portal per doorway. A new thing outside every box would not be drawn, so keep things inside them.

## The guards, the trap and the loot, as built (H5, 23 Dec)

| What | Where | How |
|---|---|---|
| `MPM_MQ_KagrSpider1` to `3` | small-mobs room | walk about |
| `4`, `5` | north and south side room | walk about |
| `6` | west room, the corner with the small chest | out of the pipe on the floor, box `MPM_MQ_KagrWakePipe` |
| `7` | west room | out of the middle one of the three pipes, box `MPM_MQ_KagrWakeWest` |
| `8`, `9` | north room | walk about |
| `MPM_MQ_KagrSphere1` to `3` | spheres' room, south half | ports beside the south door and on the west wall, box `MPM_MQ_KagrWakeSpheres1` |
| `4`, `5` | the same, east and north wall | ports, box `MPM_MQ_KagrWakeSpheres2` before the door to the boss |
| `6` | the same | rolls about from the start |
| `MPM_MQ_KagrCenturionRef` | boss room, before the two stairs | hangs in `DweCenturionAmbush01` until the player is about halfway into the room, box `MPM_MQ_KagrWakeBoss` |

- **Places and links are vanilla's.** Bthardamz's pipes and Raldbthar's two ports came with the rooms we copied; the other ports follow the same measures: the sphere 120 before its port, the Centurion 80 before his frame.
- **Levels:** the zone starts at 16. Seen in the game: at player level 16 or lower the spiders are 6, the spheres 16, the Centurion 30; at 45 the higher ones among them are 16 and 24.
- **The trap** is Mzulft's: a plate and spears from the ceiling, here the Dwarven ones (`TrapSpearDwemer01`, 20 of them, 64 apart). The plate lies in the middle of the bay under the first row: it hits who stands or walks there, a runner gets through, and one can walk round it. Pistons alone, as first planned, do no harm; one of them is left in the last bay (`MPM_MQ_KagrPlate2`).
- **Loot** (six chests; three more since 29 Dec, after the first play-through). All are the game's own, with its levelled loot:

| Chest | Where | Base |
|---|---|---|
| `MPM_MQ_LootChest` | the hidden loot room | `TreasDwarvenChestSmall` |
| `MPM_MQ_KagrWestChest` | west room, the corner with the pipe | `TreasDwarvenChestSmall` |
| `MPM_MQ_KagrBedChest` (new) | north side room, behind the panels, by the wall | `TreasDwarvenChestLarge` |
| `MPM_MQ_KagrJewelBox` (new) | the same room, on the pedestal by the bed | `TreasDwarvenJewelryBox`, scale 0.78 |
| `MPM_MQ_KagrSpheresChest` (new) | spheres' room, on the ledge behind the pillar at the west wall; lock Apprentice | `TreasDwarvenChestBoss` |
| `MPM_MQ_KagrBossChest` | treasure room, Location Ref Type *BossContainer* | `TreasDwarvenChestBoss` |

  The three new ones stand where the rooms we copied have theirs (Mzinchaleft's bedroom, Raldbthar's machine hall), outside the navmesh, so it stays as it is. The player gets to them; a follower probably stops short of the bedroom corner. Raldbthar has a `TreasDwarvenChestLarge` behind the pillar; ours is the better kind, since the large one gives everything only by chance. `TreasDwarvenChestBoss` has its origin in the middle: it stands 22 units above the floor's height (the one in the treasure room was sunk by that until 29 Dec).
- **Stage 95** comes from `MPM_MQ_CenturionAliasScript` on the new alias `Centurion` of `MPM_MQ_KagrBthar`. It has two journal texts: one when he is dead, one when he lives (the casing touched, H6).
- **Followers and calm spells** need nothing from us. *Harmony* does nothing to them without the perk *Master of the Mind*, and calms them with it.
- The navmesh goes round the frame, the ports and the chests. The Centurion climbs both stairs of the stage; coming down again he may take his time.

## Put right after the play-through (31 Dec)

The notes from Wasarion's play-through (his pictures 4293 to 4302), and what the kit's `mpm measure` found besides.

- **The door at the falls (4293)** is a gate built into the cliff now. Two thick Dwarven walls (`DweWall01`, `MPM_MQ_KagrGateWallN` and `S`) stand on either side of the frame and run back into the rock, with the same wall once more below them down into the ground (`MPM_MQ_KagrGateFootN` and `S`). `DwePtnWall01` closes the arch over the door from behind, and two platform pieces with fallen stones are the roof. The door, its frame and the trigger stand where they stood. The book and the note lie on the level strip at the sill now: they had hung a little above the gravel, and the south wall would have covered the note. (The gravel is part of the creek piece `FXCreekFlatLong01`, 5 to 14 units above the ground under it.) The game's big gatehouse `DweFacadeFreeExBg01` fits the door too, but the ground falls 200 units in front of it here: its porch would hang in the air and close the way along the bank.
- Three of these pieces (wall and foot in the north, the rear roof) stand north of y -106496, in the next cell. They are persistent, like the door, so that we don't have to change that cell. The front ends of the walls stand on a little of the game's outside navmesh, which we leave as it is: a follower may brush against them.
- **Her bones (4294).** The game has no Argonian skeleton, so this one is put together: a dragon's skull at scale 0.2 and eight dragon neck bones, smaller and smaller, as the tail, with a human's ribs, arms, legs, hands and feet. (The two leg bones are exchanged, the right one on the left; one can't see it.) `MPM_MQ_LizardSkull` and `MPM_MQ_LizardTailBone` are our own records with the game's meshes, because the game's records put snow on them.
- **The bed is higher with the Unofficial Patch.** The patch has its own mesh of this bed, with the fur 7.7 units higher than the game's. The bones lie 6 above the game's own fur: 2 down in the patch's, 6 above the other.
- **Beside the bed (4295):** a small Dwarven table with a bowl and one of the Argonian Account books. **On the desk (4296):** the quill lies on the top (it was down in the wood), and there are a cup and a candle lantern, with a light of its own. Desk and chair stand 38 further east, the desk 20 and the chair 10 further from the wall, so that the floor lamp is clear of the desk and the pillar.
- **The shelf (4297)** stands on the floor, 6.7 lower, and its books with it.
- **Her fire (4298),** right of the basket: a Dwarven bowl with the game's small campfire in it, a spit with a cooking pot (one can cook there), fishing rods, a basket with fish, slaughterfish eggs, a swamp fungal pod and a mounted slaughterfish on the wall. Her journal says she fished the pool at night.
- **The lamps in one's face (4299, 4300):** `dn_06` and `dn_34`, one over each ramp, hung a floor (256) too low, and so did their lights. **The floating rock (4302)** was the floor slab `ou_15`, which stuck out 130 over the top of the ramp; it lies 140 further back.
- **The hole left of the Scroll (4301):** the stage's floor ended 200 before the north wall. `MPM_MQ_KagrStageFloor`, another piece of the same floor, closes it. It is half a unit lower, so that the two don't flicker where they overlap.
- **The hidden treasure room's chest** stood inside a pillar, where nobody could open it. It stands at the west wall now.
- **The navmesh** has eight corners moved, round the new furniture in her room. Nothing else in it is changed. The treasure room's chest and the fish basket stand partly on it.
- Left as they are, because the rooms we copied have them so: the bowls and burners sunk in the pedestals of the corridor, the ports in the walls and the scrap on the tilted cart.

## Test saves

`MPM_H-Casing`: see `casing.md`.

`MPM_H-Waterfall`: stage 87, Ulpius spared, the lexicon in the pack, 10:00, about 500 units from the body.
