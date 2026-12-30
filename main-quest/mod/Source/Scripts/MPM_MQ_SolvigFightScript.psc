Scriptname MPM_MQ_SolvigFightScript extends ReferenceAlias
{Solvig in the fight at her house (The Last Dusk, piece C6, stage 51).
She stands in her door with her herb knife, falls wounded early and stays down: her alias makes
her essential, so she goes into bleedout instead of dying, and SetNoBleedoutRecovery keeps her
there, as Dexion stays down in Dawnguard's Moth Priest fight. Going down sets the quiet stage 52,
which sends Luna out with Wing Dust. Getting up again, bandaged, is C8.
A script of its own next to MPM_MQ_SolvigAliasScript, so that script stays as test saves know it.
Vanilla only (no SKSE).}

WEAPON Property IronDagger Auto
{The game's own Iron Dagger: her herb knife.}

Int Property DownStage = 52 Auto
{The quiet stage that says Solvig went down.}

Float Property FallAfter = 8.0 Auto
{Seconds into the fight after which she goes down if nobody has struck her down yet.}


; Stage 51's fragment calls this when the fight starts.
Function Fight()
	Actor solvig = GetActorReference()
	If !solvig.GetItemCount(IronDagger)
		solvig.AddItem(IronDagger, 1, True)
	EndIf
	solvig.EquipItem(IronDagger, False, True)
	solvig.SetNoBleedoutRecovery(True)
	; The first hired sword (alias CultSword1), not Brother Ulpius: he hides from the fight (30 Dec).
	Actor sword = (GetOwningQuest().GetAlias(15) as ReferenceAlias).GetActorReference()
	If sword && !sword.IsDead() && solvig.Is3DLoaded()
		solvig.StartCombat(sword)
	EndIf
	RegisterForSingleUpdate(FallAfter)
EndFunction

; She falls early: if still standing, her health goes to 0 (essential, so bleedout, not death).
Event OnUpdate()
	If GetOwningQuest().GetStageDone(53)
		; The fight is over already (a strong player): she stays on her feet.
		Return
	EndIf
	Actor solvig = GetActorReference()
	If solvig && !solvig.IsBleedingOut()
		solvig.DamageActorValue("Health", solvig.GetActorValue("Health") + 1.0)
	EndIf
EndEvent

Event OnEnterBleedout()
	Quest owner = GetOwningQuest()
	If owner.GetStageDone(51) && !owner.GetStageDone(DownStage)
		owner.SetStage(DownStage)
	EndIf
EndEvent
