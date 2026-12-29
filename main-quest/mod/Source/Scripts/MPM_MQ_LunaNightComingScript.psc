Scriptname MPM_MQ_LunaNightComingScript extends ReferenceAlias
{Luna on the evening after the fight (The Last Dusk, piece C8, stage 55 to 58).
The player comes into the house: the game loads Luna, and the night's wait looks at once
(MPM_MQ_LunaNightScript). Before dark, Solvig and Luna ask the player once to stay until then.
A script of its own next to MPM_MQ_LunaNightScript: a property added to a script that a save already
knows stays empty in that save. Vanilla only (no SKSE).}

Scene Property MPM_MQ_NightComingScene Auto
{Solvig's and Luna's line, before dark.}

Int Property StartStage = 55 Auto
{The writ read: the wait for the night has begun.}

Int Property DoneStage = 58 Auto
{The night's scene is over.}

Bool asked = False


Event OnLoad()
	Quest q = GetOwningQuest()
	If q.GetStageDone(StartStage) && !q.GetStageDone(DoneStage)
		((Self as ReferenceAlias) as MPM_MQ_LunaNightScript).StartNightWait()
	EndIf
EndEvent


; The night's wait calls this when the player is in the house with them and it isn't dark yet.
Function AskToStay()
	If !asked
		asked = True
		MPM_MQ_NightComingScene.Start()
	EndIf
EndFunction


; The night's scene is about to start: nobody is still asking.
Function StopAsking()
	If MPM_MQ_NightComingScene.IsPlaying()
		MPM_MQ_NightComingScene.Stop()
	EndIf
EndFunction
