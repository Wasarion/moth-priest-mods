Scriptname MPM_MQ_SolvigAliasScript extends ReferenceAlias
{Solvig in The Last Dusk (MPM_MQ_Quest).
B6, supper: after stage 35 her greeting gives the player a bowl of Venison Stew and
A Letter for the Moth Priest (Luna's words, in Solvig's hand), the item Part C starts from.
Her greeting's end fragment calls GiveSupper, which sets the quiet stage 37: the greeting is
conditioned on 37 not done, so it is said once (Say Once is not safe for a gift).
Vanilla only (no SKSE).}

Potion Property FoodVenisonStew Auto
{The game's own Venison Stew.}

Book Property MPM_MQ_LunaLetter Auto
{A Letter for the Moth Priest.}

Int Property SupperStage = 37 Auto
{The quiet stage that says the supper was given.}


; Solvig's supper greeting calls this. Once only, even if the greeting were said again.
Function GiveSupper()
	Quest owner = GetOwningQuest()
	If owner.GetStageDone(SupperStage)
		Return
	EndIf
	owner.SetStage(SupperStage)
	Actor player = Game.GetPlayer()
	player.AddItem(FoodVenisonStew, 1)
	player.AddItem(MPM_MQ_LunaLetter, 1)
EndFunction
