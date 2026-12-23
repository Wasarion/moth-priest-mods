Scriptname MPM_MQ_CenturionAliasScript extends ReferenceAlias
{The Dwarven Centurion in Kagr-Bthar's deepest room (The Last Dusk, piece H5, stage 95), on the alias
Centurion of the quest MPM_MQ_KagrBthar. When he falls, the Main Quest goes to stage 95: the way to the
casing is free. A player who calms him or sneaks past sets 95 by touching the casing instead (H6).
A script of its own, so MPM_MQ_KagrBtharScript stays as saves know it. Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Int Property GuardianStage = 95 Auto
{The stage his death sets.}


Event OnDeath(Actor akKiller)
	If !MPM_MQ_Quest.GetStageDone(GuardianStage)
		MPM_MQ_Quest.SetStage(GuardianStage)
	EndIf
EndEvent
