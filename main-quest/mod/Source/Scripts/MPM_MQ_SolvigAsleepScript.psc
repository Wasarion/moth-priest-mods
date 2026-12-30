Scriptname MPM_MQ_SolvigAsleepScript extends ReferenceAlias
{Solvig isn't spoken to while she sleeps (The Last Dusk, 30 Dec 2026).
The game lets the player press E on somebody in bed and talk to them where they lie, so the supper and its
letter could be had from her asleep, in the middle of the night. Her own activation is blocked, and every E comes
here first (OnActivate): if she sleeps, a message says so, and if she is up, the talk opens as always.
Why not block only while her sleep package runs: OnPackageStart never came to this alias script (tried in the
game).
A script of its own next to Solvig's other alias scripts, so those stay as test saves know them.
Vanilla only (no SKSE).}

Message Property MPM_MQ_SolvigAsleepMessage Auto
{"Solvig is fast asleep. Come back in the morning."}


; Everywhere, not only indoors: OnLoad doesn't come again when she walks in while the player is already inside.
Event OnLoad()
	Guard()
EndEvent


; Stage 35 calls this too (MPM_MQ_LunaAliasScript): if she was loaded already, OnLoad didn't come.
Function Guard()
	Actor solvig = GetActorReference()
	If solvig
		solvig.BlockActivation(True)
	EndIf
EndFunction


Event OnActivate(ObjectReference akActionRef)
	Actor solvig = GetActorReference()
	If akActionRef != Game.GetPlayer() || !solvig.IsActivationBlocked()
		Return
	EndIf
	; 3 is asleep. On her way into bed or out of it she still answers. A save made between stages 53 and 60 before
	; 30 Dec keeps her in bed all day: there she answers too, or nobody could speak to her until stage 60.
	Quest q = GetOwningQuest()
	If solvig.GetSleepState() == 3 && !(q.GetStageDone(53) && !q.GetStageDone(60))
		MPM_MQ_SolvigAsleepMessage.Show()
	Else
		solvig.Activate(akActionRef, True)
	EndIf
EndEvent
