Scriptname MPM_MQ_Quest_SetStageOnRead extends ObjectReference
{Sets a stage of the quest when the player reads this book. Made by mpm dialogue build from the
 quest's stages.md ('When read:'); a change here is lost at the next build.}

Quest Property QuestToSet Auto
Int Property StageToSet Auto

Event OnRead()
	If QuestToSet.GetStage() < StageToSet
		QuestToSet.SetStage(StageToSet)
	EndIf
EndEvent
