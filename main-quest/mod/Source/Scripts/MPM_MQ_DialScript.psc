Scriptname MPM_MQ_DialScript extends ObjectReference
{One of the three dials on the Dwarven casing in Kagr-Bthar (The Last Dusk, piece H6, stage 97).
Tells the casing which dial the player turned; the casing does the rest (MPM_MQ_CasingScript).
Vanilla only (no SKSE).}

MPM_MQ_CasingScript Property MPM_MQ_CasingRef Auto
{The casing on the plinth.}

Int Property DialNumber Auto
{1 the winged shape (moth), 2 the wavy lines (water), 3 the eye.}


Event OnActivate(ObjectReference akActionRef)
	If akActionRef == Game.GetPlayer()
		MPM_MQ_CasingRef.DialTurned(DialNumber)
	EndIf
EndEvent
