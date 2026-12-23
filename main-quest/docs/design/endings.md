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
            |                        130 (C)              115 handed over (quiet)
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
| All later stages exist from now on: 110, 115 (quiet), 120, 125, 130, 135 | journal texts and objectives only |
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
| 1 | In the Hall, with the casing closed, the player can say *The Scroll is in here. Take it.* (`MPM_MQ_MoraGiveSealed`, in `MPM_MQ_Mora`). Five lines; a sixth if the eye was ever turned (`MPM_MQ_EyeTurned_Bool`) |
| 2 | The end of his last line starts `MPM_MQ_EndingC` and calls `Begin()`: the casing is gone, stage 130, the writ is blank, the player has his gift, he leaves |
| 3 | Luna's two lines by themselves, when the player talks to her in the library (`MPM_MQ_LunaForgotten`, blocking). They set the quest's own stage 10 |
| 4 | Luna and Jodanya stand (`MPM_MQ_EndingCStand`), near the player. If Jodanya is at her door outside, she is put in the library, unseen. Then `MPM_MQ_EndingCScene`: Jodanya's two lines, the moths come to Luna, Velenne's line |
| 5 | Own stage 20: five *Wing Dust*, stage 135, the quest is complete (200) |

While Luna and Jodanya stand for it, their package lets them neither greet nor chat: Luna's greeting broke into Velenne's line in the first try.

If the scene breaks off (the player leaves, a fight), the script sends the moths away and starts it again.

| Record | ID | What it is |
|---|---|---|
| `MPM_MQ_MoraRemembers` *I Will Remember You* | 0x871 | an ability with one effect (0x870) that gives the perk 0x86F: 10% better prices with fences (`JobFenceFaction`), court wizards (`JobCourtWizardFaction`) and Urag gro-Shub, the one book seller of the game. Built like the game's *Allure* and the Blades' *Dragon Infusion* |
| `MPM_MQ_WingDustItem` *Wing Dust* | 0x872 | a scroll item in a small pouch, to throw at somebody: the same Calm as Luna's own Wing Dust (magnitude 100, 8 seconds). Made after USSEP's version of the *Scroll of Calm* |
| `MPM_MQ_EndingC` | 0x873 | the quest, priority 80, own stages 10 and 20; Luna, Jodanya and the whisper's marker come from the Main Quest's aliases |

## I3: ending A, the open Scroll (stage 110)

| Step | What happens |
|---|---|
| 1 | In the Hall, with the casing open, the player can say *I have the Scroll of the Last Dusk.* (`MPM_MQ_MoraGiveOpen`). Five lines |
| 2 | The end of his last line starts `MPM_MQ_EndingA` and calls `Begin()`, while the player is still in the Hall, so nobody sees what changes: the Scroll is gone (the empty casing stays, and is no quest item any more), stage 110, the black book has Luna on its first page, the writ is blank, the power *Look It Up*, Luna is in Morthal, the quest is complete (200) |
| 3 | The player reads the way out with the new book, which has the old one's script |

Everybody but the player has forgotten Luna. Four older lines about her stop (condition "110 not done"): Jodanya's (0x1C9), the townspeople's (0x15), Lami's (0x10) and Ulpius's (0x304).

| Record | ID | What it is |
|---|---|---|
| `MPM_MQ_EndingA` | 0x88A | the quest, priority 80. Luna: at the mill 18 to 24 and 8 to 18, at Moorside Inn 0 to 8. Solvig: beside her with soup from 19 to 20. Luna's two greetings |
| `MPM_MQ_StewBowlRef`, `MPM_MQ_SecondBowlRef` | 0x888, 0x889 | a bowl of stew by the mill, and a second bowl on Solvig's table. Statics of our own from the game's meshes, switched on by the ending |
| `MPM_MQ_IndexOfLostThingsHeld` | 0x881 | the black book with Luna's entry, and "Location: here." |
| `MPM_MQ_LookItUpPower` *Look It Up* | 0x885 | a power, once a day. Its effect tells the small quest `MPM_MQ_LookItUp` (0x883), which points a quest marker at the nearest hidden chest the player hasn't been led to |
| `MPM_MQ_Treasure01` to `08` | 0x892 to 0x899 | markers beside eight chests that always stand outdoors: seven of the game's explorers' chests (`TreasExplorerLootChest`) and the treasure hunter's. The chests themselves aren't changed |

**Luna sits.** In the evening she has a seat of her own on the log pile, `MPM_MQ_LunaSeatRef` (0x8C7, the game's `SitLedgeMarker`), and a *Sit* package that leads to it. By day and at night her packages allow no *special furniture*: with it, a sandbox package uses every work place near, so blind Luna chopped wood and scraped hides at the mill, and after a long Wait she stayed stuck at the tanning rack instead of going to the inn.

**Not the treasure maps' chests.** The plan wanted those, but the game only makes them when the player reads the map: before that nothing is there.

## The test saves

| Save | |
|---|---|
| `MPM_I-Choice` | stage 100, outside the ruin's door, the Scroll and the casing in the pack, the casing open, the eye never turned |
| `MPM_I-Eye` | the same, but the eye was turned once first |
