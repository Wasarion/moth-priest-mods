# In the library: Luna stays, Solvig gets up (plan t46, piece E5)

Build sheet, 18 Dec 2026. The story (`quest.md`, "Stage 60 and 65: the lamp lit at noon"): below, in the library, Luna and Jodanya talk; Luna stops following the player and stays in the library. Back in Morthal, Solvig gets up from her bed (plan t46, question 2). E4 brought everyone to the door (stage 60), through the talk (61) and inside (62). E5 is what happens once they are all in.

**Stage numbers.** t46 wrote "stage 61" for the scene's end. E4 used 61 (the door talk is over) and 62 (both go in), so the library scene ends on **63**.

## The library scene (stage 63)

`MPM_MQ_LibraryScene`, in `MPM_MQ_Quest`. Actors: `Luna`, `Jodanya` (their quest aliases). Four phases, one line each, in the story's order. All four lines are the story's own (`quest.md`, below the door lines), so no new words.

| Phase | Who | Line |
|---|---|---|
| 1 | Luna (to Jodanya) | "You sound like the moths." |
| 2 | Jodanya | "I have been talking to them since before your grandmother was born, child. One picks up the accent." |
| 3 | Jodanya (to the player, about Luna) | "Velenne can teach her the old wisdom. I shall teach her everything else, starting with where the privy is." |
| 4 | Luna (to the player) | "Come back to us, please. I'll be listening to the moths for news of you. Jodanya says not all of them are ours." |

- **Scene packages** (B5, C8): both actors get `MPM_MQ_LunaNightStand` (a quiet stand near where they are, radius 100: no sitting, no furniture, no chatter) from phase 1 to phase 4, as E4's door scene does. So nobody sits down or wanders off between lines.
- **The last phase ends on a condition** (C8): phase 4's completion is `IsSceneActionComplete MPM_MQ_LibraryScene <Luna's last line> == 1`, because the stand packages never end.
- **Flags:** not Begin on Start; no Dialogue Pause (E4).
- **End fragment:** `GetOwningQuest().SetStage(63)`.
- **Stage 63** (quiet, no journal): the scene is done. E6's talk with Jodanya waits for it.

### How it starts

A scene can't play across a load door (C8, E4), so it waits until everyone is inside, the way C8's night scene waits for the house.

- **`MPM_MQ_LunaLibraryScript`**, a **new** script on the `Luna` alias (rule 4: the test saves hold her other scripts). Stage 62's fragment calls `StartLibraryWait()`. Every 2 real seconds it looks: the player, Luna and Jodanya all in `MPM_MQ_LibraryCell`, Luna and Jodanya within 1,000 units of the player, nobody fighting or in a talk with the player, no menu open. Then `MPM_MQ_LibraryScene.Start()`. No fade. Since 30 Dec all three must be down in the hall, and the script helps Luna and Jodanya down the stairs (`library.md`, "Less waiting on the first visit").
- It stops looking once the scene plays or stage 63 is done.
- Properties: `MPM_MQ_LibraryScene`, `Jodanya` (the alias), `MPM_MQ_LibraryCell`.
- Stage 62's fragment gets one line: `(Alias_Luna as MPM_MQ_LunaLibraryScript).StartLibraryWait()`.

Why not start it from the talk: E4 found that a scene started right after a talk played its line about 1 time in 5. This one starts on its own, from a script, once the player has walked in, like C8's night scene, which plays every time.

## Luna stays

- **Her day** is E4's `MPM_MQ_LunaLibrary` (from stage 62: sandbox around Jodanya's bed, radius 1,200, both floors), on her alias above `MPM_MQ_LunaStayHome` (which would send her home to Morthal). E5 changes nothing in it.
- **Her bed:** the single bed E1 put in the lower alcove (ref 0x1A8, 1290, 660, 0) gets an Editor ID, `MPM_MQ_LunaBed`, and Luna (`MPM_MQ_Luna`) as its owner, as `library.md` planned.
- **Her night:** a new Sleep package **`MPM_MQ_LunaSleepLibrary`**, a copy of Jodanya's `MPM_MQ_JodanyaSleep23x8`, at 22:00 for 8 hours, location **Near Reference `MPM_MQ_LunaBed`**, radius 300. (Jodanya's sleep had to use "near editor location" because her bed stands over an open well on the upper floor; Luna's is on the lower floor, on solid ground.) Condition `GetStageDone 62 == 1`. On the `Luna` alias, **above** `MPM_MQ_LunaLibrary`.
- Her alias packages from the top: FollowRoad (until 62), LunaSleepLibrary (new), LunaLibrary, MillForceGreet, StayHome.

## Solvig gets up (question 2)

Since the fight (stage 53) `MPM_MQ_SolvigRest` (on the Solvig alias, a copy of the vanilla `WhiterunTempleWoundedSoldierRestingPackage`) keeps her sitting in the chair by the table (lying in her bed until 30 Dec), and its fragment `PF_MPM_MQ_SolvigRest_07000103` calls `SetRestrained(True)`. The Spriggit text shows that fragment is the package's **On End** fragment, not On Begin.

- **`MPM_MQ_SolvigRest`'s conditions** gain `GetStageDone 60 == 0`.
- **`MPM_MQ_SolvigUpScript`**, a **new** script on the `Solvig` alias (rule 4), with the property `MPM_MQ_SolvigRest`:
  - `GetUpForGood()`, called by stage 60's fragment: `SetRestrained(False)`, `EvaluatePackage()`.
  - `OnPackageEnd`: when the rest package ends after stage 60, wait a second (its own On End fragment restrains her again) and free her once more.
  - `OnLoad`: if she is still on the rest package after stage 60 (she is far away in Morthal when stage 60 is set), `EvaluatePackage()`, which ends it and lets `OnPackageEnd` free her.
- Stage 60's fragment gets one line: `(Alias_Solvig as MPM_MQ_SolvigUpScript).GetUpForGood()`.
- She keeps the game's bandages for now and goes back to her own day (her NPC's packages: the marsh by day, home at night).

The vanilla rule ("clear SetRestrained on every way out") is the reason for the three calls: the package can end while she is unloaded.

## The test save `MPM_E-Library` (question 7)

From `MPM_E-Lamp`: E4's steps to stage 60 (Luna at the lamp), the first answer, through the open door into the library, the scene played, stage 63 done; the player standing in the library by day. Made once with `mpm test-save`; its recipe is in mod.json's `test_saves`. For E6.

## Tests (mod.json)

1. **The library scene, from `MPM_E-Lamp`** (as E4's first-answer test up to stage 62, then the player is moved in to Luna with `moveto`): the four lines in order, stage 63 set, both still in the library.
2. **Luna stays, from `MPM_E-Library`:** the game's Wait menu, in the library (public since stage 60), to 10:00 the next day: Luna is in the library on `MPM_MQ_LunaLibrary`, Jodanya too.
3. **Luna asleep, from `MPM_E-Library`:** the Wait to 02:00: Luna asleep within 300 units of `MPM_MQ_LunaBed`.
4. **Solvig is up, from `MPM_E-Library`:** `moveto` Solvig in Morthal: she is not on `MPM_MQ_SolvigRest` and not restrained (`GetRestrained` 0).
5. **C8 and C9 again:** Luna's follow and Solvig's bed package changed around them; they must still pass.

**Test traps (from E3 and the E3 night fix):** never `coc` into an owned, locked cell while the player is a trespasser (the owner kills the player and the game quietly loads its Wait autosave). The E5 tests come in after stage 60, when the library is already public. A `coc` from where a save starts crashed the renderer: `moveto` instead.

## Record numbers

The CK made the 10 new records past the light range (0x351B–0x3524) although the header was right when it opened. *Compact Active File Form IDs* in the CK moved them to 0x1B7–0x1C0: `MPM_MQ_LunaSleepLibrary` 0x1B7, `MPM_MQ_LibraryScene` 0x1B8 (fragment `SF_MPM_MQ_LibraryScene_050001B8`), and the four scene lines 0x1B9, 0x1BB, 0x1BD, 0x1BF (topics 0x1BA, 0x1BC, 0x1BE, 0x1C0). The bed ref keeps 0x1A8.

## Voices

Four lines (Luna's two, Jodanya's two). Real voices since 30 Dec (`architecture.md`, "Voice and sound").

## Not in E5

- Jodanya's warning and stage 65 (E6).
- What Luna and Jodanya say after the scene (E6: a plain greeting each).
- Solvig's bandages coming off.
