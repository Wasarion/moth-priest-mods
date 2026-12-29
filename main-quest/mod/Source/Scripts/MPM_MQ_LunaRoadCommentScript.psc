Scriptname MPM_MQ_LunaRoadCommentScript extends TopicInfo Hidden
{On every line of MPM_MQ_LunaRoadIdles, the things Luna says by herself on the road. Once she has said one, the next has to wait about half a game hour (a minute and a half). The idea is from the game's hirelings (HirelingCommentScript), who wait a whole hour.}

GlobalVariable Property GameDaysPassed Auto
GlobalVariable Property NextAllowed Auto

Function Fragment_0(ObjectReference akSpeakerRef)
	NextAllowed.SetValue(GameDaysPassed.GetValue() + 0.02)
EndFunction
