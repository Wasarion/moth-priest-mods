# Aurelian Sevo and his camp (plan t44, piece C2)

Build sheet, 9 Dec 2026. Who he is comes from the story's notes (`kb/characters/aurelian-sevo.md` in dusk-wing-writer): an Imperial Moth Priest of the Cult of the Ancestor Moth, sighted, middle-aged and careful, camped at the Ancestor Glade to watch it. Luna's moths say "He reads a lot and sleeps badly." He is there from the start of the game (t44, question 9); he only talks about the letter after stage 35 (piece C3).

## The NPC: `MPM_MQ_Aurelian`

| Field | Value | Why |
|---|---|---|
| Name | Aurelian Sevo | the story |
| Race | ImperialRace, male | the story |
| Voice type | MaleEvenToned | t44 question 3, until the voices are decided |
| Outfit | `DLC1MothPriestNoBlindfoldOutfit` (Dawnguard) | vanilla: Dexion's own robes and sandals, without the blindfold (Aurelian can see) |
| Class | `CombatSpellsword` | as Dexion |
| Level | as Dexion: PC level mult, 10–40 | as Dexion |
| Flags | Unique; Protected (only the player can kill him) | the quest makes him Essential through its alias while it needs him |
| AI Data | Unaggressive, Cautious, Helps Nobody, Morality No Crime, Energy 30 | a calm reader, not a fighter |
| Face | made in the CK: grey hair (`HairColor14Grey`), beard `HumanBeard08`; no face-tint changes (the CK's tint slider took no input) | CK only; FaceGen in `000000B8.nif/.dds` |
| Reference | `MPM_MQ_AurelianRef` | the kit's tests find speakers by `<EditorID>Ref` |

**His day** (his life, so on his NPC record; vanilla pattern from Arniel Gane and Paratus: timed packages above a catch-all sandbox):

1. `MPM_MQ_AurelianSleep2x5`: Sleep in his bedroll at 02:00 for 5 hours. He goes to bed late and gets up early: he "sleeps badly".
2. `MPM_MQ_AurelianRead18x8`: UseIdleMarker on the camp's `BookReadingIdleMarker` (vanilla, the one Saarthal's and Mzulft's scholars use), 18:00 for 8 hours. He reads by the fire until two.
3. `MPM_MQ_AurelianSandboxCamp`: Sandbox around his editor location, radius 512, sleeping off. By day he potters about the camp, sits and reads.

## The camp, in `DLC1AncestorGladeExterior` (Tamriel −4, −24)

All vanilla. As built (9 Dec), its references and where they stand:

| Reference | Base (Skyrim.esm) | Form ID | Position (x, y, z) | Notes |
|---|---|---|---|---|
| `MPM_MQ_AurelianFire` | `Campfire01LandBurning_Heavy_SN` | 0BB | −13230, −95900, 9480 | |
| (light, no editor ID) | `LightCampFire01` | 0C1 | −13230, −95900, 9587 | above the fire |
| `MPM_MQ_AurelianTent` | `ImperialTentSmallSnow` | 0C2 | −13440, −95930, 9466 | turned 90° |
| `MPM_MQ_AurelianBedroll` | `Bedroll01F` | 0B9 | −13440, −95930, 9468 | in the tent; his (owner); persistent |
| `MPM_MQ_AurelianReadMarker` | `BookReadingIdleMarker` | 0BA | −13170, −95980, 9480 | by the fire; persistent |
| `MPM_MQ_AurelianTable` | `CommonTableSquare01` | 0C0 | −13320, −96060, 9480 | |
| (book) | `Book2CommonPensionOfAncestorMoth` | 0BD | on the table | his |
| (book) | `Book4RareEffectsOfTheElderScrolls` | 0BC | on the table | his |
| `MPM_MQ_AurelianChest` | `LargeChestNoRespawn` | 0BF | −13370, −95770, 9478 | his |
| `MPM_MQ_AurelianRef` | `MPM_MQ_Aurelian` (0B8) | 0BE | −13300, −95850, 9480 | persistent |

The Form IDs are after the CK's *Compact Active File Form IDs* (they were 350B and up before it).

- **Only in the exterior cell**: nothing in the Glade's own worldspace (t44, question 2).
- **At least about 400 units from the Glade's door** (`020048D7`, at −12724, −96504). Vanilla Landscape Corrections (in the Step Guide list, not in Mod Dev) lowers the ground by up to 192 units in a small patch around the door, and changes nothing else in this cell. Away from that patch the camp stands on the same ground with or without it.
- **Conflict check (Step Guide 3.0 list, 9 Dec):** seven plugins touch this cell's record: USSEP, Fires and Embers Clipping Fix, DynDOLOD.esm, Relighting Skyrim, Vanilla Landscape Corrections, Embers XD and Occlusion. Their changes to the cell record itself are only the same six regions in another order and unused bytes, so our copy of the record loses nothing. Their references (2 from USSEP, 5 from Fires and Embers, and so on) aren't ours to touch, and we don't. Occlusion.esp's occlusion data stays theirs: it loads last.
- Navmesh: the cell has vanilla navmesh. It's patched only if the tent blocks it.

## The quest: `MothPriest`, filled at stage 35

| Alias | Fill | Flags |
|---|---|---|
| `Dexion` | Unique Actor `DLC1Dexion` (as Dawnguard's own `DLC1DialogueDexionLore`) | Optional, Allow Disabled |
| `Aurelian` | Specific Reference `MPM_MQ_AurelianRef` | Optional |
| `MothPriest` | empty; at stage 35 `ForceRefTo` Dexion if "Prophet" is done (either side), else Aurelian | Optional, Essential |

Stage 35 (Luna's alias script, `ShowNextObjective`) fills `MothPriest` **before** it shows objective 35 or 36, and both objectives point at `MothPriest`. So the marker goes to whichever priest the player has to see, and stage 40's dialogue (C3) is written once, for the alias.

## His greeting (in `MPM_MQ_LunaHellos`, the quest's greeting topic)

> Aurelian: Aurelian Sevo, Moth Priest of the Cult. The Glade is open to visitors, though I would rather it were not. What do you want?

The story's own line. Stand-in voice from `mpm stand-in`.

## Tests (mod.json)

"Aurelian at his camp: greeting, the marker, asleep at night (C2)", from `MPM_C-Glade` (stage 39, the player by the Glade at noon):
- Aurelian is within 600 units of his fire.
- He says his greeting.
- Before stage 35 runs again he isn't Essential (only Protected).
- The quest is started again and run to stage 35 (the save is older than the new aliases): objective 36 shows, 35 doesn't, and Aurelian is Essential now, so `MothPriest` holds him.
- At 03:00 he is asleep within 300 units of his bedroll. The night passes in Morthal and the player comes back at 03:00: on this PC the game hangs when time passes 20:00 at the Glade, even with the whole camp disabled (9 Dec), so that hang isn't the camp's. It still needs finding out.

## Open

- What he says before the quest runs (the greeting lives in the quest, so before stage 10 he has only the game's generic lines).
- What becomes of him after the quest, and whether he stays once Dexion is free (the story's open question).
