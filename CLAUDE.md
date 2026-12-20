# Working on the Moth Priest mods (repository moth-priest-mods)

The Skyrim SE mods of the Moth Priest family, by Wasarion (SilentSilo45 on Nexus). The README explains the layout: one folder per mod, with `mod/`, `source/`, `docs/nexus/` and `CHANGELOG.md`. The tools that build, check and pack them are the MPM dev kit, in its own repo (Wasarion/mpm-devkit); its `CLAUDE.md` has the full rules for Claude sessions. He is learning GitHub through these repos, so changes must be easy for him to follow.

## Rules for Claude sessions

- **Never push to `main` and never merge a pull request.** Work on a branch, open a PR, and stop. Wasarion reviews and merges every PR himself.
- One topic per PR (one piece of the quest per PR). The PR body explains in plain words what changed, why, how it was tested, and what was *not* tested live in the game.
- Before a PR: `py mpm.py release <mod> --check` (and `dialogue check` when dialogue changed) from the kit, and the session-start hook's tests if they changed: `py -m unittest discover -s .claude/hooks`.
- **CK first, vanilla first.** Build in the Creation Kit the way Bethesda's tutorials and quests do it; reuse vanilla records, assets and voices before making new ones. No SKSE in the mods. Our mods assume the latest game version.
- Mod work happens in the MO2 profile **Mod Dev** only. Never the Step Guide 3.0 profile, never another author's plugin as a target. **Never save the game** while testing.
- **Never commit Bethesda's own files** (vanilla meshes, textures, sounds, BSA extracts), never personal paths, usernames or email addresses, and never `.claude/settings.local.json`.

## Work cheaply

Between 16 and 20 December 2026, clicking in the Creation Kit through pictures was 40% of everything a session read, and searching record files 14%. So:

- **One piece, one fresh session.** Long conversations cost the most. End a piece with its PR and a short hand-over note.
- **Records:** `py mpm.py find <name or form ID>` (`--uses`, `--placed`, `--near`) instead of searching the Spriggit files.
- **Creation Kit:** scripts with `py mpm.py ck` (`--start`, `--words`, `--stop`) instead of clicking on pictures.
- **After saving in the CK:** `py mpm.py ck-done <mod>`. Then read its list of changed records: each one should be meant.
- **Looking in the game:** one `py mpm.py live` script with all questions and one sheet of pictures. Opening and closing the game: `py mpm.py game start` and `stop`.
- Read only the plan of the current part and the subjects today's piece needs. Keep command output short.

## CK knowledge

Before any Creation Kit work (quests, dialogue, packages, navmesh, Papyrus), read Wasarion's CK knowledge base: `0 Start here.md` in `H:\Modding\Documents\Moth Priest\CK Knowledge\` on his PC. It is short: our rules, the worst traps, and which file to read for which work. Our own lessons stand by subject in `9 Lessons by subject.md`. It is written in our own words from the saved CK wiki pages and stays on the PC, not in this repo. Add each new CK lesson there, in one or two lines.

## Plans

The Main Quest is built in parts from the plans in Wasarion's Step Guide project (copies in `H:\Modding\Documents\Moth Priest\Plans\` on his PC): t20 (the quest), t40 (how we work) and one plan per part. `00 Overview.md` there says which part is current and what is next. Read that part's plan before starting a piece, and note each merged PR in it.
