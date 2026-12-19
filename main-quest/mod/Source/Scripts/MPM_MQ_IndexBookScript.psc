Scriptname MPM_MQ_IndexBookScript extends ObjectReference
{On the black book, Index of Lost Things (The Last Dusk, piece F3, stage 72).
Reading it tells the small quest MPM_MQ_Index, which does the rest (MPM_MQ_IndexScript).
The quest isn't Start Game Enabled: the book starts it the first time it is read, so it also works in
a game where the book was already in the pack.
Vanilla only (no SKSE).}

MPM_MQ_IndexScript Property MPM_MQ_Index Auto
{The small quest that moves the player into the Hall and back.}


Event OnRead()
	If !MPM_MQ_Index.IsRunning()
		MPM_MQ_Index.Start()
	EndIf
	MPM_MQ_Index.BookRead()
EndEvent
