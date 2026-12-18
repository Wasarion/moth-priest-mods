Scriptname MPM_MQ_JodanyaActorScript extends Actor
{E4: Jodanya (on her NPC record, MPM_MQ_Jodanya).
When she is loaded (the player comes into her library, or near her door),
she looks at her packages again. After a long Wait the game sometimes kept her
dusk package at her door (19:00 to 22:00) though its hours were long past,
and she walked out of her library at 02:00 instead of sleeping (E3: about one
test run in three). EvaluatePackage picks the package her hour and conditions
call for, the way vanilla quests nudge an actor after a change.
On her NPC record, not on her quest alias: the alias is empty until stage 60.}

Event OnLoad()
	EvaluatePackage()
EndEvent
