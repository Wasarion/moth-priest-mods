# Changelog: Moth Priest - Main Quest (working name)

## 0.1.0
Not released yet.
- Foundation: the design (how the mod is built, the draft stages), the empty starting plugin, and the first script (reading *What the Lamp Saw* starts the quest).
- Luna placed (plan step 11): her NPC (`MPM_MQ_Luna`, Nord, FemaleYoungEager, unique, protected) by the houses in Morthal (`MPM_MQ_LunaRef`), her face, the `MPM_MQ_ActiveCompanion` global, the quest `MPM_MQ_Quest` with its stages, and her first lines as text (`dialogue/`, a draft). Her lines have placeholder voices on the PC only.
- The quest starts in the game (plan step 15): reading *What the Lamp Saw* sets stage 10, through the book's copy in our plugin with the dev kit's `MPM_MQ_Quest_SetStageOnRead` (it replaces the hand-written `MPM_MQ_BookReadScript`). The quest runs once, shows in the journal's main tab, and makes Luna essential while it runs (alias `Luna`). All written in `dialogue/stages.md`. The plugin now has the lamp-book plugin as a master.
- Ready for release checks: `mpm build main-quest` runs `release --check`, and the release workflow knows the zip's name (`Moth-Priest-Main-Quest`, from the working name). Luna's face tint has mipmaps now, like the game's own (the Creation Kit exported it without them, so it would shimmer at a distance).
- Checked and fixed in the Creation Kit (7 Dec, plan t40 step 2), the way the game's own people and quests are made:
  - Luna belongs to Morthal: `TownMorthalFaction` and `CrimeFactionHjaalmarch` (also her crime faction, so crimes against her are reported). She has a vanilla AI package, `DefaultSandboxEditorLocation1024`: she moves about near where she stands, day and night, until she gets a home and a schedule.
  - Her placed reference is now persistent, with Morthal as its persistence location. The CK did this itself on saving, because the quest's `Luna` alias points at her reference.
  - The objectives *Find Luna* (30) and *Talk to Luna* (40) point at Luna, so the map and compass show where she is.
  - The book uses the game's own `DefaultOnReadSetQuestStageNotAlias` (stage 10) instead of our `MPM_MQ_Quest_SetStageOnRead`, which is removed.
  - The CK added Update.esm and Dawnguard.esm as masters, and a change to `MorthalLocation` that lists Luna as one of Morthal's people.
  - The plugin is in the repo as text (`source/spriggit/`), so every CK change shows in the PR.
- Part A, piece A1 (7 Dec, plan t41), made in the Creation Kit: stages 10 to 27 follow the story.
  - Journal entries for 10, 20, 22, 25 and 27 are the story's words. Stage 22 (the dream) is new.
  - Objectives: 10 *Learn more about Velenne the Unlit and her followers*, 20 *Sleep*, 22 *Find the place from the dream*, 25 *Speak to Solvig in Morthal* (shown by stage 25 or 27; objective 27 is gone).
  - Two new aliases, filled the vanilla way: `MorthalLoc` (MorthalLocation) and `MorthalMarker` (Morthal's map marker, found through the location). Objectives 22 and 25 point at the marker, and their stages put Morthal on the map.
  - Stages 20, 22, 25 and 27 can come in any order and do nothing once stage 30 is set. Stage 30 completes what is done and hides *Sleep* if the player never dreamed.
- Part A, piece A2 (7 Dec, plan t41), made in the Creation Kit: the whisper sets stage 20.
  - After the book is read, `MPM_MQ_PlayerAliasScript` (on the `Player` alias) waits on game time for the first night (20:00-05:00), and for a moment when the player isn't fighting and has control.
  - Then a Duskwing Moth comes close to the player's face, and Luna's voice whispers "Who reads the Lamp?" in the player's head: the scene `MPM_MQ_WhisperScene`, spoken by an XMarker in the alias `WhisperMarker`, through `SOMDialogue2D` with a forced subtitle. This is how the game does Molag Bal's voice in *The House of Horrors* (DA10).
  - The scene's end sets stage 20; stage 20 sends the moth up and away.
  - New master: `Moth Priest - Duskwing Moth.esp`, for the moth.
  - The plugin's header gives the next new record ID 0xD72. It said 0x843D, outside a light plugin's range, after the CK's "Compact Active File Form IDs". Our records are at 0x001-0x003 and 0xD62-0xD71, so 0xD72 comes right after the newest.
- Part A, piece A3 (7 Dec, plan t41), made in the Creation Kit: the dream sets stage 22.
  - Stage 20 waits for the player's next whole sleep (`RegisterForSleep` on the `Player` alias, as the game's PlayerSleepQuestScript does). A sleep cut short doesn't count.
  - The screen is held black from the moment the sleep starts (`FadeToBlackHoldImod`, the game's own fade, as Miraak's visions at the standing stones use it), so the player never wakes into the room first. The world's voices, sounds and music are muted for the dream (the game's sound categories `AudioCategoryVOCGeneral` (every voice; muting only the dialogue category `AudioCategoryVOC` left the inn talking), `AudioCategorySFXFadeDuringDialogue` and the music, `AudioCategoryMUS`, with `SoundCategory.Mute`). They come back on waking, after a sleep cut short, and when a game is loaded. The game's own "rested" notice still shows as the sleep ends (its sleep script, `PlayerSleepQuestScript`, isn't changed), so the dark and the quiet hold for 3 more seconds (`DarkBeforeDream`): the player wakes into the dark, unable to move. Then the scene `MPM_MQ_DreamScene` plays in the player's head (the `WhisperMarker`, `SOMDialogue2D`, forced subtitles): Luna's four lines, then Velenne's.
  - The scene's end sets stage 22. Stage 22 brings the light and the sound back (`FadeToBlackBackImod`), gives the controls back, and leaves a Duskwing Moth Wing with the player. The dream was no rest: the game's rested bonus is taken away again (`Rested`, `WellRested`, `MarriageRested`, as the game's sleep script does for a werewolf), and a new notice says so (`MPM_MQ_DreamNoRestMessage`, 0x00B: "You slept, but you did not rest.").
  - New: Velenne the Unlit (`MPM_MQ_Velenne`, Imperial, never placed: she only speaks in the dream) and her own voice type, `MPM_VelenneVoice`.
  - The CK gave the new records 0x350B and up again; "Compact Active File Form IDs" moved them to 0x004-0x00A, and the header's next ID was set to 0xD72 again (the CK's next save put it back to 0x350B, so it was set again).
- Part A, piece A4 (7 Dec, plan t41), made in the Creation Kit: the scholars name Solvig and set stage 25.
  - A new topic in our quest, `MPM_MQ_ScholarsBranch` (0x00C, top-level) with `MPM_MQ_ScholarsBranchTopic` (0x00D): "Do you know anything about Velenne the Unlit and her followers?"
  - Three people can answer, once each (Say Once): Urag gro-Shub (0x00E), Farengar Secret-Fire (0x00F) and Lami (0x010). The game's own people aren't changed: each answer is in our quest, with the condition `GetIsID` on the speaker, the way the game's own small topics pick their speaker.
  - They ask once the book is read (stage 10). Urag and Farengar stop once the player has reached Morthal (stage 30); Lami still answers after that, but only sets stage 25 before it.
  - Each answer's script sets stage 25 (*Speak to Solvig in Morthal*). A line may hold 150 characters, so longer lines are split over several responses.
  - The new records got 0x00C-0x010 through "Compact Active File Form IDs"; the header's next ID was set to 0xD72 again.
