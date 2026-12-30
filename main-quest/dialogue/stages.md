# Quest: MPM_MQ_Quest
Name: The Last Dusk
Priority: 60
Type: main
Start: when a stage is set, once
When read: MPM_BookWhatTheLampSaw sets stage 10

**Since 7 Dec 2026 this quest is edited in the Creation Kit.** Do not run `mpm dialogue build` on it: it would write over the CK's work (the book now has the game's `DefaultOnReadSetQuestStageNotAlias`; Luna's alias and the objectives were set in the CK). This file only writes down what the CK built.

The table below is what the Creation Kit built (stages 10 to 39, Parts A and B), written down on 9 Dec 2026 (plan t44, C0); the draft stages 40 and 50 are gone from the plugin. The journal lines are the plugin's own. **No tests are made from this table** (`"stage_tests": false` in mod.json): the quest sets stage 30 by itself in Morthal, so a test made from the table can't hold it at stage 10. The quest's real tests are in mod.json. Part C (plan t44) added stages 40 to 58.

| Stage | What happens | Journal | Objective | Ends |
|---|---|---|---|---|
| 0 | Not started | | | |
| 10 | The player reads What the Lamp Saw (the book's `DefaultOnReadSetQuestStageNotAlias`) | I read a little book about a blind priestess, a sealed scroll and a lamp that never went out. When I closed it, I could have sworn a pale moth was sitting on the cover. When I looked again, it was gone. I would like to know more about Velenne the Unlit and her followers. | Learn more about Velenne the Unlit and her followers | |
| 20 | Night: a Duskwing Moth whispers to the player (piece A2), or the whisper comes in the sleep, if the player went to bed first. In the sleep the objective isn't shown, because the dream follows at once | A pale moth found me in the night and whispered a question: "Who reads the Lamp?" It knew about the book. Perhaps sleep will bring an answer. | Find a bed and sleep | |
| 22 | The dream of the marsh and the mill (piece A3) | I dreamed of reeds and cold water, a mill saw that stops at dusk, and two moons in still black water. A girl's voice asked me to find her. Another voice, older, asked me to be her lamp. When I woke, a pale moth's wing lay beside me. | Find the place from the dream | |
| 25 | A scholar tells of a herb-woman from Morthal (piece A4) | A herb-woman from Morthal named Solvig has been asking scholars about Velenne's followers, "the blind heretics", for years. She may know more. | Speak to Solvig in Morthal | |
| 27 | A courier brings Solvig's letter (piece A4); shows objective 25 | A courier brought me a letter from Solvig, a herb-woman in Morthal. Her blind daughter knows that I read the book, and they ask me to come. | | |
| 30 | The player reaches Morthal (pieces A5, B1, B2). The journal has two lines: the first after the dream (stage 22 done), the other without it | This is Morthal, the place from the dream: reeds, cold water and a lumber mill. They say the blind girl, Luna, waits at the mill every evening, where her father used to work. | Meet Luna at the lumber mill at dusk | |
| 32 | Luna talks with the player at the mill at dusk (piece B4) | Luna was waiting at the mill, as the dream promised. She asked me what Velenne said when the lamp was still burning. Then she told me to stand very still. (Without the dream, stage 22, it leaves out "as the dream promised".) | Wait with Luna until dark | |
| 35 | At dark the moths cover Luna and Velenne speaks through her (piece B5). Shows objective 35 *Ask Dexion Evicus about the Scroll of the Last Dusk* if the Dawnguard quest *Prophet* is done (either side), or else 36 *Ask Aurelian Sevo at the Ancestor Glade*; the journal line names the same priest | The moths covered Luna until she looked like a statue made of dust and wings, and another voice spoke through her: Velenne's. She asked me to find the Scroll of the Last Dusk before "the eye in the dark" does. Velenne's followers call themselves the Dusk Wing, and Luna is one of them. Luna thinks Aurelian Sevo, a Moth Priest of the Cult camped at the Ancestor Glade (or: Dexion Evicus, a Moth Priest of the Cult), may know where it is. | Have supper at Solvig's house (37, with 35 or 36) | |
| 37 | Solvig gave the player a Vegetable Soup and *A Letter for the Moth Priest* (piece B6, set by `MPM_MQ_SolvigAliasScript.GiveSupper`). Objective 37 is done | Solvig gave me soup, and a letter for the Moth Priest. Luna told her what to write. She has a question for him that only somebody who listens to the moths can answer. | | |
| 38 | Quiet (B6): with the letter, Luna said "Mother wrote down everything I said. Please give the letter to the Moth Priest." | | | |
| 39 | Quiet (B6): Solvig answered "I wrote it down for her. I never said I agreed with it." | | | |
| 40 | The Moth Priest says no (piece C3, `MPM_MQ_PriestKeep` sets it): he keeps Luna's letter and his sealed letter appears (`MPM_MQ_MothPriestAliasScript.Refused`); objective 35 or 36 is done. Brother Ulpius and three hired swords appear at Solvig's door (piece C5: the fragment enables the Ulpius and CultSword aliases) | The Moth Priest took in every word of Luna's letter and kept it, "for the records". The Cult's records say Velenne the Unlit never existed, he told me, so there is no Scroll to find. He said he was sorry, and I think he meant it. | Return to Luna in Morthal | |
| 45 | The player reads his sealed letter (piece C4, the book's `DefaultOnReadSetQuestStageNotAlias`); below stage 50 objective 40 gives way to 45 | The Moth Priest has already written to the Cult about Luna: her name, her town, the voice she hears, and that she is easy to find. I have to warn her before someone reads that letter. | Warn Luna in Morthal | |
| 50 | The player comes in sight of Solvig's house after stage 40 (piece C6, `MPM_MQ_AmbushTrigger` with the game's `defaultSetStageTrigSCRIPT`): objectives 40 and 45 are done if shown; `MPM_MQ_AmbushScene` plays Ulpius's and Solvig's lines | When I came back to Morthal, armed strangers were at Luna's door, and a man in grey was giving the orders. The Moth Priest's letter had reached the Cult before I could reach her. | Defend Luna and Solvig | |
| 51 | Quiet (C6): the end of `MPM_MQ_AmbushScene` starts the fight (the Cult's faction turns on the player; Ulpius and the swords attack; Solvig's `MPM_MQ_SolvigFightScript.Fight`) | | | |
| 52 | Quiet (C6): Solvig goes down, wounded, and stays down (her fight script); `MPM_MQ_WingDustScene` sends Luna out to throw Wing Dust once | | | |
| 53 | Brother Ulpius yields (piece C7, `MPM_MQ_UlpiusYieldScript` sets it: he is down and the swords are dead or gone). Objective 50 is done; the fight stops and he walks up to talk (`MPM_MQ_UlpiusForceGreet`). He hands over his writ. Objective 53 is done when he is let go, or killed and the player has the writ | The man in grey yielded. His name is Brother Ulpius Cato. He carries the Cult's letters in Skyrim, and he reads them. He called Velenne's teaching a sickness. | Decide what to do with Brother Ulpius | |
| 54 | Quiet (C7): the player lets him go. He walks out of town (`MPM_MQ_UlpiusLeave`) and is disabled once he is far off. Never set if he is killed | | | |
| 55 | The player reads the *Writ of the Elder Priests* (C7, the book's `DefaultOnReadSetQuestStageNotAlias`). Objective 55 shows now, or at 53 if the writ was read before Ulpius yielded | The Cult has a standing writ against anyone who follows "the one whose name has been struck": five hundred septims, alive and quietly. Someone had written Luna's name at the bottom. | Wait in Solvig's house until dark | |
| 58 | That night (piece C8): after the writ is read, at full dark with the player in Solvig's house, the end of `MPM_MQ_NightScene` sets it (a Duskwing Moth, Jodanya's whisper, Solvig sends Luna away). Objective 55 is done. From 58 until 60 Luna follows the player (C9, `MPM_MQ_LunaFollowRoad` on her alias), and objective 58 points at Solitude's map marker (alias `SolitudeMarker`) | That night a moth came to Luna from Solitude, with a riddle: "Little moth of the marsh, come where the lamps never sleep. Find the one lit at noon." Solvig is hurt, but she sent Luna away with me. | Bring Luna to Solitude; Find the lamp lit at noon | |
| 200 | Quest complete | | | complete |

## Aliases

Luna is essential while the quest runs (the story needs her). From stage 58 until 60 her alias's follow package, `MPM_MQ_LunaFollowRoad` (a copy of the game's escort follow, with Ignore Combat), takes her along with the player, through doors and fast travel (C9).

Besides the table's three, an alias, **MothPriest** (optional, essential), starts empty: stage 35 (`MPM_MQ_LunaAliasScript.ShowNextObjective`) fills it with Dexion if *Prophet* is done (either side), else with Aurelian, before it shows objective 35 or 36. Both objectives point at it, so the marker goes to the priest the player must see. (The table can't say "filled by a script", so it's written here.)

Another, **LunaLetter** (optional, quest object), also starts empty: Solvig's supper (`MPM_MQ_SolvigAliasScript.GiveSupper`) places *A Letter for the Moth Priest*, fills the alias with it and puts it in the pack, so it can't be sold or dropped until the Moth Priest keeps it at stage 40.

The ambush (piece C5, `docs/design/ulpius.md`) has six more: **AmbushMarker** (the persistent marker `MPM_MQ_AmbushMarker` at Solvig's door), **Ulpius** and **CultSword1** to **CultSword3** (created at AmbushMarker when the quest starts, initially disabled, with the package `MPM_MQ_AmbushWait`; stage 40 enables them), and **CultWrit** (*Writ of the Elder Priests*, created in Ulpius's inventory, quest object). (The table can't say "created at", so they are written here.)

C7 adds **UlpiusGuard** (optional, essential), which starts empty: stage 40 puts Ulpius in it (`MPM_MQ_UlpiusYieldScript.Guard`), so he can't die before he yields. It is cleared once he has said "I yield".

| Alias | Fill | Flags |
|---|---|---|
| Luna | MPM_MQ_LunaRef | essential |
| Dexion | unique DLC1Dexion | optional, allow disabled |
| Aurelian | MPM_MQ_AurelianRef | optional |

