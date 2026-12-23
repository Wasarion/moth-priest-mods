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

Until I2 and I3 are built, Hermaeus Mora comes at 100 but there is nothing to say to him.

## The test saves

| Save | |
|---|---|
| `MPM_I-Choice` | stage 100, outside the ruin's door, the Scroll and the casing in the pack, the casing open, the eye never turned |
| `MPM_I-Eye` | the same, but the eye was turned once first |
