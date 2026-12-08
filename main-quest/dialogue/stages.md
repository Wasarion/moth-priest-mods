# Quest: MPM_MQ_Quest
Name: The Last Dusk
Priority: 60
Type: main
Start: when a stage is set, once
When read: MPM_BookWhatTheLampSaw sets stage 10

**Since 7 Dec 2026 this quest is edited in the Creation Kit.** Do not run `mpm dialogue build` on it: it would write over the CK's work (the book now has the game's `DefaultOnReadSetQuestStageNotAlias`; Luna's alias and the objectives were set in the CK). This file is kept as the draft the quest was started from.

DRAFT (6 Dec 2026, plan step 11). The stages from docs/design/stages.md. The journal lines are
placeholders until the story is written; only stages 30 and 40 are used by dialogue yet.

| Stage | What happens | Journal | Objective | Ends |
|---|---|---|---|---|
| 0 | Not started | | | |
| 10 | The player reads What the Lamp Saw | I have read a strange book about a blind order of Moth Priests. Perhaps I should look into it further. | Learn more about the Dusk Wing | |
| 20 | Night: a Duskwing Moth, a whisper, a dream | A moth came to me in the night, and a voice: 'Who reads the Lamp?' I dreamed of a marsh, a mill, and moons in still water. | Find the place from the dream | |
| 25 | A scholar tells of a herb-woman from Morthal | Someone in Morthal has been asking about the blind heretics for years. | Go to Morthal | |
| 27 | A courier brings Solvig's letter | A letter from a woman in Morthal, Solvig, asks me to come. | Go to Morthal | |
| 30 | The player reaches Morthal | In Morthal I heard of a blind girl who walks by the mill at night. | Find Luna | |
| 32 | Luna talks with the player at the mill at dusk (plan t42, piece B4) | Luna was waiting at the lumber mill, as she said she would be. She knew the book, and she asked me what Velenne said in it. Now she wants me to sit with her and wait until dark: someone wants to talk to me. | Wait with Luna until dark | |
| 40 | The player meets Luna and gives her the book | I gave the book to Luna. She says she has dreamed it every night since the marsh. | Talk to Luna | |
| 50 | Luna explains the Scroll of the Last Dusk | | | |
| 200 | Quest complete | | | complete |

## Aliases

Luna is essential while the quest runs (the story needs her); her follow package comes later.

| Alias | Fill | Flags |
|---|---|---|
| Luna | MPM_MQ_LunaRef | essential |
