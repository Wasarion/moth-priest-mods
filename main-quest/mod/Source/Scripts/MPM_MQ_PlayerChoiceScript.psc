Scriptname MPM_MQ_PlayerChoiceScript extends ReferenceAlias
{The player leaves Kagr-Bthar with the Scroll: stage 100 (The Last Dusk, piece I1). On the Player alias of
MPM_MQ_Quest, a script of its own next to the others, so those stay as saves know them.
Also looks when a game is loaded: a player who had the Scroll before this piece existed gets the stage too.
Vanilla only (no SKSE).}

Location Property MPM_MQ_KagrBtharLocation Auto
{The ruin.}

Int Property ScrollStage = 97 Auto
{The player has the Scroll.}

Int Property ChoiceStage = 100 Auto


Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	LookOutside()
EndEvent


Event OnPlayerLoadGame()
	LookOutside()
EndEvent


Function LookOutside()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(ScrollStage) || q.GetStageDone(ChoiceStage)
		Return
	EndIf
	If !GetActorReference().IsInLocation(MPM_MQ_KagrBtharLocation)
		q.SetStage(ChoiceStage)
	EndIf
EndFunction
