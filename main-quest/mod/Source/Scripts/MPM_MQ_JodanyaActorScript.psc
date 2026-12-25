Scriptname MPM_MQ_JodanyaActorScript extends Actor
{E4: Jodanya (on her NPC record, MPM_MQ_Jodanya).
After a long Wait the game sometimes kept her dusk package at her door
(19:00 to 22:00) though its hours were long past, and she stood at her door
at 02:00 instead of sleeping (E3: about one test run in three).
EvaluatePackage picks the package her hour and conditions call for, the way
vanilla quests nudge an actor after a change. She does it when she is loaded
(the player comes into her library, or near her door), again a few real
seconds later (at OnLoad her AI may not be running yet), and once every game
hour while she stays loaded: a player who waits next to her never reloads her,
and the hourly update fires once when the Wait ends.
On her NPC record, not on her quest alias: the alias is empty until stage 60.
She also sees to it that she speaks at the lamp (stage 60 done, 61 not): see SpeakIfQuiet.}

Float Property CheckHours = 1.0 Auto
{How many game hours between two checks while she is loaded.}

Float Property LoadDelay = 3.0 Auto
{How many real seconds after she loads to check once more.}

Int quietLooks = 0
; how often she was seen near the player and silent at the lamp

Event OnLoad()
	EvaluatePackage()
	RegisterForSingleUpdate(LoadDelay)
	RegisterForSingleUpdateGameTime(CheckHours)
EndEvent

Event OnUpdate()
	If !Is3DLoaded()
		Return
	EndIf
	If !ShouldGreet()
		EvaluatePackage()
	Else
		If IsInDialogueWithPlayer()
			quietLooks = 0
		Else
			EvaluatePackage()
			SpeakIfQuiet()
		EndIf
		RegisterForSingleUpdate(5.0)
	EndIf
EndEvent

; In the evening she stands at her door already when stage 60 comes, so OnLoad doesn't start the looks: this does.
Event OnPackageStart(Package akNewPackage)
	If ShouldGreet()
		RegisterForSingleUpdate(5.0)
	EndIf
EndEvent

; The player has come to the lamp with Luna, and Jodanya hasn't had her answer yet.
Bool Function ShouldGreet()
	Quest q = Game.GetFormFromFile(0x00000D65, "Moth Priest - Main Quest.esp") as Quest
	Return q && q.GetStageDone(60) && !q.GetStageDone(61)
EndFunction

; Now and then her package doesn't begin the talk, though the player stands right before her.
; The third time she is seen near the player and silent, she opens it herself, as if the player had pressed E on her.
Function SpeakIfQuiet()
	Actor player = Game.GetPlayer()
	Actor luna = Game.GetFormFromFile(0x00000D64, "Moth Priest - Main Quest.esp") as Actor
	If GetDistance(player) > 500.0 || player.IsInCombat() || IsInCombat() || (luna && luna.IsInDialogueWithPlayer())
		quietLooks = 0
		Return
	EndIf
	quietLooks += 1
	If quietLooks >= 3
		quietLooks = 0
		Activate(player)
	EndIf
EndFunction

Event OnUpdateGameTime()
	EvaluatePackage()
	If Is3DLoaded()
		RegisterForSingleUpdateGameTime(CheckHours)
	EndIf
EndEvent

Event OnUnload()
	UnregisterForUpdate()
	UnregisterForUpdateGameTime()
EndEvent
