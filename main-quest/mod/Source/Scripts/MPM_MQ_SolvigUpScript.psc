Scriptname MPM_MQ_SolvigUpScript extends ReferenceAlias
{Solvig gets up again (The Last Dusk, piece E5, plan t46 question 2).
After the fight (stage 53) her rest package MPM_MQ_SolvigRest keeps her in the chair by the table (in her bed until 30 Dec), and its fragment
(the vanilla wounded soldier's) calls SetRestrained(True). Once Luna is safe with Jodanya (stage 60) the
package's conditions end it, and this script lets her go: SetRestrained(False) and EvaluatePackage, so
she goes back to her own day. She keeps the bandages for now.
The vanilla rule: clear SetRestrained on every way out. She is in Morthal, far from the player, when
stage 60 is set, so the package ends whenever her AI looks again (when the player comes to Morthal, or
sooner). The package's own fragment runs when it ends, so this script frees her at stage 60, and again
when the rest package ends (it looks again when she loads).
A script of its own next to Solvig's other alias scripts, so those stay as test saves know them.
Vanilla only (no SKSE).}

Package Property MPM_MQ_SolvigRest Auto
{Her rest package in the chair (stage 53 to 60).}

Int Property UpStage = 60 Auto
{The stage from which Solvig is up again: Luna is safe in Solitude.}

Float Property Settle = 1.0 Auto
{Real seconds to wait after the rest package ends, so its own fragment has run first.}


; Stage 60's fragment calls this.
Function GetUpForGood()
	Free()
EndFunction


; Far from the player her AI may not look again until she loads.
Event OnLoad()
	If GetOwningQuest().GetStageDone(UpStage) && GetActorReference().GetCurrentPackage() == MPM_MQ_SolvigRest
		GetActorReference().EvaluatePackage()
	EndIf
EndEvent


Event OnPackageEnd(Package akOldPackage)
	If akOldPackage == MPM_MQ_SolvigRest && GetOwningQuest().GetStageDone(UpStage)
		Utility.Wait(Settle)
		Free()
	EndIf
EndEvent


Function Free()
	If !GetOwningQuest().GetStageDone(UpStage)
		Return
	EndIf
	Actor solvig = GetActorReference()
	If !solvig
		Return
	EndIf
	solvig.SetRestrained(False)
	solvig.EvaluatePackage()
EndFunction