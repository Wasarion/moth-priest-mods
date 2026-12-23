Scriptname MPM_MQ_ScrollItemScript extends ObjectReference
{On the book record The Scroll of the Last Dusk (The Last Dusk, piece H6). Using it in the pack tells the
quest MPM_MQ_KagrBthar, which does the rest (MPM_MQ_ScrollQuestScript). The game's Elder Scrolls are used
the same way, on OnEquipped (ElderScrollScript). Vanilla only (no SKSE).}

MPM_MQ_ScrollQuestScript Property MPM_MQ_KagrBthar Auto
{The ruin's quest: it holds the Scroll and the casing.}


Event OnEquipped(Actor akActor)
	If akActor == Game.GetPlayer()
		MPM_MQ_KagrBthar.ReadScroll()
	EndIf
EndEvent
