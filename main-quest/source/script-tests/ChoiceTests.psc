ScriptName ChoiceTests extends MPM_MQ_ChoiceScript
{The choice at stage 100 (MPM_MQ_ChoiceScript): when the player may choose, and what closing the casing does.
Run it with py mpm.py script-test main-quest. It is never in a release.}
Import PapyrusAnalyzer

; The stage that is done, and another one.
Int done = 100
Int alsoDone = -1
Int lastStage = 0
; 0: "Moth, then water". 1: "Leave it open".
Int button = 0


; #[mock(Quest.IsStageDone)]
Bool Function OnlyThoseStages(Quest which, Int stage)
	Return stage == done || stage == alsoDone
EndFunction


; #[mock(Quest.SetCurrentStageID)]
Bool Function NoteTheStage(Quest which, Int stage)
	lastStage = stage
	Return True
EndFunction


; #[mock(Message.Show)]
Int Function ThePlayerAnswers(Message which, Float a, Float b, Float c, Float d, Float e, Float f, Float g, Float h, Float i)
	Return button
EndFunction


Function Ready()
	MPM_MQ_Quest = NewObject("Quest") as Quest
	MPM_MQ_CloseCasingMessage = NewObject("Message") as Message
	MPM_MQ_CasingLocksMessage = NewObject("Message") as Message
EndFunction


; #[test]
Function AtStage100ThePlayerMayChoose()
	Ready()
	AssertTrue(MayChoose(), "free to choose at 100")
	AssertFalse(EndingBegun(), "no ending has begun")
EndFunction


; #[test]
Function BeforeStage100TheCasingAsksNothing()
	Ready()
	done = 97
	UseCasing()
	AssertNotCalled("Message.Show")
EndFunction


; #[test]
Function EachOfTheThreeEndingsIsSeen()
	Ready()
	done = 110
	AssertTrue(EndingBegun(), "the Scroll to the Index")
	done = 115
	AssertTrue(EndingBegun(), "the Scroll to Solitude")
	done = 130
	AssertTrue(EndingBegun(), "the Scroll to Hermaeus Mora")
	done = 125
	AssertFalse(EndingBegun(), "125 comes after 115 and isn't looked at")
EndFunction


; #[test]
Function OnceAnEndingHasBegunTheCasingAsksNothing()
	Ready()
	alsoDone = 110
	AssertFalse(MayChoose(), "the choice is made")
	UseCasing()
	AssertNotCalled("Message.Show")
EndFunction


; #[test]
Function LeaveItOpenChangesNothing()
	Ready()
	button = 1
	UseCasing()
	AssertCalled("Message.Show", 1)
	AssertNotCalled("Quest.SetCurrentStageID")
EndFunction


; The Scroll's two aliases are on another script of the same quest, so here the test only notes that the Scroll is taken.
Bool taken = False
Function TakeScroll()
	taken = True
EndFunction


; #[test]
Function MothThenWaterClosesTheCasingOnTheScroll()
	Ready()
	UseCasing()
	AssertTrue(taken, "the Scroll is out of the pack")
	AssertCalled("Quest.SetCurrentStageID", 1)
	AssertIntEq(lastStage, 30, "the ruin's quest: closed")
	; The question, and "The casing locks."
	AssertCalled("Message.Show", 2)
EndFunction


; #[test]
Function AClosedCasingIsntClosedAgain()
	Ready()
	; Of this quest's own stages (the test gives both quests the same ones).
	alsoDone = 30
	UseCasing()
	AssertNotCalled("Message.Show")
	CloseCasing()
	AssertFalse(taken, "nothing is taken a second time")
	AssertNotCalled("Quest.SetCurrentStageID")
EndFunction
