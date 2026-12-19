# F0/F2: the Hall of Pinned Moths

Build sheet, 18 Dec 2026 (plan t47). The story: a long hall in Apocrypha's green and black, lined with glass cases. In each, a Duskwing Moth is pinned, and each still whispers the message it carried when it was taken. At the end waits Hermaeus Mora.

F2 builds this without waiting for an OK (Wasarion's choice, 18 Dec). He changes what he likes from the pictures.

![The hall from above](hall-plan.svg)

## In short

- One straight hall, about 50 m long with the end bays, and almost 3 m wide between the cases. The player can see the far end from the start.
- **20 cases**, ten on each side. **Five whisper.**
- Then the hall opens onto a wide platform under Apocrypha's sky, and Mora is beyond its edge.
- No enemies, no loot, no doors. The book is the way out.

## The pieces

All from Dragonborn's own Apocrypha set, used by name. The player walks along +y, the floor is z 0. 1 unit is about 1.4 cm.

| What | Piece | Where |
|---|---|---|
| The closed end | `ApoLgHall1CapClosed01` | behind the start, y -512 to -256 |
| The hall, six bays | `ApoLgHall1way01` (472 wide, 512 long) | centres at y 0, 512, 1024, 1536, 2048, 2560 |
| The open end | `ApoLgHall1CapOpen01` | y 2816 to 3072 |
| The platform | `ApoPlatFree01` (1024 x 1024, its top at z 0) | centre (0, 3584) |
| Its edge | `ApoPlatRailCurveLong01`, plus invisible collision, so nobody falls off | around the platform, open towards the hall |
| Under each case | `ApoStand01` (91 high) | see below |
| Paper on the floor | `ApoPaperPile02` | one or two in each bay |
| Outside | `ApoStacksSingle02` and its kind | seen past the platform and through the vault |
| Dark water | the cell's own water | far below, out of reach |

**In vanilla** this is the corridor in `DLC2Book03Dungeon` at about (-7104, -9440, 1344): three of the same bays in a row, with paper, dust and two lamps.

## The cases

- **The case:** the game's small glass case, `DisplayCaseSmAngled01` (0C5893), its lid tilted towards the player. In vanilla it is a *door* record whose lid opens, so ours is **locked shut or made a static** in F2, and gives no prompt.
- **Two pairs in each bay** from the second to the sixth, 128 units either side of the bay's middle. The first bay stays empty.
- **Stands** at x -125 and 125. **Cases** on top at z 93, turned to face the walkway.
- **In each:** one Duskwing Moth, still, wings spread. F2 makes that mesh from our own moth.

**Tried in the game on 18 Dec**, in the vanilla corridor and without saving: six stands with cases, at this distance and height. They fit under the sloping walls, the walkway is wide, and the player looks down into the glass.

## The five whispers

In the order the player meets them. One in each bay, on alternate sides, always in the bay's second pair.

| # | Case at | Whose | Words | Subtitle name |
|---|---|---|---|---|
| 1 | right, y 640 | an old priest of Cyrodiil | "The lamps of the Imperial City are watched again. Stay small." | Pinned Moth |
| 2 | left, y 1152 | the Scattering | "The tower is watched. Leave by different roads." | Pinned Moth |
| 3 | right, y 1664 | Kota-Wasseek | "Skyrim has no priest. Skyrim has no priest. Skyrim has..." | Pinned Moth |
| 4 | left, y 2176 | Jodanya | "Little moth of the marsh. Come where the lamps never sleep." | Jodanya |
| 5 | right, y 2688 | Luna, nearest Mora | "Who reads the Lamp?" | Luna |

They are 512 units apart. Walking, a whisper has time to end before the next case. **Running, it doesn't**, so F4 must make a case wait until the one before it is done.

## Light, sky and sound

- **The light set:** `DLC2ApocryphaLightingTemplate` (019A81). The darker one (034CE0) is there if the hall looks too bright.
- **The cell** copies `DLC2POIBookLevel01`'s settings: an interior that shows the sky, with the sky from Apocrypha's region, water, its image space and sound space.
- **The music:** `DLC2MUSDungeonApocrypha`.
- **Green lamps:** `ApoHeadScone01` in pairs in every second bay, and two where the hall opens. Each has a light of its own, so the cases near it can be read.
- **At each whispering case,** a faint light on the glass. The silent ones stay darker, so the eye goes to the right case.
- **Dust:** `FXSlowDustMist`.
- **Dark, but readable** is the goal. Pictures of every bay go to Wasarion in F2.

## Where things happen

| What | Where | Piece |
|---|---|---|
| The player arrives, facing the hall | (0, 0, 0) | F3 |
| Mora's scene starts | where the hall meets the platform, y 3072 | F5 |
| Mora's eyes | about (0, 4330, 250), past the edge | F5 |

## Names and place

- The cell is `MPM_MQ_PinnedHallCell`, shown as "Apocrypha", as Dragonborn's Black Book places are.
- It gets **its own location**, *not* under `DLC2ApocryphaLocation`. Dragonborn's script checks for that one, and would send the player to its own marker.
- **Navmesh** from the arrival to the platform's edge.

## Still open for F2

- Whether the platform's corners (it is a square with round corners) look right where the hall meets it. If not, `ApoPlatFreeSm01` can fill the gap.
- Which way the two end pieces turn.
- How the case is kept shut: a locked door record, or a static.
