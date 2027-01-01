ScriptName LeavingTheRuinTests extends MPM_MQ_PlayerChoiceScript
{The player comes out of Kagr-Bthar (MPM_MQ_PlayerChoiceScript): stage 100 comes outside, with the Scroll, and once.}
Import PapyrusAnalyzer

; The last stage that is done, of 97 (the Scroll) and 100 (outside).
Int upTo = 97
Bool inside = False
Int lastStage = 0


; #[mock(Quest.SetCurrentStageID)]
Bool Function NoteTheStage(Quest which, Int stage)
	lastStage = stage
	Return True
EndFunction


; #[mock(Alias.GetOwningQuest)]
Quest Function TheMainQuest(Alias which)
	Return NewObject("Quest") as Quest
EndFunction


; #[mock(ReferenceAlias.GetReference)]
ObjectReference Function ThePlayer(ReferenceAlias which)
	Return NewObject("Actor") as ObjectReference
EndFunction


; #[mock(Quest.IsStageDone)]
Bool Function StagesSoFar(Quest which, Int stage)
	Return stage <= upTo
EndFunction


; #[mock(ObjectReference.GetCurrentLocation)]
Location Function WhereThePlayerIs(ObjectReference who)
	If inside
		Return MPM_MQ_KagrBtharLocation
	EndIf
	Return None
EndFunction


; #[test]
Function OutsideWithTheScroll()
	LookOutside()
	AssertCalled("Quest.SetCurrentStageID", 1)
	AssertIntEq(lastStage, 100, "the choice")
EndFunction


; #[test]
Function NotWhileStillInside()
	MPM_MQ_KagrBtharLocation = NewObject("Location") as Location
	inside = True
	LookOutside()
	AssertNotCalled("Quest.SetCurrentStageID")
EndFunction


; #[test]
Function NotWithoutTheScroll()
	upTo = 96
	LookOutside()
	AssertNotCalled("Quest.SetCurrentStageID")
EndFunction


; #[test]
Function OnlyOnce()
	upTo = 100
	LookOutside()
	AssertNotCalled("Quest.SetCurrentStageID")
EndFunction
