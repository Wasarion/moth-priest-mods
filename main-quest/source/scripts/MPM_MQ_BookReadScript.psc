Scriptname MPM_MQ_BookReadScript extends ObjectReference
{Starts the Dusk Wing main quest when What the Lamp Saw is read.

Goes on the book record (our override of the lamp-book plugin's BOOK record).
Reading the book sets the quest's first stage, once. Reading it again later does nothing.}

Quest Property MPM_MQ_Quest Auto
{The main quest (fill in the Creation Kit).}

Int Property StartStage = 10 Auto
{The stage that reading the book sets.}

Event OnRead()
	If MPM_MQ_Quest == None
		Debug.Trace("[MPM_MQ] BookReadScript: the quest property is not filled")
		Return
	EndIf
	; GetStage is 0 until the quest has begun: only the first reading starts it.
	If MPM_MQ_Quest.GetStage() < StartStage
		MPM_MQ_Quest.SetStage(StartStage)
	EndIf
EndEvent
