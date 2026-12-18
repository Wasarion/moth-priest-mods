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
On her NPC record, not on her quest alias: the alias is empty until stage 60.}

Float Property CheckHours = 1.0 Auto
{How many game hours between two checks while she is loaded.}

Float Property LoadDelay = 3.0 Auto
{How many real seconds after she loads to check once more.}

Event OnLoad()
	EvaluatePackage()
	RegisterForSingleUpdate(LoadDelay)
	RegisterForSingleUpdateGameTime(CheckHours)
EndEvent

Event OnUpdate()
	If Is3DLoaded()
		EvaluatePackage()
	EndIf
EndEvent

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
