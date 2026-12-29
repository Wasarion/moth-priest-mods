Scriptname MPM_MQ_LunaBlindfoldScript extends Actor
{Luna (on her NPC record, MPM_MQ_Luna) wears a blindfold: the game's own, from Dawnguard's blind Moth Priests.
It isn't in her outfit. A changed outfit goes wrong in a save that already knows her: she got a second set of
clothes and wore none of it (29 Dec 2026, in the test saves). So this puts it on whenever she comes into view,
and looks again when she begins something new. For a save made right beside her, where she doesn't newly come
into view, MPM_MQ_PlayerChoiceScript calls PutOn when the game is loaded.
Vanilla only (no SKSE).}

Armor Property DLC1ClothesMothPriestBlindfold Auto
{The game's own blindfold (Dawnguard). It can't be taken from her: the game never lists it.}

Event OnLoad()
	PutOn()
	; the game may dress her in her outfit just after this
	RegisterForSingleUpdate(2.0)
EndEvent

Event OnUpdate()
	PutOn()
EndEvent

Event OnPackageStart(Package akNewPackage)
	PutOn()
EndEvent

Function PutOn()
	If !Is3DLoaded() || IsDead() || IsEquipped(DLC1ClothesMothPriestBlindfold)
		Return
	EndIf
	If GetItemCount(DLC1ClothesMothPriestBlindfold) == 0
		AddItem(DLC1ClothesMothPriestBlindfold, 1, True)
	EndIf
	EquipItem(DLC1ClothesMothPriestBlindfold, True, True)
EndFunction
