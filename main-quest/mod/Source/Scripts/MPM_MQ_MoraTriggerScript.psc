Scriptname MPM_MQ_MoraTriggerScript extends ObjectReference
{The box where the Hall of Pinned Moths meets the platform (The Last Dusk, piece F5).
Tells MPM_MQ_Mora that the player comes to Hermaeus Mora, and starts that quest the first time. Also
tells it when the Hall is left.
Vanilla only (no SKSE).}

MPM_MQ_MoraScript Property MPM_MQ_Mora Auto
{The quest with Hermaeus Mora.}


Event OnTriggerEnter(ObjectReference akActionRef)
	If akActionRef != Game.GetPlayer()
		Return
	EndIf
	If !MPM_MQ_Mora.IsRunning()
		MPM_MQ_Mora.Start()
	EndIf
	MPM_MQ_Mora.PlayerCame()
EndEvent


Event OnCellDetach()
	If MPM_MQ_Mora.IsRunning()
		MPM_MQ_Mora.PlayerLeft()
	EndIf
EndEvent
