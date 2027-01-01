Scriptname MPM_MQ_LunaLibraryScript extends ReferenceAlias
{Luna in the hidden library (The Last Dusk, piece E5, stage 63).
Stage 62 (Luna and Jodanya go in) starts the wait. Once the player, Luna and Jodanya are all in the
library, down from the stairs and close together, and nobody is fighting or talking, the scene
MPM_MQ_LibraryScene plays: Luna and Jodanya's four lines. The scene's end sets stage 63.
Whoever stays behind on the stairs is helped along (HelpDown).
A scene can't play across a load door, so it waits for everyone to be inside, as the night scene
(C8, MPM_MQ_LunaNightScript) waits for the house. No fade.
A script of its own next to Luna's other alias scripts, so those stay as test saves know them.
Vanilla only (no SKSE).}

Scene Property MPM_MQ_LibraryScene Auto
{Luna's and Jodanya's four lines in the library. Its end sets stage 63.}

ReferenceAlias Property Jodanya Auto
{Jodanya (filled by stage 60).}

Cell Property MPM_MQ_LibraryCell Auto
{The hidden library under the lighthouse.}

Int Property StartStage = 62 Auto
{The stage that starts the wait: both go in.}

Int Property DoneStage = 63 Auto
{The stage the scene's end sets.}

Float Property Near = 1000.0 Auto
{How close to the player Luna and Jodanya must be for the scene to start.}

Float Property RetrySeconds = 2.0 Auto
{Real seconds between two looks.}


Int looksDown = 0
; how many looks the player has been down in the hall

; Stage 62 calls this, when Luna and Jodanya go into the library.
Function StartLibraryWait()
	RegisterForSingleUpdate(RetrySeconds)
EndFunction


Event OnUpdate()
	TryStart()
EndEvent


; Down from the long stairs: in the corridor, in the hall or in the rooms behind it (library.md has the numbers).
Bool Function IsDown(Actor who)
	Return who.GetPositionZ() < 400.0 && who.GetPositionY() > -1000.0
EndFunction


; Luna and Jodanya mostly stop at the top of the long stairs, or are still outside when the player comes in, and the
; player waited for them below (measured 30 Dec 2026). So whoever isn't down is put in the hall while the player is
; on the way there: not while the player sees them, and not while the player is in the hall already. Only if they
; still aren't there ten seconds after the player, they come all the same.
Function HelpDown(Actor who, Actor player, Float side)
	If !who || player.GetParentCell() != MPM_MQ_LibraryCell || who.IsInDialogueWithPlayer() || who.IsInCombat()
		Return
	EndIf
	If who.GetParentCell() == MPM_MQ_LibraryCell && (IsDown(who) || player.HasLOS(who))
		Return
	EndIf
	If IsDown(player) && looksDown < 5
		Return
	EndIf
	; The marker in the middle of the hall, by its form ID: a save keeps the properties this script had.
	ObjectReference hall = Game.GetFormFromFile(0x00000D82, "Moth Priest - The Last Dusk.esp") as ObjectReference
	If hall
		who.MoveTo(hall, side, 0.0, 0.0, False)
	EndIf
EndFunction


Function TryStart()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(StartStage) || q.GetStageDone(DoneStage) || MPM_MQ_LibraryScene.IsPlaying()
		Return
	EndIf
	If Utility.IsInMenuMode()
		; A scene doesn't start in a menu: look again once it is closed.
		RegisterForSingleUpdate(RetrySeconds)
		Return
	EndIf

	Actor luna = GetActorReference()
	Actor keeper = Jodanya.GetActorReference()
	Actor player = Game.GetPlayer()
	If player.GetParentCell() == MPM_MQ_LibraryCell && IsDown(player)
		looksDown += 1
	EndIf
	HelpDown(luna, player, -60.0)
	HelpDown(keeper, player, 60.0)
	If !luna || !keeper || !Ready(luna, player) || !Ready(keeper, player) || player.IsInCombat()
		; Not everyone is in the library yet: look again.
		RegisterForSingleUpdate(RetrySeconds)
		Return
	EndIf

	MPM_MQ_LibraryScene.Start()
EndFunction


; In the library and down from the stairs, near the player, and free to talk. (Until 30 Dec 2026 the talk began at the
; top of the stairs: a player who went on down missed it, and then waited for the two.)
Bool Function Ready(Actor who, Actor player)
	Return who.GetParentCell() == MPM_MQ_LibraryCell && player.GetParentCell() == MPM_MQ_LibraryCell && who.GetDistance(player) < Near && IsDown(who) && IsDown(player) && !who.IsInCombat() && !who.IsInDialogueWithPlayer()
EndFunction
