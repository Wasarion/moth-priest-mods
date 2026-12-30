# C6: the fight at the house (stage 50)

Build sheet, 9 Dec 2026 (plan t44, piece C6). The story is `stories/01-luna-of-morthal/quest.md` in dusk-wing-writer, "Stage 50, the house". After stage 40, Brother Ulpius and three hired swords wait at the family's door (C5). When the player comes in sight of the house, Ulpius and Solvig say their two lines and the fight starts. Solvig falls early, wounded but alive. Then Luna comes out once, throws **Wing Dust** at the nearest sword and goes back in.

Not in this piece: Ulpius yielding at low health, the talk and the writ (C7), and Solvig getting up again, bandaged (C8).

## The vanilla way

- **The trigger:** a trigger box with the game's own `defaultSetStageTrigSCRIPT` (myQuest, stage 50, prereqStageOPT 40). It sets the stage once and disables itself.
- **The fight:** the same calls Dawnguard's Moth Priest fight (`DLC1VQ03MothpriestFightScript`) and a hired-thug ambush (`QF_WEDL05`) make: `Faction.SetEnemy(PlayerFaction)`, then `StartCombat` on the player.
- **Solvig going down and staying down:** she is essential through her alias. `SetNoBleedoutRecovery(True)` keeps her in bleedout, as Dexion stays down in that fight.
- **The lines and Luna's walk out and back:** scenes, as in B5 (the dusk scene).

## Stages

| Stage | Set by | Fragment |
|---|---|---|
| 50 | the trigger, once stage 40 is done | objectives 40 and 45 done; objective 50 shown (target: the Solvig alias); starts `MPM_MQ_AmbushScene` |
| 51 (quiet) | the end of `MPM_MQ_AmbushScene` | the fight: `MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction)`; the swords `StartCombat(player)`; Solvig's `Fight()`; Ulpius runs off and hides (since 30 Dec, [yield](yield.md)) |
| 52 (quiet) | Solvig going into bleedout (her fight script) | starts `MPM_MQ_WingDustScene` |

The journal and objective text for stage 50 is the story's own:
- Journal: "When I came back to Morthal, armed strangers were at Luna's door, and a man in grey was giving the orders. The Moth Priest's letter had reached the Cult before I could reach her."
- Objective 50: "Defend Luna and Solvig".

## New references (Morthal)

| Reference | Base | Where |
|---|---|---|
| `MPM_MQ_AmbushTrigger` | `defaultBlankTrigger` (the CK's Create Trigger) with `defaultSetStageTrigSCRIPT` (myQuest `MPM_MQ_Quest`, stage 50, prereqStageOPT 40) | box bounds 3000 × 3000 × 1500 over the family's house and its yard, at -40500, 72000, -13700 in `MorthalExterior05`: entering it is "in sight of the house" |

No new markers: Luna's walk out goes to the house's own outer door (`MPM_MQ_SolvigHouseDoorOut`), and her stay-home package brings her back in.

## Packages (on the quest aliases)

| Package | On | What | Conditions |
|---|---|---|---|
| `MPM_MQ_LunaStayHome` | Luna | a copy of `MPM_MQ_AmbushWait`: sandbox near her editor location (home), radius 300 | stage 40 done, stage 200 not done: she skips the mill while the Cult is at the door. (The draft said 58; that stage doesn't exist yet, so 200, the quest's end, for now.) |
| `MPM_MQ_SolvigDoorWait` | Solvig | a copy of `MPM_MQ_LunaDuskStand`: sandbox near `MPM_MQ_SolvigHouseDoorOut`, radius 150, with everything else off | stage 40 done, stage 51 not done: she stands in her door facing them |
| `MPM_MQ_LunaDustOut` | the Wing Dust scene | Travel to `MPM_MQ_SolvigHouseDoorOut`, radius 200 | |

## Scenes

**`MPM_MQ_AmbushScene`** (aliases Ulpius and Solvig; ends by setting stage 51):
1. Ulpius: "Please, mother, step aside. We only want the girl. Nobody has to get hurt. We can do this quietly."
2. Solvig: "Then you should have knocked quietly."

**`MPM_MQ_WingDustScene`** (alias Luna):
1. Package `MPM_MQ_LunaDustOut`.
2. A timer of 1 second, whose fragment calls `ThrowWingDust()` on Luna's alias (`GetOwningQuest().GetAlias(0)`).

When the scene ends, her stay-home package takes her back inside.

## Scripts (new, on the aliases next to the old ones)

New scripts keep the scripts already in the test save unchanged (rule 4).

- **`MPM_MQ_SolvigFightScript`** (Solvig alias): `Fight()` gives her an Iron Dagger (her herb knife) and equips it, calls `SetNoBleedoutRecovery(True)`, and starts combat with the first hired sword (with Ulpius until 30 Dec). If she is still standing after 8 seconds, she goes down then (her health to 0): she "falls early". `OnEnterBleedout` sets stage 52, once.
- **`MPM_MQ_LunaWingDustScript`** (Luna alias): `ThrowWingDust()` casts `MPM_MQ_WingDust` from Luna at the nearest living sword.

## Wing Dust

- **`MPM_MQ_WingDust`** "Wing Dust": a copy of the game's own Calm spell, renamed alone and saved first, without Calm's Charm effect. It keeps the game's own effect *Calm: Aggression* (`InfluenceAggDownFFAimed`), magnitude 100 for 8 seconds, so it is aimed at one sword, not an area. Auto-calculate is off (cost 146).
- No new magic effect (vanilla first): the draft's own effect with a dust-like hit shader can come with the spell pack (t25).
- Luna doesn't learn it: the script casts it. The full spell pack is t25.

## Test (mod.json)

"The fight at Solvig's door ... (C6)", from `MPM_C-Glade`: the quest is run again to stage 40, two game hours pass (so Solvig gets to her door, as she would while the player walks from the Glade), `tgm` keeps the player alive, and the player goes to the house (`player.moveto` into the trigger). Then the test checks:
- stage 50 is done, objective 50 shows and objective 40 is done;
- both lines are heard;
- stage 51 is done (the fight);
- stage 52 is done, and Solvig is in bleedout, not dead;
- Luna comes out to the door (within 400 units of it), and the Wing Dust scene has ended;
- screenshots of the fight and of Wing Dust.

Which sword gets the dust can't be checked: the swords' IDs change from run to run.
