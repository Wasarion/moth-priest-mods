Scriptname MPM_MQ_PlayerSolitudeScript extends ReferenceAlias
{E4: the player (the Player alias of MPM_MQ_Quest) reaches Solitude with Luna.
When the player first comes into SolitudeLocation (the city, or any place in it)
or to the lighthouse below it after stage 58, with Luna close by, stage 59 is set:
Luna says her hint and objective 59 gets its marker on the lamp.
Checked as MPM_MQ_PlayerAliasScript checks Morthal (the location itself, or
IsChild of it). A new script, not new lines in that one: the test saves already
hold that script (rule 4).
If Luna isn't close yet (she follows a few steps behind, and comes after a load
door or fast travel), it looks again every few seconds while the player is in
Solitude. Not in a fight.}

Location Property SolitudeLocation Auto
{The city of Solitude (vanilla).}

Location Property LighthouseLocation Auto
{The lighthouse's own location (vanilla SolitudeLighthouseLocation, 0x10FE44).
It belongs to Haafingar Hold, not to Solitude, so it is checked on its own.}

ReferenceAlias Property Luna Auto
{The quest's Luna alias.}

Float Property HintDistance = 1500.0 Auto
{How close Luna must be to the player.}

Float Property RetrySeconds = 3.0 Auto
{How often to look again while the player is in Solitude without Luna close.}


Event OnLocationChange(Location akOldLoc, Location akNewLoc)
	TryHint()
EndEvent


Event OnUpdate()
	TryHint()
EndEvent


Function TryHint()
	Quest q = GetOwningQuest()
	If !q.GetStageDone(58) || q.GetStageDone(59) || q.GetStageDone(60)
		Return
	EndIf
	Actor player = GetActorReference()
	Location here = player.GetCurrentLocation()
	If !here || (here != SolitudeLocation && !SolitudeLocation.IsChild(here) && here != LighthouseLocation)
		; Not in Solitude: OnLocationChange calls again when the player gets there.
		Return
	EndIf
	Actor lunaRef = Luna.GetActorReference()
	If lunaRef && !lunaRef.IsDisabled() && lunaRef.Is3DLoaded() && lunaRef.GetDistance(player) < HintDistance && !player.IsInCombat()
		q.SetStage(59)
	Else
		RegisterForSingleUpdate(RetrySeconds)
	EndIf
EndFunction
