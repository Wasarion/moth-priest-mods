Scriptname MPM_MQ_SolvigAliasScript extends ReferenceAlias
{Solvig in The Last Dusk (MPM_MQ_Quest).
B6, supper: after stage 35 her greeting gives the player a bowl of Venison Stew and
A Letter for the Moth Priest (Luna's words, in Solvig's hand), the item Part C starts from.
C3: the letter is a quest item (the LunaLetter alias) until the Moth Priest keeps it at stage 40.
Her greeting's end fragment calls GiveSupper, which sets the quiet stage 37: the greeting is
conditioned on 37 not done, so it is said once (Say Once is not safe for a gift).
Vanilla only (no SKSE).}

Potion Property FoodVenisonStew Auto
{The game's own Venison Stew.}

Book Property MPM_MQ_LunaLetter Auto
{A Letter for the Moth Priest.}

ReferenceAlias Property LunaLetter Auto
{The letter as a quest item, until the Moth Priest keeps it (stage 40).}

Int Property SupperStage = 37 Auto
{The quiet stage that says the supper was given.}


; Solvig's supper greeting calls this. Once only, even if the greeting were said again.
Function GiveSupper()
	Quest owner = GetOwningQuest()
	If owner.GetStageDone(SupperStage)
		Return
	EndIf
	owner.SetStage(SupperStage)
	; Have supper at Solvig's house: not shown in a save that was past stage 35 before this objective was made.
	If owner.IsObjectiveDisplayed(SupperStage)
		owner.SetObjectiveCompleted(SupperStage)
	EndIf
	Actor player = Game.GetPlayer()
	player.AddItem(FoodVenisonStew, 1)
	; Placed, held by the quest's LunaLetter alias (a quest item: it can't be sold or dropped),
	; then put in the pack.
	ObjectReference letter = player.PlaceAtMe(MPM_MQ_LunaLetter)
	LunaLetter.ForceRefTo(letter)
	player.AddItem(letter, 1)
	; Her guest may stay in the house after hours.
	((Self as ReferenceAlias) as MPM_MQ_SolvigNightScript).Welcome()
EndFunction
