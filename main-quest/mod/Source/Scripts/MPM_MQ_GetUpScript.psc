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
		; Two places in the middle of the hall, so that the two never stand in each other.
		ObjectReference spot = Game.GetFormFromFile(0x00000D82, "Moth Priest - The Last Dusk.esp") as ObjectReference
		If who.GetActorBase() == Game.GetFormFromFile(0x000000F8, "Moth Priest - The Last Dusk.esp")
			who.MoveTo(spot, -60.0, 0.0, 0.0, False)
		Else
			who.MoveTo(spot, 60.0, 0.0, 0.0, False)
		EndIf
		Utility.Wait(1.0)
		i += 1
	EndWhile
EndEvent


; The library's floors lie 288 above each other: the hall 0, its gallery 288, the landings up to 864. Whoever is
; between two of them is on a stair, or on top of a bed if they aren't asleep. (Found by form ID, not by
; properties, because a save keeps the properties this script had when the quest began.)
Bool Function InAWrongPlace(Actor who)
	If who.GetParentCell() != Game.GetFormFromFile(0x00000118, "Moth Priest - The Last Dusk.esp")
		Return False
	EndIf
	Float high = who.GetPositionZ()
	If high < -30.0
		Return True
	EndIf
	; 10 more, so that a foot a little under the floor doesn't count as the top of the floor below.
	high += 10.0
	high -= 288.0 * Math.Floor(high / 288.0)
	Return high > 25.0 && who.GetSleepState() == 0
EndFunction
