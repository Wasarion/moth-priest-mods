Scriptname MPM_MQ_KagrDoorScript extends ObjectReference
{The outside door of Kagr-Bthar (The Last Dusk, piece H1, stage 90), on the placed door itself.
It is locked with no key and can't be picked. A player who carries the lexicon opens it by pressing E,
and it stays open from then on; without the lexicon a message says it wants a key. The door inside
isn't locked, so nobody can be shut in. Vanilla only (no SKSE).}

MiscObject Property MPM_MQ_Lexicon Auto
{The speaking-thing from Calixto's house: the key.}

Message Property MPM_MQ_KagrDoorShutMessage Auto
{"A Dwarven door with no handle. It wants a key."}

Message Property MPM_MQ_KagrDoorOpensMessage Auto
{"The lexicon hums in your pack. The door opens."}

Bool opened = False


Event OnLoad()
	Prepare()
EndEvent

Event OnReset()
	Prepare()
EndEvent

; A cell that resets locks its doors again: an opened door stays open. While it is shut, this script
; answers the player. The lock comes off as soon as somebody with the lexicon comes near: with the lock on,
; the game adds "This lock cannot be picked" to our message, also when the door opens.
Function Prepare()
	BlockActivation(!opened)
	If opened || Game.GetPlayer().GetItemCount(MPM_MQ_Lexicon) > 0
		Lock(False)
	EndIf
EndFunction

Event OnActivate(ObjectReference akActionRef)
	If opened || akActionRef != Game.GetPlayer()
		Return
	EndIf
	If akActionRef.GetItemCount(MPM_MQ_Lexicon) == 0
		MPM_MQ_KagrDoorShutMessage.Show()
		Return
	EndIf
	opened = True
	MPM_MQ_KagrDoorOpensMessage.Show()
	Prepare()
	Activate(akActionRef)
EndEvent
