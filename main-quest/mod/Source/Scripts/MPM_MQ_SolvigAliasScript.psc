Scriptname MPM_MQ_SolvigAliasScript extends ReferenceAlias
{Solvig in The Last Dusk (MPM_MQ_Quest).
B6, supper: after stage 35 the talk with her gives the player a bowl of Vegetable Soup and
A Letter for the Moth Priest (Luna's words, in Solvig's hand), the item Part C starts from.
C3: the letter is a quest item (the LunaLetter alias) until the Moth Priest keeps it at stage 40.
The end of that talk (MPM_MQ_Supper, a Blocking branch) calls GiveSupper, which sets stage 37: the talk is
conditioned on 37 not done, so it comes once (Say Once is not safe for a gift). In passing she only asks
the player to come and talk: a greeting in passing is cut off after its first sentence.
Vanilla only (no SKSE).}

Book Property MPM_MQ_LunaLetter Auto
{A Letter for the Moth Priest.}

ReferenceAlias Property LunaLetter Auto
{The letter as a quest item, until the Moth Priest keeps it (stage 40).}

Int Property SupperStage = 37 Auto
{The stage that says the supper was given.}


; Solvig's supper talk calls this. Once only, even if the talk came again.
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
	; the game's own Vegetable Soup (FoodVegetableSoup). By its number: a new property would stay empty in a
	; save that already knows this script
	player.AddItem(Game.GetFormFromFile(0x000F431E, "Skyrim.esm"), 1)
	; Placed, held by the quest's LunaLetter alias (a quest item: it can't be sold or dropped),
	; then put in the pack.
	ObjectReference letter = player.PlaceAtMe(MPM_MQ_LunaLetter)
	LunaLetter.ForceRefTo(letter)
	player.AddItem(letter, 1)
	; Her guest may stay in the house after hours.
	((Self as ReferenceAlias) as MPM_MQ_SolvigNightScript).Welcome()
EndFunction
