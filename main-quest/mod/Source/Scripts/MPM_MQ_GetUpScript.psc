Scriptname MPM_MQ_GetUpScript extends ReferenceAlias
{Luna and Jodanya can't die (essential in their aliases), but the game can leave somebody essential lying
"bleeding out" for ever: with full health they only get up when their health changes once more (seen in
ending B, 23 Dec 2026). The road to Solitude, the night at Solvig's and the scenes in the library would wait
for them for good. This helps them up once the fight is over.
It also takes them off the stairs of the library. Somebody who stands on those stairs when the room is loaded
often freezes there in the middle of a step, for a minute and more, in full view of the door (24 Dec 2026). They
still answer the player: this is only for the looks. Put on the floor they move again. The same for somebody who
stands on top of a bed: until 25 Dec 2026 the game put Luna on Jodanya's when she came in unseen, and older saves
still have her there.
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


; The player comes in, and still sees the loading screen.
Event OnLoad()
	Actor who = GetActorReference()
	Int i = 0
	While who && InAWrongPlace(who) && i < 3
		; Two places on the upper floor beside Jodanya's bed, so that the two never stand in each other.
		ObjectReference bed = Game.GetFormFromFile(0x00000168, "Moth Priest - Main Quest.esp") as ObjectReference
		If who.GetActorBase() == Game.GetFormFromFile(0x000000F8, "Moth Priest - Main Quest.esp")
			who.MoveTo(bed, 14.0, -149.0, 0.0, False)
		Else
			who.MoveTo(bed, 68.0, -179.0, 0.0, False)
		EndIf
		Utility.Wait(1.0)
		i += 1
	EndWhile
EndEvent


; The library's upper floor is 288 high, the lower one 0: whoever is between them is on the stairs, and
; whoever stands higher than the upper one is on a bed. (Found by form ID, not by properties, because a save
; keeps the properties this script had when the quest began.)
Bool Function InAWrongPlace(Actor who)
	If who.GetParentCell() != Game.GetFormFromFile(0x00000118, "Moth Priest - Main Quest.esp")
		Return False
	EndIf
	Return (who.Z > 15.0 && who.Z < 285.0) || (who.Z > 305.0 && who.GetSleepState() == 0)
EndFunction
