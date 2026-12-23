Scriptname MPM_MQ_AfterScript extends Quest
{After every ending (The Last Dusk, piece I5, stage 200), on the quest MPM_MQ_After. Each ending starts it;
its start-up stage calls Begin(). Once every game hour it looks what can be put away, and always out of the
player's sight:
- the Cult at the bridge or the falls: men who still wait there go away, and the bridge's quest stops;
- Hermaeus Mora and the whispering cases, once the player has left the Hall;
- Brother Ulpius, three days after the ending: gone from Morthal, on a ship. No scene and no words.
When all is done it stops itself. What an ending has changed for good (MPM_MQ_EndingA, B, C) goes on.
Vanilla only (no SKSE).}

MPM_MQ_BridgeScript Property MPM_MQ_Bridge Auto
{The Cult's men at the bridge or the falls (G5, H7).}

Quest Property MPM_MQ_UlpiusMorthal Auto
{Ulpius's days in Morthal (G6).}

Quest Property MPM_MQ_Mora Auto
Quest Property MPM_MQ_Whispers Auto

Location Property MPM_MQ_PinnedHallLocation Auto
Location Property MorthalLocation Auto

ReferenceAlias Property Ulpius Auto
{The Main Quest's alias 14.}

ReferenceAlias Property SeveranBody Auto
{The Main Quest's alias 29: the marker on Severan's body.}

Float Property DaysUntilUlpiusLeaves = 3.0 Auto

Float Property FarAway = 4000.0 Auto
{Outdoors in the same world, farther than this is out of sight (as in MPM_MQ_BridgeScript).}

Float fUlpiusLeaves = 0.0


; The start-up stage calls this.
Function Begin()
	fUlpiusLeaves = Utility.GetCurrentGameTime() + DaysUntilUlpiusLeaves
	RegisterForSingleUpdateGameTime(1.0)
EndFunction


Event OnUpdateGameTime()
	Bool done = HallShut()
	done = CultGone() && done
	done = UlpiusGone() && done
	If done
		Stop()
	Else
		RegisterForSingleUpdateGameTime(1.0)
	EndIf
EndEvent


Bool Function HallShut()
	If Game.GetPlayer().IsInLocation(MPM_MQ_PinnedHallLocation)
		Return False
	EndIf
	If MPM_MQ_Mora.IsRunning()
		MPM_MQ_Mora.Stop()
	EndIf
	If MPM_MQ_Whispers.IsRunning()
		MPM_MQ_Whispers.Stop()
	EndIf
	Return True
EndFunction


; Never in the middle of the meeting, the fight or his three lines: those run to their end first, and the
; bridge's own script takes the men away.
Bool Function CultGone()
	If !MPM_MQ_Bridge.IsRunning()
		Return True
	EndIf
	String now = MPM_MQ_Bridge.GetState()
	If now == "Done"
		MPM_MQ_Bridge.Stop()
		Return True
	EndIf
	If now != "Setup" && now != "Arriving" && now != "Waiting" && now != "Letter"
		Return False
	EndIf
	Actor man1 = MPM_MQ_Bridge.Man1.GetActorReference()
	Actor man2 = MPM_MQ_Bridge.Man2.GetActorReference()
	Actor man3 = MPM_MQ_Bridge.Man3.GetActorReference()
	Actor first = MPM_MQ_Bridge.Speaker.GetActorReference()
	If !Hidden(man1) || !Hidden(man2) || !Hidden(man3) || !Hidden(first)
		Return False
	EndIf
	MPM_MQ_Bridge.Stop()
	SeveranBody.Clear()
	TakeAway(man1)
	TakeAway(man2)
	TakeAway(man3)
	TakeAway(first)
	Return True
EndFunction


Bool Function UlpiusGone()
	Actor man = Ulpius.GetActorReference()
	If !man || man.IsDead() || man.IsDisabled()
		If MPM_MQ_UlpiusMorthal.IsRunning()
			MPM_MQ_UlpiusMorthal.Stop()
		EndIf
		; Switched off, he may still be on his way to the bridge: then CultGone stops that first.
		Return !MPM_MQ_Bridge.IsRunning()
	EndIf
	If Utility.GetCurrentGameTime() < fUlpiusLeaves || MPM_MQ_Bridge.IsRunning() || InMorthal() || !Hidden(man)
		Return False
	EndIf
	If MPM_MQ_UlpiusMorthal.IsRunning()
		MPM_MQ_UlpiusMorthal.Stop()
	EndIf
	TakeAway(man)
	Return True
EndFunction


Bool Function InMorthal()
	Location here = Game.GetPlayer().GetCurrentLocation()
	Return here != None && (here == MorthalLocation || MorthalLocation.IsChild(here))
EndFunction


; The dead stay where they are: the game puts them away.
Function TakeAway(Actor person)
	If person && !person.IsDead()
		person.Disable()
	EndIf
EndFunction


; The player can't see this one now. Is3DLoaded alone isn't enough (found in G6).
Bool Function Hidden(Actor person)
	If !person || person.IsDisabled() || !person.Is3DLoaded()
		Return True
	EndIf
	Actor player = Game.GetPlayer()
	If player.IsInInterior() || person.IsInInterior()
		Return player.GetParentCell() != person.GetParentCell()
	EndIf
	Return player.GetWorldSpace() != person.GetWorldSpace() || player.GetDistance(person) > FarAway
EndFunction
