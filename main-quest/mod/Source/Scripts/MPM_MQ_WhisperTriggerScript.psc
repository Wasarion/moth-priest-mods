Scriptname MPM_MQ_WhisperTriggerScript extends ObjectReference
{The box in front of a whispering case in the Hall of Pinned Moths (The Last Dusk, piece F4).
Tells MPM_MQ_Whispers that the player passes the case, and starts that quest the first time.
Vanilla only (no SKSE).}

MPM_MQ_WhispersScript Property MPM_MQ_Whispers Auto
{The quest with the whispers.}

Int Property CaseNumber Auto
{1 to 5, counted from the Hall's closed end.}


Event OnTriggerEnter(ObjectReference akActionRef)
	If akActionRef != Game.GetPlayer()
		Return
	EndIf
	If !MPM_MQ_Whispers.IsRunning()
		MPM_MQ_Whispers.Start()
	EndIf
	MPM_MQ_Whispers.CasePassed(CaseNumber)
EndEvent
