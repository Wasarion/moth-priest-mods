# Aurelian Sevo and his camp (plan t44, piece C2)

Build sheet, 9 Dec 2026. Who he is comes from the story's notes (`kb/characters/aurelian-sevo.md` in dusk-wing-writer): an Imperial Moth Priest of the Cult of the Ancestor Moth, sighted, middle-aged and careful, camped at the Ancestor Glade to watch it. Luna's moths say "He reads a lot and sleeps badly." He is there from the start of the game (t44, question 9); he only talks about the letter after stage 35 (piece C3).

## The NPC: `MPM_MQ_Aurelian`

| Field | Value | Why |
|---|---|---|
| Name | Aurelian Sevo | the story |
| Race | ImperialRace, male | the story |
| Voice type | `MPM_AurelianVoice` (F59) | his own (30 Dec; MaleEvenToned until then), so nothing he says is in a game actor's voice |
| Outfit | `DLC1MothPriestNoBlindfoldOutfit` (Dawnguard) | vanilla: Dexion's own robes and sandals, without the blindfold (Aurelian can see) |
| Class | `CombatSpellsword` | as Dexion |
| Level | as Dexion: PC level mult, 10–40 | as Dexion |
| Flags | Unique; Essential (nobody can kill him) | since 31 Dec he is the only Moth Priest the quest sends the player to, so he has to be alive, also before the quest starts |
| AI Data | Unaggressive, Cautious, Helps Nobody, Morality No Crime, Energy 30 | a calm reader, not a fighter |
| Face | made in the CK: grey hair (`HairColor14Grey`), beard `HumanBeard08`; no face-tint changes (the CK's tint slider took no input) | CK only; FaceGen in `000000B8.nif/.dds` |
| Reference | `MPM_MQ_AurelianRef` | the kit's tests find speakers by `<EditorID>Ref` |

**His day** (his life, so on his NPC record; vanilla pattern from Arniel Gane and Paratus: timed packages above a catch-all sandbox):

1. `MPM_MQ_AurelianSleep2x5`: Sleep in the camp's bedroll at 02:00 for 5 hours. He goes to bed late and gets up early: he "sleeps badly".
2. `MPM_MQ_AurelianRead18x8`: UseIdleMarker on the camp's `BookReadingIdleMarker` (vanilla, the one Saarthal's and Mzulft's scholars use), 18:00 for 8 hours. He reads by the fire until two.
3. `MPM_MQ_AurelianSandboxCamp`: Sandbox around his editor location, radius 512, sleeping off. By day he potters about the camp, sits and reads.

## The camp, in `DLC1AncestorGladeExterior` (Tamriel −4, −24)

**Since 29 Dec he lives in the hunters' camp that is there already**, about 1,150 units from the Glade's door. The first play-through found two camps next to each other, and ours looked wrong. The hunters' camp is Skyrim's own. Dawnguard took the hunters away, put out the fire and left a bedroll. We change none of it: the bedroll, the ring of stones, the spit with its pots, the furs and the chest are the game's. So are the dead ice wolf and the blood by the tree, about 400 units from him.

What we add, all vanilla:

| Reference | Base (Skyrim.esm) | Form ID | Position (x, y, z) | Notes |
|---|---|---|---|---|
| `MPM_MQ_AurelianFire` | `FXfireWithEmbersLogs01` | 0BB | −12600, −95367, 9481 | logs and flames in the game's dead fire |
| (light, no editor ID) | `LightCampFire01` | 0C1 | −12596, −95362, 9588 | where Skyrim had it before Dawnguard |
| `MPM_MQ_AurelianBedMarker` | `XMarker` | 0B9 | −12795, −95250, 9462 | on the game's bedroll (`012603:Dawnguard.esm`): his sleep package looks for a bed within 300 units of it; persistent |
| `MPM_MQ_AurelianReadMarker` | `BookReadingIdleMarker` | 0BA | −12650, −95265, 9482 | by the fire; persistent |
| `MPM_MQ_AurelianTable` | `CommonTableSquare01` | 0C0 | −12680, −95160, 9473 | |
| (book) | `Book2CommonPensionOfAncestorMoth` | 0BD | on the table | his |
| (book) | `Book4RareEffectsOfTheElderScrolls` | 0BC | on the table | his |
| `MPM_MQ_AurelianSealedLetterRef` | `MPM_MQ_SealedLetterAurelian` (0C7) | 0C9 | on the table, in its south-west corner, by the bedroll where he sleeps (since 1 Jan; before, in the south-east corner under the tree's branches, where it was easy to miss) | his own copy of the letter to the Cult; off until stage 40; persistent |
| `MPM_MQ_AurelianRef` | `MPM_MQ_Aurelian` (0B8) | 0BE | −12700, −95260, 9476 | persistent |

Our old camp stood around −13300, −95900. Its tent (0C2) and its chest (0BF) are gone.

- **Only in the exterior cell**: nothing in the Glade's own worldspace (t44, question 2).
- **Well away from the Glade's door** (`020048D7`, at −12724, −96504). Vanilla Landscape Corrections (in the Step Guide list, not in Mod Dev) lowers the ground by up to 192 units in a small patch around the door, and changes nothing else in this cell. Away from that patch the camp stands on the same ground with or without it.
- **Conflict check (Step Guide 3.0 list, 9 Dec):** seven plugins touch this cell's record: USSEP, Fires and Embers Clipping Fix, DynDOLOD.esm, Relighting Skyrim, Vanilla Landscape Corrections, Embers XD and Occlusion. Their changes to the cell record itself are only the same six regions in another order and unused bytes, so our copy of the record loses nothing. Their references (2 from USSEP, 5 from Fires and Embers, and so on) aren't ours to touch, and we don't. Occlusion.esp's occlusion data stays theirs: it loads last.
- **Conflict check for the hunters' camp (Step Guide 3.0 list, 29 Dec):** *Fires and Embers Clipping Fix* moves the game's campfire up by 3 units and the spit by about 13, and gives the campfire another base (`035F4C`, also a fire that is out). *Relighting Skyrim* puts the light that Dawnguard deleted far under the ground. *Atlas Map Markers* has a map marker near the table. None of them lights a second fire. Not looked at in the game with them.
- Navmesh: the cell has vanilla navmesh, and we leave it as it is. It runs under the table, so somebody may bump into that, as with the old one.

## The quest: `MothPriest`, filled at stage 35

| Alias | Fill | Flags |
|---|---|---|
| `Aurelian` | Specific Reference `MPM_MQ_AurelianRef` | Optional, Essential |
| `MothPriest` | empty; at stage 35 `ForceRefTo` Aurelian | Optional, Essential |

Stage 35 (Luna's alias script, `ShowNextObjective`) fills `MothPriest` **before** it shows objective 36, which points at `MothPriest`.

**Always Aurelian** (31 Dec). Until then a player who had finished the Dawnguard quest *Prophet* was sent to Dexion Evicus. Now everybody goes to Aurelian: he has a voice for every line, and Dexion had none for ours. Dawnguard's quests can't take Aurelian away. *Prophet* plays elsewhere. *Unseen Visions* plays inside the Glade; his camp is outside, about 1,150 units from the door, and nothing that Dawnguard placed near the camp comes or goes with a quest.

## His greeting (in `MPM_MQ_LunaHellos`, the quest's greeting topic)

> Aurelian: Aurelian Sevo, Moth Priest of the Cult. The Glade is open to everyone, I'm afraid. What is it you want?

He says this once, at the first talk. His other greetings follow the quest (30 Dec, after the second play-through: until then he said the same words for the whole story). He can also say them in passing, except *You again*, which needs a talk:

| When | He says |
|---|---|
| Before he has refused (stage 40) | Tread softly, please. The moths have only just settled. / You again. Have you come to look at the moths, or at me? / I was reading. I'm always reading. It's better than lying awake. |
| After he has refused | I gave you my answer. I wish it had been a kinder one. / Is the girl well? No, don't tell me. I would have to write it down. |
| The player has read his sealed letter (45), the Cult hasn't come yet | You've read my letter to the Elders. I can see it on your face. I only wrote down what happened. |
| After the fight at Solvig's door (50) | They sent swords to a child's door. I wrote a letter. It was only a letter. / I sleep even less than I did. I used to blame the moths for it. |
| After ending B | The Elders want another report. I've told them there is nothing to write about. |
| After endings A and C (he has forgotten) | Have we met? I feel I owe you an answer to something. No, it's gone. |

Every line from "After he has refused" on also needs him to be in the alias `MothPriest`: in an older save Dexion may have been the priest who refused, and then Aurelian never saw the letter. Where there is more than one line, the game picks one at random. His voice is real since 30 Dec.

## Tests (mod.json)

"Aurelian at his camp: greeting, the marker, asleep at night (C2)", from `MPM_C-Glade` (stage 39, the player by the Glade at noon):
- Aurelian is within 700 units of his fire (he may wander 512 from where he starts, and that is 146 from the fire).
- He says his greeting.
- The quest is started again and run to stage 35 (the save is older than the new aliases): objective 36 shows, and Aurelian is Essential.
- At 03:00 he is asleep within 300 units of the bedroll (`MPM_MQ_AurelianBedMarker`). The night passes in Morthal and the player comes back at 03:00: on this PC the game hangs when time passes 20:00 at the Glade, even with the whole camp disabled (9 Dec), so that hang isn't the camp's. It still needs finding out.

## Open

- What he says before the quest runs (the greeting lives in the quest, so before stage 10 he says nothing; until 30 Dec he had the game's generic lines).
- What becomes of him after the quest (the story's open question).
