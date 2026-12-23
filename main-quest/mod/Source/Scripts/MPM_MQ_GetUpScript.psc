Scriptname MPM_MQ_GetUpScript extends ReferenceAlias
{Luna and Jodanya can't die (essential in their aliases), but the game can leave somebody essential lying
"bleeding out" for ever: with full health they only get up when their health changes once more (seen in
ending B, 23 Dec 2026). The road to Solitude, the night at Solvig's and the scenes in the library would wait
for them for good. This helps them up once the fight is over.
On the Main Quest's aliases Luna and Jodanya, next to their other scripts. No properties, so it also works in
saves from before. Vanilla only (no SKSE).}

Event OnEnterBleedout()
	RegisterForSingleUpdate(5.0)
EndEvent


; Updates go to every script on the alias, so this may also be another script's: then it finds nobody down.
Event OnUpdate()
	Actor who = GetActorReference()
	If !who || !who.IsBleedingOut()
		Return
	EndIf
	If who.IsInCombat() || Game.GetPlayer().IsInCombat()
		RegisterForSingleUpdate(5.0)
		Return
	EndIf
	who.DamageActorValue("Health", 1.0)
	who.RestoreActorValue("Health", 1000.0)
	RegisterForSingleUpdate(5.0)
EndEvent
