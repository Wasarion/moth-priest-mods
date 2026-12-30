Scriptname MPM_MQ_SolvigNightScript extends ReferenceAlias
{Solvig after the fight at her house (The Last Dusk, piece C8).
Once Brother Ulpius yields (stage 53), she gets up from her wound: no more bleedout, her herb knife
put away, the game's own bandages on her arms and head, and her rest package (on this alias) takes her inside to sit in the chair by the table, until
the night's scene (stage 58).
A script of its own next to MPM_MQ_SolvigAliasScript and MPM_MQ_SolvigFightScript, so those stay as
test saves know them. Vanilla only (no SKSE).}

WEAPON Property IronDagger Auto
{The game's own Iron Dagger: her herb knife from the fight.}

Armor Property ClothesArmBandages Auto
{The game's own arm bandages (as the wounded soldiers in the civil war wear them).}

Armor Property ClothesHeadBandages Auto
{The game's own head bandages.}

Faction Property MPM_MQ_SolvigHouseFaction Auto
{Solvig's household (Luna and Solvig): it owns the house. The player joins it (Welcome), so staying the
night isn't trespassing (no bounty, no fight with Luna, and the Wait isn't blocked).}


; Stage 53's fragment calls this: the fight is over.
Function GetUp()
	Actor solvig = GetActorReference()
	If !solvig
		Return
	EndIf
	solvig.StopCombat()
	solvig.SetNoBleedoutRecovery(False)
	; Somebody who is down with full health only gets up when it changes once more.
	solvig.DamageActorValue("Health", 1.0)
	solvig.RestoreActorValue("Health", 1000.0)
	If solvig.GetItemCount(IronDagger)
		solvig.UnequipItem(IronDagger, False, True)
		solvig.RemoveItem(IronDagger, 1, True)
	EndIf
	Bandage(solvig, ClothesArmBandages)
	Bandage(solvig, ClothesHeadBandages)
	solvig.EvaluatePackage()
	Welcome()
EndFunction


; Welcome in the house after hours. The supper (stage 37) calls this: whoever stayed on after it was
; trespassing in the evening, with a bounty and a guard at the table. GetUp calls it too, for a game that
; was past the supper before that was so.
Function Welcome()
	If MPM_MQ_SolvigHouseFaction
		Game.GetPlayer().AddToFaction(MPM_MQ_SolvigHouseFaction)
	EndIf
EndFunction


Function Bandage(Actor solvig, Armor bandages)
	If !bandages
		Return
	EndIf
	If !solvig.GetItemCount(bandages)
		solvig.AddItem(bandages, 1, True)
	EndIf
	solvig.EquipItem(bandages, False, True)
EndFunction
