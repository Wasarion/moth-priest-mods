Scriptname MPM_MQ_CasingItemScript extends ObjectReference
{On the book Dwarven Casing (The Last Dusk, piece I1): using it in the pack asks whether to close it on the
Scroll. The quest does the rest (MPM_MQ_ChoiceScript). Made like MPM_MQ_ScrollItemScript.
Vanilla only (no SKSE).}

MPM_MQ_ChoiceScript Property MPM_MQ_KagrBthar Auto
{The ruin's quest.}


Event OnEquipped(Actor akActor)
	If akActor == Game.GetPlayer()
		MPM_MQ_KagrBthar.UseCasing()
	EndIf
EndEvent
