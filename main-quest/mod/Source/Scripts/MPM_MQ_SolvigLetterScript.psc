Scriptname MPM_MQ_SolvigLetterScript extends ReferenceAlias
{Solvig's letter in The Last Dusk (MPM_MQ_Quest), A5, the courier.
Stage 10 makes the letter and starts a wait of CourierDays game days. If the
player hasn't reached Morthal by then (stage 30), the letter goes to the game's
courier (WICourier), the way BYOHHouseFalkreath sends the steward's letter: the
courier finds the player in the next town. The vanilla
defaultSetStageOnPlayerAcquire, also on this alias, sets stage 27 when the player
gets it. Reaching Morthal first takes the letter away (stage 30 calls CancelLetter).
The letter is made at stage 10, not when it is sent, because an empty alias gets
no game-time events (tried in game, 7 Dec): until then it lies beside the
courier's chest in the courier's holding cell, where no player goes.}

Quest Property WICourier Auto
{The game's courier quest (vanilla).}

Book Property MPM_MQ_SolvigLetter Auto
{"A Letter from Morthal"}

Float Property CourierDays = 3.0 Auto
{Game days after reading the book before the letter is sent.}


; Stage 10 calls this.
Function StartCourierWait()
	If GetOwningQuest().GetStageDone(30)
		Return    ; the book was read in Morthal: no letter needed
	EndIf
	If GetReference() == None
		ForceRefTo((WICourier as WICourierScript).pCourierContainer.PlaceAtMe(MPM_MQ_SolvigLetter))
	EndIf
	RegisterForSingleUpdateGameTime(CourierDays * 24.0)
EndFunction


Event OnUpdateGameTime()
	Quest q = GetOwningQuest()
	ObjectReference letter = GetReference()
	If q.GetStageDone(27) || q.GetStageDone(30) || letter == None
		Return
	EndIf
	(WICourier as WICourierScript).AddRefToContainer(letter)
EndEvent


; Stage 30 calls this: the player is in Morthal, so the letter isn't needed.
Function CancelLetter()
	ObjectReference letter = GetReference()
	If letter == None || GetOwningQuest().GetStageDone(27)
		Return
	EndIf
	WICourierScript courier = WICourier as WICourierScript
	If courier.pCourierContainer.GetItemCount(letter) > 0
		courier.RemoveRefFromContainer(letter)
	Else
		letter.Disable()
		letter.Delete()
	EndIf
	Clear()
EndFunction
