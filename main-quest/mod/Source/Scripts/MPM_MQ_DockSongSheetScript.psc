Scriptname MPM_MQ_DockSongSheetScript extends ObjectReference
{On the song sheet, The Blind One Who Walked (The Last Dusk, stage 82).
The sheet tells the whole story, also where the lexicon is now. So whoever reads it from stage 75 on knows as
much as someone who asked Shahvee: MPM_MQ_LexiconAliasScript.KnowStory.
Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Int Property FromStage = 75 Auto
{Luna's whisper sent the player to Windhelm.}


Event OnRead()
	; This wait ends once the sheet is closed, so the quest's messages don't cover the text.
	Utility.Wait(0.5)
	If MPM_MQ_Quest.GetStageDone(FromStage)
		(MPM_MQ_Quest.GetAlias(27) as MPM_MQ_LexiconAliasScript).KnowStory()		; 27 is the alias Lexicon
	EndIf
EndEvent
