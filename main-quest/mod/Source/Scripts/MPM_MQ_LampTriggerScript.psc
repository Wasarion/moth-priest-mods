Scriptname MPM_MQ_LampTriggerScript extends ObjectReference
{E4: the trigger box at the lamp by Jodanya's door (MPM_MQ_LampTrigger).
Sets stage 60 when the player stands in it with Luna close by, at any hour.
A copy of the game's defaultSetStageTrigSCRIPT (myQuest, stage, prereqStageOPT)
with one more check: Luna must be within LunaDistance of the box. If she isn't
yet (she follows a few steps behind, or is somewhere else), the box looks again
every few seconds while the player stays in it, so a player who waits at the
lamp for her isn't stuck. Without Luna nothing happens.}

Quest Property myQuest Auto
{The quest to call SetStage on (MPM_MQ_Quest).}

Int Property stage = 60 Auto
{The stage to set.}

Int Property prereqStageOPT = 58 Auto
{The stage that must be done first (Solvig sent Luna away with the player).}

Actor Property MPM_MQ_LunaRef Auto
{Luna (her placed reference).}

Float Property LunaDistance = 1000.0 Auto
{How close Luna must be to the box.}

Float Property RetrySeconds = 2.0 Auto
{How often to look again for Luna while the player stands in the box.}

Bool playerInside = False


Auto State waitingForPlayer
	Event OnTriggerEnter(ObjectReference triggerRef)
		If triggerRef == Game.GetPlayer()
			playerInside = True
			TryStage()
		EndIf
	EndEvent

	Event OnTriggerLeave(ObjectReference triggerRef)
		If triggerRef == Game.GetPlayer()
			playerInside = False
		EndIf
	EndEvent

	Event OnUpdate()
		TryStage()
	EndEvent
EndState


State hasBeenTriggered
	; Done: an empty state, as in the game's script.
EndState


Function TryStage()
	If !playerInside || myQuest.GetStageDone(stage)
		Return
	EndIf
	If prereqStageOPT != -1 && !myQuest.GetStageDone(prereqStageOPT)
		Return
	EndIf
	If !MPM_MQ_LunaRef.IsDisabled() && MPM_MQ_LunaRef.GetDistance(Self) < LunaDistance
		GotoState("hasBeenTriggered")
		myQuest.SetStage(stage)
	Else
		RegisterForSingleUpdate(RetrySeconds)
	EndIf
EndFunction
