ScriptName CasingTests extends MPM_MQ_CasingScript
{The Dwarven casing's three dials (MPM_MQ_CasingScript): first the moth, then the water; the eye locks it.
1 is the moth, 2 the water, 3 the eye. SetCurrentStageID is the game's own part of SetStage.}
Import PapyrusAnalyzer

Int lastStage = 0
; Stage 95 is done already: the Centurion is dead.
Bool centurionDead = True


; #[mock(Quest.IsStageDone)]
Bool Function TheCenturionIsDead(Quest which, Int stage)
	Return stage == 95 && centurionDead
EndFunction


; #[mock(Quest.SetCurrentStageID)]
Bool Function NoteTheStage(Quest which, Int stage)
	lastStage = stage
	Return True
EndFunction


; The whisper plays already: who whispers (an alias) can't be made in a test.
; #[mock(Scene.IsPlaying)]
Bool Function TheWhisperPlays(Scene which)
	Return True
EndFunction


Function Ready()
	MPM_MQ_Quest = NewObject("Quest") as Quest
	MPM_MQ_EyeTurned_Bool = NewObject("GlobalVariable") as GlobalVariable
	MPM_MQ_DialsBackMessage = NewObject("Message") as Message
	MPM_MQ_CasingLocksMessage = NewObject("Message") as Message
	MPM_MQ_EyeScene = NewObject("Scene") as Scene
EndFunction


; #[test]
Function TheMothThenTheWaterOpensIt()
	Ready()
	DialTurned(1)
	AssertIntEq(lastStage, 0, "the moth alone opens nothing")
	DialTurned(2)
	AssertIntEq(lastStage, 97, "open")
	AssertNotCalled("Message.Show")
EndFunction


; #[test]
Function TheWaterFirstTurnsTheDialsBack()
	Ready()
	DialTurned(2)
	DialTurned(2)
	AssertIntEq(lastStage, 0, "still closed")
	AssertCalled("Message.Show", 2)
EndFunction


; #[test]
Function TheMothTwiceBeginsAgain()
	Ready()
	DialTurned(1)
	DialTurned(1)
	DialTurned(2)
	AssertIntEq(lastStage, 0, "the second moth turned the dials back")
EndFunction


; #[test]
Function TheEyeLocksItUntilTheTimerEnds()
	Ready()
	DialTurned(3)
	DialTurned(1)
	DialTurned(2)
	AssertIntEq(lastStage, 0, "locked: the dials do nothing")
	AssertCalled("Message.Show", 1)
	AssertCalled("GlobalVariable.SetValue", 1)
	OnUpdate()
	DialTurned(1)
	DialTurned(2)
	AssertIntEq(lastStage, 97, "after five seconds it opens as before")
EndFunction


; #[test]
Function ALockWhoseTimerWasLostEndsWhenTheRoomLoads()
	Ready()
	DialTurned(3)
	OnLoad()
	AssertCalled("Form.RegisterForSingleUpdate", 2)
	OnUpdate()
	DialTurned(1)
	DialTurned(2)
	AssertIntEq(lastStage, 97, "it can be opened again")
EndFunction


; #[test]
Function AnUnlockedCasingStartsNoTimerWhenTheRoomLoads()
	Ready()
	OnLoad()
	AssertNotCalled("Form.RegisterForSingleUpdate")
EndFunction


; #[test]
Function TheEyeAfterTheMothMeansBeginningAgain()
	Ready()
	DialTurned(1)
	DialTurned(3)
	OnUpdate()
	DialTurned(2)
	AssertIntEq(lastStage, 0, "the moth from before the eye doesn't count")
EndFunction


; #[test]
Function AnOpenCasingStaysOpen()
	Ready()
	DialTurned(1)
	DialTurned(2)
	lastStage = 0
	DialTurned(1)
	DialTurned(3)
	AssertIntEq(lastStage, 0, "nothing happens any more")
	AssertNotCalled("Message.Show")
EndFunction


; #[test]
Function PassingTheCenturionUnseenStillSetsStage95()
	Ready()
	centurionDead = False
	Touched()
	AssertIntEq(lastStage, 95, "the casing sets it")
EndFunction


; #[test]
Function WithTheCenturionDeadStage95IsntSetAgain()
	Ready()
	Touched()
	AssertIntEq(lastStage, 0, "his death set it")
EndFunction
