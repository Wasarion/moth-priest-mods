# Changelog: Moth Priest - Main Quest (working name)

## 0.1.0
Not released yet.
- Foundation: the design (how the mod is built, the draft stages), the empty starting plugin, and the first script (reading *What the Lamp Saw* starts the quest).
- Luna placed (plan step 11): her NPC (`MPM_MQ_Luna`, Nord, FemaleYoungEager, unique, protected) by the houses in Morthal (`MPM_MQ_LunaRef`), her face, the `MPM_MQ_ActiveCompanion` global, the quest `MPM_MQ_Quest` with its stages, and her first lines as text (`dialogue/`, a draft). Her lines have placeholder voices on the PC only.
- The quest starts in the game (plan step 15): reading *What the Lamp Saw* sets stage 10, through the book's copy in our plugin with the dev kit's `MPM_MQ_Quest_SetStageOnRead` (it replaces the hand-written `MPM_MQ_BookReadScript`). The quest runs once, shows in the journal's main tab, and makes Luna essential while it runs (alias `Luna`). All written in `dialogue/stages.md`. The plugin now has the lamp-book plugin as a master.
- Ready for release checks: `mpm build main-quest` runs `release --check`, and the release workflow knows the zip's name (`Moth-Priest-Main-Quest`, from the working name). Luna's face tint has mipmaps now, like the game's own (the Creation Kit exported it without them, so it would shimmer at a distance).
