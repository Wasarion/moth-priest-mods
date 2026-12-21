Scriptname MPM_MQ_BridgeScript extends Quest
{The Cult waits on Windhelm's bridge (The Last Dusk, piece G5, stage 87), on the quest MPM_MQ_Bridge.
Stage 85 of the Main Quest starts this quest and calls Begin(). Then, one step at a time:
- Setup: Ulpius waits if he is alive (whether the player let him go or never decided), else Brother
  Severan. The Elders' reply goes into his pack. Nothing happens while the siege of Windhelm runs.
- Arriving: he and the three Lay Brothers (created by the quest's aliases, switched off) are moved to
  the marker and switched on, but only while the place isn't in sight.
- Waiting: they wait calmly (the package MPM_MQ_BridgeWait) until the player comes near.
- Meeting: his first line (the scene MPM_MQ_BridgeMeetScene), then the fight.
- Ulpius: he is essential here (the alias Guard). When his men are down, or he is beaten, the fight
  stops as in MPM_MQ_UlpiusYieldScript; he says his three lines (MPM_MQ_BridgeTurnScene), gives the
  player the letter, stage 87 is set, and he walks off toward Morthal (MPM_MQ_BridgeToMorthal; from G6
  on the quest MPM_MQ_UlpiusMorthal takes him there and keeps him).
  His men, if alive, are taken out of the world once the place is out of sight.
- Severan fights to the death. A marker points at his body until the player has the letter: then 87.
The place is only the alias Marker, so the same quest can wait elsewhere later (Part H's waterfall).
The way vanilla does it: created ambushers at a marker (as in C5), a stopped fight as when a Jarl
surrenders (CWScript.pacifyAliasForSurrender). Vanilla only (no SKSE).}

Quest Property MPM_MQ_Quest Auto
{The Main Quest.}

Quest Property CWSiege Auto
{The siege of Windhelm is fought on the same stones: nothing of ours while it runs.}

ReferenceAlias Property Marker Auto
{Where they wait: MPM_MQ_BridgeMarker, in the court between the two gatehouses.}

ReferenceAlias Property Ulpius Auto
ReferenceAlias Property Severan Auto
ReferenceAlias Property Man1 Auto
ReferenceAlias Property Man2 Auto
ReferenceAlias Property Man3 Auto

ReferenceAlias Property Speaker Auto
{Ulpius or Severan, filled by Setup: the scenes and packages use it.}

ReferenceAlias Property Guard Auto
{Essential, empty unless Ulpius waits.}

ReferenceAlias Property SeveranBody Auto
{The Main Quest's alias for objective 85's second marker: Severan's body, until the letter is taken.}

Scene Property MPM_MQ_BridgeMeetScene Auto
Scene Property MPM_MQ_BridgeTurnScene Auto

Book Property MPM_MQ_EldersReply Auto
{The Elders' Reply.}

Faction Property MPM_MQ_CultAmbushFaction Auto
Faction Property PlayerFaction Auto

Int Property BridgeStage = 87 Auto
Int Property DecideObjective = 53 Auto
{Decide what to do with Brother Ulpius: done here, for a player who never decided.}

Float Property MeetDistance = 700.0 Auto
{The player this near the marker (and on its level) starts the meeting.}

Float Property LevelDistance = 500.0 Auto
{How far above or below the marker still counts as on its level (not the docks below).}

Float Property OutOfSight = 4000.0 Auto
{Farther than this, the men may be switched on even while the place is loaded.}

Float Property ManRange = 4000.0 Auto
{A living man farther from the speaker than this has left the fight.}


; Stage 85's fragment calls this, right after Start().
Function Begin()
	GotoState("Setup")
	RegisterForSingleUpdate(1.0)
EndFunction

State Setup
	Event OnUpdate()
		If CWSiege.IsRunning()
			RegisterForSingleUpdate(30.0)
			Return
		EndIf
		Actor man = Ulpius.GetActorReference()
		If man && !man.IsDead()
			Guard.ForceRefTo(man)
		Else
			man = Severan.GetActorReference()
		EndIf
		Speaker.ForceRefTo(man)
		If man.GetItemCount(MPM_MQ_EldersReply) == 0
			man.AddItem(MPM_MQ_EldersReply, 1, True)
		EndIf
		; calm until the first line, whatever happened at stage 53
		MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction, True, True)
		GotoState("Arriving")
		RegisterForSingleUpdate(1.0)
	EndEvent
EndState

State Arriving
	Event OnUpdate()
		ObjectReference here = Marker.GetReference()
		If CWSiege.IsRunning() || (here.Is3DLoaded() && Game.GetPlayer().GetDistance(here) < OutOfSight)
			RegisterForSingleUpdate(5.0)
			Return
		EndIf
		; the speaker in front, the men behind him (the road runs north to south)
		Place(Speaker, 0.0, 0.0)
		Place(Man1, -90.0, -130.0)
		Place(Man2, 90.0, -130.0)
		Place(Man3, 0.0, -230.0)
		GotoState("Waiting")
		RegisterForSingleUpdate(2.0)
	EndEvent
EndState

State Waiting
	Event OnUpdate()
		ObjectReference here = Marker.GetReference()
		If !here.Is3DLoaded()
			RegisterForSingleUpdate(5.0)
		ElseIf AnyInCombat()
			Fight()		; the player struck first
		ElseIf PlayerNear(here) && !CWSiege.IsRunning()
			GotoState("Meeting")
			MPM_MQ_BridgeMeetScene.Start()
			RegisterForSingleUpdate(1.0)
		Else
			RegisterForSingleUpdate(0.5)
		EndIf
	EndEvent
EndState

State Meeting
	Event OnUpdate()
		If MPM_MQ_BridgeMeetScene.IsPlaying()
			RegisterForSingleUpdate(0.5)
		Else
			Fight()
		EndIf
	EndEvent
EndState

State Fighting
	Event OnUpdate()
		Actor man = Speaker.GetActorReference()
		If Guard.GetReference()
			If man.IsBleedingOut() || (Beaten(Man1) && Beaten(Man2) && Beaten(Man3))
				Yield(man)
				Return
			EndIf
		ElseIf man.IsDead()
			GotoState("Letter")
			RegisterForSingleUpdate(1.0)
			Return
		EndIf
		RegisterForSingleUpdate(1.0)
	EndEvent
EndState

State Turning
	Event OnUpdate()
		If MPM_MQ_BridgeTurnScene.IsPlaying()
			RegisterForSingleUpdate(1.0)
			Return
		EndIf
		Actor man = Speaker.GetActorReference()
		Actor player = Game.GetPlayer()
		If man.GetItemCount(MPM_MQ_EldersReply) > 0
			man.RemoveItem(MPM_MQ_EldersReply, 1, False, player)
		EndIf
		If MPM_MQ_Quest.IsObjectiveDisplayed(DecideObjective) && !MPM_MQ_Quest.IsObjectiveCompleted(DecideObjective)
			MPM_MQ_Quest.SetObjectiveCompleted(DecideObjective)
		EndIf
		MPM_MQ_Quest.SetStage(BridgeStage)
		StartMorthal()
		man.EvaluatePackage()
		GotoState("Leaving")
		RegisterForSingleUpdate(10.0)
	EndEvent
EndState

; Ulpius has gone: his men, alive and calm, are taken out of the world once the place is out of sight.
State Leaving
	Event OnUpdate()
		If Marker.GetReference().Is3DLoaded()
			RegisterForSingleUpdate(10.0)
			Return
		EndIf
		GotoState("Done")
		Gone(Man1)
		Gone(Man2)
		Gone(Man3)
	EndEvent
EndState

; Severan is dead: the marker stays on his body until the player has the letter.
State Letter
	Event OnUpdate()
		If Game.GetPlayer().GetItemCount(MPM_MQ_EldersReply) > 0
			GotoState("Done")
			SeveranBody.Clear()
			MPM_MQ_Quest.SetStage(BridgeStage)
			Return
		EndIf
		If !SeveranBody.GetReference()
			SeveranBody.ForceRefTo(Speaker.GetReference())
		EndIf
		RegisterForSingleUpdate(2.0)
	EndEvent
EndState

State Done
	Event OnUpdate()
	EndEvent
EndState


Function Place(ReferenceAlias who, Float dx, Float dy)
	Actor person = who.GetActorReference()
	If person
		person.MoveTo(Marker.GetReference(), dx, dy, 0.0)
		person.Enable()
		person.EvaluatePackage()
	EndIf
EndFunction

Bool Function PlayerNear(ObjectReference here)
	Actor player = Game.GetPlayer()
	Float up = player.GetPositionZ() - here.GetPositionZ()
	Return player.GetDistance(here) < MeetDistance && up < LevelDistance && up > -LevelDistance
EndFunction

Bool Function AnyInCombat()
	Return InCombat(Speaker) || InCombat(Man1) || InCombat(Man2) || InCombat(Man3)
EndFunction

Bool Function InCombat(ReferenceAlias who)
	Actor person = who.GetActorReference()
	Return person && person.IsInCombat()
EndFunction

; After the first line: the Cult turns on the player, as at stage 50.
Function Fight()
	GotoState("Fighting")
	MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction)
	Actor player = Game.GetPlayer()
	Attack(Speaker, player)
	Attack(Man1, player)
	Attack(Man2, player)
	Attack(Man3, player)
	RegisterForSingleUpdate(1.0)
EndFunction

Function Attack(ReferenceAlias who, Actor player)
	Actor person = who.GetActorReference()
	If person && !person.IsDead()
		person.StartCombat(player)
	EndIf
EndFunction

Bool Function Beaten(ReferenceAlias who)
	Actor person = who.GetActorReference()
	Return !person || person.IsDead() || person.GetDistance(Speaker.GetReference()) > ManRange
EndFunction

; Ulpius stops the fight: neutral again, the alarm off, and he gets up.
Function Yield(Actor man)
	GotoState("Turning")
	Actor player = Game.GetPlayer()
	; True, True: neutral to each other again
	MPM_MQ_CultAmbushFaction.SetEnemy(PlayerFaction, True, True)
	man.StopCombatAlarm()
	player.StopCombatAlarm()
	Calm(Man1)
	Calm(Man2)
	Calm(Man3)
	man.StopCombat()
	man.RestoreActorValue("Health", 1000.0)
	man.EvaluatePackage()
	Utility.Wait(2.0)
	MPM_MQ_BridgeTurnScene.Start()
	RegisterForSingleUpdate(2.0)
EndFunction

; G6: Ulpius goes to live in Morthal (the quest MPM_MQ_UlpiusMorthal, 0x300). Found by its form ID, not
; by a property, so that saves in which this quest already runs (MPM_G-Bridge, stage 85) get it too.
; A save already past stage 87 from before G6 doesn't: none was ever released.
Function StartMorthal()
	Quest home = Game.GetFormFromFile(0x300, "Moth Priest - Main Quest.esp") as Quest
	If home && !home.IsRunning() && home.Start()
		(home as MPM_MQ_UlpiusMorthalScript).Begin()
	EndIf
EndFunction

Function Gone(ReferenceAlias who)
	Actor person = who.GetActorReference()
	If person && !person.IsDead()
		person.Disable()
	EndIf
EndFunction

Function Calm(ReferenceAlias who)
	Actor person = who.GetActorReference()
	If person && !person.IsDead()
		person.StopCombat()
		person.EvaluatePackage()
	EndIf
EndFunction
