Scriptname MPM_MQ_LookItUpEffectScript extends ActiveMagicEffect
{On the magic effect of the power Look It Up (The Last Dusk, piece I3): tells the quest MPM_MQ_LookItUp.
Vanilla only (no SKSE).}

MPM_MQ_LookItUpScript Property MPM_MQ_LookItUp Auto
{The small quest with the marker.}


Event OnEffectStart(Actor akTarget, Actor akCaster)
	If akCaster != Game.GetPlayer()
		Return
	EndIf
	If !MPM_MQ_LookItUp.IsRunning()
		MPM_MQ_LookItUp.Start()
	EndIf
	MPM_MQ_LookItUp.LookUp()
EndEvent
