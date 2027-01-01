Scriptname MPM_MQ_UlpiusYieldScript extends ReferenceAlias
{Brother Ulpius yields (The Last Dusk, piece C7, stages 53 and 54), on the Ulpius alias.
From stage 40 he is also in the alias UlpiusGuard, which is Essential, so he can't die before he
has yielded. He doesn't fight (since 30 Dec: he is a coward). While his hired swords do, he runs off
past the porch and cowers there (the package MPM_MQ_UlpiusCower, which ignores combat, and Cower()). Beaten down all the same, he stays down.
Once the swords are beaten, stage 53 ends the fight, he gets up and walks to the player to talk (the package
MPM_MQ_UlpiusForceGreet). Once he has said that he yields, the guard alias is cleared: from then
on the player, and only the player (his NPC is Protected), can kill him.
The way vanilla does it: OnEnterBleedout sets a stage (DGIntimidateAliasScript, the brawls), and
the fight is stopped as when a Jarl surrenders (CWScript.pacifyAliasForSurrender).
Vanilla only (no SKSE).}

ReferenceAlias Property UlpiusGuard Auto
{Essential, optional, empty until stage 40.}

ReferenceAlias Property CultSword1 Auto
ReferenceAlias Property CultSword2 Auto
ReferenceAlias Property CultSword3 Auto

ReferenceAlias Property Solvig Auto
{Lying wounded in her door: she stops fighting too.}

ReferenceAlias Property CultWrit Auto
{The Writ of the Elder Priests, in his pack.}

Faction Property MPM_MQ_CultAmbushFaction Auto
Faction Property PlayerFaction Auto

Int Property FightStage = 51 Auto
Int Property YieldStage = 53 Auto
Int Property SparedStage = 54 Auto

Int Property DecideObjective = 53 Auto
{Decide what to do with Brother Ulpius.}

Float Property SwordRange = 4000.0 Auto
{A living sword that no longer fights, farther than this from him and from the player, has left the fight and doesn't hold up the yield.}

Float Property GoneDistance = 6000.0 Auto
{Let go, he is taken out of the world once he is this far from the player.}

Int quietLooks = 0
; how often he was seen near the player and silent, before he has said that he yields

Bool cowering = False
Float lastX
Float lastY
Int stillLooks = 0
; in the fight: he cowers, where he was a second ago, and for how many looks he has stood still


; Stage 40's fragment calls this: he can't die before he yields.
Function Guard()
	UlpiusGuard.ForceRefTo(GetReference())
EndFunction

; Stage 51's fragment calls this. He runs off, and from now on the script looks whether the swords are beaten.
Function FightBegins()
	Actor man = GetActorReference()
	; Shot from afar before the fight, he may be down already.
	If man.IsBleedingOut()
		man.SetNoBleedoutRecovery(True)
	Else
		man.EvaluatePackage()
	EndIf
	RegisterForSingleUpdate(1.0)
EndFunction

; Beaten down in the fight: he stays down until the swords are beaten.
Event OnEnterBleedout()
	cowering = False
	Quest q = GetOwningQuest()
	If q.GetStageDone(FightStage) && !q.GetStageDone(YieldStage)
		GetActorReference().SetNoBleedoutRecovery(True)
		RegisterForSingleUpdate(1.0)
	EndIf
EndEvent

; One update at a time, for whichever wait is on: the swords, his first words, his way out, or the writ on his body.
Event OnUpdate()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(YieldStage)
		If SwordsBeaten()
			q.SetStage(YieldStage)
		Else
			Cower()
			RegisterForSingleUpdate(1.0)
		EndIf
	ElseIf GetActorReference().IsDead()
		CloseWhenDead()
	ElseIf !q.GetStageDone(SparedStage) && UlpiusGuard.GetReference()
		; He hasn't said yet that he yields. The quest waits for those words, so nothing may keep him from
		; coming: not a wound he didn't get up from, not a fight that goes on. While he talks, he is left alone.
		Actor man = GetActorReference()
		If man.IsInDialogueWithPlayer()
			quietLooks = 0
		ElseIf man.IsBleedingOut()
			man.DamageActorValue("Health", 1.0)
			man.RestoreActorValue("Health", 1000.0)
		ElseIf man.IsInCombat()
			man.StopCombat()
			man.EvaluatePackage()
		Else
			SpeakIfQuiet(man)
		EndIf
		RegisterForSingleUpdate(5.0)
	ElseIf q.GetStageDone(SparedStage)
		ObjectReference man = GetReference()
		If !man.Is3DLoaded() || man.GetDistance(Game.GetPlayer()) > GoneDistance
			man.Disable()
		Else
			RegisterForSingleUpdate(5.0)
		EndIf
	EndIf
EndEvent

; Now and then (about 1 time in 20) he walks up and then just stands there: his package doesn't begin the talk.
; The third time he is seen near the player and silent, he opens it himself, as if the player had pressed E on him.
Function SpeakIfQuiet(Actor man)
	Actor player = Game.GetPlayer()
	If man.GetDistance(player) > 500.0 || player.IsInCombat()
		quietLooks = 0
		Return
	EndIf
	quietLooks += 1
	If quietLooks >= 3
		quietLooks = 0
		man.Activate(player)
	EndIf
EndFunction

; Where he comes to a stop he cowers (the game's own IdleCoweringLoose, found by its ID, not by a property: a save
; keeps the properties this script had when the quest began). Pushed or chased away from there, he does it again.
Function Cower()
	Actor man = GetActorReference()
	Bool still = Math.Abs(man.X - lastX) + Math.Abs(man.Y - lastY) < 10.0
	lastX = man.X
	lastY = man.Y
	If !still
		stillLooks = 0
		cowering = False
	ElseIf !cowering && !man.IsBleedingOut()
		stillLooks += 1
		If stillLooks >= 2
			cowering = man.PlayIdle(Game.GetFormFromFile(0x000EFC68, "Skyrim.esm") as Idle)
		EndIf
	EndIf
EndFunction

; The fight is over: up from his knees.
Function StopCowering()
	If cowering
		cowering = False
		Debug.SendAnimationEvent(GetReference(), "IdleForceDefaultState")
	EndIf
EndFunction

Bool Function SwordsBeaten()
	Return Beaten(CultSword1) && Beaten(CultSword2) && Beaten(CultSword3)
EndFunction

Bool Function Beaten(ReferenceAlias swordAlias)
	Actor sword = swordAlias.GetActorReference()
	If !sword || sword.IsDead()
		Return True
	EndIf
	; Far from Ulpius alone isn't gone: the player may have run off with the swords behind.
	Return !sword.IsInCombat() && sword.GetDistance(GetReference()) > SwordRange && sword.GetDistance(Game.GetPlayer()) > SwordRange
EndFunction

; Stage 53's fragment calls this: the fight is over and he gets up.
Function Yield()
	Actor player = Game.GetPlayer()
	Actor man = GetActorReference()
	; True, True: neutral to each other again
	MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction, True, True)
	man.StopCombatAlarm()
	player.StopCombatAlarm()
	man.StopCombat()
	Solvig.GetActorReference().StopCombat()
	StopCowering()
	man.SetNoBleedoutRecovery(False)
	; Somebody who is down with full health only gets up when it changes once more.
	man.DamageActorValue("Health", 1.0)
	man.RestoreActorValue("Health", 1000.0)
	man.EvaluatePackage()
	RegisterForSingleUpdate(5.0)
EndFunction

; The end of his first words ("I yield"): from here on the player can kill him.
Function Yielded()
	UlpiusGuard.Clear()
EndFunction

; "Here, read it yourself. It's older than the two of us put together."
Function GiveWrit()
	ObjectReference writ = CultWrit.GetReference()
	Actor man = GetActorReference()
	If writ && man.GetItemCount(writ.GetBaseObject()) > 0
		man.RemoveItem(writ, 1, False, Game.GetPlayer())
	EndIf
EndFunction

; Let go: stage 54's fragment calls this. The package MPM_MQ_UlpiusLeave walks him out of town.
Function LetGo()
	GetOwningQuest().SetObjectiveCompleted(DecideObjective)
	ShowWritObjective()
	GetActorReference().EvaluatePackage()
	RegisterForSingleUpdate(5.0)
EndFunction

; The player won't let him go: he fights to the death.
Function FightToTheDeath()
	; Said without "I yield" (his writ was gone from his pack already), he would still be essential.
	UlpiusGuard.Clear()
	MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction)
	GetActorReference().StartCombat(Game.GetPlayer())
EndFunction

Event OnDeath(Actor akKiller)
	If GetOwningQuest().GetStageDone(YieldStage)
		CloseWhenDead()
	EndIf
EndEvent

; Dead, the objective is done once the player has the writ. If it's still on his body, the
; objective's marker stays there, so the writ (stage 55) can't be missed.
Function CloseWhenDead()
	ObjectReference writ = CultWrit.GetReference()
	If !writ || Game.GetPlayer().GetItemCount(writ.GetBaseObject()) > 0
		GetOwningQuest().SetObjectiveCompleted(DecideObjective)
		ShowWritObjective()
	Else
		RegisterForSingleUpdate(2.0)
	EndIf
EndFunction

; Ulpius is dealt with: the journal says to read his writ, unless the player has read it already (stage 55).
; 54 is the objective's number. Not a property: a save made before 2 Jan 2027 would hold it as 0.
Function ShowWritObjective()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(55)
		q.SetObjectiveDisplayed(54)
	EndIf
EndFunction
