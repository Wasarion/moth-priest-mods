# Jodanya in person (plan t46, piece E3)

Build sheet, 17 Dec 2026. Who she is comes from the story's notes (`kb/characters/jodanya.md` in the writer's workspace): Solitude's lamplighter, an **Altmer** woman of the Direnni, **236** years old in 4E 201, **blind**, seeing through Duskwing Moths. She lives in the hidden library under Solitude Lighthouse (`library.md`, pieces E1 and E2) and keeps the lamp by its door burning day and night.

Until E3 she existed only as the **Speaker** of the moth's whisper (Part C, stage 58): an unplaced copy of Velenne's NPC with her own voice type. E3 finishes **that same record**, so the whisper keeps her voice.

## The NPC: `MPM_MQ_Jodanya` (0F8)

| Field | Value | Why |
|---|---|---|
| Name | Jodanya | the story; the name check is in `library.md` |
| Race | `HighElfRace` (013743), female | the story (until E3 she was Velenne's Imperial copy) |
| Voice type | `MPM_JodanyaVoice` (105), kept | the whisper's voice (C8); voices are decided at the end (t46) |
| Age | the oldest Altmer face: complexion `SkinHeadFemaleHighElfComplexion_Age50`, hair `HairFemaleElf05`, colour `HairColor14Grey` | 236 years; the High Elf race has no "Elder" race as humans do |
| Eyes | the vanilla blind eyes for elves, `FemaleEyesElfBlind` | blind, like all Dusk Wing priests |
| Outfit | `FarmClothesOutfit04Variant` (0DAB78, an olive dress and boots) since 1 Jan; before, `FarmClothesOutfit03`, which is Luna's too | a lamplighter, the city priests' cover (t46 E3) |
| Staff | `StaffTemplateAlteration`, a vanilla staff without an enchantment, in her inventory: her lamplighter's pole for now | t46 question 3: the real pole comes later as its own piece |
| Flags | Unique; **Protected** (as Luna) | only the player can kill her; the quest makes her Essential through its alias |
| AI Data | Unaggressive, Cautious, Helps Nobody, Morality No Crime | an old scholar, not a fighter |
| Reference | `MPM_MQ_JodanyaRef` (0x1B1) in `MPM_MQ_LibraryCell`, at 946, 813, 288 by her bed | the kit's tests find speakers by `<EditorID>Ref` |

## Her day (on her NPC record: her own life, as Aurelian's)

Vanilla pattern (Arniel Gane, Paratus, Aurelian): timed packages above a catch-all sandbox; the top valid one wins.

1. `MPM_MQ_JodanyaDoorDusk19x3`: at **19:00 for 3 hours** she goes out to her door and stands by the lamp: a Sandbox **near** `MPM_MQ_JodanyaDoorMarker` (0x10A, by the door outside), radius 200, no sitting, eating or sleeping (conversation stays on, within the radius). Never into the city (t46 question 6). It also has **conditions** `GetCurrentTime >= 19` and `GetCurrentTime < 22`: after a long Wait the game sometimes kept this package past 22:00 (she walked back out at 02:00), and the conditions make it invalid outside its hours. Since 24 Dec it is also off from stage 62 to 65, so that she goes into the library with Luna in the evening too and stays there for her warning. **Not fully fixed:** about 1 test run in 3 she is still on it after a `coc` into the library at 02:00 and walks out (17 Dec, 6 passed and 3 failed). E4 adds a script on her that calls `EvaluatePackage()` when her cell loads.
2. `MPM_MQ_JodanyaSleep23x8`: Sleep in **her own bed** (`MPM_MQ_JodanyaBed`, the single bed in her corner on the upper floor, bay 960, 928) at **23:00 for 8 hours**. The Sleep location is **near her editor location, radius 300** (she is placed right by the bed). A Near Reference on the bed itself left her standing on the lower floor under it: the bed stands above an open well and the travel goal snapped to the floor below, 315 units away, just outside the radius, so she never found the bed.
3. `MPM_MQ_JodanyaSandboxLibrary`: Sandbox in the library (near her editor location, radius 1200, which takes in both floors), sleeping off. By day she reads, sits, tends the lamps.

**The door is locked with no key** (E2, lock 255). To let her through it, the outside door `MPM_MQ_LibraryDoorOutside` (0x109) gets **Jodanya as its owner**: an actor uses a locked door she owns. The player still can't pick it.

## The quest: `MPM_MQ_Quest`

| Alias | Fill | Flags |
|---|---|---|
| `Jodanya` | Specific Reference `MPM_MQ_JodanyaRef` | Optional, Essential |

The test saves have the quest running, so in them this alias is **empty** (rule 4) until a stage fills it: E4's stage 60 calls `ForceRefTo` before it uses her. E3 adds the alias only.

## Before the quest (29 Dec)

A player can come to the lighthouse first. Until 29 Dec Jodanya stood at her door from 19:00 to 22:00 and said nothing when spoken to. Now she has a few words for every time before stage 60:

| When | She says |
|---|---|
| the book not read (before stage 10) | "Good evening. If you're lost, the city is up the hill." or "You can stand in the light, if you like. That is what it's for." |
| the book read (10), before 58 | "Somebody else needs you first. The moths are quite clear about it." |
| 58, Luna more than 1,500 units away | "You came without her. This lamp is lit for two. Go back and fetch her." |
| 58, Luna near, but the lamp's trigger hasn't set stage 60 yet (rare: it reaches the steps) | "Come closer, both of you. I can't hear the moths from there." |

Questions the player can ask:

- "What are you doing out here?": "Keeping a lamp lit. The big one up there is for ships. This one is for people."
- "What's behind that door?": "Oil, wicks and an old woman's bed. It stays locked."
- "Who is the lamp for?", only while the book isn't read: she names *What the Lamp Saw* and says where one copy lies, "at a shrine of Talos, in the pines south-west of the Guardian Stones".

**She doesn't start the quest.** Only reading the book does.

The lines are in a quest of their own, `MPM_MQ_JodanyaEarly` (0xEE4), because `MPM_MQ_Quest` isn't running before the book is read, and a quest that isn't running has no dialogue. It is *Start Game Enabled*, so it needs the file `mod/Seq/Moth Priest - The Last Dusk.seq`: without it the game may not offer the lines in a new game until the player has saved and loaded once. The file is the list of such quests, one number each. Make it again when another quest gets *Start Game Enabled* or when a master is added or removed, because the number holds the count of the masters.

## Test (E3)

Two tests in `mod.json`, each loading `MPM_E-Lamp` again, with the game's own Wait menu (never DevBench's wait):
- **by day:** wait outside to noon, then `coc MPM_MQ_LibraryCell`: she is in the library;
- **by night:** move to her door, wait to 21:00: she stands within 400 of `MPM_MQ_JodanyaDoorMarker`; wait to 02:00 outside, give her 60 seconds to take up her Sleep package (after a Wait she keeps the old one for about 50 seconds), then `coc` into the library: she is asleep within 300 of her bed.

Why the Waits are outside: the library is owned by her (E1), so inside it the player is trespassing and the game refuses to wait ("You cannot wait while trespassing"), and that holds after a `moveto` out of it too. So each test loads the save again. E4 makes the player her guest.

**Before the `coc` both tests make the library public** (`Cell.SetPublic(True)`, what stage 60 does). Without that, `coc` puts the player in her locked home as a trespasser. There are no guards there, so an awake Jodanya fights the player and kills them in about a minute. The game then loads the autosave that its Wait menu made (`bSaveOnWait`), without asking. This was the night test's flake (18 Dec, after E4):
- When she wasn't in bed yet as the player came in, she went into combat with the player (combat target = the player).
- The player died about 60 seconds later. The game loaded the 21:09 autosave, so the test read her at her door on her dusk package.
- When she was already asleep she never saw the player, and the test passed.

Her packages were right all along. Neither the dusk package's time conditions nor the EvaluatePackage script (E4) was needed for this. A real player can't get in at night before stage 60: the door needs a key.

Also checked by hand: her face in the game (free camera, close up: no dark face, no band at the neck); the C8 whisper test in her voice; `release --check` 0 errors, no new conflict.

## Not in E3

- Her lines at the door and in the library (E4, E5), her warning (E6).
- The real lamplighter's pole (later, its own piece).
- Luna in the library (E4, E5).
