# C3 + C4: the Moth Priest says no (stage 40), and his sealed letter (stage 45)

Build sheet, 9 Dec 2026 (plan t44, pieces C3 and C4). The lines and the letter are the story's own (`quest.md`, "Stage 40 and 45: the Moth Priest says no", and `books/dexion-letter.md` in dusk-wing-writer). Two player prompts aren't in the story; they are marked *new* below and are Wasarion's to change.

## The dialogue (CK: MPM_MQ_Quest, Player Dialogue)

A new branch, **MPM_MQ_PriestBranch** (Player, Top-Level), with its starting topic **MPM_MQ_PriestLetter**. Aurelian's infos all have the same conditions:

| Condition | Run on | Value |
|---|---|---|
| GetIsID MPM_MQ_Aurelian | Subject | == 1 |
| GetStageDone MPM_MQ_Quest 35 | Subject | == 1 |
| GetStage MPM_MQ_Quest | Subject | < 40 |

The starting topic also needs the letter: **GetItemCount MPM_MQ_LunaLetter >= 1, run on the Target** (the player).

| Topic | Player says | He says | Links to |
|---|---|---|---|
| MPM_MQ_PriestLetter | I have a letter for you, from Morthal. *(new)* | An honest hand, if not a scholar's. She hopes my eyes are well. It's a long time since anyone asked. / The Cult keeps careful records, and I know them. There is no Velenne the Unlit in them. / If she never lived, she had no followers. And if there were no followers, nobody has lost a Scroll. | the other four |
| MPM_MQ_PriestVoices | Luna hears Velenne's voice. | Many people hear voices in the marshes. Most of the time, it's only the marsh. / She asks if my moths talk to me. They don't. They never have. I stopped waiting for it years ago. / And does it make me sad? Tell her... No. Don't tell her anything. *(29 Dec, his answer to the question in her letter)* | Hunt, Look, Keep |
| MPM_MQ_PriestHunt | Something else is looking for that Scroll. | Then I feel sorry for it. It will look for a very long time. | Voices, Look, Keep |
| MPM_MQ_PriestLook | You could at least look for it. | I have looked. I've read Elder Scrolls until my eyes bled. If there were a Last Dusk, I would have seen it coming. | Voices, Hunt, Keep |
| MPM_MQ_PriestKeep | That's all I came to say. *(new)* | May I keep this letter? For the records. / Tell the girl I'm sorry. I do mean it. Good day to you. | (Goodbye) |

The three answers loop back to each other and to the last one, so the player can try all three; *That's all I came to say* ends it. A response holds at most 150 characters, so the story's reply to the letter is three responses here (the "/" marks).

**Dexion Evicus** has no part in this any more (31 Dec). Until then he was the Moth Priest of this piece for players who had finished *Prophet*, with lines and a sealed letter of his own; `aurelian.md`, "Always Aurelian", says why that changed. Luna doesn't name him, and he isn't offered the letter. We tried a line of the game's own for him (*I'm sorry, my friend. I can no longer be of use in this matter.*), but the game doesn't let us borrow it: the question is then not offered at all, and we don't know why. We tried ten of his lines. The game took two, and neither fits here (one is about the two missing Scrolls, the other about where the Glades are).

*That's all I came to say* ends with the fragment `GetOwningQuest().SetStage(40)`, and it is a *Goodbye*.

## The quest

| Stage | Journal | Fragment | Objective |
|---|---|---|---|
| 40 | The Moth Priest took in every word of Luna's letter and kept it, "for the records". The Cult's records say Velenne the Unlit never existed, he told me, so there is no Scroll to find. He said he was sorry, and I think he meant it. | `(Alias_MothPriest as MPM_MQ_MothPriestAliasScript).Refused()` | 40 *Return to Luna in Morthal* (target: Luna) |
| 45 | The Moth Priest has already written to the Cult about Luna: her name, her town, the voice she hears, and that she is easy to find. I have to warn her before someone reads that letter. | if the quest is below stage 50 (the ambush): hide objective 40, show 45 | 45 *Warn Luna in Morthal* (target: Luna) |

`Refused()` (MPM_MQ_MothPriestAliasScript, on the MothPriest alias): he keeps Luna's letter (it goes into his inventory, with the game's "removed" note), objective 36 is done, 40 shows, and his sealed letter appears (below).

**A new alias, LunaLetter** (optional, *Quest Object*), empty at first. Solvig's supper (`MPM_MQ_SolvigAliasScript.GiveSupper`, B6) now places the letter, fills the alias and puts it in the pack, so it can't be sold or dropped until he keeps it (t44 question 4). A save made before C3 has the letter without the alias; `Refused()` then finds it by its book.

## The sealed letter (C4)

A Book record, copied from `MPM_MQ_LunaLetter` (renamed alone and saved first), named **Sealed Letter to the Cult** until 1 Jan 2027 (see below), its first text from `books/dexion-letter.md`: **MPM_MQ_SealedLetterAurelian**, signed *Aurelian Sevo / Moth Priest, Keeper of the Glade*. One reference, **MPM_MQ_AurelianSealedLetterRef**, on his camp table, *Initially Disabled*: `Refused()` enables it.

It carries the game's **DefaultOnReadSetQuestStageNotAlias** (myQuest MPM_MQ_Quest, myStage 45), as *What the Lamp Saw* does for stage 10. The letter only exists after stage 40, so reading it can't set 45 early; stage 45's fragment shows the objective only if the ambush (stage 50) hasn't come. It asks `GetStage() < 50`, not `GetStageDone(50)`: stage 50 doesn't exist yet, and mpm lint refuses a check of a missing stage.

**His own copy, since 1 Jan 2027.** The Cult's men stand at Solvig's door from stage 40, because they have read the letter. So the one on his table can't be the letter itself. It is called **Copy of a Letter to the Cult** now, and its first line says that the letter itself is with the Cult's courier. Velenne's name is left out of the copy, because further down he tells the Elders "I have written it once, so that you may strike it out", and he has kept Luna's letter instead of enclosing it. The record keeps its old editor ID, and this page still calls it the sealed letter.

## Tests (mod.json)

From `MPM_C-Glade`, after stage 35 runs again (the save has no MothPriest alias yet):
- Aurelian offers *I have a letter for you, from Morthal.*; picking it, then each of the three answers; *That's all I came to say* ends it.
- Stage 40 is done, objective 40 shows, the letter is in Aurelian's inventory and not the player's, his sealed letter is enabled.
- Reading the sealed letter sets stage 45: objective 45 shows, 40 doesn't.

Passed in the game on 9 Dec (`mpm test main-quest`), Aurelian's side: every line was said, no Papyrus errors.

Not in this piece: Luna staying home from stage 40 (t44 question 8) comes with the ambush (C6).
