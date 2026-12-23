Scriptname MPM_MQ_ChoiceScript extends Quest
{The choice (The Last Dusk, piece I1, stage 100), on the quest MPM_MQ_KagrBthar, next to
MPM_MQ_ScrollQuestScript, which holds the Scroll and the casing.
- UseCasing: the player uses the casing in the pack. From stage 100 until an ending begins, a box asks
  whether to close it on the Scroll. Moth, then water: the Scroll is inside, for good.
- HandOver: an ending takes the Scroll (and the casing).
- BlankWrit: the Cult's writ loses its words (endings A and C).
- EndingBegun: asked by the Index, by Hermaeus Mora and by this script.
This quest's own stage 30: the casing is closed on the Scroll. Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Book Property MPM_MQ_Scroll Auto
Book Property MPM_MQ_CasingBook Auto
{The two things in the pack (H6).}

Message Property MPM_MQ_CloseCasingMessage Auto
{"Close the casing on the Scroll?" Button 0: "Moth, then water". Button 1: "Leave it open".}

Message Property MPM_MQ_CasingLocksMessage Auto
{"The casing locks." (H6)}

Sound Property LockSound Auto
{A Dwarven lock, the same as in MPM_MQ_CasingScript. May stay empty.}

Book Property MPM_MQ_CultWrit Auto
{The Cult's writ (C7).}

Book Property MPM_MQ_CultWritBlank Auto
{The same, with nothing on it.}

ReferenceAlias Property CultWrit Auto
{The Main Quest's alias 18.}

Int Property ChoiceStage = 100 Auto
Int Property SealedStage = 30 Auto
{This quest's own stage.}

; The box is open. A second click does nothing.
Bool bAsking = False


; Has the player begun one of the three endings?
Bool Function EndingBegun()
	Return MPM_MQ_Quest.GetStageDone(110) || MPM_MQ_Quest.GetStageDone(115) || MPM_MQ_Quest.GetStageDone(130)
EndFunction


; The player holds the Scroll and is free to choose.
Bool Function MayChoose()
	Return MPM_MQ_Quest.GetStageDone(ChoiceStage) && !EndingBegun()
EndFunction


; The casing calls this each time the player uses it.
Function UseCasing()
	If bAsking || !MayChoose() || GetStageDone(SealedStage)
		Return
	EndIf
	bAsking = True
	If MPM_MQ_CloseCasingMessage.Show() == 0
		CloseCasing()
	EndIf
	bAsking = False
EndFunction


; Moth, then water: the Scroll is in the casing now.
Function CloseCasing()
	If !MayChoose() || GetStageDone(SealedStage)
		Return
	EndIf
	SetStage(SealedStage)
	TakeScroll()
	If LockSound
		LockSound.Play(Game.GetPlayer())
	EndIf
	MPM_MQ_CasingLocksMessage.Show()
EndFunction


; An ending calls this: what the player hands over is gone from the pack. Ending A takes only the Scroll:
; the empty casing stays with the player, and is no longer a quest item.
Function HandOver(Bool casingToo)
	TakeScroll()
	ReferenceAlias casing = ((Self as Quest) as MPM_MQ_ScrollQuestScript).CasingItem
	casing.Clear()
	If casingToo
		TakeAll(MPM_MQ_CasingBook)
	EndIf
EndFunction


Function TakeScroll()
	; Out of its alias first: a quest item is let go before it is taken.
	((Self as Quest) as MPM_MQ_ScrollQuestScript).ScrollItem.Clear()
	TakeAll(MPM_MQ_Scroll)
EndFunction


Function TakeAll(Form thing)
	Actor player = Game.GetPlayer()
	Int n = player.GetItemCount(thing)
	If n > 0
		player.RemoveItem(thing, n, True)
	EndIf
EndFunction


; Endings A and C: the writ goes blank. Only a writ the player carries.
Function BlankWrit()
	Actor player = Game.GetPlayer()
	If player.GetItemCount(MPM_MQ_CultWrit) == 0
		Return
	EndIf
	CultWrit.Clear()
	TakeAll(MPM_MQ_CultWrit)
	player.AddItem(MPM_MQ_CultWritBlank, 1, True)
EndFunction
