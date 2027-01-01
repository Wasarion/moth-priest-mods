# G4 to G6: the Cult on Windhelm's bridge (stage 87)

Build sheet, 20 Dec 2026 (plan t48, Part G). Nothing here is built yet. The story is `quest.md`, "Stage 87, the bridge", and `books/elders-letter.md`, both in dusk-wing-writer. Ulpius's first meeting is in [Ulpius](ulpius.md), [ambush](ambush.md) and [yield](yield.md).

## The place

The bridge is a straight stone road with two gatehouses on it. Between them lies a court with low walls: the player comes out of an arch and sees the men across it.

```
 north   Windhelm's gate                          y 35000
   |     two guards                               y 34100
   |     north gatehouse (a narrow passage)       y 33000 to 31700
   |     THE COURT: open, 500 units wide          y 31300 to 28700
   |     the men wait at                          y 29400
   |     south gatehouse, a guard walks here      y 28500 to 27700
 south   stables, the road                        y 26000
```

The middle of the road is x 135020, at height −12565. Two guards walk on the gatehouses. The stables and their people are far enough away.

**Fixed Windhelm Entrance**, which is in the Step list, changes only the gate's end (y 34000 and north). The court is free there.

**The siege of Windhelm** is fought here: its soldiers stand switched off on the same stones. Nothing of ours starts while `CWSiege` runs.

## Who waits

| | Ulpius alive | Ulpius dead |
|---|---|---|
| The speaker | Brother Ulpius Cato (`MPM_MQ_Ulpius`, switched off since he was let go) | Brother Severan Tullo (`MPM_MQ_Severan`, new) |
| With him | three Cult men (`MPM_MQ_CultMan`, new) | the same |
| First words | "I told them you would come this way. I was hoping I was wrong." | "Brother Ulpius yielded. They sent me because I never do." |
| The end | he stops, reads the letter, gives it to the player and goes to Morthal | he dies; the letter is on him |

**Alive or dead** is read from Ulpius himself, not from a stage. A player who never decided about him counts as having spared him.

**G4 makes:**
- **Ulpius's face files.** They have been missing since C5, so his face is dark in the game.
- **Severan:** Imperial, older, grey hair, the same mace as Ulpius, and since 1 Jan a brown robe (`MonkOutfitNoHood`, 0C2A5B) instead of Ulpius's grey one, so that players can tell the two apart. A voice type of his own, `MPM_SeveranVoice` (0xF7E, 31 Dec; `MaleCondescending` until then), so he never shouts in a game actor's voice while he fights.
- **The Cult men:** lay brothers in grey robes with maces, weaker than Morthal's hired swords, a little different from each other.
- **The letter** `MPM_MQ_EldersReply`, *The Elders' Reply*: made as the writ was, the story's text.

All are created by the quest at markers and switched on, never placed by hand.

**Made in G4 (21 Dec):**

| Record | ID | What it is |
|---|---|---|
| `MPM_MQ_Severan` "Brother Severan" | 0x2F2 | a copy of Ulpius: Imperial, `MPM_SeveranVoice`, hair `HairMaleElder2` in `HairColor13BrightGrey`, beard `HumanBeard13`, complexion `SkinHeadMaleImperialComplexion_Age50`, lighter skin (`HumanSkinBaseWhite02`); the outfit `MonkOutfitNoHood` (Ulpius's until 1 Jan) and Ulpius's mace; Unique, Protected. Face files 0x2F2 |
| `MPM_MQ_CultMan` "Lay Brother" | 0x2F3 | a copy of Ulpius without Unique and Protected. Template `MPM_MQ_CultManList` for Traits, Stats, Spell List, Attack Data and Keywords; his own inventory (mace), outfit (grey robes), faction and AI data. One record for all three men |
| `MPM_MQ_CultManList` | 0x2F4 | a copy of the game's `LCharBanditMeleeAny`, with the game's `LCharBanditMeleeCommonerM` (Imperial), `LCharBanditMeleeEvenTonedM` (Redguard) and `LCharBanditMeleeNordM` (Nord), all at level 1, "from all levels <= the player's". So the men differ and grow with the player |
| `MPM_MQ_EldersReply` "The Elders' Reply" | 0x2F1 | a copy of the writ with the story's text, its stage-55 script taken off |

Placed by the console in the test, all five stood calm in daylight on the bridge.

## The quest (G5)

`MPM_MQ_Bridge`, started by stage 85, **priority above 60** so that its packages win over those in `MPM_MQ_Quest`. From Part C Ulpius still has `MPM_MQ_UlpiusLeave`, which holds from stage 54 on and would walk him to Dragon Bridge. New scripts only; Part C's are in the players' saves.

1. **At the start:** pick the version, create the men. They are switched on only while the court isn't in sight. After Calixto's house the player is in the city, another world, so that is at once. If Shahvee gave the lexicon, the player is on the docks below.
2. **They wait** in the court, calm, until the player comes out of either arch (a trigger across the court).
3. **The line, then the fight.** `MPM_MQ_CultAmbushFaction` turns on the player, as at stage 50.
4. **Ulpius:** essential in this quest. When his three men are down, or he is beaten, the fight stops as in `MPM_MQ_UlpiusYieldScript` (both sides neutral, the combat alarm off). His three lines:
   - "Enough! Read this. It's the Elders' answer. I open every letter I carry, but I was afraid of this one. I opened it last night."
   - "The writ said alive, and quietly. I believed in quietly. Now they want the house burned, with the girl and her mother inside."
   - "I'm done with them. I'm going to Morthal. Someone should stand at that door who knows what's coming."

   The player has the letter, and 87 is set with its first journal text. He walks off south. (Since 29 Dec the player decides that, see "He gives up, and the player decides".)
5. **Severan:** fights to the death. Taking the letter from his body sets 87 with its second journal text.

**Objective 85 stays** as it is: 87 has none of its own. Until the player has Severan's letter, an extra marker points at his body, as with the writ in C7.

**If the player never crosses the bridge,** the men stay there. When the player comes to Kagr-Bthar, the same scene happens at the waterfall instead (Wasarion, 20 Dec; built in Part H). So the scene, the packages and the trigger must not know the bridge by name: the place is a set of marker aliases.

### What G5 built (21 Dec)

| ID | Record | What it is |
|---|---|---|
| 2F5 | `MPM_MQ_BridgeMarker` | An XMarkerHeading in the court on the bridge (135020, 29400, -12565), in Tamriel's persistent cell. The only place the quest knows |
| 2F6 | `MPM_MQ_Bridge` | The quest, priority 70, script `MPM_MQ_BridgeScript`. Aliases: Marker (forced 2F5); Ulpius (the main quest's alias 14, as an external alias); Severan and Man1 to Man3 (created at the marker, initially disabled); Speaker (Ulpius or Severan); Guard (Ulpius only, essential) |
| 2F7 | `MPM_MQ_BridgeWait` | Package: sandbox within 250 of the marker until 87 (a copy of the game's AmbushWait) |
| 2F8 | `MPM_MQ_BridgeToMorthal` | Package: Ulpius walks to Morthal's map marker after 87 (a copy of `MPM_MQ_UlpiusLeave`) |
| 2F9, 2FB to 2FD | `MPM_MQ_BridgeMeetScene` | The first line: Ulpius's or Severan's, one topic with two answers by speaker |
| 2FA, 2FE, 2FF | `MPM_MQ_BridgeTurnScene` | Ulpius's three lines after he yields |

The main quest has a new alias 29 `SeveranBody` (objective 85 points at it too), stage 87 with its two journal texts, and stage 85 starts the bridge quest.

How it runs, in states of the script: **Setup** (waits while the civil war's siege `CWSiege` runs; picks the speaker; puts the letter in Severan's pack), **Arriving** (waits until the court is out of sight, then moves the four to the marker and switches them on), **Waiting** (calm; a fight started by the player, or the player within 700 of the marker on the same level, close enough to hear the priest, goes on), **Meeting** (the first line), **Fighting**, then for Ulpius **Turning** (the fight stops, his three lines, the letter, 87; objective 53 is completed if it still shows) and **Leaving** (his men, if alive, are switched off once the court is out of sight); for Severan **Letter** (87 when the player has the letter).

Instead of a trigger box across the court, the script measures the player's distance from the marker: the same in any place Part H puts the marker. Ulpius's lines have real voices since 30 Dec, Severan's since 31 Dec.

## He gives up, and the player decides (29 Dec)

In the first play-through Ulpius went down, didn't die, and walked away after a while. That looked like a fault. He kept his mace, spoke from wherever he was, and could not be killed. Now, on the bridge and at the falls:

1. Beaten, or alone after his men, he gets up, **drops his mace on the ground** and comes to the player (stage 10 of `MPM_MQ_Bridge`, package `MPM_MQ_BridgeToPlayer`: a copy of Luna's follow on the road, between 130 and 200 units away). He starts to speak within 350 units of the player, or after 20 seconds if he can't get nearer than 1,200. If the player runs off, he waits until they are back.
2. He says his three lines and gives the letter: stage 87, as before. From here on the player can kill him.
3. He opens a talk: "My mace is on the ground. If you want me dead, you won't get an easier chance."

| The player says | He says | Then |
|---|---|---|
| Then go to Morthal, and stand at that door. | I will. Every day, for as long as they'll have me. | He goes to Morthal, as before |
| No. You came to kill me. You don't walk away twice. | Then let me pick up my mace. I won't die with empty hands. | He has his mace again and fights to the death, as at Solvig's door. His men, if they are alive, fight again too. His death sets stage 88 with a journal text |

- **Struck without an answer,** he fights in the same way.
- **No answer:** after a minute he goes to Morthal. He does that at once if the player leaves (more than 4,000 units, or the place is no longer loaded). While he waits, E on him opens the talk again (a Blocking branch).
- **Let go, and killed on his way** while the place is still loaded: stage 88 too. Killed later in Morthal, nothing changes in the journal.
- **The player runs from the last fight:** it stops, and he goes to Morthal.
- The script's new states: Coming (after Fighting), then Turning as before, Deciding, and LastStand if he fights. Then Leaving.
- Stage 20 of `MPM_MQ_Bridge` says that it is decided. The script got no new properties, because they would stay empty in a save that already knows it. Real voices since 30 Dec (`architecture.md`, "Voice and sound").

## Ulpius in Morthal (G6)

After 87, once out of sight, he is moved to Morthal. By day he is outside near Solvig's house, by night at Moorside Inn (Wasarion, 20 Dec). His greetings, since 30 Dec:

- Outdoors, one of three at random: "No letters for this house today. None that arrived, at any rate." / "Solvig brought me soup. She didn't say a word. She put the bowl down and went in again." / "I stand here all day, and nothing happens. It's the best work I've ever had."
- Indoors, at the inn: "Nobody in here has asked me who I am. I'm grateful for that."

### What G6 built (21 Dec)

| ID | Record | What it is |
|---|---|---|
| 300 | `MPM_MQ_UlpiusMorthal` | The quest, priority 75 (above the bridge's 70), script `MPM_MQ_UlpiusMorthalScript`. One alias, Ulpius: the main quest's alias 14 as an external alias, with the two packages |
| 301 | `MPM_MQ_UlpiusMorthalDay8x12` | Package: sandbox within 300 of `MPM_MQ_AmbushMarker` (in front of Solvig's house), 8:00 for 12 hours: wander, sit, talk; no eating or sleeping |
| 302 | `MPM_MQ_UlpiusMorthalInn` | Package: sandbox within 1024 of the inn's middle marker (the game's 01EB95), at all other hours. A copy of the game's `dunFrostmereCrypt_EisaLeaves`: Eisa lives at Moorside Inn the same way |
| 303, 304 | `MPM_MQ_UlpiusMorthalHellos` | His greeting, in Morthal only (`GetInCurrentLoc MorthalLocation`) |

How it runs: when the player has let Ulpius go (or he goes by himself, see above), the bridge script starts the quest (by its form ID, so saves where the bridge quest already ran get it too). State **Walking**: he walks off on the new packages. Once he is out of sight (the player indoors, in another world, or more than 4000 away) he is moved: to the marker by day, into the inn at night. If the player is looking at that place (in the inn, or within 4000 of the house), he is moved to the other one and walks over, so he never appears in front of the player. Then **Home**: he is out of `MPM_MQ_CultAmbushFaction` and his packages do the rest. A player who walks with him all the way sees him arrive by himself. In the version where Ulpius is dead the quest never starts.

**He sleeps sitting up.** Moorside Inn has three beds, all taken: Jonna's, Lurbuk's, and the room the player rents. The game's own Eisa has no bed there either. A bed of his own would mean placing one in a vanilla cell that USSEP changes, so we leave it.

**Essential:** until 29 Dec his alias `Guard` in the bridge quest stayed filled, so nobody could kill him. Now it is cleared once he has given the letter, and the player can. Part I (he leaves by ship) stops both quests.

C7's tests and G5's run again after G6.

## The same men at the waterfall (H7)

A player with the lexicon who goes to the falls without crossing the bridge would miss Ulpius. So the men wait below the waterfall instead.

- `MPM_MQ_WaterfallCultScript` sits on `MPM_MQ_KagrBthar`, which runs from stage 85. It looks at how far the player is from `MPM_MQ_WaterfallMarker` (0x86C, on the path before the door): every 10 seconds far away, every 2 seconds within 30,000 units.
- Within 8,000 units, but farther than 4,000 (or inside the ruin), and only while the men still wait: it points the bridge quest's alias `Marker` at the falls, moves the men there and sets its quest's own stage 20. The bridge's script does the rest and isn't changed.
- Fast travel to Broken Helm Hollow lands about 1,100 units away. Then nobody comes until the player is inside the ruin, and they wait at the door when the player comes out.
- It happens once, in one place or the other. Whoever crossed the bridge meets nobody at the falls.
- Stage 87's journal text asks for stage 20: "on the bridge" or "below the waterfall".

## The test save

`MPM_G-Bridge`: stage 85, made in G5. One save serves both versions: a test sets 54, or kills Ulpius, before it starts the quest.
