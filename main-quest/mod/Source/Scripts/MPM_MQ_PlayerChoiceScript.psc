Scriptname MPM_MQ_PlayerChoiceScript extends ReferenceAlias
{The player leaves Kagr-Bthar with the Scroll: stage 100 (The Last Dusk, piece I1). On the Player alias of
MPM_MQ_Quest, a script of its own next to the others, so those stay as saves know them.
Also looks when a game is loaded:
- a player who had the Scroll before this piece existed gets the stage too;
- Luna puts on her blindfold, if she is there;
- the casing on its plinth is put right, and Hermaeus Mora in the Hall. The game has a fault with new rooms in light plugins: things that a
  script has switched off there stay off when an older save is loaded, until the game is closed. A player who
  opened the casing, died and loaded a save from before would find the plinth empty and the quest stuck.
  (SSE Engine Fixes repairs it for the whole game. This is for players without it.)
Vanilla only (no SKSE).}

Location Property MPM_MQ_KagrBtharLocation Auto
{The ruin.}

ObjectReference Property MPM_MQ_CasingRef Auto
{The casing on the plinth. Its dials are switched with it.}

Int Property ScrollStage = 97 Auto
{The player has the Scroll.}

Int Property ChoiceStage = 100 Auto


Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	If akNewLoc == MPM_MQ_KagrBtharLocation
		; Also here: a save from before the book was read has no quest yet that could look when it is loaded.
		PutCasingRight()
	EndIf
	LookOutside()
EndEvent


Event OnPlayerLoadGame()
	PutCasingRight()
	; A save made right beside Luna, from before she wore a blindfold: she doesn't come into view there.
	MPM_MQ_LunaBlindfoldScript luna = Game.GetFormFromFile(0x00000D64, "Moth Priest - The Last Dusk.esp") as MPM_MQ_LunaBlindfoldScript
	If luna
		luna.PutOn()
	EndIf
	; Found by its form ID: a save keeps the properties this script had when the quest began.
	Quest mora = Game.GetFormFromFile(0x00000285, "Moth Priest - The Last Dusk.esp") as Quest
	If mora && mora.IsRunning()
		(mora as MPM_MQ_MoraScript).PutRight()
	EndIf
	LookOutside()
EndEvent


; The casing stands on the plinth until the player has the Scroll, and not after that.
Function PutCasingRight()
	If !MPM_MQ_CasingRef
		Return
	EndIf
	Bool opened = GetOwningQuest().GetStageDone(ScrollStage)
	If opened && !MPM_MQ_CasingRef.IsDisabled()
		MPM_MQ_CasingRef.Disable()
	ElseIf !opened && MPM_MQ_CasingRef.IsDisabled()
		MPM_MQ_CasingRef.Enable()
	EndIf
EndFunction


Function LookOutside()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(ScrollStage) || q.GetStageDone(ChoiceStage)
		Return
	EndIf
	If !GetActorReference().IsInLocation(MPM_MQ_KagrBtharLocation)
		q.SetStage(ChoiceStage)
	EndIf
EndFunction
