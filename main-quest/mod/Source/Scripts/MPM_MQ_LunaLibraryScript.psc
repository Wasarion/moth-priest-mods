Scriptname MPM_MQ_LunaLibraryScript extends ReferenceAlias
{Luna in the hidden library (The Last Dusk, piece E5, stage 63).
Stage 62 (Luna and Jodanya go in) starts the wait. Once the player, Luna and Jodanya are all in the
library, close together, and nobody is fighting or talking, the scene MPM_MQ_LibraryScene plays:
Luna and Jodanya's four lines. The scene's end sets stage 63.
A scene can't play across a load door, so it waits for everyone to be inside, as the night scene
(C8, MPM_MQ_LunaNightScript) waits for the house. No fade, no teleport.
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


; Stage 62 calls this, when Luna and Jodanya go into the library.
Function StartLibraryWait()
	RegisterForSingleUpdate(RetrySeconds)
EndFunction


Event OnUpdate()
	TryStart()
EndEvent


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
	If !luna || !keeper || !Ready(luna, player) || !Ready(keeper, player) || player.IsInCombat()
		; Not everyone is in the library yet: look again.
		RegisterForSingleUpdate(RetrySeconds)
		Return
	EndIf

	MPM_MQ_LibraryScene.Start()
EndFunction


; In the library, near the player, and free to talk.
Bool Function Ready(Actor who, Actor player)
	Return who.GetParentCell() == MPM_MQ_LibraryCell && player.GetParentCell() == MPM_MQ_LibraryCell && who.GetDistance(player) < Near && !who.IsInCombat() && !who.IsInDialogueWithPlayer()
EndFunction
