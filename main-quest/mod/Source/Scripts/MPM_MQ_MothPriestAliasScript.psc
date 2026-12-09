Scriptname MPM_MQ_MothPriestAliasScript extends ReferenceAlias
{The Moth Priest in The Last Dusk (MPM_MQ_Quest): Aurelian Sevo, or Dexion Evicus once
Dawnguard's "Prophet" is done (stage 35 fills this alias, MPM_MQ_LunaAliasScript).
C3, stage 40, the refusal: his last line sets stage 40, whose fragment calls Refused. He keeps
Luna's letter "for the records", objective 35 or 36 is done and 40 shows (Return to Luna).
C4, the sealed letter: his report to the Cult now lies near him. Aurelian's copy waits on his
camp table, disabled until now; Dexion's is placed by him (PlaceAtMe), so Fort Dawnguard and
Castle Volkihar are not edited. Reading it sets stage 45 (the book's own
DefaultOnReadSetQuestStageNotAlias).
Vanilla only (no SKSE).}

Book Property MPM_MQ_LunaLetter Auto
{A Letter for the Moth Priest (B6), the one Solvig gives at supper.}

ReferenceAlias Property LunaLetter Auto
{The letter in the player's pack, a quest item from supper until he keeps it. Empty in a save
made before C3: then the letter is found by its book.}

ReferenceAlias Property Aurelian Auto
{Aurelian Sevo at his camp.}

ObjectReference Property MPM_MQ_AurelianSealedLetterRef Auto
{Aurelian's sealed letter on his camp table, disabled until stage 40.}

Book Property MPM_MQ_SealedLetterDexion Auto
{Dexion's sealed letter, placed by him at stage 40.}

Int Property ReturnObjective = 40 Auto
{Return to Luna in Morthal.}


; Stage 40's fragment calls this, once.
Function Refused()
	Quest q = GetOwningQuest()
	Actor priest = GetActorReference()
	Actor player = Game.GetPlayer()

	; He keeps the letter. The player can't refuse.
	ObjectReference letter = LunaLetter.GetReference()
	If letter
		player.RemoveItem(letter, 1, False, priest)
		LunaLetter.Clear()
	ElseIf player.GetItemCount(MPM_MQ_LunaLetter) > 0
		player.RemoveItem(MPM_MQ_LunaLetter, 1, False, priest)
	EndIf

	; Ask Dexion (35) or Aurelian (36) is done; return to Luna.
	If q.IsObjectiveDisplayed(35)
		q.SetObjectiveCompleted(35)
	EndIf
	If q.IsObjectiveDisplayed(36)
		q.SetObjectiveCompleted(36)
	EndIf
	q.SetObjectiveDisplayed(ReturnObjective)

	; His report to the Cult, waiting for the courier.
	If priest && priest == Aurelian.GetActorReference()
		MPM_MQ_AurelianSealedLetterRef.Enable()
	ElseIf priest
		priest.PlaceAtMe(MPM_MQ_SealedLetterDexion)
	EndIf
EndFunction
