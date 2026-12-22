# The casing and the Scroll of the Last Dusk (stages 95 and 97)

Build sheet, 22 Dec 2026 (plan t49, H0; built in H6). The story is `quest.md`, "Stage 97, the casing", and `books/kota-wasseek-journal.md`: "Sheeh, tah-ka. Nak ixi." (the moth, then the water, never the eye).

## The things

| Thing | How |
|---|---|
| The plinth | `DweClutterPedestal01`, 87 high, by the east wall of the boss room |
| The casing on it | an activator with the model of the game's small Dwarven box (`DweContainter02.nif`: 54 x 72 x 41, a thing one can carry) |
| The three dials | three activators on the casing's front. Which model is chosen in the CK, by picture: a small `DwePipeCap01` or `DwePipeValve01` first |
| *Dwarven Casing* | a Misc Item with the box's model, a quest item |
| *The Scroll of the Last Dusk* | a Book with the vanilla scroll's model (`ElderScrollFurled.nif`), a quest item |

## The order

One script on the casing remembers how far the player is (0 or 1). A dial tells it which one was turned.

| Turned | Remembered | What happens |
|---|---|---|
| Winged shape | 0 | it clicks, and 1 is remembered |
| Wavy lines | 1 | **the casing opens: stage 97**, both items to the player, the plinth is empty |
| Winged shape | 1 | "The dials turn back with a click.", back to 0 |
| Wavy lines | 0 | the same, stays 0 |
| Eye | any | "The casing locks." 5 seconds, back to 0, the whisper "There you are." every time. The first time `MPM_MQ_EyeTurned_Bool` becomes 1 |

While it is locked, a dial does nothing. The lock always ends: a timer (`RegisterForSingleUpdate`), and also looked at when the cell loads, so leaving in those 5 seconds can't leave it locked.

Touching the casing or a dial sets stage 95 if the Centurion still lives (calmed, or sneaked past).

## Reading the Scroll

The game's Elder Scrolls are Books whose script runs on `OnEquipped` (`ElderScrollScript` on `DA04ElderScroll`). Read in the wrong place, that script does this: menus off, first person, `ElderScrollHandAttachArmor` on, the idle `idleReadElderScroll`, the effect `FXReadElderScrollEffect` for 8.1 seconds, the image `FXReadScrollsBlindImod`, the sounds, then the idle stops, the armor goes and the menus come back.

Ours is a new script that does the same with the same vanilla records (never the vanilla script itself: it asks about the main quest, MQ206). The first time only, while blind: the three lines of the vision, then `Game.AddPerkPoints(1)`, a function of the game itself, not SKSE. "First time" is a flag on the script, set **before** the point is given.

Reading in a fight or on a seat: the game's script leaves the idle out when the player sits. Ours too.
