# Part I: the choice and the three endings (stages 100 to 200)

Plan t51, 23 Dec 2026. The story is `quest.md`, "Stage 100 to 135: the endings".

## The way through

```
97 the Scroll --> leave the ruin --> 100 the choice
                                       |
            +--------------------------+--------------------------+
  read the Index, open Scroll   close the casing,          bring it to Luna
            |                   read the Index             or Jodanya
           110 (A)                    |                           |
            |                        130 (C)              115 handed over        
            |                          |                          |  night, or the eye
            |                   135 talk to Luna            120 the attack
            |                          |                          |
            |                          |                    125 Velenne's farewell
            +----------------------->  200 quest complete  <------+
                                       |
                     three days later: Ulpius is gone
```

**An ending has begun** when 110, 115 or 130 is done. Everything that asks uses `MPM_MQ_ChoiceScript.EndingBegun()`, or the same three stages.

## Rules every piece keeps

- Old scripts get no new properties: a save keeps the properties a script had when its quest began. New things go into new scripts, or stand as numbers in the script.
- The Main Quest's fragments only do the journal and the objectives. The ending's own script does the rest and then sets the stage. So a console `setstage 110` shows the journal but changes nothing: tests call the ending's `Begin()`.
- A quest for each ending (`MPM_MQ_EndingA`, `B`, `C`, priority 80). None of them runs in a save before its ending begins, so nothing old can be wrong in them, and their packages and greetings win over the older ones.
- Nobody and nothing is moved or switched in the player's sight.

## I1: the choice (stage 100)

| What | How |
|---|---|
| Stage 100 comes when the player is outside the ruin with 97 done | `MPM_MQ_PlayerChoiceScript`, on the Main Quest's alias `Player`. It also looks when a game is loaded |
| Two objectives, 100 and 101 | shown together; the ending that begins completes one and hides the other |
| All later stages exist from now on: 110, 115, 120, 125, 130, 135 | journal texts and objectives only |
| The black book pulls again, from 100 until an ending begins | `MPM_MQ_IndexScript.BookWorks()` |
| Hermaeus Mora comes again, and says nothing first | `MPM_MQ_MoraScript.WaitsForScroll()`; his old offer (0x291, 0x292) has the condition "73 not done" |
| The casing can be closed on the Scroll: *Close the casing on the Scroll?* with *Moth, then water* and *Leave it open* | using the *Dwarven Casing* in the pack: `MPM_MQ_CasingItemScript` tells `MPM_MQ_ChoiceScript.UseCasing()` on `MPM_MQ_KagrBthar`, whose own stage 30 means "closed". For good: the Scroll is inside |
| The Cult's writ loses its words (endings A and C) | `MPM_MQ_ChoiceScript.BlankWrit()` changes a writ in the pack for `MPM_MQ_CultWritBlank` |

| The casing on its plinth is put right when a game is loaded | `MPM_MQ_PlayerChoiceScript.PutCasingRight()`. The game has a fault with new rooms in light plugins: what a script switched off there stays off when an older save is loaded in the same session. The quest would be stuck without its casing. SSE Engine Fixes repairs it for the whole game |

`MPM_MQ_Quest`'s alias `CultWrit` is *Optional* now: `Clear()` does nothing on an alias that isn't, so the writ stayed a quest item.

New records: `MPM_MQ_CloseCasingMessage` (0x86D), `MPM_MQ_CultWritBlank` (0x86E).

## I2: ending C, the sealed casing (stages 130 and 135)

| Step | What happens |
|---|---|
| 1 | In the Hall, with the casing closed, the player can say *The Scroll is in here. Take it.* (`MPM_MQ_MoraGiveSealed`, in `MPM_MQ_Mora`). He says one line, and the black book opens with his answer ([hall.md](hall.md), "His words"); one sentence more if the eye was ever turned (`MPM_MQ_EyeTurned_Bool`) |
| 2 | The end of his last line starts `MPM_MQ_EndingC` and calls `Begin()`: the casing is gone, stage 130, the black book tells of the brass box, the writ is blank, the player has his gift, he leaves |
| 3 | Luna's two lines by themselves, when the player talks to her in the library (`MPM_MQ_LunaForgotten`, blocking). They set the quest's own stage 10 |
| 4 | Luna and Jodanya stand (`MPM_MQ_EndingCStand`), near the player. If Jodanya is at her door outside, she is put in the library, unseen. Then `MPM_MQ_EndingCScene`: Jodanya's two lines, the moths come to Luna, Velenne's line |
| 5 | Own stage 20: five *Wing Dust*, stage 135, the quest is complete (200) |

While Luna and Jodanya stand for it, their package lets them neither greet nor chat: Luna's greeting broke into Velenne's line in the first try.

If the scene breaks off (the player leaves, a fight), the script sends the moths away and starts it again.

| Record | ID | What it is |
|---|---|---|
| `MPM_MQ_MoraRemembers` *I Will Remember You* | 0x871 | an ability with one effect (0x870) that gives the perk 0x86F: 10% better prices with fences (`JobFenceFaction`), court wizards (`JobCourtWizardFaction`) and Urag gro-Shub, the one book seller of the game. Built like the game's *Allure* and the Blades' *Dragon Infusion* |
| `MPM_MQ_WingDustItem` *Wing Dust* | 0x872 | a scroll item in a small pouch, to throw at somebody: the same Calm as Luna's own Wing Dust (magnitude 100, 8 seconds). Made after USSEP's version of the *Scroll of Calm* |
| `MPM_MQ_IndexOfLostThingsBrass` | 0xF78 | the black book after ending C: "Location: here, in a box of Dwarven brass", and what the bargain gave (*V. Things Paid For*) |
| `MPM_MQ_EndingC` | 0x873 | the quest, priority 80, own stages 10 and 20; Luna, Jodanya and the whisper's marker come from the Main Quest's aliases |

## I3: ending A, the open Scroll (stage 110)

| Step | What happens |
|---|---|
| 1 | In the Hall, with the casing open, the player can say *I have the Scroll of the Last Dusk.* (`MPM_MQ_MoraGiveOpen`). He says one line, and the black book opens with his answer ([hall.md](hall.md), "His words") |
| 2 | The end of his last line starts `MPM_MQ_EndingA` and calls `Begin()`, while the player is still in the Hall, so nobody sees what changes: the Scroll is gone (the empty casing stays, and is no quest item any more), stage 110, the black book has Luna on its first page, the writ is blank, the power *Look It Up*, Luna is in Morthal, the quest is complete (200) |
| 3 | The player reads the way out with the new book, which has the old one's script |

Everybody but the player has forgotten Luna. Three older lines about her stop (condition "110 not done"): Jodanya's (0x1C9), the townspeople's (0x15) and Ulpius's (0x304).

| Record | ID | What it is |
|---|---|---|
| `MPM_MQ_EndingA` | 0x88A | the quest, priority 80. Luna: at the mill 18 to 24 and 8 to 18, at Moorside Inn 0 to 8. Solvig: beside her with soup from 19 to 20. Luna's two greetings |
| `MPM_MQ_StewBowlRef`, `MPM_MQ_SecondBowlRef` | 0x888, 0x889 | a bowl of stew by the mill, and a second bowl on Solvig's table. Statics of our own from the game's meshes, switched on by the ending |
| `MPM_MQ_IndexOfLostThingsHeld` | 0x881 | the black book with Luna's entry, "Location: here.", and *V. Things Paid For*: that everyone but the player has forgotten her |
| `MPM_MQ_LookItUpPower` *Look It Up* | 0x885 | a power, once a day. Its effect tells the small quest `MPM_MQ_LookItUp` (0x883), which points a quest marker at the nearest hidden chest the player hasn't been led to |
| `MPM_MQ_Treasure01` to `08` | 0x892 to 0x899 | markers beside eight chests that always stand outdoors: seven of the game's explorers' chests (`TreasExplorerLootChest`) and the treasure hunter's. The chests themselves aren't changed |

**Luna sits.** In the evening she has a seat of her own on the log pile, `MPM_MQ_LunaSeatRef` (0x8C7, the game's `SitLedgeMarker`), and a *Sit* package that leads to it. By day and at night her packages allow no *special furniture*: with it, a sandbox package uses every work place near, so blind Luna chopped wood and scraped hides at the mill, and after a long Wait she stayed stuck at the tanning rack instead of going to the inn.

**Not the treasure maps' chests.** The plan wanted those, but the game only makes them when the player reads the map: before that nothing is there.

## I4: ending B, the Scroll to Solitude (stages 115, 120 and 125)

`MPM_MQ_EndingBScript` looks every two seconds, and the quest's own stages say how far it is, so a loaded game goes on at the right place.

| Own stage | What happens |
|---|---|
| 10 | The player said *I brought you the Scroll.* to Jodanya or Luna (`MPM_MQ_BroughtScroll`, in the Main Quest). They have the Scroll and the casing, open or closed: stage 115 |
| 15 | Jodanya has said her line in the talk already, so the scene leaves it out |
| 20 | The two lines are said (`MPM_MQ_HandOverScene`). (Since 30 Dec: if Luna or Jodanya is still more than 1,000 units from the player after about ten seconds, and the player doesn't see them, they are put in the hall. Before, the lines could wait forever while one was on the gallery and the other in the bedrooms.) Now it waits for the night, 20:00 to 5:00, with the player in the library. If the eye was ever turned, it doesn't wait |
| 30 | Stage 120, the books open by themselves (`MPM_MQ_OpenBooks` switches them on), and three waves come out, with about eight seconds of rest between them ("The fight" below). If the eye was turned the Lurker comes first. Nothing new comes while the player is outside |
| 40 | The last one is dead, objective 120 is done |
| 50 | `MPM_MQ_FarewellScene`: Velenne's three lines through Luna, the moths lift, Luna, Jodanya. Then stage 125, *Moth Sight*, the bed, and the quest is complete (200) |

Luna and Jodanya can't die. They throw Wing Dust in turn, at the foe nearest to them.

### The fight (29 Dec)

In the first play-through the player, level 20, died very fast. There were eight foes in a small room with no pause, and Dragonborn's lists (`DLC2LvlSeeker`, `DLC2LvlLurker`) only grow upwards: a Seeker is never below level 21 (550 health), a Lurker never below level 24 (818 health). At half health every Seeker also makes doubles of itself: one, and the stronger kinds two or three. They are weak and fall with it. That is the game's own script (`DLC2LvlSeekerMirrorScript`), and we keep it.

| Wave | Below level 30 | From level 30 |
|---|---|---|
| 1 | one Seeker | two Seekers |
| 2 | two Seekers | two Seekers |
| 3 | a Lurker | a Lurker and a Seeker |

- Never more than two at once, not counting the doubles. There are three places, and they take the ones farthest from the player, so the nearest one stays empty. The Lurker comes out in the middle of the open floor, where it has room, unless the player stands there.
- They are placed switched on. `PlaceAtMe` puts somebody exactly on the marker, but `Enable()` moves them up to 300 units away (measured), and then the Lurker stood stuck in a side aisle.
- The Lurker stays on the open floor: every walking triangle outside it is marked *No Large Creatures* in the navmesh, because it got stuck under the low arches of the aisles. In the aisles, the corridor and the living quarters it can't follow the player.
- The second Seeker of a wave goes for Jodanya or Luna first.
- Jodanya stands her ground while the fight lasts (her Confidence is raised to 4, and put back afterwards). Luna runs, and comes back. Without this both ran up the stairs, too far away for their Wing Dust.
- One of them who is down gets up again when it is their turn to throw, and both do between two waves. If one can't throw, the other does.
- The numbers to change are the properties `StrongFrom` (30) and `Rest` (4 looks of two seconds) of `MPM_MQ_EndingBScript`.

**After the fight they must get up again,** or the farewell never comes (it hung in the first tests):
- Somebody essential who is down stays down, even with full health, until their health changes once more. So the script takes one point and gives it back (`GetUp`).
- A blow can throw somebody through the floor or onto a shelf of this small room. If one of them still isn't on a floor about twelve seconds later, the screen goes dark for a moment and both stand in the middle of the hall (`PutRight`).

| Record | ID | What it is |
|---|---|---|
| `MPM_MQ_EndingB` | 0x8A8 | the quest, priority 80. Packages keep Luna and Jodanya inside from the handing over to the end, and standing for the two scenes |
| `MPM_MQ_MothSight` *Moth Sight* | 0x89F | a lesser power: everyone nearby glows for 30 seconds, undead, machines and Daedra too. The two effects are the game's *Aura Whisper* (outdoors 500 feet, indoors 300), with our name. Only the outdoors one has the description, so the magic menu can't show it twice |
| `MPM_MQ_WingDustApocrypha` | 0x8A1 | Wing Dust that works on them: the game's Calm leaves Daedra alone. 6 seconds |
| `MPM_MQ_BookMarker1` to `3` | 0x8A4 to 0x8A6 | where they come out: three places on the open floor, at 930, 450, at 1278, 450 and at 1104, 240. Until 30 Dec the first two were beside the reading table; the table has moved for the open stairs (`library.md`) |
| `MPM_MQ_LibraryGuestBedRef` | 0x8A7 | a bed for the player in the reading gallery, from 125 on |

The foes are Dragonborn's own (`DLC2LvlSeeker`, `DLC2LvlLurker`).

## I5: after every ending (stage 200)

Each ending starts the quest `MPM_MQ_After`. Once every game hour it looks what can be put away, always out of the player's sight, and stops itself when all is done.

| Quest | After an ending |
|---|---|
| `MPM_MQ_Quest`, `MPM_MQ_EndingA`, `B`, `C` | go on: their packages and greetings hold Luna's, Jodanya's and Solvig's days. The Main Quest is complete, but it keeps running, so Luna and Jodanya stay essential |
| `MPM_MQ_KagrBthar`, `MPM_MQ_LookItUp`, `MPM_MQ_Index`, `MPM_MQ_DockSong` | go on |
| `MPM_MQ_Bridge` | men who still wait for the player at the bridge or the falls go away, and the quest stops. Never in the middle of the meeting or the fight |
| `MPM_MQ_Mora`, `MPM_MQ_Whispers` | stop, once the player is out of the Hall |
| `MPM_MQ_UlpiusMorthal` | stops three days later: Ulpius is gone from Morthal, on a ship. No scene and no words |

Stage 200 also lets go of the black book, the writ and the lexicon as quest items.

## What they say afterwards (t54, 28 Dec)

Each ending has greetings of its own, in its own quest, so they win over the older ones: `MPM_MQ_EndingAHellos` (0x891), `MPM_MQ_EndingBHellos` (0x8D7), `MPM_MQ_EndingCHellos` (0x8DF). Luna has three or four each time, Jodanya and Solvig one, and Jodanya her older line about the lamps in B and C. All of them are Random (not *Do all before repeating*: tried on 28 Dec, and with it the voice type's stock greetings, "What can I do for you?", came in between).

After B and C the player can ask Luna *How are you getting on, Luna?* (`MPM_MQ_LunaHowAreYou`, 0x8E7) and *Do you ever regret writing that letter?* (`MPM_MQ_LunaRegret`, 0x8EB).

After ending B the player can also ask Luna or Jodanya *Where is the Scroll now?* (`MPM_MQ_ScrollHidden`, 0xF50; 30 Dec, because the story never said what became of it). They have hidden it in the rock under the lighthouse, and neither says exactly where: Hermaeus Mora could learn it from the player.

- Luna: "In the rock. Jodanya chose the place, and I carried it there myself. I won't tell you where. If he ever asks you, you can say you don't know, and it'll be true."
- Jodanya: "Somewhere no one will look. That is all you will hear from me, and all he will ever hear from you."

## I7: what a second reading found

All scripts of Parts H and I were read once more by somebody who hadn't written them. Fixed since:

- **Ending B:** `OffTheFloor` also looks at the foes, every eight seconds. One that lies under the floor or on a shelf goes back to its book.
- **Hermaeus Mora:** `MPM_MQ_MoraScript.PutRight()`, on loading and when the player comes back to him. The fault with new rooms in light plugins (see I1) could leave him switched off.
- **Ending C:** while the scene waits, Jodanya is brought in and both are helped up, as in ending B.
- **Both:** somebody hit by accident calms down before the scene. A scene that starts again clears its old moths first.

Open (question Q10): by day, ending B shows *Defend the library* at once, but nothing tells the player that the attack comes at night.

## The test saves

| Save | |
|---|---|
| `MPM_I-Choice` | stage 100, outside the ruin's door, the Scroll and the casing in the pack, the casing open, the eye never turned |
| `MPM_I-Eye` | the same, but the eye was turned once first |
