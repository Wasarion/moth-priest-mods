# C5: Brother Ulpius and the hired swords

Build sheet, 9 Dec 2026 (plan t44, piece C5). Who he is comes from the story (`kb/characters/ulpius-cato.md` in dusk-wing-writer). He is an Imperial zealot in grey lay robes with a mace, a lay brother of the Cult who carries its letters and reads them. After the Moth Priest's report he comes to Luna's house with three hired swords and the Cult's writ. The writ's text is the story's own (`books/cult-writ.md`).

This piece only makes them and has them wait at Solvig's door from stage 40 on. The fight (stage 50) is C6, and his yield and the writ's stage (53, 55) are C7.

## The vanilla way: created at a marker, enabled by a stage

Ambushers are not placed by hand in Morthal. The quest **creates** them at a marker, *Initially Disabled*, and stage 40 enables them. This is the pattern from the CK knowledge base, file 8, The Tools of Kagrenac. They exist from the quest's start, unseen. They appear at stage 40 whether or not the sealed letter is read, as the story wants: the ambush comes either way.

Only one reference is new in Morthal's cell: the marker.

| Reference | Base | Where |
|---|---|---|
| `MPM_MQ_AmbushMarker` | `XMarkerHeading` | at the foot of Solvig's porch steps, in front of `MPM_MQ_SolvigHouseDoorOut`: (−40499, 72050, −13600), facing the door; persistent (an alias's Specific Reference) |

## The records

**`MPM_MQ_Ulpius`** (NPC):

| Field | Value | Why |
|---|---|---|
| Name | Brother Ulpius | what the player sees before he gives his name. The journal uses his full name from stage 53 |
| Race | ImperialRace, male | the story |
| Voice type | `MPM_UlpiusVoice` (F5A) | his own (30 Dec; MaleCommoner until then), so nothing he says is in a game actor's voice |
| Outfit | `MPM_MQ_UlpiusOutfit`: `ClothesMonkRobesColorGrey` and `ClothesMonkBoots`; an `IronMace` in his inventory | the story; vanilla first |
| Class, level | `CombatWarrior1H`, level scaled to the player, from 4 to 40 (from 10 until 29 Dec) | he fights until he yields (C7) |
| Flags | Unique, Protected | he yields in C7; Protected (kept from the copy of Aurelian) means only the player can kill him |
| AI Data | Unaggressive, Brave; Helps Allies | he waits at the door until C6 starts the fight |
| Faction | `MPM_MQ_CultAmbushFaction`, on the record | as vanilla's hired thugs (WIThug) have theirs |
| Face | made in the CK from Aurelian's copy: black hair (HairMaleRedguard1), clean-shaven, grey eyes | CK only. FaceGen exported in G4 (21 Dec): `000000D9.nif` and `.dds` |

**`MPM_MQ_CultSword`** (NPC, *Hired Sword*): made as vanilla's hired thug `WIThug` is, through **Template Data** on `LvlBanditMeleeAny`, the game's ordinary bandits (until 29 Dec `LvlBanditBoss`, see "How strong they are"). It inherits Traits, Stats, Inventory, Spells, Script, the default package list, Attack Data and Keywords, so the swords look different and grow a little with the player. It doesn't inherit Factions or AI Data: those are ours, `MPM_MQ_CultAmbushFaction` on the record and Unaggressive, Brave, Helps Allies, so they are calm until stage 50.

**`MPM_MQ_CultAmbushFaction`**: Ulpius and the swords, allies of each other (a relation to itself, as WIThugFaction has). Neutral to the player for now. C6 turns them on the player.

**`MPM_MQ_AmbushWait`** (package): a copy of `MPM_MQ_AurelianSandboxCamp`: Sandbox near the editor location (for a created reference: where it was made, the marker), radius 300. No sleeping, eating, sitting or furniture: they stand about the door.

**`MPM_MQ_CultWrit`** (Book, *Writ of the Elder Priests*): a copy of `MPM_MQ_LunaLetter` (renamed alone and saved first), without its script. The text is from `books/cult-writ.md`, with its page break and the handwritten last lines. Reading it sets stage 55 in C7, not here.

## How strong they are (29 Dec)

In the first play-through this fight was very hard. The swords were bandit chiefs, who are never below level 6, and Ulpius was never below level 10. Measured in the game, one fight each, with a player who only stands there while the console takes health from the foes at a steady pace (about 12 a second at level 1, 37 at level 20):

| Player | Version | A sword | Ulpius | Damage to the player in the whole fight |
|---|---|---|---|---|
| level 1 | before | level 6, 155 health | level 10, 155 health | 241 (a new player has 100, and lost that much in 18 seconds) |
| level 1 | now | level 1, 35 health | level 4, 85 health | 79 |
| level 20 | before | level 6, 155 health | level 20, 271 health | 124 |
| level 20 | now | level 5, 109 health (in this fight) | level 20, 271 health | 112 |

**The swords stay easy for a strong player.** Two things decide a sword's level, at the moment the swords appear (stage 40):
- An alias that creates somebody, without a level of its own, counts as *Easy*: about a third of the player's level.
- The game's list of ordinary bandits then picks at random from every step up to there. At player level 20 a sword is level 1 (35 health) or level 5 (109 health).

We keep both: the fight should be easy to get through, and Ulpius grows with the player. To make the swords stronger, set Level to *Medium* on the aliases `CultSword1` to `3`, as many vanilla quests do. That only raises the highest step: a level 1 sword can still come.

## The quest's aliases (MPM_MQ_Quest)

In this order, because an alias created *in* or *at* another must come after it:

| Alias | Fill | Flags | On the alias |
|---|---|---|---|
| `AmbushMarker` | Specific Reference `MPM_MQ_AmbushMarker` | | |
| `Ulpius` | Create Reference to Object `MPM_MQ_Ulpius`, **At** `AmbushMarker` | Initially Disabled | package `MPM_MQ_AmbushWait` |
| `CultSword1`, `CultSword2`, `CultSword3` | Create Reference to Object `MPM_MQ_CultSword`, At `AmbushMarker` | Initially Disabled | the same package |
| `CultWrit` | Create Reference to Object `MPM_MQ_CultWrit`, **In** `Ulpius` | Quest Object | |

Stage 40's fragment (after `Refused()`) enables the four:

```papyrus
Alias_Ulpius.GetReference().Enable()
Alias_CultSword1.GetReference().Enable()
Alias_CultSword2.GetReference().Enable()
Alias_CultSword3.GetReference().Enable()
```

## Test (mod.json)

"Brother Ulpius and his hired swords wait at Solvig's door after stage 40, not before (C5)", from `MPM_C-Glade`, the quest run again to stage 35:
- before stage 40, Ulpius is disabled;
- `setstage 40`: he is enabled, the writ is in his pack, he stands about 200 units from the marker, not hostile, and five actors are at the door (the player, Ulpius and the three swords). A screenshot shows them.

Created references get the game's own IDs (FF...). Ulpius kept FF000B49 in every run; the swords' IDs changed, so the test counts them instead, and DevBench lists disabled actors too, so the count only says they are there after stage 40. The swords' enabling was checked by hand on 9 Dec (`IsDisabled` false after stage 40). A kit step that finds a quest alias's reference would let the test check them by name.

Not in this piece: the fight (C6), Luna staying home from stage 40 (C6), his yield, the talk and the writ's stage 55 (C7), his FaceGen.