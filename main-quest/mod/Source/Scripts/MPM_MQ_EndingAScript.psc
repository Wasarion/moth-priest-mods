Scriptname MPM_MQ_EndingAScript extends Quest
{Ending A, the open Scroll to Hermaeus Mora (The Last Dusk, piece I3, stage 110), on the quest
MPM_MQ_EndingA. Begin comes at the end of his last line, while the player is still in Apocrypha: so nobody
sees what changes in Skyrim.
- The Scroll is his. The Index has its new page, the writ is blank, the player has the power Look It Up.
- Luna is back in Morthal. This quest's packages keep her there: at the mill by day, on its log pile in the
  evening, at the inn at night. Solvig brings her soup (a package on her, and a bowl by the mill), and has a
  second bowl on her own table.
- Luna's old greetings are covered by this quest's, which has the higher priority.
This quest's own stage 10: Luna has said her first line. Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

MPM_MQ_ChoiceScript Property MPM_MQ_KagrBthar Auto
{Takes the Scroll, blanks the writ.}

MPM_MQ_MoraScript Property MPM_MQ_Mora Auto

Quest Property MPM_MQ_After Auto
{The cleaning up after every ending (I5). May stay empty until I5 is built.}

Book Property MPM_MQ_IndexOfLostThings Auto
{The black book as it was.}

Book Property MPM_MQ_IndexOfLostThingsHeld Auto
{The black book with Luna in it.}

ReferenceAlias Property IndexBook Auto
{The Main Quest's alias 24.}

SPELL Property MPM_MQ_LookItUpPower Auto
{Once a day: the nearest hidden treasure.}

ReferenceAlias Property Luna Auto
ReferenceAlias Property Solvig Auto

ObjectReference Property MPM_MQ_MillMarker Auto
{By the lumber mill.}

ObjectReference Property MPM_MQ_StewBowlRef Auto
{The bowl by the log pile. Initially disabled.}

ObjectReference Property MPM_MQ_SecondBowlRef Auto
{The second bowl on Solvig's table. Initially disabled.}

Int Property HeldStage = 110 Auto
Int Property EndStage = 200 Auto


; The end of Mora's last line calls this, right after Start().
Function Begin()
	If MPM_MQ_Quest.GetStageDone(HeldStage) || MPM_MQ_KagrBthar.EndingBegun()
		Return
	EndIf
	; The empty casing stays with the player.
	MPM_MQ_KagrBthar.HandOver(False)
	MPM_MQ_Quest.SetStage(HeldStage)
	NewPage()
	; What he pays, written in the book: a message box, once the talk's menu is closed.
	Utility.Wait(0.5)
	(Game.GetFormFromFile(0x00000F7B, "Moth Priest - The Last Dusk.esp") as Message).Show()
	MPM_MQ_KagrBthar.BlankWrit()
	Game.GetPlayer().AddSpell(MPM_MQ_LookItUpPower)

	Actor girl = Luna.GetActorReference()
	girl.MoveTo(MPM_MQ_MillMarker)
	girl.EvaluatePackage()
	Solvig.TryToEvaluatePackage()
	MPM_MQ_StewBowlRef.Enable()
	MPM_MQ_SecondBowlRef.Enable()

	MPM_MQ_Mora.Leave()
	MPM_MQ_Quest.SetStage(EndStage)
	If MPM_MQ_After
		MPM_MQ_After.Start()
	EndIf
EndFunction


; The book in the pack is changed for the one with Luna's entry. It has the same script, so it still leads
; the player out of the Hall.
Function NewPage()
	Actor player = Game.GetPlayer()
	IndexBook.Clear()
	Int n = player.GetItemCount(MPM_MQ_IndexOfLostThings)
	If n > 0
		player.RemoveItem(MPM_MQ_IndexOfLostThings, n, True)
	EndIf
	player.AddItem(MPM_MQ_IndexOfLostThingsHeld, 1, True)
EndFunction
