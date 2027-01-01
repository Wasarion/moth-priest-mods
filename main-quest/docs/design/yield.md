# C7: Brother Ulpius yields (stages 53 and 54), and the writ (stage 55)

Build sheet, 9 Dec 2026 (plan t44, piece C7). The lines are the story's own (`quest.md`, "Stage 53, the zealot yields"), and the writ's text is `books/cult-writ.md`, both in dusk-wing-writer. Two short texts aren't in the story; they are marked *new* below and are Wasarion's to change.

## The vanilla way

- **The yield:** in the brawls (`DGIntimidateQuest`) the loser's `OnEnterBleedout` sets a stage, and a force-greet package follows. A Jarl's surrender in the civil war does the same, then stops the fight for everyone (`CWScript.pacifyAliasForSurrender`: `StopCombatAlarm`, `StopCombat`).
- **He can't die before he yields:** the Essential flag of a quest alias, not of the NPC. Since an alias's flag can't be changed in the game, it sits on an alias of its own, `UlpiusGuard`, which is filled at stage 40 and cleared once he has said he yields.

## He hides from the fight (30 Dec)

Wasarion's play-through: "The fight in Morthal, can we make coward Lupius a bit more passive?" Until then he fought like his swords. Now:

- **When the fight starts (stage 51)** he doesn't attack. His new package `MPM_MQ_UlpiusCower` (0xF56, above his other packages, stage 51 done and 53 not) sends him running to `MPM_MQ_UlpiusCowerMarker` (0xF57), off the west end of the porch. It has the flag *Ignore Combat*, so he draws nothing and hits nobody. The spot he stops at differs from fight to fight, by up to about 900 units.
- **Where he stops, he cowers:** `Cower()` in `MPM_MQ_UlpiusYieldScript` plays the game's own `IdleCoweringLoose` once he has stood still for two seconds. Pushed away from there, he does it again.
- **He yields when the three swords are beaten,** touched or not: the script looks every second from the start of the fight. A living sword only counts as gone if it no longer fights and is over 4000 units from him and from the player, so running off with the swords behind doesn't end the fight. Until then the player had to beat him down too. Beaten down all the same, he stays down until the swords are beaten, as before.
- **Tests:** "Brother Ulpius hides from the fight ..." and "Running off with the swords behind ..." (C7), next to the older ones below.
- A test save made in the middle of the fight, before 30 Dec, keeps the old way: he has to be beaten down.

On the bridge at Windhelm he is as he was: [bridge](bridge.md).

## Stages

| Stage | Set by | Fragment |
|---|---|---|
| 40 (already there) | the Moth Priest's refusal | new last line: `(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).Guard()` |
| 53 | the swords are dead or gone (until 30 Dec he had to be down too) | objective 50 done, 53 shown; `(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).Yield()` |
| 54 (quiet) | the player lets him go | `(Alias_Ulpius as MPM_MQ_UlpiusYieldScript).LetGo()`; since 1 Jan it also shows objective 54 *Read the Writ of the Elder Priests*, if 55 isn't done |
| 55 | reading the writ: the game's `DefaultOnReadSetQuestStageNotAlias` on the book (myQuest `MPM_MQ_Quest`, myStage 55) | objective 54 done, if it was shown (1 Jan) |

- **Journal 53:** "The man in grey yielded. His name is Brother Ulpius Cato. He carries the Cult's letters in Skyrim, and he reads them. He called Velenne's teaching a sickness."
- **Journal 55:** "The Cult has a standing writ against anyone who follows "the one whose name has been struck": five hundred septims, alive and quietly. Someone had written Luna's name at the bottom."
- **Objective 53:** "Decide what to do with Brother Ulpius", target: the Ulpius alias.

Killed or spared is read later (stage 87) from whether he is dead. Stage 54 is only there for his leave package.

## Aliases

| Alias | Fill | Flags |
|---|---|---|
| `UlpiusGuard` (new, after `Ulpius`) | none: the script fills it | Optional, Essential |
| `Ulpius` (already there) | unchanged | new script `MPM_MQ_UlpiusYieldScript`; the two packages below, above `MPM_MQ_AmbushWait` |

## Packages (on the Ulpius alias)

| Package | What | Conditions |
|---|---|---|
| `MPM_MQ_UlpiusCower` (30 Dec) | the game's Travel, *Ignore Combat*, to `MPM_MQ_UlpiusCowerMarker` | stage 51 done, 53 not done |
| `MPM_MQ_UlpiusForceGreet` | a copy of `MPM_MQ_LunaMillForceGreet`: topic `MPM_MQ_UlpiusYield`, waits within 400 of the `AmbushMarker` alias, and greets the player anywhere within 4000 of it | stage 53 done, 54 not done |
| `MPM_MQ_UlpiusLeave` | Travel, walking, toward Dragon Bridge (the game's own `DragonBridgeLocationCenterMarkerREF`, radius 500) | stage 54 done |

## The dialogue

**A talk that was left** (25 Dec 2026, seen in the game). The branch is **Blocking**: E on Ulpius opens the same talk again. It was Normal at first, so only the force-greet could open it, and after a talk left without an answer he only said "Need something?", so he could be neither let go nor refused. The first line has `IsInDialogueWithPlayer == 1`, because a Blocking branch's first line is also the hello: without it he could say "I yield" in passing, and the end of that line lets the player kill him. The force-greet still works with that condition. *Hellos to player* is off in the package for the same reason.

A **Blocking** branch, `MPM_MQ_UlpiusBranch`. Every info: `GetIsID MPM_MQ_Ulpius == 1`, `GetStageDone 53 == 1`, `GetStageDone 54 == 0`.

| Topic | Player says | He says | End fragment | Links to |
|---|---|---|---|---|
| `MPM_MQ_UlpiusYield`, info 1: the player has the writ (`GetItemCount MPM_MQ_CultWrit >= 1` on the Target) | (force-greet) | Do what you want with me. But if I don't come back, they'll send someone who doesn't yield. | | the four |
| `MPM_MQ_UlpiusYield`, info 2 | (force-greet) | Enough! Please, enough. I yield. / You don't know what she is. What the unlit woman taught is a sickness, and the moths carry it. / Every child who hears it goes on hearing it. I wanted to stop it before it spread. That's all I wanted. | `Yielded()` | Writ (Invisible Continue) |
| `MPM_MQ_UlpiusWrit` | (none) | Here. Read it yourself. It's older than the two of us put together. / Do what you want with me. But if I don't come back, they'll send someone who doesn't yield. | `GiveWrit()` | the four |
| `MPM_MQ_UlpiusWho` | Who sent you? | Nobody. The Elders would have talked it over for a year. I read the priest's report, I hired three men, and I came. | | Fast, Go, Kill |
| `MPM_MQ_UlpiusFast` | How did you get here so fast? | I carry the Cult's letters in Skyrim. I open them, too. I know I shouldn't. | | Who, Go, Kill |
| `MPM_MQ_UlpiusGo` | Go. Tell them she isn't easy to find anymore. | Thank you. I won't come to this door again. Not like this. | `SetStage(54)` | (Goodbye) |
| `MPM_MQ_UlpiusKill` | No. You don't walk away from this. *(new)* | Then I'll have to try. Divines help me. | `FightToTheDeath()` | (Goodbye) |

**One change of order:** in the story he hands over the writ after the player's two questions. Here he hands it over first, and the questions come with the choice. Otherwise the player would have to ask both, or a new prompt ("Anything else?") would be needed.

Info 1 is for a player who walked off in the middle and is greeted again. The player can also just attack him after he yields: he fights back and can be killed.

## What the script does (`MPM_MQ_UlpiusYieldScript`)

- Down in the fight, he stays down until each sword is dead or gone (no longer fighting, and over 4000 units from him and from the player).
- `Yield()` makes the Cult neutral to the player again, stops the fight, and gets him up.
- Until he has said that he yields, the script looks every 5 seconds: down, he is helped up; still in a fight, it is stopped. If he stands within 500 units of the player and says nothing three looks in a row, he opens the talk himself (`Activate`, as if the player had pressed E on him). While he talks, the script leaves him alone. The quest waits for those words.
  - Why (25 and 26 Dec 2026): in 5 of 105 rounds he walked up and then only stood there: the right package, no fight. Four times he had stopped at 303 to 312 units from the player, just outside the 300 in which his package greets (the distance vanilla uses most: 237 of its 395 greeting packages). The fifth time he stood at 86, so that isn't the whole cause. Without the net he stayed silent (2 of 2); with it he began after 15 to 17 seconds (3 of 3). No way was found to make it happen on purpose, so there is no test for it. Jodanya has the same trouble at the lamp.
  - He can also stop halfway through his lines with the talk still open. In the rounds of 25 Dec that only came with Luna put exactly on the player (13 of 84; with her elsewhere 0 of 58). Tab, then E on him, begins the talk again.
- Let go, he walks off and is disabled once he is out of sight (unloaded, or 6000 units away). He is not deleted: he comes back at stage 87.
- Killed, objective 53 is done once the player has the writ. If it's still on his body, the marker stays there, so the writ can't be missed.

## Tests (mod.json)

Two tests, from `MPM_C-Glade`. The quest is run again to stage 51 as in the C6 test. Ulpius is then beaten down by the console, and `killall` ends the swords.
- **Spared:** no stage 53 while the swords live. Then stage 53, objective 50 done and 53 showing. He walks up and says his lines, the writ is in the player's pack and the questions are answered. *Go* sets 54, objective 53 is done, and he is over 1000 units away 20 seconds later.
- **Killed:** the same until the choice. Then he fights, can die, objective 53 is done and 54 is never set.

Four things about testing him:
- The game's help popup (Tutorial Menu) pauses the fight, so the tests dismiss it.
- **`killall` also knocks Luna and Solvig down, as if the player had.** Luna then fights the player, and that fight breaks his yield talk (no "I yield", or no line after it). So the tests disable both and move them into the house first, as `MPM_C-Night`'s recipe does: `killall` passes over disabled people. A player who never hits them never sees this.
- **Not `tgm` for god mode.** `tgm` switches god mode over, and the game keeps it through a load. A test that failed before its own closing `tgm` left it on, and the next test's `tgm` turned it off. On 16 Dec C7 failed every time it ran right after C6: the player could die, the swords killed the player in kill moves, and he never yielded. The tests give the player 100000 health instead (`player.setav health 100000`): it can't be switched the wrong way, and the next load undoes it.
- **Don't load a save while a conversation is open.** On 9 Dec that broke every force-greet for the rest of the game session, Luna's too: Ulpius walked up and never spoke. Restarting the game cures it.

Checked by hand on 9 Dec: he is disabled once he is 6000 units away, and reading the writ sets stage 55 (he dropped it, the player read it).

Not in this piece: that night (stage 58, C8), his return on the bridge (stage 87).
