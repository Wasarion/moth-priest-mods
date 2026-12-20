Scriptname MPM_MQ_DocksTriggerScript extends ObjectReference
{The box over Windhelm's docks (The Last Dusk, piece G1).
From stage 75 until stage 85 it tells MPM_MQ_DockSong that the player is on the docks, and starts that quest
the first time. The box starts it, not stage 75, so the song also comes in a game where stage 75 was done
before this box was made.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

MPM_MQ_DockSongScript Property MPM_MQ_DockSong Auto
{The song's own quest.}

Int Property FromStage = 75 Auto
{Luna's whisper sent the player to Windhelm.}

Int Property EndStage = 85 Auto
{The player has the lexicon.}


Event OnTriggerEnter(ObjectReference akActionRef)
	If akActionRef != Game.GetPlayer()
		Return
	EndIf
	If !MPM_MQ_Quest.GetStageDone(FromStage) || MPM_MQ_Quest.GetStageDone(EndStage)
		Return
	EndIf
	If !MPM_MQ_DockSong.IsRunning()
		MPM_MQ_DockSong.Start()
	EndIf
	MPM_MQ_DockSong.PlayerCame(Self)
EndEvent


Event OnTriggerLeave(ObjectReference akActionRef)
	If akActionRef == Game.GetPlayer() && MPM_MQ_DockSong.IsRunning()
		MPM_MQ_DockSong.PlayerLeft()
	EndIf
EndEvent
