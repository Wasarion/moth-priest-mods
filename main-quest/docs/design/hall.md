# F0/F2: the Hall of Pinned Moths

Build sheet, 18 Dec 2026 (plan t47), brought up to date with what F2 built on 19 Dec. The story: a long hall in Apocrypha's green and black, lined with glass cases. In each, a Duskwing Moth is pinned, and each still whispers the message it carried when it was taken. At the end waits Hermaeus Mora.

F2 built this without waiting for an OK (Wasarion's choice, 18 Dec). He changes what he likes from the pictures.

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
| The closed end | `ApoLgHall1CapClosed01` | placed at y -512, turn 0; it fills y -512 to -256 |
| The hall, six bays | `ApoLgHall1way01` (472 wide, 512 long) | centres at y 0, 512, 1024, 1536, 2048, 2560 |
| The open end | `ApoLgHall1CapOpen01` | placed at y 3072, turn 180; it fills y 2816 to 3072 |
| The platform | `ApoPlatFree01` (1024 x 1024, its top at z 0) | centre (0, 3584) |
| The step between hall and platform | `ApoPlatFreeSm01` | centre (0, 3030), z -13: it covers the gap in the floor |
| Its edge | three `ApoPlatRailCurveLong01` | all at (0, 3584), turns 135, 225 and 315: the open quarter faces the hall |
| So nobody falls off | nine invisible boxes (`CollisionMarker`, 400 x 16 x 512) | seven round the platform, 470 from its middle, and one on each side of the step |
| Under each case | `ApoStand01` (91 high) | see below |
| Paper on the floor | `ApoPaperPile02` | one in each bay |
| Outside | four `ApoStacksFull01` and five `ApoStacksTriple01Low` | seen past the platform; they stand in the water |
| Dark water | nine `DLC2WaterApocrypha1024`, scale 10, side by side | z -900, out of reach. **The cell's own water setting isn't drawn inside**: vanilla places these sheets by hand too |

**In vanilla** this is the corridor in `DLC2Book03Dungeon` at about (-7104, -9440, 1344): three of the same bays in a row, with paper, dust and two lamps.

## The cases

- **The case:** the game's small glass case, `DisplayCaseSmAngled01` (0C5893), its lid tilted towards the player. In vanilla it is a *door* record whose lid opens. Ours is a static with the same mesh, `MPM_MQ_PinnedMothCase`: it can't be opened and gives no prompt.
- **Two pairs in each bay** from the second to the sixth, 56 units either side of the bay's middle, in the wall's alcove. The first bay stays empty. (The sheet first said 128, but there the stands sink into the sloping book piles.)
- **Stands** at x -150 (turn 270) and 150 (turn 90). **Cases** on top at z 93, turned the same way, facing the walkway.
- **In each:** one Duskwing Moth, still, wings spread, with a silver pin: the static `MPM_MQ_PinnedMoth`. `source/make_pinned_moth.py` makes its mesh from our own moth.

**Tried in the game on 18 Dec**, in the vanilla corridor and without saving: six stands with cases, at this distance and height. They fit under the sloping walls, the walkway is wide, and the player looks down into the glass.

## The five whispers

In the order the player meets them. One in each bay, on alternate sides, always in the bay's second pair.

| # | Case at | Whose | Words | Subtitle name |
|---|---|---|---|---|
| 1 | right, y 568 | an old priest of Cyrodiil | "The lamps of the Imperial City are watched again. Stay small." | Pinned Moth |
| 2 | left, y 1080 | the Scattering | "The tower is watched. Leave by different roads." | Pinned Moth |
| 3 | right, y 1592 | Kota-Wasseek | "Skyrim has no priest. Skyrim has no priest. Skyrim has..." | Pinned Moth |
| 4 | left, y 2104 | Jodanya | "Little moth of the marsh. Come where the lamps never sleep." | Jodanya |
| 5 | right, y 2616 | Luna, nearest Mora | "Who reads the Lamp?" | Luna |

They are 512 units apart. Walking, a whisper has time to end before the next case. Running, it doesn't, so a case waits until the one before it is done.

## Built (F4, 19 Dec)

| What | Record |
|---|---|
| The quest `MPM_MQ_Whispers`, with `MPM_MQ_WhispersScript` | 0x1DF |
| Its five scenes, `MPM_MQ_WhisperScene1` to `5`, one line each | 0x1E0, 1E3, 1E6, 1E9, 1EC |
| Their lines (the voice files carry these numbers) | 0x1E1, 1E4, 1E7, 1EA, 1ED |
| Five trigger boxes across the walkway, `MPM_MQ_WhisperTrigger1Ref` to `5Ref`, with `MPM_MQ_WhisperTriggerScript` | 0x1EF to 1F3 |
| Who lends the strangers a voice, never placed: `MPM_MQ_PinnedPriest`, `MPM_MQ_PinnedScattered`, `MPM_MQ_PinnedWatcher` (Kota-Wasseek) | 0x1DC to 1DE |
| The names in the subtitles: `MPM_MQ_NamePinnedMoth`, `NameJodanya`, `NameLuna` | 0x1F4 to 1F6 |

**How it fits together.** A box tells the quest that the player passes a case. The quest plays that case's scene, and marks it heard with its own stage: 10, 20, 30, 40, 50. The scene's actor is the glass case itself, so the voice comes from there (`SOMDialogue3D4000`, the game's own 3D voice setting).

**How it behaves:**
- **Each whisper is heard once.** Turning back gives silence.
- **Never two at once.** A case the player passes too early waits for its turn, with a short silence between.
- **A whisper left far behind comes from beside the player**, from a marker, the way the whispers of stages 20 and 58 do. The game shows no subtitle for a voice more than about 1200 units away, even with Force Subtitle on (measured), so a running player would miss the words. The limit is the script's `TooFar`, 900.
- **Leaving in the middle** stops the whisper. One that wasn't heard to its end starts again when the player passes its case on the next visit.

**The names** are set the way the game names Miraak's voice at the pillars: each case's alias has a *Display Name* message.

**For the voices:** Luna's line uses the recording of stage 20 (line 0x002). Jodanya's uses the one of stage 58 (line 0x0FA) without its last sentence, "Find the one lit at noon." The same whisper, kept. Those two have real voices since 30 Dec. The other three do since 31 Dec, with a voice of their own each. Their files are in the folders of the game's voice types that the three have (`MaleOldKindly`, `FemaleEvenToned`, `FemaleArgonian`). They are never placed, so nobody hears a game actor's voice from them.

**For F5:** running straight through, the fifth whisper ends about 30 seconds after the first began. Mora's scene must wait for `MPM_MQ_Whispers` to be quiet, or it talks over them.

**Tests:** four in `mod.json`, with (F4) in their names, all from `MPM_F-Hall`: at a walk, at a run, turning back, and leaving in the middle.

## Built (F5, 20 Dec)

Hermaeus Mora, at the end of the Hall (his words are new since 30 Dec): the model is Dragonborn's *The Gardener of Men* (`DLC2MQ05`).

| What | Record |
|---|---|
| The quest `MPM_MQ_Mora`, with `MPM_MQ_MoraScript`. Its own stages: 10 his first line is heard, 20 he has made his offer | 0x285 |
| The scene `MPM_MQ_MoraScene`, his first line | 0x296, 0x297 |
| The talk: branch `MPM_MQ_MoraBranch` (Blocking), two topics, two infos (five topics went on 30 Dec) | 0x286; 0x287, 0x288; 0x28E, 0x292 |
| His voice: the talking activator `MPM_MQ_MoraVoice`, placed as `MPM_MQ_MoraRef` | 0x1F7, 0x1F8 |
| His eyes and tentacles, seven pieces, all Dragonborn's own (`MPM_MQ_MoraFace..Ref`) | 0x1F9, 0x1FA, 0x27B to 27F |
| Three green lights on them, on only while he is there | 0x281, 0x282, 0x284 |
| The trigger box where the hall meets the platform, `MPM_MQ_MoraTriggerRef`, with `MPM_MQ_MoraTriggerScript` and Dragonborn's own script for his face | 0x280 |
| The invisible box at the railing to talk to, `MPM_MQ_MoraTalkRef` (Dragonborn's *Hermaeus Mora* activator with the game's `DA04HMActivatorShuntScript`, which passes the click on to his voice) | 0x283 |

**How it goes.** The player steps onto the platform: the eyes open at once, but he waits until no case whispers (45 seconds at most). Then his first line, and the talk opens by itself (see "His words"). The player asks *What do you want from me?*, and his offer appears in the black book. Either answer to it sets stage 73 of the main quest, and he fades.

**How it behaves:**
- **A player who leaves the talk** can look at his eyes from the railing and press E. The talk starts again.
- **A player who walks away from his first line** gets the talk on coming back to the platform.
- **Leaving the Hall with the book in the middle** is fine: he is there again on the next visit. His first line isn't said twice.
- **After the deal** the platform stays empty.
- **His face only fades.** The pieces stay enabled, unseen, also on the next visit (looked at in the game). The game's own script works that way.

**The talk box must not stand at exactly 0 degrees.** With no rotation at all, the game doesn't see it: no name, no E. Turned 180 degrees, the same box works. It also has to stand in front of the invisible wall at the railing (y 4054), so it is at y 4036, 380 x 16 x 300.

**His words** (30 Dec). Every line he says is a whole line of the game's own, in his own voice (*Share Response Data From Info* in the CK), so our mod holds no file of Bethesda's:

| When | Line, with its form ID |
|---|---|
| The player steps onto the platform (0x297) | "I am Hermaeus Mora. I am the guardian of the unseen, and knower of the unknown. I have been watching you, mortal. Most impressive." (03277D in `Skyrim.esm`) |
| The talk opens (0x292) | "Come closer. Bask in my presence." (03277E in `Skyrim.esm`) |
| *What do you want from me?* (0x28E) | "Come, my champion." (032780 in `Skyrim.esm`), then the black book opens with his offer |
| Ending A, *I have the Scroll of the Last Dusk.* (0x89A), and ending C, *The Scroll is in here. Take it.* (0x87A) | "I am Hermaeus Mora. I have been watching you since we last spoke, and I am pleased with your progress." (038A71 in `Dragonborn.esm`), then the black book opens |
| The eye on the casing in Kagr-Bthar (0x866, [casing.md](casing.md)) | "Come closer. Bask in my presence." |

**What he can't say is in his book.** Right after the line, a message box shows what the black book writes, in the words he used to say:

| Message | ID | When |
|---|---|---|
| `MPM_MQ_MoraOfferMessage` | 0xF79 | his offer, with the answers *I'll bring you the Scroll.* and *And if I refuse?* (`MPM_MQ_MoraScript.Offer()`) |
| `MPM_MQ_MoraRefuseMessage` | 0xF7A | after *And if I refuse?* |
| `MPM_MQ_MoraPaidMessage` | 0xF7B | ending A |
| `MPM_MQ_MoraBrassMessage`, `MPM_MQ_MoraBrassEyeMessage` | 0xF7C, 0xF7D | ending C; the second, with one sentence more, if the eye on the casing was ever turned |

After endings A and C the player holds another copy of the book, with a chapter *V. Things Paid For* ([endings.md](endings.md)).

**Which lines can be borrowed** (tried in the game, 30 Dec). Most of his lines from *The Gardener of Men* can't. If the game's line ends the talk (*Goodbye*) or has an *Audio Output Override* of its own, nothing is said, and in a talk the player's question isn't even offered. The same goes for lines from scenes. Three lines from *Unfathomable Depths* (`MS04`) failed in the same way when Shahvee was to say them ([windhelm.md](windhelm.md)), and we don't know why: so try every borrowed line in the game. His own lines still work when their quest, *Discerning the Transmundane* (`DA04`), has been stopped. Our own answer may have both.

**For F6:** `MPM_MQ_Mora` keeps running after stage 73. Objective 73 has no marker: the way out is the book in the player's pack.

**Tests:** five in `mod.json`, with (F5) in their names, all from `MPM_F-Hall`: at a run to the offer, refusing, leaving the talk and opening it again, leaving the Hall in the middle and after the deal, and walking away from his first line.

## Light, sky and sound

- **The light set:** `DLC2ApocryphaNewLightingTemplate` (034C19), the one `DLC2Book03Dungeon` uses, where the corridor we copied is. (The sheet first named 019A81.)
- **The cell** copies `DLC2POIBookLevel01`'s settings: an interior that shows the sky, with the sky from Apocrypha's region, its water, image space and sound space. Its water height is -1000.
- **The music:** `DLC2MUSDungeonApocrypha`.
- **Stone heads:** `ApoHeadScone01` in four pairs, as in vanilla.
- **The light itself:** `DLC2ApoMagicLight01NS` over the middle of every bay (z 230, radius 420, fade 2.2) and a wider one over the platform (radius 600, fade 2.5). None of them casts shadows.
- **At each whispering case,** a faint green light on the glass (`DLC2ApoMagicLight02NS`, radius 160). The silent ones stay darker, so the eye goes to the right case.
- **Dust:** four `FXSlowDustMist`.
- **Dark, but readable** is the goal. Pictures of every bay go to Wasarion in F2.

## Where things happen

| What | Where | Piece |
|---|---|---|
| The player arrives, facing the hall | (0, 0, 0). F2 put a `COCMarkerHeading` there, for `coc` in tests. F3 put `MPM_MQ_PinnedHallMarker` there | F2, F3 |
| The whispers start | five boxes across the walkway, y 504, 1016, 1528, 2040 and 2552, each 400 x 256 x 256 | F4 |
| Mora's scene starts | where the hall meets the platform, y 3072 | F5 |
| Mora's eyes | about (0, 4330, 250), past the edge | F5 |
| The box to talk to | at the railing, (0, 4036, 200) | F5 |

## Names and place

- The cell is `MPM_MQ_PinnedHallCell`, shown as "Apocrypha", as Dragonborn's Black Book places are.
- It has **its own location**, `MPM_MQ_PinnedHallLocation`, *not* under `DLC2ApocryphaLocation`. Dragonborn's script checks for that one, and would send the player to its own marker.
- **Navmesh** in one piece from the closed end to the platform's edge.
